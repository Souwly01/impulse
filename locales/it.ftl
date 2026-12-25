## Shared

off = Off
on = On
decrease = Diminuisci
increase = Aumenta
reveal = Mostra password
previous = Precedente
next = Successivo
close = Chiudi
clear-filter = Cancella filtro
cancel = Annulla
done = Fatto
day = { $day } { $month ->
    [1] gen
    [2] feb
    [3] mar
    [4] apr
    [5] mag
    [6] giu
    [7] lug
    [8] ago
    [9] set
    [10] ott
    [11] nov
   *[12] dic
} { $year }
# A number's marks: between thousands, before decimals.
number-group = .
number-decimal = ,

## Tray: Windows menu words

tray-open = Apri Impulse
tray-stop = Ferma tutti i trainer
tray-overlay = Overlay
tray-quit = Esci

## Failures: a kind's words fit after "It could not be loaded:"

failure-offline = nessuna connessione
failure-server = il server non ha inviato il file: riprova più tardi
failure-no-browser = Microsoft Edge WebView2 Runtime non è installato
failure-signed-out = accesso non effettuato
failure-full = spazio esaurito
failure-not-found = non trovato
failure-unsupported = non ancora supportato
failure-setup-needed = manca un'impostazione: vedi Impostazioni, Fonti
failure-game-not-found = gioco non trovato
failure-launch-failed = il launcher non è riuscito ad avviare il gioco: i dettagli sono nel log
failure-not-started = il gioco non si è avviato in tempo: controlla il suo launcher e riprova
failure-not-running = il gioco non è stato avviato in tempo: avvialo tu e riprova
failure-external-launch = questo trainer funziona solo con un gioco avviato da te: avvialo, poi premi Collega
failure-game-exited = il gioco si è chiuso prima che il trainer entrasse
failure-refused = richiesta respinta
failure-elevated = il gioco è avviato come amministratore: riavvia Impulse come amministratore
failure-protected = la protezione del gioco blocca i trainer
failure-needs-64 = il trainer richiede la versione a 64 bit del gioco: avvia quella
failure-needs-32 = il trainer richiede la versione a 32 bit del gioco: avvia quella
failure-load-failed = non è stato possibile caricare il trainer nel gioco: i dettagli sono nel log
failure-trainer-failed = il trainer non si è avviato nel gioco: i dettagli sono nel log
failure-restart = il gioco è già in esecuzione: chiudilo, poi avvialo da qui
failure-internal = qualcosa è andato storto: i dettagli sono nel log
failure-place = { $why }: vedi Impostazioni, Fonti

## Page

catalog-failed-tag = [ Nessun catalogo ]
catalog-failed = Il catalogo dei giochi non è disponibile
catalog-failed-body = Impossibile scaricare il catalogo: { $why }. Impulse riprova al prossimo avvio.
trouble-network-blocked-title = Accesso a Internet di Impulse bloccato
trouble-network-blocked = Un firewall o un antivirus lo sta bloccando (errore Windows 10013). Consenti Impulse.exe nelle sue impostazioni, poi riavvia Impulse.
library-filter = filtra
picker-filter = nome del gioco
picker-find-filter = gioco, impostazione o azione
page-search-everything = cerca ovunque
page-search-key = Ctrl K
page-add-game = Aggiungi gioco
page-get-on = Ottieni su { $store }
page-add-manually = Aggiungi gioco manualmente...
page-signed-out = Senza accesso
page-admin = Esecuzione come amministratore: si collega anche ai giochi avviati come amministratore
page-overlay = Overlay
# page-process = Process
page-overlay-mode = Modalità overlay
page-hotkeys = Hotkey
page-inherited = { $value } · Predefinito
page-star = Aggiungi ai preferiti
page-unstar = Rimuovi dai preferiti
page-hide = Nascondi dall'elenco
page-unhide = Mostra nell'elenco
page-hidden = { $name } nascosto dall'elenco
page-folder = Apri la cartella del gioco
page-launcher = Apri in { $launcher }
page-source = Opzioni del gioco
page-menu-game = Gioco
# page-game-source = Game source
page-engines = Motori
page-tab-none = Nessuno
page-tab-mods = { $count } mod
page-tables = Tabelle
page-tables-yours = Le tue tabelle
page-table-import = Importa tabella…
page-table-all = Tutte le tabelle
page-table-settings = Impostazioni
page-table-remove = Rimuovi da questo gioco
page-table-none = Nessuna tabella
page-table-yours = Il tuo file
page-table-removed = { $name } rimossa da questo gioco
page-undo = Annulla
page-table-mods = { $count } mod
page-table-wait = { $count } in attesa
page-as-settings = Come nelle impostazioni
page-custom = Manuale
page-live = Live
page-active = { $active ->
    [one] { $active }/{ $total } attiva
   *[other] { $active }/{ $total } attive
}
page-idle = Fermo
page-log = Log
page-hotkeys-on = Hotkey on
page-hotkeys-off = Hotkey off
disclaimer-title = Prima di iniziare
disclaimer-lead = Impulse è un'app non ufficiale per il tuo account { $sources }, non creata né approvata da { $sources }.
disclaimer-does = Cosa fa Impulse
disclaimer-does-sign-in = Accede al tuo account.
disclaimer-does-ask = Recupera giochi, trainer e mappe da { $sources }.
disclaimer-does-download = Scarica i componenti mancanti solo quando premi Scarica.
disclaimer-does-local = Salva accesso e impostazioni su questo PC.
disclaimer-not = Cosa non fa Impulse
disclaimer-not-password = Salvare la tua password né inviarla ad altri oltre a { $sources }.
disclaimer-not-change = Modificare il tuo account o l'app { $sources }.
disclaimer-not-analytics = Raccogliere dati statistici o inviare informazioni su di te agli sviluppatori.
disclaimer-ban-risk = Trainer e tabelle possono farti bannare nei giochi online. Le tabelle sono solo per giocatore singolo. Usali a tuo rischio.
disclaimer-everyone = Tutti
disclaimer-account = Il tuo account { $sources }
disclaimer-turn-off = Disattiva
disclaimer-understand = Ho capito
first-step-engines = Motori
first-step-agree = Accetta
first-step-setup = Configura
engines-title = Cosa deve usare Impulse?
engines-body = Scegline uno o entrambi. Puoi cambiarlo in seguito in Impostazioni, Fonti: di un motore spento non viene scaricato né mostrato nulla.
engines-needs = Richiede
engines-both = Entrambi: puoi passare dall'uno all'altro per ogni gioco
first-setup-title = Configura
first-continue = Continua
first-back = Indietro
first-finish = Fine
first-finish-without = Termina senza
first-folder-pick = Scegli la cartella...
first-folder-change = Scegli un'altra cartella...
first-sign-in = Accedi a { $sources }
first-signed-in = Accesso effettuato come { $name }
disclaimer-accept = Accetto
disclaimer-exit = Esci
signed-out-title = Accesso non riuscito
signed-out-body = Impulse non è riuscito ad accedere a { $sources }. Assicurati che l'app sia installata su questo PC. Aprila, accedi al tuo account e verifica di essere online. Poi riprova: senza accesso, Impulse non può caricare i trainer.
signed-out-no-browser = Impulse si collega a { $sources } tramite Microsoft Edge WebView2 Runtime, che non è installato su questo PC. Installalo, poi riprova: finché non funziona, i trainer non possono caricarsi.
signed-out-get-browser = Scarica WebView2
signed-out-retry = Riprova
signed-out-why = Motivo: { $why }
signed-out-trying = Accesso in corso…
signed-out-close = Chiudi
signed-out-form-title = Accedi
signed-out-unofficial = Accesso non ufficiale
signed-out-form-body = Impulse non è sviluppato da { $sources }. La tua password viene inviata solo a { $sources } e non viene salvata.
signed-out-login = E-mail o nome utente
signed-out-password = Password
signed-out-sign-in = Accedi
signed-out-confirm = Conferma di essere umano nella finestrella
signed-out-no-account = Non hai un account?
signed-out-sign-up = Creane uno
signed-out-reset = Password dimenticata?
setup-title = Componenti
setup-title-missing = Mancanti
setup-body = Servono a Impulse per accedere e avviare i trainer.
setup-missing = Non presente su questo PC
setup-download = Scarica
setup-update = Aggiorna a { $version }
setup-cancel = Annulla
setup-retry = Riprova
setup-why = Motivo: { $why }
setup-installing = Installazione…
setup-progress = { $done } di { $total } MB
setup-progress-open = { $done } MB
setup-check = Cerca aggiornamenti
setup-checking = Controllo…
setup-current = Tutto è aggiornato
page-minimize = Riduci a icona
page-maximize = Ingrandisci
page-restore = Ripristina

## Library

library-favorites = Preferiti
library-games = Giochi
library-hidden = Nascosti
library-show-hidden = Mostra giochi nascosti
library-no-match = Nessun risultato
library-filtered = { $shown } di { $total }
library-no-trainers = Nascosti dal filtro trainer
library-show-all = Includi tutti i giochi
library-add = Gioco
library-add-game = Aggiungi un gioco
library-resize = Ridimensiona l'elenco dei giochi
library-live = Live
library-waiting = In attesa
library-update = Aggiornamento
library-no-trainer = Nessun trainer
library-engine-count = { $engine } { $count }
library-menu = Opzioni elenco
library-actions = Azioni gioco
library-start-alone = Avvia senza mod
library-sort = Ordina
library-sort-played = Ultima partita
library-played-on = Ultima partita: { $date }
library-sort-most = Più giocati
library-sort-name = Nome A-Z
library-sort-name-back = Nome Z-A
library-trainer-only = Solo giochi con trainer
library-scanning-tag = [ Ricerca ]
library-scanning = Ricerca dei giochi installati
library-scanning-body = Impulse controlla il catalogo dei giochi e i tuoi launcher.
library-empty-tag = [ Nessun gioco ]
library-empty = Nessun gioco rilevato
library-empty-body = Impulse cerca i giochi con un trainer tra quelli installati da Steam, Epic, GOG, Ubisoft, Xbox, Rockstar ed EA.
# library-source-own = Own .exe
# library-source-show = Show in folder
library-source-add = Aggiungi .exe
library-source-change = Cambia .exe
library-source-remove = Rimuovi .exe
library-source-trainer = Cambia trainer...
library-source-own-trainer = Il suo trainer
library-source-import = Importa { $name }...
library-import-pick = Scegli file
library-imported = { $name } è ora il trainer di questo gioco
library-held = In uso da un gioco avviato
import-title = Importazione di { $name }
import-replace-title = Sostituire { $name }?
import-done = { $name } importata
import-unlinked = { $name } importata, non impostata come trainer di questo gioco
import-failed = Importazione non riuscita
import-replace-failed = Il nuovo file non è stato usato
import-copied = { $done } di { $total }
import-holds = Cosa contiene
import-wait-hint = regolabili quando il loro script è attivo
import-hotkeys = { $count ->
    [one] 1 hotkey dal file
   *[other] { $count } hotkey dal file
}
import-hotkeys-hint = riassegnabili come in qualsiasi trainer
import-single = Solo giocatore singolo: scrive nella memoria del gioco.
import-checked = { $file } verificato.
import-mods = Mod
import-added = { $count ->
    [one] { $count } aggiunta
   *[other] { $count } aggiunte
}
import-removed = { $count ->
    [one] { $count } rimossa
   *[other] { $count } rimosse
}
import-kept = { $count ->
    [one] { $count } mantenuta
   *[other] { $count } mantenute
}
import-yours = I tuoi dati
import-yours-kept = Hotkey, pin e collezioni delle mod mantenute restano invariati
import-serves = { $count ->
    [one] Usata da 1 gioco
   *[other] Usata da { $count } giochi
}
import-replace = Sostituisci
import-replaced = { $name } sostituita
import-stays = { $name } resta invariata.
import-another = Scegli un altro file
import-more = { $names } e { $count } in più
sources-tables-empty = Nessuna tabella
sources-tables-empty-hint = Importane una dalla scheda Cheat Engine di un gioco oppure trascina un file .CT sulla finestra.
sources-table-serves = usata per { $games }
sources-table-serves-none = al momento non usata da nessun gioco
sources-table-replace = Sostituisci con un file più recente
sources-table-show = Mostra il file
sources-table-delete = Elimina
sources-table-delete-title = Eliminare { $name }?
sources-table-delete-serves = { $count ->
    [one] È usata per { $games }.
   *[other] È usata per { $count } giochi: { $games }.
}
sources-table-delete-serves-none = Al momento non è usata per nessun gioco.
sources-table-delete-goes = Pin, hotkey e collezioni collegati verranno eliminati. Il file sul disco resterà al suo posto.
sources-table-not-deleted = Eliminazione non riuscita: { $why }
sources-table-code-trusted = Codice autorizzato
sources-table-code-off = Codice disattivato
sources-table-code-trust = Autorizza il codice
sources-table-code-keep-off = Tieni il codice disattivato
sources-table-code-failed = Modifica non riuscita: { $why }
code-title = Questa tabella esegue codice proprio
code-cheats = Voci che lo eseguono
code-more = e { $count } in più
code-hint = Chiesto una volta per tabella. Se lo tieni disattivato, le voci restano elencate come non supportate. Puoi cambiarlo in Impostazioni, Fonti.
code-keep-off = Lascia disattivato
code-trust = Autorizza questa tabella
library-source-version = Versione
library-version-current-latest = Più recente
library-version-newest = { $date } (più recente)
library-version-undated = Senza data
library-version-loading = Caricamento...
library-version-none = Nessuna versione in elenco
library-version-reset = È uscito un trainer più recente: la versione scelta è stata reimpostata

## Picker

picker-title = Aggiungi un gioco
picker-owned = Più risultati: qual è il gioco?
picker-unowned = Gioco non riconosciuto: cercalo per nome
picker-in-library = { $store }  In libreria
picker-prompt = Seleziona il file .exe del gioco
picker-trainer-title = Scegli un trainer
picker-trainer = Prima gli altri store, poi per nome: un trainer per un'altra versione potrebbe non adattarsi
picker-in-use = In uso
picker-find-title = Cerca
picker-find = Giochi, impostazioni e azioni · ↑ ↓ per scegliere, Invio per aprire
picker-switch = Passa a { $engine }
picker-recent = Recenti
picker-none = Nessun risultato
add-program = Programma
add-trainer = Trainer
add-change = Cambia
add-yes = Aggiungi
add-named-catalog = Nome: { $name }, dal catalogo
add-named-folder = Nome: { $name }, dalla cartella
add-match-name = { $engine }: { $name }
add-match = corrispondenza nel catalogo
add-no-trainer = nessun trainer per ora
add-in-library = nella tua libreria
add-find = Cercalo nel catalogo...
add-find-hint = nessuna corrispondenza: sceglilo per nome
add-import-hint = un file { $files } che hai scaricato
add-none = Nessuno per ora
add-none-hint = aggiungine uno più tardi dalla sua pagina

## Drop

drop-import = Rilascia per importare
drop-import-for = { $kind } per { $game }
drop-open = Apri prima un gioco
drop-busy = Ferma prima il trainer
drop-open-for = Poi rilascia qui: { $kind }
drop-add = Rilascia per aggiungere un gioco
drop-refused = Rilascia un solo file: { $types }

## Cheats

cheats-failed-tag = [ Nessun dato ]
cheats-failed = Elenco mod non disponibile
cheats-failed-body = Impossibile scaricare l'elenco: { $why }. Impulse riprova quando riapri il gioco.
cheats-filter = cerca mod, percorsi o hotkey
cheats-all = Tutte
cheats-layout = Visualizzazione
cheats-auto = Auto
cheats-list = Elenco
cheats-grid = Tabella
cheats-collection = Collezione
cheats-toggle = Interruttore
cheats-reveal = Mostra nell'elenco
cheats-match = { $name } { $count }
cheats-state = Valore / stato
cheats-filter-key = Ctrl F
cheats-pinned = Fissate
cheats-kept = Dopo il primo download, l'elenco resta sul disco.
cheats-notes = Da leggere prima di giocare
cheats-no-trainer-tag = [ Nessun trainer ]
cheats-no-trainer = Nessun trainer per { $game }
cheats-no-trainer-body = Non c'è ancora un trainer per questo gioco. Appena ne esce uno, Impulse te lo segnala in libreria.
cheats-other-store = Per questo store non ce n'è ancora uno, ma la versione { $store } ne ha uno. Le versioni possono differire da uno store all'altro, quindi potrebbe non adattarsi alla tua.
cheats-use-trainer = Usa il trainer { $store }
cheats-other-trainer = Altro trainer...
cheats-not-installed = Non installato · aggiungi il gioco per usare le sue mod
cheats-loading-tag = [ Caricamento ]
cheats-loading = Caricamento elenco mod
# Optional selector: $count
cheats-shown = { $shown } mod
cheats-filtered = { $shown } di { $total } mod
cheats-hidden = { $count ->
    [one] Opzioni elenco · 1 nascosta
   *[other] Opzioni elenco · { $count } nascoste
}
cheats-clashes = { $count ->
    [one] Opzioni elenco · 1 hotkey in conflitto
   *[other] Opzioni elenco · { $count } hotkey in conflitto
}
cheats-all-hidden = Tutte le categorie sono nascoste
cheats-no-visible-match = Nessun risultato nelle categorie visibili
cheats-no-match = Nessuna mod corrisponde al filtro
cheats-no-pinned = Nessuna mod fissata corrisponde
cheats-no-active = Nessuna mod attiva corrisponde
cheats-no-saved = Nessuna mod salvata corrisponde
cheats-updated = Gioco aggiornato
cheats-updated-body = Il gioco è più recente della versione supportata dal trainer. Le mod potrebbero non funzionare fino al prossimo aggiornamento del trainer.
cheats-retired = Trainer dismesso
cheats-retired-body = Non riceve più aggiornamenti e potrebbe funzionare solo con versioni precedenti del gioco.
cheats-refused = { $count ->
    [one] 1 mod non applicata: il trainer potrebbe non essere adatto a questa versione del gioco
   *[other] { $count } mod non applicate: il trainer potrebbe non essere adatto a questa versione del gioco
}
cheats-refused-body = Sono segnalate qui sotto per questa sessione.
cheats-refused-show = Mostrale
cheats-refused-all = Mostra tutte
cheats-set = Usa
cheats-add = Aggiungi
cheats-apply = Usa
cheats-choose = Scegli…
cheats-set-done = OK
cheats-send = Invia
cheats-actions = Azioni
cheats-sent = Inviato
cheats-game = Gioco
cheats-game-tip = Nel gioco: { $value }
cheats-sent-tip = Inviato: { $value }
cheats-value = valore
cheats-text = testo
cheats-bytes = byte hex
cheats-not-applied = Non applicata
cheats-execute = Esegui
cheats-execute-done = Fatto
cheats-save = Salva
# Optional selector: $count
cheats-saved = { $count ->
    [one] { $saved } salvata
   *[other] { $saved } salvate
}
cheats-save-tip = Le mod che lasci attive si riattivano alla prossima sessione.
cheats-unsaved = Il trainer non consente a Salva di mantenere questa mod.
cheats-unsave = Rimuovi dalle salvate
cheats-reset = Reset
cheats-reset-all = Reset tutto
cheats-clear-saved = Azzera salvate
cheats-menu = Opzioni elenco
cheats-menu-categories = Categorie
cheats-menu-keyboard = Tastiera
cheats-menu-numpad = Sposta tasti del tastierino su Alt + cifre
cheats-numpad-moved = { $count ->
    [one] Spostato { $count } tasto dal tastierino
   *[other] Spostati { $count } tasti dal tastierino
}
cheats-menu-reset-hotkeys = Ripristina hotkey
cheats-menu-reset-filters = Mostra tutte le categorie
cheats-reset-hotkeys-ask = Ogni tasto assegnato per { $name } torna a quello predefinito del trainer.
cheats-menu-unset-hotkeys = Rimuovi tutte le hotkey
cheats-unset-hotkeys-ask = Nessun tasto di { $name } resterà assegnato, nemmeno quelli del trainer.
cheats-collection-empty = Vuota: clic destro su una mod per aggiungerla oppure premi Modifica
cheats-edit = Modifica
cheats-delete = Elimina
cheats-name-field = nome
cheats-cancel = Annulla
cheats-name = Nome
cheats-icon = Icona
cheats-color = Colore
cheats-look = Colore e icona
cheats-create = Crea
cheats-collect-live = { $count ->
    [one] Aggiungi la mod attiva
   *[other] Aggiungi le { $count } mod attive
}
cheats-collection-with = { $count ->
    [one] Con { $count } mod
   *[other] Con { $count } mod
}
cheats-edited = { $count ->
    [one] { $count } mod · gioco invariato
   *[other] { $count } mod · gioco invariato
}
cheats-take = Prendi dal gioco
cheats-take-tip = Le mod attualmente attive, con i loro valori
cheats-done = Fine
cheats-only-shown = solo in elenco
cheats-activate = Attiva
cheats-turn-off = Disattiva
cheats-start-first = Avvia prima il gioco
cheats-delete-collection = Elimina collezione
cheats-delete-collection-ask = Eliminare { $name }? Le sue mod restano invariate.
cheats-collections = Collezioni
cheats-several = { $name } ({ $count })
cheats-leave = Rimuovi da { $name }
cheats-new-collection = Nuova collezione
cheats-new-collection-of = Nuova collezione…
cheats-pin = Fissa
cheats-unpin = Stacca
cheats-waits = Attiva prima { $name }
cheats-unsupported = Non supportata
cheats-on = { $count ->
    [one] { $count } attiva
   *[other] { $count } attive
}
cheats-unsupported-fold = { $count ->
    [one] 1 non supportata: { $kinds }
   *[other] { $count } non supportate: { $kinds }
}
cheats-unsupported-count = { $count ->
    [one] 1 non supportata
   *[other] { $count } non supportate
}
cheats-table-title = Nessuna tabella per { $game }
cheats-table-drop = oppure trascina un file sulla finestra
cheats-table-imported = importata il { $day }
cheats-table-work = { $count ->
    [one] 1 funzionante
   *[other] { $count } funzionanti
}
cheats-table-wait = { $count ->
    [one] 1 attende uno script
   *[other] { $count } attendono uno script
}

## Hotkeys

hotkeys-press-keys = Premi i tasti
hotkeys-off = Off
hotkeys-in-game = In gioco
hotkeys-global = Globale
hotkeys-enabled = Hotkey
hotkeys-enabled-hint = hotkey del trainer durante una sessione
hotkeys-works-in = Dove
hotkeys-works-in-hint = in gioco: solo con il gioco in primo piano
hotkeys-bind-hint = Esc annulla · Bksp predefinito · Del rimuovi
hotkeys-bind-hint-required = Esc annulla · Bksp predefinito
hotkeys-clash-tip = Attiva anche: { $names } · Clic destro per risolvere
hotkeys-conflict = Hotkey: conflitto
hotkeys-special = Hotkey: blocco o pressione continua attivi
hotkeys-conflict-special = Hotkey: conflitto · blocco o pressione continua attivi
hotkeys-menu = Hotkey
hotkeys-change = Cambia tasti
hotkeys-unset = Rimuovi
hotkeys-default = Predefinito: { $keys }
hotkeys-none = nessuno
hotkeys-unset-other = Rimuovi { $name }
hotkeys-block = Non passare al gioco
hotkeys-blocked-tip = Il gioco non riceve questa pressione
hotkeys-hold = Solo mentre tenuto premuto
hotkeys-held-tip = Attiva solo mentre tenuto premuto
hotkeys-blocked-held-tip = Attiva solo mentre tenuto premuto · Il gioco non riceve questa pressione
hotkeys-app = Hotkey dell'app
hotkeys-app-hint = i tasti di overlay e mappa
hotkeys-group-pins = Pin sulla mappa
hotkeys-pin-here-hint = piazza un pin dove ti trovi
hotkeys-pin-shot-hint = piazza un pin dove ti trovi, con uno screenshot
hotkeys-reset-app = Ripristina hotkey dell'app
hotkeys-reset-app-ask = Ogni hotkey dell'app torna al valore predefinito.
hotkeys-unset-app = Rimuovi hotkey dell'app
hotkeys-unset-app-ask = Nessuna hotkey dell'app resterà assegnata, tranne quella dell'overlay.
hotkeys-button = Hotkey
hotkeys-set-to = Imposta su { $value }
hotkeys-toggle-values = Alterna { $first } ↔ { $second }
hotkeys-second-value = Secondo valore
hotkeys-add-value = Aggiungi tasto valore
hotkeys-remove = Rimuovi
hotkeys-bind-hint-value = Esc annulla · Del rimuovi

## Trainer

trainer-none = Nessun trainer
trainer-mods = { $count ->
    [one] { $count } mod
   *[other] { $count } mod
}
trainer-from = Trainer { $store }
trainer-version = v{ $version }
trainer-version-unknown = Versione sconosciuta
trainer-not-installed = Non installato
trainer-update-pending = In attesa di patch
trainer-sessions = { $count ->
    [one] { $count } sessione
   *[other] { $count } sessioni
}
trainer-played-min = { $count } min di gioco
# Optional selector: $count
trainer-played-hours = { $hours } h di gioco

## Run

run-conflict-title = Usare entrambi i trainer?
run-conflict-body = Le mod che modificano lo stesso elemento possono andare in conflitto. Attiva una sola versione per ogni mod.
run-incompatible = Questi motori non possono funzionare insieme.
run-first-only = Avvia prima questo trainer: deve lanciare il gioco.
# run-needs-launch = This trainer needs to launch the game itself. That does not work on Linux.
run-switching = un motore si sta attivando o disattivando, riprova tra un momento
run-preparing = Preparazione trainer
run-launching = Avvio del gioco
run-waiting = In attesa del gioco
# run-waiting-for = Waiting for { $exe }
# run-process-choose = Choose process
# run-process-auto = Auto
# run-process-running = Running
# run-process-none = No programs with a window
run-attaching = Caricamento trainer
run-stopping = Chiusura trainer
run-stop = Stop
run-launch = Gioca con trainer
run-attach = Collega
run-start-game = Avvia gioco
run-start-first = Avvia il gioco, poi premi Collega
# run-quit-first = Quit Impulse, start the game, then open Impulse beside it
run-running = { $exe } è in esecuzione
run-enter = Invio
run-session = Sessione
run-last-session = Ultima sessione
run-active = Attive
run-hotkeys = Hotkey
run-idle = Trainer fermo · comandi disponibili dopo l'avvio
run-unconfirmed-title = Gioco aggiornato
run-unconfirmed-body = Il gioco è più recente della versione supportata dal trainer. Le mod potrebbero non funzionare fino al prossimo aggiornamento del trainer. Giocare comunque?
run-unconfirmed-skip = Gioca sempre
run-ask-cancel = Annulla
run-unconfirmed-play = Gioca comunque
run-unconfirmed-ask = Chiedi se il gioco si aggiorna
run-unconfirmed-ask-hint = chiedi prima di avviare quando il gioco è più recente della versione supportata dal trainer
run-elevate-title = Gioco avviato come amministratore
run-elevate-body = Anche Impulse deve essere avviato come amministratore per collegarsi al gioco, comprese hotkey e overlay.
run-elevate-restart = Riavvia come amministratore
run-rival-wait = In attesa che { $app } si chiuda
run-rival-close = Chiudi { $app }
run-rival-elevated = { $app } è avviato come amministratore: chiudilo manualmente, poi riavvia
run-unstopped = Le mod possono restare attive finché non riavvii il gioco
run-ended = Sessione terminata: { $why }

## Map

teleport-failed = Teletrasporto non riuscito: { $why }
map-failed-tag = [ Nessuna mappa ]
map-failed = La mappa non è disponibile
map-failed-body = Impossibile caricare la mappa: { $why }.
map-title = Mappa
map-none = Nessuna mappa interattiva per questo gioco
map-link = Collega mappa
map-unlink = Scollega mappa
map-link-title = Collega mappa
map-link-caption = A quale titolo corrisponde il gioco?
map-link-empty = Nessuna mappa trovata con questo titolo.
map-refresh = Aggiorna
map-tour = Tour della mappa
map-data = Dati
map-download-media = Scarica media dei pin…
map-download-title = Media dei pin
map-download-region = Scarica questa regione…
map-download-whole = Intera mappa
map-download-pictures = Anteprime e originali
map-download-videos = Video
map-download-cached = In cache
map-download-missing = { $count ->
    [one] { $count } non disponibile
   *[other] { $count } non disponibili
}
map-download-budget = Disponibile
map-download-estimate = Dim. stimata
map-download-unknown = Sconosciuta
map-download-rate = Velocità
map-download-eta = Tempo residuo
map-download-parallel = Download simultanei
map-download-volume = { $size } / ~{ $total }
map-download-speed = { $size }/s
map-download-seconds = ~{ $n } s
map-download-minutes = ~{ $n } min
map-download-hours = ~{ $n } h
map-download-empty = Non ci sono altri media da scaricare
map-download-progress = File: { $done } / { $total }
map-download-percent = { $percent }%
map-download-failed = Download falliti: { $count }
map-download-full = Limite download raggiunto. Controlla lo spazio in cache prima di riprendere.
map-download-hint = Tieni aperta la mappa. Puoi riprendere più tardi.
map-import-from = Importa da { $source }
map-loading-tag = [ Caricamento ]
map-loading = Caricamento della mappa
map-loading-body = Al primo caricamento, i pin e i riquadri della mappa vengono salvati sul disco.
map-search = cerca per luogo, gruppo o parola
map-search-in = cerca qui
map-search-key = Ctrl F
map-search-clear = Cancella la ricerca
map-unfinished = Mappatura ancora in corso: alcuni pin potrebbero mancare o spostarsi.
map-view = Mostra
map-view-everything = Tutto
map-view-nothing = Niente
map-view-custom = Personalizzato
map-view-count = { $view } ({ $count })
map-my-views = Le mie viste
map-view-save-current = Salva vista attuale…
map-view-rename = Rinomina
map-view-delete = Elimina
map-view-changed = Hai modificato questa vista
map-view-reset = Ripristina
map-view-update = Aggiorna
map-view-save-new = Salva come nuova…
map-view-show-only = Mostra solo questo
map-view-show-all = Mostra tutto
map-view-save = Salva vista
map-view-rename-title = Rinomina vista
map-view-name = Nome
map-view-cancel = Annulla
map-view-keeps = Cosa salva
map-view-groups = Gruppi sulla mappa
map-view-found = Filtro trovati
map-view-all = Tutti
map-view-none = Nessuno
map-view-some = { $names } ({ $shown } di { $all })
map-view-kept = Salvato per ogni mappa su questo PC.
map-found = Trovato
map-found-count = Trovati
map-found-in = Trovati · { $group }
map-found-percent = · { $percent }%
map-mark-found = Segna come trovato
map-mark-all-found = Segna tutti come trovati
map-clear-found = Azzera trovati
map-bulk-mark = Segnare tutti i pin di { $name } come trovati?
map-bulk-clear = Azzerare i pin trovati in { $name }?
map-results-groups = Gruppi
map-results-list = Luoghi
map-manage-groups = Mostra gruppi nascosti e vuoti
map-results-only = Mostra solo gruppi corrispondenti
map-unfound = Da trovare
map-back = Torna a tutti i gruppi
map-on-map = Sulla mappa
map-teleport = Teletrasporto
map-teleportable-only = Solo con teletrasporto
map-teleport-here = Teletrasporta qui
map-teleport-height = Altezza del teletrasporto
map-teleport-height-hint = Si aggiunge all'altezza del teletrasporto verso i pin e i punti della mappa, in unità di gioco
map-pin-here = Pin qui
map-pin-shot = Pin qui con foto
map-confirm-teleport = Conferma teletrasporto
map-delete-pin = Elimina pin
map-delete-pin-hint = Lo rimuove da I miei pin
map-confirm-delete = Conferma eliminazione
map-confirm-delete-hint = Premi di nuovo per eliminarlo definitivamente
map-add-pin = Aggiungi il mio pin qui
map-my-pin = Il mio pin
map-my-pins = I miei pin
# Optional selector: $count
map-pin-name = Pin { $number }
map-name-field = nome del pin
map-note-field = nota
map-no-pins = Clic destro sulla mappa per aggiungerne uno.
map-group = Gruppo
map-group-none = Nessun gruppo
map-group-pick = Scegli un gruppo
map-group-search = Cerca un gruppo
map-built-in = Predefiniti
map-my-map = La mia mappa
map-mine = Personale
map-group-new-in = Nuovo gruppo in { $category }…
map-category-new = Nuova categoria…
map-group-new = Nuovo gruppo
map-group-name = Nome
map-group-category = Categoria
map-category-name = Nome della nuova categoria
map-group-color = Colore
map-group-color-follows = Quello della categoria
map-group-cancel = Annulla
map-group-save = Salva gruppo
map-icon = Icona
map-icon-pick = Scegli un'icona
map-icon-search = Cerca un'icona
map-icon-default = Predefinita
map-icon-upload = Carica…
map-my-icons = Le mie icone
map-my-icon = La mia icona
map-regions = Regioni
map-layer-regions = Regioni
# Optional selector: $count
map-places = { $count ->
    [one] { $places } luogo
   *[other] { $places } luoghi
}
map-no-matches = Nessun risultato. Prova con un gruppo o una parola più breve.
map-empty-view = Nessun luogo corrisponde a questa vista.
map-show-more = Mostra altri { $count }
map-nearby = Vicini
map-copy = Copia
map-copied = Copiato
map-hide-group = Nascondi tutti i pin di { $group } sulla mappa
map-hide-group-hint = Usa l'occhio in Gruppi per mostrare i gruppi nascosti
map-this-pin = Questo pin
map-pin-hide = Nascondi questo pin
map-pin-hide-hint = Fuori dalla mappa e dai conteggi
map-pin-unhide = Mostra questo pin
map-pin-unhide-hint = Di nuovo sulla mappa e nei conteggi
map-pin-copy = Crea una mia copia
map-pin-copy-hint = Nasconde l'originale e mette la tua copia nel suo gruppo
map-add-media = Aggiungi media
map-media-remove = Rimuovi
map-hidden-pins = Pin nascosti
map-pin-drag = Alt + trascina per spostarlo
map-video = Video
map-video-no-av1 = Windows richiede un'estensione gratuita per riprodurre video AV1
map-video-get-av1 = Ottieni AV1 Video Extension
map-photo = Foto
map-layer-labels = Nomi dei luoghi
map-layer-clusters = Raggruppa pin vicini
map-layer-mini-clusters = Anche sulla minimappa
map-layer-rises = Altezze vicine
map-axis-x = X
map-axis-y = Y
map-axis-z = Z
map-open = Apri mappa
map-sidebar = Mostra/nascondi barra laterale
map-media = Media
map-follow = Segui giocatore
map-zoom-in = Zoom avanti
map-zoom-out = Zoom indietro
map-layers = Livelli
map-style = Stile mappa
map-show-on-map = Mostra sulla mappa
map-player = Giocatore
map-player-accent = Colore tema
map-player-size = Dimensione
map-player-small = Piccola
map-player-medium = Media
map-player-large = Grande
map-player-shape = Forma
map-player-crosshair = Mirino
map-player-arrow = Freccia
map-player-dot = Punto
map-player-cone = Cono di direzione
map-player-cone-off = Off
map-player-cone-short = Corto
map-player-cone-long = Lungo
map-more = Altro
map-keys-game = Con il gioco in primo piano
map-pin-off = Avvia il gioco per mettere un pin dove ti trovi
map-follow-off = Avvia il gioco per seguire
map-teleport-off = Avvia il gioco per teletrasportarti
map-teleport-no-height = Il trainer non ha ancora comunicato la tua altitudine
map-this-spot = Questo punto
map-pin-name-new = Il mio pin { $number }
map-teleported = Teletrasportato
map-pin-deleted = Pin eliminato
map-imported = Importazione completata
map-import-counts = Trovati { $found } · nuovi pin { $added } · aggiornati { $updated }
map-import-failed = Importazione non riuscita: { $why }
map-pack-export = Esporta pacchetto…
map-pack-import = Importa pacchetto…
map-pack-export-title = Esporta pacchetto
map-pack-import-title = Importa pacchetto
map-pack-name = Nome
map-pack-author = Autore
map-pack-description = Descrizione
map-pack-holds = Cosa contiene
map-pack-counts = Pin { $pins } · gruppi { $groups } · categorie { $categories } · nascosti { $hidden }
map-pack-size = Dimensione circa { $size }
map-pack-with-progress = Con i miei progressi
map-pack-with-views = Con le mie viste ({ $count })
map-pack-views = Viste { $count }
map-pack-take-progress = Con i suoi progressi (aggiunge solo i trovati)
map-pack-save = Esporta…
map-pack-take = Importa
map-pack-restore = Ripristina
map-pack-cancel = Annulla
map-pack-pick = Scegli un pacchetto
map-pack-file = Pacchetto mappa
map-pack-saved = Pacchetto esportato
map-pack-not-saved = Esportazione non riuscita: { $why }
map-pack-taken = Pacchetto importato
map-pack-restored = La mia mappa ripristinata
map-pack-unreadable = Non è un pacchetto valido o è danneggiato
map-pack-by = Di { $author } · revisione { $revision }
map-pack-revision = Revisione { $revision }
map-pack-elsewhere = Questo pacchetto è per { $map }: apri quella mappa per importarlo.
map-pack-own = La tua mappa: La mia mappa torna a questa versione.
map-pack-newer = Aggiorna quello che hai già (revisione { $revision }).
map-pack-older = Meno recente di quello che hai (revisione { $revision }).
map-pack-same = Hai già questa revisione.
map-pack-remove = Rimuovi pacchetto
map-pack-remove-again = Premi di nuovo per rimuovere
map-pack-not-removed = Rimozione non riuscita: { $why }
map-pack-pin-copy-hint = Puoi modificarla; questo resta nel pacchetto
map-pin-show-anyway = Mostra comunque
map-pin-show-anyway-hint = Di nuovo sulla mappa, anche se un pacchetto lo nasconde
map-pin-hidden-by = Nascosto da { $who }
map-hidden-by-you = te
map-actions = Azioni
map-group-new-here = Nuovo gruppo qui…
map-show-all = Mostra tutti
map-hide-all = Nascondi tutti
map-group-show = Mostra sulla mappa
map-group-hide = Nascondi sulla mappa
map-mark-unfound = Segna come non trovato
map-group-edit = Modifica gruppo…
map-group-edit-title = Modifica gruppo
map-group-delete = Elimina gruppo…
map-group-delete-title = Elimina gruppo
map-group-delete-ask = Eliminare { $name }? I suoi pin restano in I miei pin.
map-category-edit = Modifica categoria…
map-category-new-title = Nuova categoria
map-category-edit-title = Modifica categoria
map-category-save = Salva categoria
map-category-delete = Elimina categoria…
map-category-delete-title = Elimina categoria
map-category-delete-ask = Eliminare { $name } e i suoi gruppi? I loro pin restano in I miei pin.
map-pin-delete = Elimina pin…
map-pin-delete-ask = Eliminare definitivamente { $name }?
map-delete = Elimina
map-pack-turn-on = Attiva
map-pack-turn-off = Disattiva
map-pack-remove-menu = Rimuovi pacchetto…
map-pack-remove-ask = Rimuovere { $name }? I pin segnati come trovati restano salvati.
map-pack-remove-yes = Rimuovi
map-fold-all = Comprimi tutto
map-unfold-all = Espandi tutto
map-new = Nuovo
map-list-which = Quali pin
map-list-all = Tutti
map-list-from-packs = Dai pacchetti
map-pack-details = Dettagli…
map-pack-compare = Confronta sulla mappa
map-compare-original = Originale
map-compare-with-packs = Con i pacchetti
map-pack-changes = Cosa modifica questo pacchetto
map-pack-added = Aggiunti
map-pack-hidden = Nascosti
map-pack-replaced = Sostituiti dalle sue copie
map-pack-files = File
map-pack-in-group = { $category } / { $group }
map-pack-groups-pins = { $groups ->
    [one] 1 gruppo
   *[other] { $groups } gruppi
} · { $pins ->
    [one] 1 pin
   *[other] { $pins } pin
}
map-pack-pins = { $count ->
    [one] 1 pin
   *[other] { $count } pin
}
map-pack-files-count = { $icons ->
    [one] 1 icona
   *[other] { $icons } icone
} · { $media ->
    [one] 1 file multimediale
   *[other] { $media } file multimediali
}
map-with-key = { $name } ({ $key })
map-keys-map = Nella mappa
map-find = Cerca
map-sidebar-key = Ctrl B
map-follow-key = F
map-found-key = M
map-teleport-key = T
map-media-turn = Cambia media
map-media-turn-key = Shift ← →
map-turn = Ruota la mappa
map-turn-key = Q E · Ctrl o trascina con la rotella
map-north = Nord in alto
map-north-key = N
map-route-track = Traccia questo pin
map-route-track-key = R
map-route-stop-tracking = Interrompi tracciamento
map-route-next = Prossimo da trovare
map-route-nearest = Traccia più vicino da trovare
map-sort = Ordina
map-sort-default = Predefinito
map-sort-nearest = Più vicini
map-route-stop = Interrompi
map-route-off = Avvia il gioco per tracciare.
map-route-waiting = In attesa della tua posizione
map-side-n = N
map-side-ne = NE
map-side-e = E
map-side-se = SE
map-side-s = S
map-side-sw = SO
map-side-w = O
map-side-nw = NO

## Overlay

overlay-dock-mods = Mod
overlay-dock-map = Mappa
overlay-dock-session = Sessione
overlay-dock-minimap = Minimappa
overlay-dock-nearby = Vicini
overlay-dock-toasts = Notifiche
overlay-dock-full = Schermo intero
overlay-dock-restore = Esci da schermo intero
overlay-nearby-sample-name = Pin di esempio
overlay-nearby-sample-group = Il suo gruppo
overlay-nearby-sample-note = Qui appare la descrizione del pin, al massimo due righe.
overlay-nearby-picture = Mostra immagine
overlay-nearby-description = Mostra descrizione
overlay-nearby-hotkey = Mostra hotkey
overlay-nearby-hide-after = Nascondi popup dopo
overlay-nearby-never = Mai
overlay-nearby-seconds = { $n } s
overlay-nearby-radius = Raggio
overlay-nearby-metres = ~{ $n } m
overlay-minimap-tag = [ Minimappa ]
overlay-no-live-map = Senza mappa live
overlay-no-live-map-hint = La minimappa segue i tuoi movimenti se il gioco ha una mappa e il trainer attivo può rilevare la tua posizione.
overlay-ready = Overlay pronto
overlay-ready-open = Premi per aprire
overlay-found-detail = { $group }, { $name }
overlay-pin-saved = Pin salvato
overlay-toasts-show-for = Mostra per
overlay-toasts-sample-map = Mappa di esempio
overlay-mods-numbers = Mostra numeri
overlay-mods-hotkeys = Mostra hotkey
overlay-mode = Modalità
overlay-mode-hint = in gioco, l'overlay viene disegnato dentro l'immagine del gioco se il gioco lo consente, e il gioco mantiene il focus
overlay-mode-over = Sopra il gioco
overlay-mode-in-game = In gioco
overlay-unavailable = Overlay in gioco non disponibile
overlay-unavailable-body = Sembra che l'overlay in gioco non sia disponibile per questo gioco con Proton. Usa invece il pannello remoto dal telefono o dal browser dell'overlay di Steam (Shift+Tab).
overlay-unavailable-off = Disattiva l'overlay per questo gioco
overlay-unavailable-ok = OK
overlay-hotkey = Hotkey
overlay-hotkey-hint = scegli una combinazione non usata da altre app o mod: modificatori come Ctrl e un solo altro tasto; attiva solo con il gioco in primo piano
overlay-minimap-hotkey = Hotkey minimappa
overlay-minimap-hotkey-hint = mostra o nasconde la minimappa solo con il gioco in primo piano
overlay-zoom-in-hotkey = Zoom + minimappa
overlay-zoom-in-hotkey-hint = aumenta lo zoom della minimappa solo con il gioco in primo piano
overlay-zoom-out-hotkey = Zoom - minimappa
overlay-zoom-out-hotkey-hint = riduce lo zoom della minimappa solo con il gioco in primo piano
overlay-mark-nearby-hotkey = Segna pin vicino trovato
overlay-mark-nearby-hotkey-hint = segna come trovato il pin in Vicini
overlay-show-nearby-hotkey = Mostra pin vicino su mappa
overlay-show-nearby-hotkey-hint = apre la mappa dell'overlay sul pin in Vicini
overlay-teleport-nearby-hotkey = Teletrasporto al pin vicino
overlay-teleport-nearby-hotkey-hint = ti porta al pin in Vicini dove il trainer lo consente
overlay-teleport-back-hotkey = Teletrasporto indietro
overlay-teleport-back-hotkey-hint = ti riporta dov'eri prima dell'ultimo teletrasporto
overlay-track-next-hotkey = Traccia prossimo da trovare
overlay-track-next-hotkey-hint = traccia il pin da trovare più vicino e passa al successivo a ogni pressione
overlay-dock-tracking = Tracciamento
overlay-tracking-sample = Premi Traccia su un pin per seguirlo qui
overlay-teleported-back = Dov'eri prima
overlay-back = Indietro
overlay-settings = Impostazioni overlay
overlay-heading-up = La minimappa ruota con te
overlay-minimap-nearby = Evidenzia il pin vicino
overlay-exclusive-title = Schermo intero esclusivo
overlay-exclusive-body = In modalità schermo intero esclusivo, l'overlay potrebbe non comparire e il gioco potrebbe ridursi a icona. Meglio usare la modalità Finestra senza bordi nelle impostazioni video del gioco.
overlay-exclusive-chip = Schermo intero esclusivo: usa finestra senza bordi
overlay-exclusive-skip = Non mostrare più
overlay-exclusive-ok = OK
overlay-exclusive-ask-hint = chiedi quando l'overlay si apre su un gioco a schermo intero esclusivo

## Settings

settings = Impostazioni
settings-find = Cerca impostazioni
settings-find-none = Nessuna impostazione corrisponde
settings-appearance = Aspetto
settings-sources = Fonti
settings-overlay = Overlay
settings-hotkeys = Hotkey
settings-app = App
settings-resources = Risorse
settings-sync = Sync
settings-plugins = Plugin
settings-about = Info
sources-engines = Motori
sources-folders = Cartelle
sources-off-kept = Disattivare un motore lo rimuove da ogni gioco. Ciò che hai creato con esso resta salvato per quando lo riattivi.
sources-last-on = Almeno un motore resta attivo
sources-held = Ferma prima la sessione
accent = Colore
accent-hint = evidenzia selezioni e controlli attivi
sidebar = Barra laterale
sidebar-hint = cosa mostrare all'inizio di ogni riga della libreria
sidebar-number = Numero
sidebar-thumbnail = Miniatura
badges = Badge
badges-hint = i trainer di un gioco con due motori attivi
badges-text = Testo
badges-dots = Punti
badges-hidden = Nascosti
panels = Pannelli
panels-hint = mostra la mappa e la sessione sopra o accanto alle mod
panels-top = Sopra
panels-side = A lato
banner = Banner del gioco
banner-hint = L'immagine del gioco dietro il titolo
language = Lingua
language-hint = la lingua dei testi di Impulse
language-system = Sistema
language-option = { $name } ({ $percent }%)
language-override = Personalizzato
language-folder = Apri cartella
language-folder-tip = Apri la cartella locales per i file di traduzione
language-export = Esporta
language-export-tip = Scrive il file di questa lingua per tradurre ciò che manca, senza sovrascrivere
language-reload = Ricarica
language-reload-tip = Ricarica i file di traduzione dal disco
close-to-tray = Chiudi e nascondi
close-to-tray-hint = il pulsante di chiusura nasconde Impulse; per uscire, usa l'icona nell'area di notifica
hide-from-capture = Escludi da catture
hide-from-capture-hint = nasconde le finestre di Impulse da screenshot, registrazioni e stream
hide-from-capture-inside = nasconde solo la finestra: l'overlay in gioco viene comunque catturato
proxy = Proxy
proxy-hint = per download, aggiornamenti e Drive; se vuoto, usa quello di sistema
proxy-placeholder = host:porta
proxy-refused = Indirizzo proxy non valido: resta in uso il precedente
folder-path = percorso della cartella
folder-select = Seleziona la cartella
folder-choices = Cartelle trovate
settings-sounds = Suoni
sounds-toggle-on = Attivazione
sounds-toggle-on-hint = un suono che sale quando attivi una mod
sounds-toggle-off = Disattivazione
sounds-toggle-off-hint = un suono che scende quando disattivi una mod
sounds-slider = Cursori
sounds-slider-hint = un tic a ogni scatto, anche mentre trascini il cursore
sounds-number = Numeri
sounds-number-hint = un tic quando un valore cambia
sounds-button = Pulsanti
sounds-button-hint = un clic quando esegui una mod tramite il suo pulsante
sounds-selection = Opzioni
sounds-selection-hint = un suono quando cambi opzione
sounds-rejected = Mod non applicata
sounds-rejected-hint = un suono quando il trainer rifiuta una modifica
sounds-listen = Ascolta
sounds-choose = Scegli un file WAV come suono personalizzato
sounds-reset = Ripristina il suono predefinito
sounds-refused = il file non è in formato WAV o supera 1 MB
sounds-prompt = Scegli un file WAV

## Look

look-preset = Preset
look-preset-hint = Carica o salva un aspetto
look-preset-default = Predefinito
look-preset-oled = Predefinito-OLED
look-preset-web = Web
look-preset-winter = Capodanno
look-name = Nome
look-save = Salva
look-rename = Rinomina
look-delete = Elimina
look-refused-name = Dai un nome
look-refused-full = Troppi aspetti salvati: eliminane uno
look-refused-big = Troppo grande da salvare
look-accent-auto = Auto
look-mode = Modalità
look-mode-hint = Scura o chiara
look-mode-dark = Scura
look-mode-light = Chiara
look-style = Stile
look-style-hint = Morbido, oppure maiuscole e cornici da HUD
look-style-soft = Morbido
look-style-hud = HUD
look-surface = Superficie
look-surface-hint = Come poggiano i pannelli sulla pagina
look-surface-flat = Piatta
look-surface-subtle = Leggera
look-surface-glass = Vetro
look-stage = Sfondo
look-stage-hint = Cosa c'è dietro tutto
look-stage-plain = Unito
look-stage-clean = Pulito
look-stage-noisy = Grana
look-stage-grid = Griglia
look-stage-image = Immagine
look-stage-video = Video
look-stage-snow = Neve
look-media = File
look-media-none = Nessun file
look-media-choose = Scegli file
look-blur = Sfocatura
look-blur-hint = Sopra l'immagine, in px
look-fps = FPS max
look-fps-hint = Fotogrammi al secondo del video
look-dim = Oscuramento
look-dim-hint = Quanto del colore della pagina lo copre
look-density = Densità
look-density-hint = Quanto spazio occupa un controllo
look-density-compact = Compatta
look-density-comfortable = Comoda
look-density-spacious = Ampia
look-motion = Animazioni
look-motion-hint = Quanto si muove l'interfaccia
look-motion-none = Nessuna
look-motion-reduced = Ridotte
look-motion-full = Complete
look-smooth = Scorrimento fluido
look-smooth-hint = Rotellina del mouse fluida con animazioni Complete (0 = off)
look-theme = Tema
look-layout = Layout
look-color = Colore
look-details = Dettagli
look-advanced = Avanzate
look-lightness = Luminosità colore
look-lightness-hint = Quanto è chiaro il colore scelto
look-chroma = Saturazione colore
look-chroma-hint = Quanto è vivo il colore
look-hue = Tonalità colore
look-hue-hint = La posizione sulla ruota dei colori
look-contrast = Contrasto
look-contrast-hint = Quanto spiccano testo e bordi
look-ground = Fondo
look-ground-hint = La luminosità della pagina
look-lift = Rilievo
look-lift-hint = Quanto i pannelli si staccano dalla pagina
look-pop-lift = Rilievo menu
look-pop-lift-hint = Lo stesso per menu e finestre
look-tint = Tinta
look-tint-hint = La tonalità del colore nei grigi
look-veil = Velo
look-veil-hint = Il suo colore sopra ciò che sta dietro
look-frost = Satinatura
look-frost-hint = La sfocatura dietro, in px
look-pop-veil = Velo menu
look-pop-veil-hint = Lo stesso per menu e finestre
look-pop-frost = Satinatura menu
look-pop-frost-hint = E la loro sfocatura
look-lens = Lente
look-lens-hint = Quanto il bordo deforma ciò che sta dietro
look-radius = Raggio
look-radius-hint = Quanto sono arrotondati gli angoli, in px
look-text = Dimensione testo
look-text-hint = Testo principale, in px
look-nose = Puntatore
look-nose-hint = Un menu punta al suo bersaglio
look-font = Font interfaccia
look-mono = Font monospazio
look-font-default = Predefinito
look-font-list = Font installati
look-colors = Colori
look-colors-hint = #RRGGBB, vuoto per derivare
look-color-page = Pagina
look-color-text = Testo
look-color-success = Successo
look-color-warning = Avviso
look-color-danger = Pericolo
look-color-info = Info
look-color-unset = Derivato
look-file = File del tema
look-file-hint = L'aspetto in JSON
look-copy = Copia JSON
look-paste = Incolla JSON
look-reset = Ripristina

## Remote

remote = Pannello remoto
remote-open = Pannello remoto: controlla Impulse dal telefono
remote-switch = Accesso dal telefono
remote-hint = controlla Impulse dal telefono sulla stessa rete
remote-map-media = Condividi foto della mappa
remote-map-media-hint = consente ai dispositivi associati di vedere le foto sui pin personali e dei pacchetti
remote-address = Indirizzo
remote-address-hint = inquadra il QR con la fotocamera del telefono. Il codice è monouso e cambia ogni cinque minuti
remote-copy-link = copia il link di associazione
remote-failed = nessun indirizzo di rete disponibile
remote-network = Rete
remote-network-hint = quella a cui è connesso il telefono
remote-network-auto = Automatica
remote-network-auto-on = Automatica ({ $network })
remote-network-adapter = { $adapter } · { $address }
remote-network-lost = Non presente su questo PC ora
remote-network-lost-on = Non presente su questo PC ora: in ascolto su { $network }
remote-devices = Dispositivi
remote-devices-hint = telefoni e browser associati. Revocare l'accesso disconnette subito il dispositivo
remote-no-devices = ancora nessun dispositivo
remote-device = dispositivo { $number }
# $client: the app or browser it paired through, by its own name (Chrome, Impulse).
remote-device-via = { $client } · dispositivo { $number }
remote-unknown-device = Browser
remote-revoke = Revoca
remote-trust = La connessione HTTP non è protetta: chiunque sulla rete può vedere i dati. Usa solo reti fidate.
remote-blocked = Windows Firewall blocca i telefoni
remote-blocked-body = Consenti Impulse sulle reti private: Windows richiederà i diritti di amministratore.
remote-allow = Consenti nel firewall
remote-allowing = In attesa di Windows
remote-allow-failed = Regola del firewall non aggiunta: vedi il log.
remote-public = Questa rete è Pubblica
remote-public-body = Windows blocca i telefoni su una rete Pubblica: impostala come Privata se ti fidi.
remote-network-settings = Impostazioni di rete
remote-app = Impulse per Android
remote-app-body = Scansiona il codice e tiene acceso lo schermo
remote-app-get = Scarica l'app
remote-tips = Se il telefono non si connette
remote-tip-network = Collega il telefono alla stessa rete del PC, senza usare i dati mobili, il Wi-Fi per ospiti o una VPN.
remote-tip-firewall = Il firewall di Windows può bloccare Impulse senza avvisarti, soprattutto sulle reti pubbliche. Imposta la rete come privata oppure autorizza Impulse da Sicurezza di Windows > Firewall e protezione della rete > Consenti app tramite firewall.
remote-tip-isolation = Alcuni router impediscono ai dispositivi Wi-Fi di comunicare tra loro (isolamento AP o client). Disattiva questa opzione o prova un'altra rete.
remote-tip-tailscale = Con Tailscale su entrambi i dispositivi, scegli il suo indirizzo in Rete.
remote-note-changed = L'elenco è cambiato. Riprova.
remote-note-not-live = Avvia prima il gioco.
remote-note-busy = C'è un'altra sessione in corso o il trainer non è ancora pronto.
remote-start-busy = C'è un'altra sessione in corso.
remote-start-not-installed = Non installato su questo PC.
remote-start-no-trainer = Il trainer non è ancora stato caricato.
remote-start-not-running = Avvia prima il gioco sul PC.
remote-run-ended = Sessione terminata: { $why }. Le mod possono restare attive finché non riavvii il gioco.

## Plugins

plugins-install = Installa
plugins-install-hint = scegli una cartella o un file .zip con il manifest.json: prima di installarlo puoi verificare e approvare gli accessi del plugin
plugins-folder = Cartella
plugins-zip = ZIP
plugins-pick-folder = Seleziona la cartella del plugin
plugins-pick-zip = Seleziona il file .zip del plugin
plugins-none = nessun plugin installato
plugins-approve-title = Installare { $name } { $version }?
plugins-replaces = sostituisce la versione { $version }
plugins-hosts = Scarica da
plugins-links = Apre link verso
plugins-no-hosts = nessuno
plugins-new = Nuovo
plugins-sandbox = Il plugin gira in una sandbox e può contattare solo gli host elencati. Installa solo plugin di cui ti fidi.
plugins-approve = Approva
plugins-cancel = Annulla
plugins-version = versione { $version } · { $size } su disco
plugins-remove = Rimuovi
plugins-value = valore

## Resources

media-pictures = Immagini
media-pictures-hint = copertine dei giochi e immagini dei pin
media-tiles = Riquadri mappa
media-tiles-hint = riquadri delle mappe già aperte
media-videos = Video
media-videos-hint = clip dei pin
resources-reading = Calcolo spazio...
resources-in-use = In uso
resources-in-use-hint = tutto ciò che Impulse conserva su questo PC
resources-clear = Svuota
resources-on-restart = Al riavvio
resources-clears-on-restart = Si svuota al riavvio
resources-clear-caches = Svuota tutte le cache
resources-clear-caches-hint = i dati elencati qui sotto non vengono cancellati
resources-clear-all = Svuota tutto
resources-limit = Limite media
resources-limit-hint = oltre il limite, Impulse elimina per primi i file multimediali usati meno di recente
resources-limit-500m = 500 MB
resources-limit-1g = 1 GB
resources-limit-2g = 2 GB
resources-limit-5g = 5 GB
resources-limit-10g = 10 GB
resources-limit-none = Nessuno
resources-kept = Conservato
resources-progress = Progresso mappe
resources-progress-hint = pin trovati e pin personali
resources-synced = sincronizzato
resources-hotkeys = Hotkey
resources-hotkeys-hint = i tasti che hai assegnato
resources-logs = Log
resources-logs-hint = fino a due file, consultabili dal pannello Log
resources-reset = Ripristina
resources-reset-title = Ripristina hotkey
resources-reset-ask = Ogni tasto che hai assegnato torna a quello del trainer.
resources-data-folder = Cartella dati
resources-open = Apri
resources-map-delete = Elimina
resources-map-shown = Sullo schermo
resources-delete-title = Eliminare i dati di questa mappa?
resources-delete-ask = { $name }: ciò che hai trovato, i tuoi pin, i gruppi e i pacchetti saranno rimossi da questo PC.
resources-unused = Immagini e clip non usate
resources-unused-hint = nessun pin le usa
resources-clean-up = Pulisci
resources-bytes = { $size } B
resources-kilobytes = { $size } KB
resources-megabytes = { $size } MB
resources-gigabytes = { $size } GB
resources-terabytes = { $size } TB

## Log

log-title = Log
log-error = Error
log-warn = Warn
log-info = Info
log-debug = Debug
log-filter = filtra il log
log-follow = Segui
log-copy-all = Copia tutto
log-copy = Copia { $count }
log-copied = Copiato
log-clear = Svuota
log-folder = Cartella
log-detail-empty = Clicca su una riga per leggere e selezionare il messaggio completo

## About

about-version = Versione { $version }
about-tagline = Gratuito e open source
about-intro = Impulse è sviluppato da una sola persona nel tempo libero. È gratuito e open source. Una stella, una segnalazione di bug o un caffè lo tengono in vita.
about-github = GitHub
about-github-hint = leggi il codice, segui le versioni e lascia una stella perché altri lo trovino
about-star = Stella
about-discord = Discord
about-discord-hint = fai una domanda, chiedi un gioco o una funzione, chiacchiera con gli altri utenti
about-join = Entra
about-bug = Hai trovato un bug?
about-bug-hint = apri una issue con cosa è successo e cosa ti aspettavi. Il Log nella barra di stato aiuta
about-report = Segnala
about-support = Sostieni Impulse
about-support-hint = gratuito e open source: un caffè paga il tempo dedicato a ogni aggiornamento
about-coffee = Offri un caffè
about-contact = Contatti
about-contact-hint = per tutto il resto o per qualcosa di privato: { $address }
about-email = E-mail
alpha = Alpha
plugins-alpha-hint = i plugin sono sperimentali. Il formato può cambiare e un plugin può smettere di funzionare dopo un aggiornamento

## Updates

update-title = Aggiornamenti
update-state-idle = versione { $version }
update-state-current = hai l'ultima versione, { $version }
update-state-checking = ricerca di aggiornamenti...
update-state-available = la versione { $version } è disponibile
update-state-available-unreached = è disponibile la versione { $version }, ma non è stato possibile raggiungere l'elenco delle versioni
update-state-downloading = download della { $version }...
update-state-ready = la { $version } è pronta: riavvia Impulse per installarla
update-check-failed = impossibile raggiungere l'elenco delle versioni
update-install-failed = non è stato possibile installare l'aggiornamento
update-check = Controlla
update-changelog = Novità
update-channel = Canale di aggiornamento
update-channel-hint = le versioni preliminari arrivano prima e possono essere instabili; tornare a stabile non installa mai una versione precedente
update-channel-stable = Stabile
update-channel-pre = Preliminare
update-auto = Cerca aggiornamenti
update-auto-hint = all'avvio e ogni poche ore; viene richiesto solo l'elenco delle versioni, non viene inviato nulla su di te
update-title-available = Aggiornamento disponibile
update-title-new = Novità della { $version }
update-from-to = dalla { $current } alla { $latest }
update-later = Dopo
update-restart = Riavvia ora
update-close = Chiudi
update-busy = un trainer è in esecuzione: l'aggiornamento si installa quando chiudi Impulse
update-no-notes = nessuna nota di rilascio
update-chip-available = Aggiorna { $version }
update-chip-downloading = Download...
update-ask-title = Riavviare per aggiornare alla { $version }?
update-ask = Altrimenti si installa quando chiudi Impulse.
update-changelog-hint = cosa è cambiato in ogni versione
update-open = Apri

## Help

help = Aiuto
help-filter = cerca nella guida
help-tour = Tour
help-start = Inizia
help-no-match = Nessun risultato: chiedi su Discord
tour-next = Avanti
tour-done = Fine
tour-back = Indietro
tour-skip = Salta passo
tour-exit = Termina tour
tour-missing = Non è visibile sullo schermo: salta questo passo o termina il tour.
tour-onboarding-title = Primi passi
tour-onboarding-keywords = inizia primo basi panoramica dove tour benvenuto
tour-onboarding-search = Trova qui qualsiasi gioco con un trainer, oppure premi Ctrl K ovunque.
tour-onboarding-search-own = Trova qui i tuoi giochi, oppure premi Ctrl K ovunque.
tour-onboarding-add = Manca un gioco dall'elenco? Aggiungilo qui tramite il suo eseguibile.
tour-onboarding-links = Entra su Discord per seguire le novità, segnala bug su GitHub o sostieni Impulse diventando sponsor.
tour-onboarding-log = Qualcosa è andato storto? Il log qui mostra il motivo. Allegalo quando segnali un problema.
tour-onboarding-hotkey = Clicca su un tasto per assegnarlo. L'icona della tastiera apre altre assegnazioni.
tour-onboarding-hotkeys = Le hotkey funzionano mentre il gioco è avviato. Clic destro su un tasto per le opzioni.
tour-onboarding-settings = Apri Impostazioni per configurare overlay, hotkey, suoni, lingua e aspetto di Impulse.
tour-onboarding-remote = Controlla le tue mod dal telefono o dal browser web nell'overlay di Steam.
tour-onboarding-help = Ti serve aiuto? Guide e risposte sono qui, e si aprono anche con F1.
tour-map-title = La mappa
tour-map-view = Scegli qui cosa mostrare sulla mappa, oppure salva i filtri impostati come vista per richiamarli con un clic. Anche i pacchetti possono includere le proprie viste.
tour-map-menus = Fai clic destro su una riga per mostrare solo quel gruppo, segnare tutti i suoi pin come trovati o modificare un gruppo che hai creato. Fai clic destro sulla mappa per aggiungere un tuo pin in quel punto, o per teletrasportarti lì quando il trainer lo consente.
tour-map-layers = Cambia lo stile della mappa e scegli cosa mostrare.
tour-map-more = Questo menu raccoglie i pin nella tua posizione, i pacchetti e i tasti rapidi della mappa. Aprilo per continuare.
tour-map-pin-here = Mentre il gioco è avviato, piazza un pin dove ti trovi, anche con uno screenshot se vuoi. Entrambe le azioni hanno hotkey che funzionano anche in gioco.
tour-map-packs = La mappa non è aggiornata o manca qualche dettaglio? Un pacchetto di un altro giocatore aggiunge i suoi pin, nasconde quelli spariti dal gioco e sposta quelli fuori posto. Importane uno qui oppure esporta il tuo per condividerlo. Puoi disattivare un pacchetto in qualsiasi momento e i tuoi pin restano invariati.
tour-map-again = Puoi ripetere questo tour da qui in qualsiasi momento.
answer-missing-game-title = Il mio gioco non è in elenco
answer-missing-game-body = Impulse mostra i giochi rilevati dai tuoi launcher. Per un gioco installato altrove, clicca su + Gioco e scegli il suo eseguibile.
answer-missing-game-keywords = non trovato manca elenco aggiungi exe eseguibile rileva installato
answer-hotkeys-title = Le hotkey non fanno nulla
answer-hotkeys-body = Le hotkey funzionano mentre un trainer è avviato. In Impostazioni, Hotkey: controlla che siano attive; In gioco risponde solo con il gioco in primo piano.
answer-hotkeys-keywords = hotkey tasti tastiera non funziona
answer-overlay-title = L'overlay non si vede
answer-overlay-body = A schermo intero esclusivo l'overlay può non apparire: passa alla modalità finestra senza bordi nel gioco. Le opzioni del gioco (⋯) alternano l'overlay tra in gioco e sopra il gioco.
answer-overlay-keywords = overlay hud non visibile schermo intero esclusivo finestra senza bordi

## Wand

wand-store-maps = Mappe
wand-store-maps-hint = pin, regioni e icone
wand-store-catalog = Catalogo
wand-store-catalog-hint = i giochi e il nome del tuo account
wand-store-trainers = Trainer
wand-store-trainers-hint = elenchi delle mod
wand-store-trainer-files = File trainer
wand-store-trainer-files-hint = DLL dei trainer scaricate dalla CDN
wand-store-browser = Browser
wand-store-browser-hint = cache di WebView2
wand-engine = Trainer Wand
wand-mod-broken = Questa mod è segnalata come non funzionante per questo trainer.
wand-engine-hint = Trainer dal catalogo di Wand, eseguiti dal runtime di Wand. Richiede il tuo account Wand e i suoi componenti.
wand-engine-tag = Wand
wand-engine-about = Trainer dal catalogo di Wand per migliaia di giochi, con note di rilascio, controllo della build del gioco, mappe con la tua posizione e overlay in gioco.
wand-engine-needs-account = il tuo account Wand
wand-engine-needs-parts = i componenti di Wand, scaricati quando premi Scarica
wand-folder = Cartella Wand
wand-folder-hint = cartella da cui Impulse carica i file dei trainer
wand-folder-empty = nessun file dei trainer di Wand in questa cartella
wand-folder-unset = mancano i file dei trainer di Wand
wand-part-files = File dei trainer
wand-part-files-site = Installa Wand dal sito ufficiale e accedi lì (consigliato)
wand-part-files-about = I file di Wand che avviano i trainer, circa 70 MB
wand-part-browser = WebView2 Runtime
wand-part-browser-about = Il browser di Microsoft per accedere, circa 300 MB
tables-name = Tabelle cheat
tables-kind = Tabella Cheat Engine
tables-kind-about = Una tabella è un file .CT condiviso dai giocatori. Viene eseguita in background dal tuo Cheat Engine; potrebbe non funzionare su tutte le versioni del gioco.
tables-kind-off = Off ripristina il codice del gioco, non i valori scritti da una mod
tables-engine = Tabelle CE
tables-engine-hint = Tabelle importate da te o tramite plugin, eseguite in background dal tuo Cheat Engine. Richiede Cheat Engine installato.
tables-engine-tag = CE
tables-engine-about = Tabelle condivise dai giocatori (file .CT) per giochi assenti dal catalogo o per trainer migliori. Vengono eseguite in background dal tuo Cheat Engine.
tables-engine-needs-install = Cheat Engine, installato da te
tables-engine-needs-tables = tabelle scaricate da te o fornite da un plugin
tables-folder = Cartella di Cheat Engine
tables-folder-hint = da dove viene copiato Cheat Engine per le tabelle
tables-folder-empty = nessun Cheat Engine in questa cartella
tables-folder-ours = questa è la copia di Impulse, seleziona l'installazione di Cheat Engine
tables-folder-old = Cheat Engine { $version } è troppo vecchio, le tabelle richiedono la { $oldest } o successiva
tables-part-about = esegue le tabelle cheat, circa 90 MB
tables-part-site = Scaricalo dal sito dello sviluppatore
tables-read-failed = Cheat Engine non è riuscito a leggere questa tabella
tables-start-failed = Cheat Engine non si è avviato
tables-get-changed = il programma di installazione scaricato non è quello di Cheat Engine che Impulse conosce
tables-get-unfinished = il programma di installazione di Cheat Engine non è stato completato
tables-not-a-table = non è una tabella di Cheat Engine
tables-step-checked = File verificato
tables-step-checked-detail = { $count ->
    [one] una tabella di Cheat Engine, 1 voce
   *[other] una tabella di Cheat Engine, { $count } voci
}
tables-step-copying = Copia di Cheat Engine per Impulse
tables-step-copying-detail = una sola volta, solo al primo utilizzo
tables-step-reading = Lettura della tabella
tables-step-reading-detail = circa un secondo
tables-taken = Questo file corrisponde già alla tabella { $name }
tables-changed = Questa tabella è cambiata dopo la verifica del file
tables-ce-closed = Cheat Engine si è chiuso
tables-set-refused = La tabella potrebbe non essere adatta a questa versione del gioco
tables-unreached = Non ancora raggiunto: continua a giocare e riprova
tables-text-long = { $count ->
    [one] Al massimo 1 carattere
   *[other] Al massimo { $count } caratteri
}
tables-bytes-long = { $count ->
    [one] Al massimo 1 byte
   *[other] Al massimo { $count } byte
}
tables-bytes-bad = Byte hex, es. 90 90 ??
tables-ungrouped = Generale
tables-freeze = Blocca
tables-unsupported-lua = Lua
tables-unsupported-other = altro tipo
tables-lua-about = { $count ->
    [one] Una voce di { $name } esegue codice Lua
   *[other] { $count } voci di { $name } eseguono codice Lua
}. Lua può fare su questo PC tutto ciò che puoi fare tu. Autorizza questa tabella solo se ti fidi della sua provenienza.
tables-lua-about-start = { $count ->
    [0] { $name } esegue codice Lua all'avvio
    [one] { $name } esegue codice Lua all'avvio, così come una voce
   *[other] { $name } esegue codice Lua all'avvio, così come { $count } voci
}. Lua può fare su questo PC tutto ciò che puoi fare tu. Autorizza questa tabella solo se ti fidi della sua provenienza.
tables-trust-changed = Nel frattempo questa tabella è cambiata
wand-files-unsigned = un file scaricato non è firmato da WeMod
wand-browser-unfinished = il programma di installazione di WebView2 non è stato completato
wand-category-challenge = Sfide
wand-category-enemies = Nemici
wand-category-game = Gioco
wand-category-inventory = Inventario
wand-category-physics = Fisica
wand-category-player = Giocatore
wand-category-stats = Stats
wand-category-teleport = Teletrasporto
wand-category-vehicles = Veicoli
wand-category-weapons = Armi
wand-signed-out = la tua sessione di Wand è scaduta: accedi di nuovo
wand-not-installed = non hai effettuato l'accesso a Wand
wand-login-refused = e-mail, nome utente o password errati
wand-login-unchecked = la verifica di sicurezza non è stata accettata, riprova
wand-login-unfinished = la verifica di sicurezza non è stata completata, riprova
wand-form-google = Un account creato con Google non ha ancora una password: reimpostala per sceglierne una.
wand-form-wine = Oppure copia %APPDATA%\wemod da un PC Windows con accesso a Wand in ~/.local/share/impulse/Roaming/wemod e riavvia.
wand-probe-failed = anche il test di connessione a Wand non è riuscito. Controlla la connessione e le impostazioni della VPN o del proxy
wand-probe-ok = il test di connessione a Wand è riuscito, ma la richiesta all’API è fallita per un motivo sconosciuto
wand-proxy-missing = la cartella di Wand non contiene GameLauncher.exe, aggiorna Wand o imposta la sua cartella attuale
wand-proxy-failed = impossibile preparare il gioco per avviarlo senza il suo anti-cheat
wand-proxy-restart = l'anti-cheat del gioco è in esecuzione: chiudi il gioco e avvialo con il trainer
wand-service-silent = il servizio di Wand non ha risposto, aggiorna Wand o imposta la sua cartella attuale
wand-service-taken = un altro trainer è ancora attivo nel gioco: riavvia il gioco e riprova
wand-activate-unsupported = questo trainer richiede il metodo di caricamento di Wand, non ancora supportato
wand-trainer-file-missing = file del trainer non trovato (404): riapri il gioco oppure avvia il trainer una volta in Wand

## Panel

panel-drawer-close = Chiudi
panel-enter-fullscreen = Schermo intero
panel-exit-fullscreen = Esci da schermo intero
panel-search-clear = Cancella la ricerca
panel-link-open = Online
panel-link-connecting = Connessione
panel-link-lost = Offline
panel-connection-title = Connessione
panel-connection-pairing = Per associare un altro dispositivo, clicca sull'icona del telefono nella barra del titolo di Impulse sul PC. Poi inquadra il QR con il nuovo dispositivo.
panel-connection-follows = La lingua e il tema seguono Impulse.
panel-connection-address = PC
panel-connection-link = Collegamento
panel-connection-since = Da
panel-link-lost-body = Collegamento perso. Le mod attendono che Impulse risponda di nuovo.
panel-placeholder-refused = Associazione non riuscita
panel-placeholder-refused-body = Il codice è scaduto, è già stato usato o ci sono stati troppi tentativi. Inquadra di nuovo il QR in Impulse.
panel-placeholder-outdated = Ricarica la pagina
panel-placeholder-outdated-body = Impulse è stato aggiornato: questa pagina non è più compatibile.
panel-placeholder-reload = Ricarica
panel-placeholder-offline = Non connesso
panel-offline-step-1 = Apri Impulse sul PC.
panel-offline-step-2 = Clicca sul pulsante del telefono nella barra del titolo.
panel-offline-step-3 = Attiva l'accesso dal telefono e scansiona il codice QR.
panel-offline-step-4 = Tieni questo dispositivo sulla stessa rete.
panel-placeholder-connecting = Connessione a Impulse
panel-placeholder-pick = Scegli un gioco
panel-placeholder-pick-body = Non c'è nessun gioco aperto. Scegline uno dalla libreria.
panel-placeholder-browse = Apri la libreria
panel-library-title = Libreria
panel-library-count = { $count ->
    [one] { $count } gioco
   *[other] { $count } giochi
}
panel-library-search = Cerca giochi
panel-library-playing = In gioco
panel-library-favorites = Preferiti
panel-library-all = Tutti i giochi
panel-library-live = Live
panel-library-no-match = Nessun gioco corrisponde a “{ $query }”
panel-library-empty = La libreria è vuota.
panel-game-start = Avvia il gioco e il trainer
panel-game-stop = Ferma il trainer
panel-game-favorite = Aggiungi ai preferiti
panel-game-unfavorite = Rimuovi dai preferiti
panel-run-idle = Trainer fermo
panel-run-starting = Avvio
panel-run-live = Trainer attivo
panel-run-stopping = Chiusura
panel-run-failed = Non riuscito
panel-run-start = Avvia
panel-run-attach = Collega
panel-run-stop = Stop
panel-session = Sessione
panel-session-on = { $on }/{ $toggles } attive
panel-sheet-none = Nessun trainer per ora
panel-sheet-none-body = Non c'è ancora un trainer per questo gioco. Appena ne esce uno, Impulse te lo segnala in libreria.
panel-sheet-pending = Caricamento elenco mod
panel-sheet-failed = Elenco mod non disponibile
panel-sheet-search = Cerca mod
panel-sheet-start-first = Avvia il gioco per usare le mod.
panel-sheet-no-match = Nessuna mod corrisponde a “{ $query }”
panel-sheet-refused = { $count ->
    [one] 1 mod non applicata: il trainer potrebbe non essere adatto a questa versione del gioco
   *[other] { $count } mod non applicate: il trainer potrebbe non essere adatto a questa versione del gioco
}
panel-sheet-refused-body = Sono segnalate qui sotto per questa sessione.
panel-sheet-matches = { $count ->
    [one] { $count } risultato
   *[other] { $count } risultati
}
panel-section-mods = { $count ->
    [one] { $count } mod
   *[other] { $count } mod
}
panel-section-unsupported = { $count ->
    [one] 1 non supportata: { $kinds }
   *[other] { $count } non supportate: { $kinds }
}
panel-section-unsupported-found = { $count ->
    [one] 1 non supportata
   *[other] { $count } non supportate
}
panel-cheat-pin = Fissa { $name } in alto
panel-cheat-unpin = Non fissare più { $name } in alto
panel-cheat-keys = Hotkey: { $keys }
panel-cheat-collections = Collezioni: { $names }
panel-off = Off
panel-on = On
panel-cheat-waits = Attiva prima { $name }
panel-cheat-unsupported = Non supportata
panel-cheat-refused = Non applicata
panel-cheat-sent = Inviato { $value }
panel-cheat-game = Gioco { $value }
panel-actions-reset = Reset
panel-collections-all = Tutte
panel-collections-activate = Attiva
panel-collections-off = Disattiva
panel-collections-empty = Ancora nessuna mod
panel-reset-title = Disattivare tutte le mod?
panel-reset-body = Tutte le mod vengono disattivate ora. Pin e collezioni restano invariati.
panel-cancel = Annulla
panel-control-press = Esegui
panel-control-apply = Usa
panel-control-add = Aggiungi
panel-control-choose = Scegli…
panel-control-send = Invia
panel-control-value-placeholder = valore
panel-control-text-placeholder = testo
panel-control-bytes-placeholder = byte hex
panel-control-staged = Non applicato
panel-control-value = { $name }: valore
panel-control-decrease = Diminuisci { $name }
panel-control-increase = Aumenta { $name }
panel-control-no-options = Nessuna opzione
panel-notes = Note
panel-note-dismiss = Chiudi
panel-scan = Scansiona codice QR
panel-map = Mappa
panel-map-loading = Caricamento mappa
panel-map-failed = Impossibile caricare la mappa
panel-map-retry = Riprova
panel-map-missing = Mancano alcuni riquadri
panel-map-browse = Luoghi
panel-map-search = Cerca luoghi e gruppi
panel-map-search-in = Cerca in questo gruppo
panel-map-view = Mostra
panel-map-view-count = { $view } ({ $count })
panel-map-built-in = Predefinite
panel-map-my-views = Le mie viste
panel-map-everything = Tutto
panel-map-nothing = Niente
panel-map-custom = Personalizzato
panel-map-unlisted = Vista salvata
panel-map-changed = Modificata
panel-map-found = Trovati
panel-map-unfound = Da trovare
panel-map-found-in = Trovati · { $group }
panel-map-progress = { $done } / { $total } · { $percent }%
panel-map-on-map = Sulla mappa
panel-map-show-only = Mostra solo questo
panel-map-teleportable = Solo con teletrasporto
panel-map-my-pins = I miei pin
panel-map-pack-pins = Pin dei pacchetti
panel-map-manage = Mostra gruppi nascosti e vuoti
panel-map-matches = Mostra solo gruppi corrispondenti
panel-map-layers = Livelli
panel-map-style = Stile mappa
panel-map-labels = Nomi dei luoghi
panel-map-regions = Regioni
panel-map-clusters = Raggruppa pin vicini
panel-map-groups = Gruppi
panel-map-empty = Nessun luogo corrispondente
panel-map-zoom-in = Zoom avanti
panel-map-zoom-out = Zoom indietro
panel-map-tilt = Inclina
panel-map-fit = Reimposta vista
panel-map-card-failed = Impossibile caricare i dettagli
panel-map-photo = Foto
panel-map-photo-failed = Impossibile caricare la foto
panel-map-mine = Il mio pin
panel-map-above = In superficie
panel-map-below = Sottoterra
panel-map-stack = Luoghi qui
panel-map-next = Successivo
panel-map-previous = Precedente
panel-map-track = Traccia
panel-map-stop = Interrompi
panel-map-follow = Segui giocatore
panel-map-unfollow = Smetti di seguire
panel-map-teleport = Teletrasporto
panel-map-teleport-confirm = Teletrasportarti a { $name }?
panel-map-start = Trainer fermo
panel-map-teleport-done = Teletrasportato
panel-map-no-fix = In attesa della posizione del giocatore
panel-map-no-height = Altezza del giocatore non disponibile
panel-map-refused = Azione non riuscita. Controlla la mappa sul PC.

## Android app

android-pair-title = Associa al tuo PC
android-pair-body = In Impulse sul PC, clicca sul pulsante del telefono nella barra del titolo e scansiona il suo codice QR.
android-scan = Scansiona codice QR
android-scan-prompt = Inquadra il codice QR in Impulse
android-scan-wrong = Non è un codice QR di Impulse
android-connecting = Connessione a Impulse
android-unreachable-title = Impossibile raggiungere Impulse
android-unreachable-body = Controlla che Impulse sia aperto con l'accesso dal telefono attivo, sulla stessa rete.
android-retry = Riprova
android-camera-off-title = Accesso alla fotocamera negato
android-camera-off-body = Consenti la fotocamera nelle impostazioni per scansionare il codice QR.
android-network-off-title = Accesso alla rete locale negato
android-network-off-body = Consenti i dispositivi nelle vicinanze nelle impostazioni per raggiungere il PC.
android-settings = Apri impostazioni
android-webview-old-title = Aggiorna Android System WebView
android-webview-old-body = Questa versione è troppo vecchia per mostrare il pannello.
android-update = Aggiorna
android-app-update = È disponibile una nuova versione dell'app
android-app-update-failed = L'aggiornamento non è riuscito
android-close = Chiudi

## SYNC
sync-title = Tieni le tue mappe su ogni PC
sync-intro = Accedi con Google una volta sola. I pin trovati e quelli che hai creato ti seguono su qualsiasi PC con Impulse.
sync-connect = Collega Google Drive
sync-reconnect = Ricollega
sync-waiting = Completa l'accesso nel browser.
sync-open-again = Riapri il browser
sync-cancel = Annulla
sync-refused = Non è stato collegato nulla.
sync-not-connected = Accesso non riuscito. Riprova.
sync-unreachable = Impossibile raggiungere Google Drive.
sync-note-folder = Solo la cartella nascosta di Impulse sul tuo Drive. Gli altri tuoi file restano inaccessibili.
sync-note-newest = Prevale la modifica più recente, pin per pin, senza chiederti conferme.
sync-note-disconnect = Puoi scollegarti quando vuoi. Ciò che è stato sincronizzato resta su questo PC.
sync-kept = Sincronizzato
sync-kind-maps = Progressi delle mappe e pin
sync-kind-maps-hint = pin trovati, i tuoi pin, gruppi, icone
sync-kind-files = Immagini e clip
sync-kind-files-hint = i file multimediali dei tuoi pin
sync-kind-keys = Hotkey
sync-kind-keys-hint = i tasti dell'app e di ogni trainer
sync-connected = Google Drive, collegato
sync-disconnect = Scollega
sync-state-synced = Sincronizzato
sync-state-synced-now = Sincronizzato adesso
sync-state-synced-minutes = Sincronizzato { $n } min fa
sync-state-synced-hours = Sincronizzato { $n } h fa
sync-state-syncing = Sincronizzazione in corso
sync-state-unchecked = Non ancora sincronizzato
sync-state-offline = Offline
sync-state-signed-out = Accedi di nuovo
sync-state-full = Google Drive è pieno
sync-state-failed = Ultima sincronizzazione non riuscita
sync-about-synced = controlla ogni pochi minuti e a ogni modifica
sync-about-manual = la sincronizzazione automatica è disattivata
sync-about-checking = controllo di Google Drive
sync-about-progress = mappa { $done } di { $of }
sync-about-files = immagini e clip, { $done } di { $of }
sync-about-writing = salvataggio su Google Drive
sync-about-offline = le modifiche restano qui finché non torna la rete
sync-about-offline-manual = premi Sincronizza ora quando torna la rete
sync-about-failed = nuovo tentativo tra pochi minuti
sync-about-failed-manual = premi Sincronizza ora per riprovare
sync-about-unchecked = premi Sincronizza ora per inviare le modifiche
sync-about-pending = il primo controllo non è ancora partito
sync-signed-out-title = Google non accetta più l'accesso salvato.
sync-signed-out-hint = Nulla è andato perso: le modifiche restano su questo PC.
sync-full-title = Google Drive è pieno.
sync-full-hint = Nulla si sincronizza finché non liberi spazio.
sync-files-full-hint = Immagini e clip attendono spazio. Progressi e pin continuano a sincronizzarsi.
sync-now = Sincronizza ora
sync-in-drive = Su Google Drive
sync-in-drive-hint = tutto ciò che Impulse conserva lì
sync-in-drive-of = tutto ciò che Impulse conserva lì, dei tuoi { $size }
sync-auto = Sincronizza automaticamente
sync-auto-hint = a ogni modifica, all'avvio e ogni pochi minuti
sync-stays = Resta su ogni PC: visuale e viste, installazioni, finestra.
sync-privacy = Informativa sulla privacy
