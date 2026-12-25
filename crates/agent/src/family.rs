//! A program together with everything it starts: a game's launcher may be gone long before the game is.

use std::{
    io,
    os::windows::{
        io::{AsRawHandle, FromRawHandle, OwnedHandle},
        process::CommandExt,
    },
    process::Command,
    ptr,
    sync::Arc,
    thread,
};

use anyhow::{Context, Result, ensure};
use blocking::unblock;
use windows_sys::Win32::{
    Foundation::{ERROR_MORE_DATA, HANDLE},
    System::{
        JobObjects::{
            AssignProcessToJobObject, CreateJobObjectW, JOB_OBJECT_LIMIT_BREAKAWAY_OK, JOBOBJECT_EXTENDED_LIMIT_INFORMATION,
            JobObjectBasicProcessIdList, JobObjectExtendedLimitInformation, QueryInformationJobObject, SetInformationJobObject,
        },
        Threading::CREATE_SUSPENDED,
    },
};

use crate::{
    Exit, exit, pause,
    process::{self, POLL},
};

/// The job a program was started in; dropping it ends nothing.
#[derive(Clone)]
pub struct Family(Arc<OwnedHandle>);

/// Starts `command` (blocking). `None`: it runs, but cannot be followed.
pub fn start(mut command: Command) -> Result<Option<Family>> {
    // Suspended until it is in the job, so nothing it starts is missed.
    let mut program = command.creation_flags(CREATE_SUSPENDED).spawn()?;
    let handle = program.as_raw_handle();
    let family = Family::around(handle).inspect_err(|e| log::warn!("{e:#}"));
    if let Err(e) = pause::wake(handle) {
        program.kill().ok();
        return Err(e.context("the program never ran"));
    }
    Ok(family.ok())
}

impl Family {
    /// Resolves once nothing of it runs.
    pub async fn ended(self) -> Result<()> {
        loop {
            let family = self.clone();
            let Some(exit) = unblock(move || family.next()).await? else { return Ok(()) };
            exit.await;
        }
    }

    fn around(program: HANDLE) -> Result<Self> {
        // SAFETY: no attributes, no name.
        let job = unsafe { CreateJobObjectW(ptr::null(), ptr::null()) };
        ensure!(!job.is_null(), "cannot make a job: {}", io::Error::last_os_error());
        // SAFETY: a live handle no one else owns.
        let job = unsafe { OwnedHandle::from_raw_handle(job) };
        let mut limits = JOBOBJECT_EXTENDED_LIMIT_INFORMATION::default();
        // Without it a program that asks to leave its job fails to start.
        limits.BasicLimitInformation.LimitFlags = JOB_OBJECT_LIMIT_BREAKAWAY_OK;
        let size = size_of_val(&limits) as u32;
        // SAFETY: `limits` is the structure the class names, `size` its size; both handles are live.
        let held = unsafe {
            SetInformationJobObject(job.as_raw_handle(), JobObjectExtendedLimitInformation, (&raw const limits).cast(), size) != 0
                && AssignProcessToJobObject(job.as_raw_handle(), program) != 0
        };
        ensure!(held, "cannot put the program in a job: {}", io::Error::last_os_error());
        Ok(Self(Arc::new(job)))
    }

    /// The exit of one that runs; `None` once none does.
    fn next(&self) -> Result<Option<Exit>> {
        loop {
            let pids = self.pids().context("cannot list the job's processes")?;
            if pids.is_empty() {
                return Ok(None);
            }
            for process in pids.into_iter().filter_map(process::live) {
                if let Ok(exit) = exit(std::slice::from_ref(&process)) {
                    log::debug!("following {}", process.path.display());
                    return Ok(Some(exit));
                }
            }
            // Just gone, or closed to us: there is no exit to wait for.
            thread::sleep(POLL);
        }
    }

    /// Some of those that run: no more are needed at once than one that opens.
    fn pids(&self) -> io::Result<Vec<u32>> {
        #[repr(C)]
        struct List {
            assigned: u32,
            listed: u32,
            pids: [usize; 64],
        }
        let mut list = List { assigned: 0, listed: 0, pids: [0; 64] };
        // SAFETY: `List` is laid out as JOBOBJECT_BASIC_PROCESS_ID_LIST with room for 64, and its size is passed.
        let read = unsafe {
            QueryInformationJobObject(
                self.0.as_raw_handle(),
                JobObjectBasicProcessIdList,
                (&raw mut list).cast(),
                size_of::<List>() as u32,
                ptr::null_mut(),
            )
        };
        let error = io::Error::last_os_error();
        if read == 0 && error.raw_os_error() != Some(ERROR_MORE_DATA as i32) {
            return Err(error);
        }
        Ok(list.pids.iter().take(list.listed as usize).map(|&pid| pid as u32).collect())
    }
}

#[cfg(test)]
mod tests {
    use std::{process::Stdio, time::Instant};

    use futures::{FutureExt, executor::block_on};

    use super::*;

    /// Throwaway `cmd` and `waitfor`, never a game: the first is gone at once, as a launcher is.
    #[test]
    fn a_family_ends_with_the_last_of_what_the_program_started() {
        let mut launcher = Command::new(r"C:\Windows\System32\cmd.exe");
        launcher.args(["/c", "start", "/b", "waitfor", "/t", "2", "impulsefamily"]).stdout(Stdio::null()).stderr(Stdio::null());
        let started = Instant::now();
        let family = start(launcher).unwrap().unwrap();
        let job = family.clone();
        let mut ended = family.ended().boxed();
        assert!((&mut ended).now_or_never().is_none());
        while !job.pids().unwrap().into_iter().filter_map(process::live).all(|process| process.path.ends_with("waitfor.exe")) {
            thread::sleep(std::time::Duration::from_millis(20));
        }
        assert!(!job.pids().unwrap().is_empty(), "the launcher is gone, what it started is not");
        block_on(ended).unwrap();
        assert!(job.pids().unwrap().is_empty());
        assert!(started.elapsed().as_secs() < 20);
    }
}
