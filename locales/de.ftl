## Shared

off = Aus
on = An
decrease = Verringern
increase = Erhöhen
reveal = Passwort anzeigen
previous = Zurück
next = Weiter
close = Schließen
clear-filter = Filter leeren
cancel = Abbrechen
done = Fertig
day = { $day }. { $month ->
    [1] Jan
    [2] Feb
    [3] Mär
    [4] Apr
    [5] Mai
    [6] Jun
    [7] Jul
    [8] Aug
    [9] Sep
    [10] Okt
    [11] Nov
   *[12] Dez
} { $year }
# A number's marks: between thousands, before decimals.
number-group = .
number-decimal = ,

## Tray: Windows menu words

tray-open = Impulse öffnen
tray-stop = Alle Trainer stoppen
tray-overlay = Overlay
tray-quit = Beenden

## Failures: a kind's words fit after "It could not be loaded:"

failure-offline = keine Verbindung
failure-server = der Server hat die Datei nicht gesendet: versuche es später erneut
failure-no-browser = Microsoft Edge WebView2 Runtime ist nicht installiert
failure-signed-out = nicht angemeldet
failure-full = kein Speicherplatz frei
failure-not-found = nicht gefunden
failure-unsupported = noch nicht unterstützt
failure-setup-needed = eine Einstellung fehlt: siehe Einstellungen > Quellen
failure-game-not-found = Spiel nicht gefunden
failure-launch-failed = der Launcher konnte das Spiel nicht starten (Details im Log)
failure-not-started = das Spiel ist nicht rechtzeitig gestartet: prüfe seinen Launcher und versuche es erneut
failure-not-running = das Spiel wurde nicht rechtzeitig gestartet: starte es selbst und versuche es erneut
failure-external-launch = dieser Trainer funktioniert nur mit einem Spiel, das du selbst startest: starte es und klicke dann auf Verbinden
failure-game-exited = das Spiel wurde geschlossen, bevor der Trainer hineinkam
failure-refused = abgelehnt
failure-elevated = das Spiel läuft als Administrator: starte Impulse als Administrator neu
failure-protected = der Schutz des Spiels lässt keine Trainer zu
failure-needs-64 = der Trainer braucht die 64-Bit-Version des Spiels: starte diese
failure-needs-32 = der Trainer braucht die 32-Bit-Version des Spiels: starte diese
failure-load-failed = der Trainer konnte nicht ins Spiel geladen werden (Details im Log)
failure-trainer-failed = der Trainer ist im Spiel nicht gestartet (Details im Log)
failure-restart = das Spiel läuft bereits: schließe es und starte es dann von hier
failure-internal = etwas ist schiefgelaufen (Details im Log)
failure-place = { $why }: siehe Einstellungen > Quellen

## Page

catalog-failed-tag = [ Kein Katalog ]
catalog-failed = Spielekatalog nicht verfügbar
catalog-failed-body = Der Download ist fehlgeschlagen: { $why }. Impulse versucht es beim nächsten Start erneut.
trouble-network-blocked-title = Internetzugang für Impulse blockiert
trouble-network-blocked = Eine Firewall oder ein Antivirenprogramm blockiert die Verbindung (Windows-Fehler 10013). Erlaube Impulse.exe dort und starte Impulse dann neu.
library-filter = filtern
picker-filter = Spielname
picker-find-filter = Spiel, Einstellung oder Aktion
page-search-everything = alles durchsuchen
page-search-key = Ctrl+K
page-add-game = Spiel hinzufügen
page-get-on = Bei { $store } holen
page-add-manually = Spiel manuell hinzufügen...
page-signed-out = Nicht angemeldet
page-admin = Läuft als Administrator: Spiele mit Administratorrechten verbinden sich ebenfalls
page-overlay = Overlay
# page-process = Process
page-overlay-mode = Overlay-Modus
page-hotkeys = Hotkeys
page-inherited = { $value } · Standard
page-star = Zu Favoriten hinzufügen
page-unstar = Aus Favoriten entfernen
page-hide = Aus Liste ausblenden
page-unhide = In Liste anzeigen
page-hidden = { $name } aus der Liste ausgeblendet
page-folder = Spielordner öffnen
page-launcher = In { $launcher } öffnen
page-source = Spieloptionen
page-menu-game = Spiel
# page-game-source = Game source
page-engines = Engines
page-tab-none = Keine
page-tab-mods = { $count ->
    [one] { $count } Mod
   *[other] { $count } Mods
}
page-tables = Tabellen
page-tables-yours = Deine Tabellen
page-table-import = Tabelle importieren…
page-table-all = Alle Tabellen
page-table-settings = Einstellungen
page-table-remove = Aus diesem Spiel entfernen
page-table-none = Noch keine Tabelle
page-table-yours = Deine Datei
page-table-removed = { $name } aus diesem Spiel entfernt
page-undo = Rückgängig
page-table-mods = { $count ->
    [one] { $count } Mod
   *[other] { $count } Mods
}
page-table-wait = { $count ->
    [one] { $count } wartet
   *[other] { $count } warten
}
page-as-settings = Wie in den Einstellungen
page-custom = Manuell
page-live = Live
page-active = { $active }/{ $total } aktiv
page-idle = Inaktiv
page-log = Log
page-hotkeys-on = Hotkeys an
page-hotkeys-off = Hotkeys aus
disclaimer-title = Bevor es losgeht
disclaimer-lead = Impulse ist eine inoffizielle App für dein { $sources }-Konto und wird weder von { $sources } entwickelt noch unterstützt.
disclaimer-does = Was Impulse tut
disclaimer-does-sign-in = Meldet dich bei deinem Konto an.
disclaimer-does-ask = Lädt deine Spiele, Trainer und Karten von { $sources }.
disclaimer-does-download = Lädt fehlende Komponenten nur herunter, wenn du auf „Herunterladen“ klickst.
disclaimer-does-local = Speichert deine Anmeldung und Einstellungen auf diesem PC.
disclaimer-not = Was Impulse nicht tut
disclaimer-not-password = Dein Passwort speichern oder an andere Stellen als { $sources } senden.
disclaimer-not-change = Dein Konto oder deine { $sources }-App verändern.
disclaimer-not-analytics = Analysedaten sammeln oder etwas über dich an die Entwickler senden.
disclaimer-ban-risk = Trainer und Tabellen können in Online-Spielen zu einem Bann führen. Tabellen sind nur für den Einzelspieler-Modus. Nutzung auf eigene Gefahr.
disclaimer-everyone = Für alle
disclaimer-account = Dein { $sources }-Konto
disclaimer-turn-off = Ausschalten
disclaimer-understand = Verstanden
first-step-engines = Engines
first-step-agree = Zustimmen
first-step-setup = Einrichten
engines-title = Was soll Impulse ausführen?
engines-body = Wähle eine oder beide aus. Später unter Einstellungen > Quellen änderbar; deaktivierte Engines werden weder geladen noch angezeigt.
engines-needs = Benötigt
engines-both = Beide: Im Spiel lässt sich zwischen ihnen wechseln
first-setup-title = Einrichten
first-continue = Weiter
first-back = Zurück
first-finish = Abschließen
first-finish-without = Ohne abschließen
first-folder-pick = Ordner wählen...
first-folder-change = Anderen Ordner wählen...
first-sign-in = Bei { $sources } anmelden
first-signed-in = Angemeldet als { $name }
disclaimer-accept = Ich stimme zu
disclaimer-exit = Beenden
signed-out-title = Anmeldung fehlgeschlagen
signed-out-body = Impulse konnte sich nicht bei { $sources } anmelden. Die App muss auf diesem PC installiert sein. Dort anmelden, die Internetverbindung prüfen und es erneut versuchen. Erst dann kann Impulse Trainer laden.
signed-out-no-browser = Impulse greift über Microsoft Edge WebView2 Runtime auf { $sources } zu, die auf diesem PC nicht installiert ist. Installiere sie und versuche es erneut. Vorher können keine Trainer geladen werden.
signed-out-get-browser = WebView2 holen
signed-out-retry = Noch mal
signed-out-why = Grund: { $why }
signed-out-trying = Anmeldung…
signed-out-close = Schließen
signed-out-form-title = Anmelden
signed-out-unofficial = Inoffizielle Anmeldung
signed-out-form-body = Impulse stammt nicht von { $sources }. Dein Passwort geht nur an { $sources } und wird nicht gespeichert.
signed-out-login = E-Mail oder Benutzername
signed-out-password = Passwort
signed-out-sign-in = Anmelden
signed-out-confirm = Bestätige im kleinen Fenster, dass du ein Mensch bist
signed-out-no-account = Noch kein Konto?
signed-out-sign-up = Konto erstellen
signed-out-reset = Passwort vergessen?
setup-title = Komponenten
setup-title-missing = Fehlend
setup-body = Impulse braucht diese Komponenten für die Anmeldung und zum Starten von Trainern.
setup-missing = Nicht auf diesem PC
setup-download = Herunterladen
setup-update = Update auf { $version }
setup-cancel = Abbrechen
setup-retry = Erneut versuchen
setup-why = Grund: { $why }
setup-installing = Wird installiert …
setup-progress = { $done } von { $total } MB
setup-progress-open = { $done } MB
setup-check = Nach Updates suchen
setup-checking = Suche läuft …
setup-current = Alles ist aktuell
page-minimize = Minimieren
page-maximize = Maximieren
page-restore = Wiederherstellen

## Library

library-favorites = Favoriten
library-games = Spiele
library-hidden = Ausgeblendet
library-show-hidden = Ausgeblendete Spiele anzeigen
library-no-match = Keine Treffer
library-filtered = { $shown } von { $total }
library-no-trainers = Durch Trainer-Filter ausgeblendet
library-show-all = Alle Spiele einblenden
library-add = Spiel
library-add-game = Spiel hinzufügen
library-resize = Größe der Spieleliste ändern
library-live = Live
library-waiting = Wartet
library-update = Update
library-no-trainer = Kein Trainer
library-engine-count = { $engine } { $count }
library-menu = Listenoptionen
library-actions = Spielaktionen
library-start-alone = Ohne Mods starten
library-sort = Sortieren
library-sort-played = Zuletzt gespielt
library-played-on = Zuletzt gespielt: { $date }
library-sort-most = Am meisten gespielt
library-sort-name = Name A-Z
library-sort-name-back = Name Z-A
library-trainer-only = Nur Spiele mit Trainer
library-scanning-tag = [ Suche ]
library-scanning = Suche nach installierten Spielen
library-scanning-body = Impulse gleicht den Spielekatalog mit den installierten Launchern ab.
library-empty-tag = [ Keine Spiele ]
library-empty = Keine installierten Spiele gefunden
library-empty-body = Impulse sucht in Steam, Epic, GOG, Ubisoft, Xbox, Rockstar und EA nach installierten Spielen mit Trainer.
# library-source-own = Own .exe
# library-source-show = Show in folder
library-source-add = .exe hinzufügen
library-source-change = .exe ändern
library-source-remove = .exe entfernen
library-source-trainer = Trainer wechseln...
library-source-own-trainer = Eigener Trainer
library-source-import = { $name } importieren...
library-import-pick = Datei wählen
library-imported = { $name } ist jetzt der Trainer für dieses Spiel
library-held = Wird von einem laufenden Spiel verwendet
import-title = { $name } wird importiert
import-replace-title = { $name } ersetzen?
import-done = { $name } importiert
import-unlinked = { $name } importiert, nicht als Trainer dieses Spiels festgelegt
import-failed = Nicht importiert
import-replace-failed = Die neue Datei wurde nicht verwendet
import-copied = { $done } von { $total }
import-holds = Inhalt
import-wait-hint = einstellbar, sobald das Skript aktiv ist
import-hotkeys = { $count ->
    [one] 1 Hotkey aus der Datei
   *[other] { $count } Hotkeys aus der Datei
}
import-hotkeys-hint = lassen sich wie bei jedem Trainer neu belegen
import-single = Nur für Einzelspieler: Schreibt in den Speicher des Spiels.
import-checked = { $file } wurde geprüft.
import-mods = Mods
import-added = { $count } hinzugefügt
import-removed = { $count } entfernt
import-kept = { $count } behalten
import-yours = Deine
import-yours-kept = Hotkeys, angeheftete Mods und Sammlungen behaltener Mods bleiben erhalten
import-serves = { $count ->
    [one] Für 1 Spiel verwendet
   *[other] Für { $count } Spiele verwendet
}
import-replace = Ersetzen
import-replaced = { $name } ersetzt
import-stays = { $name } bleibt unverändert.
import-another = Andere Datei wählen
import-more = { $names } und { $count } weitere
sources-tables-empty = Noch keine Tabellen
sources-tables-empty-hint = Importiere eine im Cheat-Engine-Tab eines Spiels oder ziehe eine .CT-Datei ins Fenster.
sources-table-serves = für { $games }
sources-table-serves-none = keinem Spiel zugeordnet
sources-table-replace = Durch neuere Datei ersetzen
sources-table-show = Datei anzeigen
sources-table-delete = Löschen
sources-table-delete-title = { $name } löschen?
sources-table-delete-serves = { $count ->
    [one] Sie wird für { $games } verwendet.
   *[other] Sie wird für { $count } Spiele verwendet: { $games }.
}
sources-table-delete-serves-none = Sie wird derzeit für kein Spiel verwendet.
sources-table-delete-goes = Angeheftete Mods, Hotkeys und Sammlungen werden mitgelöscht. Die Datei auf der Festplatte bleibt.
sources-table-not-deleted = Nicht gelöscht: { $why }
sources-table-code-trusted = Code vertraut
sources-table-code-off = Code aus
sources-table-code-trust = Code vertrauen
sources-table-code-keep-off = Code auslassen
sources-table-code-failed = Nicht geändert: { $why }
code-title = Diese Tabelle führt eigenen Code aus
code-cheats = Einträge mit eigenem Code
code-more = und { $count } weitere
code-hint = Wird einmal pro Tabelle gefragt. Bleibt er aus, stehen die Einträge als nicht unterstützt. Änderbar unter Einstellungen > Quellen.
code-keep-off = Auslassen
code-trust = Dieser Tabelle vertrauen
library-source-version = Version
library-version-current-latest = Neueste
library-version-newest = { $date } (neueste)
library-version-undated = Ohne Datum
library-version-loading = Wird geladen...
library-version-none = Keine Versionen aufgeführt
library-version-reset = Ein neuerer Trainer ist verfügbar: die gewählte Version wurde zurückgesetzt

## Picker

picker-title = Spiel hinzufügen
picker-owned = Mehrere Treffer. Welches Spiel ist es?
picker-unowned = Kein Treffer im Katalog. Nach Spielname suchen
picker-in-library = { $store } · In Bibliothek
picker-prompt = .exe des Spiels wählen
picker-trainer-title = Trainer wählen
picker-trainer = Zuerst andere Stores, dann nach Name: ein Trainer für eine andere Version passt möglicherweise nicht
picker-in-use = In Verwendung
picker-find-title = Suchen
picker-find = Spiele, Einstellungen und Aktionen · ↑ ↓ zum Wählen, Enter zum Öffnen
picker-switch = Zu { $engine } wechseln
picker-recent = Zuletzt
picker-none = Nichts gefunden
add-program = Programm
add-trainer = Trainer
add-change = Ändern
add-yes = Hinzufügen
add-named-catalog = Heißt { $name } (aus dem Katalog)
add-named-folder = Heißt { $name } (aus dem Ordner)
add-match-name = { $engine }: { $name }
add-match = Treffer aus dem Katalog
add-no-trainer = noch kein Trainer
add-in-library = in deiner Bibliothek
add-find = Im Katalog suchen...
add-find-hint = kein Treffer: nach Namen auswählen
add-import-hint = eine heruntergeladene { $files }-Datei
add-none = Erstmal keinen
add-none-hint = später auf der Spielseite hinzufügen

## Drop

drop-import = Zum Importieren ablegen
drop-import-for = { $kind } für { $game }
drop-open = Zuerst ein Spiel öffnen
drop-busy = Zuerst den Trainer stoppen
drop-open-for = Dann die { $kind } hier ablegen
drop-add = Ablegen, um Spiel hinzuzufügen
drop-refused = Eine Datei ablegen: { $types }

## Cheats

cheats-failed-tag = [ Keine Daten ]
cheats-failed = Cheatliste nicht geladen
cheats-failed-body = Der Download ist fehlgeschlagen: { $why }. Impulse versucht es beim nächsten Öffnen des Spiels erneut.
cheats-filter = Mods, Pfade oder Hotkeys suchen
cheats-all = Alle
cheats-layout = Darstellung
cheats-auto = Auto
cheats-list = Liste
cheats-grid = Raster
cheats-collection = Sammlung
cheats-toggle = Schalter
cheats-reveal = Im Kontext zeigen
cheats-match = { $name } { $count }
cheats-state = Wert / Status
cheats-filter-key = Ctrl F
cheats-pinned = Angeheftet
cheats-kept = Nach dem ersten Download ist die Liste lokal gespeichert.
cheats-notes = Vor dem Spielen lesen
cheats-no-trainer-tag = [ Kein Trainer ]
cheats-no-trainer = Noch kein Trainer für { $game }
cheats-no-trainer-body = Für dieses Spiel gibt es noch keinen Trainer. Sobald einer verfügbar ist, markiert Impulse das Spiel in der Bibliothek.
cheats-other-store = Für diesen Store gibt es noch keinen, aber die { $store }-Version hat einen. Versionen können sich zwischen Stores unterscheiden, daher passt er eventuell nicht zu deiner.
cheats-use-trainer = Den { $store }-Trainer verwenden
cheats-other-trainer = Anderer Trainer...
cheats-not-installed = Nicht installiert · Spiel hinzufügen, um seine Mods zu nutzen
cheats-loading-tag = [ Laden ]
cheats-loading = Cheatliste wird geladen
# Optional selector: $count
cheats-shown = { $count ->
    [one] { $shown } Mod
   *[other] { $shown } Mods
}
cheats-filtered = { $shown } von { $total } Mods
cheats-hidden = Listenoptionen · { $count } ausgeblendet
cheats-clashes = { $count ->
    [one] Listenoptionen · 1 Hotkey-Konflikt
   *[other] Listenoptionen · { $count } Hotkey-Konflikte
}
cheats-all-hidden = Alle Kategorien sind ausgeblendet
cheats-no-visible-match = Keine Treffer in sichtbaren Kategorien
cheats-no-match = Keine passenden Mods
cheats-no-pinned = Keine passenden angehefteten Mods
cheats-no-active = Keine passenden aktiven Mods
cheats-no-saved = Keine passenden gespeicherten Mods
cheats-updated = Spiel-Update
cheats-updated-body = Der Trainer unterstützt die aktuelle Spielversion noch nicht. Manche Mods funktionieren eventuell erst nach einem Trainer-Update.
cheats-retired = Eingestellter Trainer
cheats-retired-body = Er erhält keine Updates mehr und funktioniert eventuell nur mit älteren Spielversionen.
cheats-refused = { $count ->
    [one] 1 Mod wurde nicht angewendet: Der Trainer passt eventuell nicht zu dieser Spielversion
   *[other] { $count } Mods wurden nicht angewendet: Der Trainer passt eventuell nicht zu dieser Spielversion
}
cheats-refused-body = Sie sind unten für diese Sitzung markiert.
cheats-refused-show = Anzeigen
cheats-refused-all = Alle anzeigen
cheats-set = OK
cheats-add = Hinzufügen
cheats-apply = Übernehmen
cheats-choose = Wählen…
cheats-set-done = OK
cheats-send = Senden
cheats-actions = Aktionen
cheats-sent = Gesendet
cheats-game = Spiel
cheats-game-tip = Im Spiel: { $value }
cheats-sent-tip = Gesendet: { $value }
cheats-value = Wert
cheats-text = Text
cheats-bytes = Hex-Bytes
cheats-not-applied = Nicht angewendet
cheats-execute = Ausführen
cheats-execute-done = OK
cheats-save = Speichern
# Optional selector: $count
cheats-saved = Gespeichert { $saved }
cheats-save-tip = Mods, die am Ende einer Sitzung aktiv sind, werden beim nächsten Start wieder aktiviert.
cheats-unsaved = Der Trainer erlaubt „Speichern“ für diesen Mod nicht.
cheats-unsave = Aus Gespeicherten entfernen
cheats-reset = Reset
cheats-reset-all = Alle zurücksetzen
cheats-clear-saved = Gespeicherte löschen
cheats-menu = Listenoptionen
cheats-menu-categories = Kategorien
cheats-menu-keyboard = Tastatur
cheats-menu-numpad = Ziffernblock-Tasten auf Alt + Ziffern legen
cheats-numpad-moved = { $count ->
    [one] { $count } Taste vom Ziffernblock verlegt
   *[other] { $count } Tasten vom Ziffernblock verlegt
}
cheats-menu-reset-hotkeys = Hotkeys zurücksetzen
cheats-menu-reset-filters = Alle Kategorien anzeigen
cheats-reset-hotkeys-ask = Alle von dir für { $name } belegten Tasten kehren zu den Standardtasten des Trainers zurück.
cheats-menu-unset-hotkeys = Alle Hotkeys entfernen
cheats-unset-hotkeys-ask = Keine Taste von { $name } bleibt belegt, auch nicht die des Trainers.
cheats-collection-empty = Leer: einen Mod per Rechtsklick hinzufügen oder auf „Bearbeiten“ klicken
cheats-edit = Bearbeiten
cheats-delete = Löschen
cheats-name-field = Name
cheats-cancel = Abbrechen
cheats-name = Name
cheats-icon = Symbol
cheats-color = Farbe
cheats-look = Farbe und Symbol
cheats-create = Erstellen
cheats-collect-live = { $count ->
    [one] Den aktiven Mod hinzufügen
   *[other] Die { $count } aktiven Mods hinzufügen
}
cheats-collection-with = { $count ->
    [one] Mit { $count } Mod
   *[other] Mit { $count } Mods
}
cheats-edited = { $count ->
    [one] { $count } Mod · Spiel unverändert
   *[other] { $count } Mods · Spiel unverändert
}
cheats-take = Aus dem Spiel übernehmen
cheats-take-tip = Die aktuell aktiven Mods mit ihren Werten
cheats-done = Fertig
cheats-only-shown = nur angezeigt
cheats-activate = Einschalten
cheats-turn-off = Ausschalten
cheats-start-first = Zuerst das Spiel starten
cheats-delete-collection = Sammlung löschen
cheats-delete-collection-ask = { $name } löschen? Die Mods darin bleiben unverändert.
cheats-collections = Sammlungen
cheats-several = { $name } ({ $count })
cheats-leave = Aus { $name } entfernen
cheats-new-collection = Neue Sammlung
cheats-new-collection-of = Neue Sammlung…
cheats-pin = Anheften
cheats-unpin = Lösen
cheats-waits = Zuerst { $name } einschalten
cheats-unsupported = Nicht unterstützt
cheats-on = { $count } an
cheats-unsupported-fold = { $count } nicht unterstützt: { $kinds }
cheats-unsupported-count = { $count } nicht unterstützt
cheats-table-title = Keine Tabelle für { $game }
cheats-table-drop = oder eine Datei ins Fenster ziehen
cheats-table-imported = importiert am { $day }
cheats-table-work = { $count ->
    [one] { $count } funktioniert
   *[other] { $count } funktionieren
}
cheats-table-wait = { $count ->
    [one] { $count } wartet auf ein Skript
   *[other] { $count } warten auf ein Skript
}

## Hotkeys

hotkeys-press-keys = Tasten drücken
hotkeys-off = Aus
hotkeys-in-game = Im Spiel
hotkeys-global = Global
hotkeys-enabled = Hotkeys
hotkeys-enabled-hint = Trainer-Hotkeys während einer Sitzung
hotkeys-works-in = Aktiv in
hotkeys-works-in-hint = „Im Spiel“: Hotkeys nur bei aktivem Spielfenster
hotkeys-bind-hint = Esc Abbruch · Rücktaste Standard · Entf Entfernen
hotkeys-bind-hint-required = Esc Abbruch · Rücktaste Standard
hotkeys-clash-tip = Löst auch aus: { $names } · Rechtsklick zum Ändern
hotkeys-conflict = Hotkeys: Konflikt
hotkeys-special = Hotkeys: Blockieren oder Halten aktiv
hotkeys-conflict-special = Hotkeys: Konflikt · Blockieren oder Halten aktiv
hotkeys-menu = Hotkey
hotkeys-change = Tasten ändern
hotkeys-unset = Entfernen
hotkeys-default = Standard: { $keys }
hotkeys-none = keine
hotkeys-unset-other = { $name } entfernen
hotkeys-block = Nicht ans Spiel weiterleiten
hotkeys-blocked-tip = Das Spiel erhält diesen Tastendruck nicht
hotkeys-hold = Nur solange gedrückt
hotkeys-held-tip = Nur aktiv, solange die Taste gedrückt bleibt
hotkeys-blocked-held-tip = Nur aktiv, solange gedrückt · Das Spiel erhält diesen Tastendruck nicht
hotkeys-app = App-Hotkeys
hotkeys-app-hint = Tasten für Overlay und Karte
hotkeys-group-pins = Karten-Marker
hotkeys-pin-here-hint = setzt einen Marker an deiner aktuellen Position
hotkeys-pin-shot-hint = setzt einen Marker an deiner aktuellen Position, mit Screenshot
hotkeys-reset-app = App-Hotkeys zurücksetzen
hotkeys-reset-app-ask = Alle App-Hotkeys werden auf ihre Standardwerte zurückgesetzt.
hotkeys-unset-app = App-Hotkeys entfernen
hotkeys-unset-app-ask = Außer dem Overlay-Hotkey bleibt kein App-Hotkey belegt.
hotkeys-button = Hotkeys
hotkeys-set-to = Auf { $value } setzen
hotkeys-toggle-values = { $first } ↔ { $second } umschalten
hotkeys-second-value = Zweiter Wert
hotkeys-add-value = Wert-Taste hinzufügen
hotkeys-remove = Entfernen
hotkeys-bind-hint-value = Esc Abbruch · Entf Entfernen

## Trainer

trainer-none = Kein Trainer
trainer-mods = { $count ->
    [one] { $count } Mod
   *[other] { $count } Mods
}
trainer-from = { $store }-Trainer
trainer-version = v{ $version }
trainer-version-unknown = Version unbekannt
trainer-not-installed = Nicht installiert
trainer-update-pending = Update ausstehend
trainer-sessions = { $count ->
    [one] { $count } Sitzung
   *[other] { $count } Sitzungen
}
trainer-played-min = { $count } Min gespielt
# Optional selector: $count
trainer-played-hours = { $hours } h gespielt

## Run

run-conflict-title = Beide Trainer verwenden?
run-conflict-body = Mods, die dasselbe ändern, können sich stören. Aktiviere jeweils nur eine Version pro Mod.
run-incompatible = Diese Engines können nicht gleichzeitig laufen.
run-first-only = Starte diesen Trainer zuerst. Er muss das Spiel starten.
# run-needs-launch = This trainer needs to launch the game itself. That does not work on Linux.
run-switching = eine Engine wird ein- oder ausgeschaltet, versuche es gleich noch einmal
run-preparing = Trainer wird vorbereitet
run-launching = Spiel startet
run-waiting = Warte auf das Spiel
# run-waiting-for = Waiting for { $exe }
# run-process-choose = Choose process
# run-process-auto = Auto
# run-process-running = Running
# run-process-none = No programs with a window
run-attaching = Trainer wird geladen
run-stopping = Trainer stoppt
run-stop = Stopp
run-launch = Start mit Trainer
run-attach = Verbinden
run-start-game = Spiel starten
run-start-first = Spiel starten, dann Verbinden
# run-quit-first = Quit Impulse, start the game, then open Impulse beside it
run-running = { $exe } läuft
run-enter = Enter
run-session = Sitzung
run-last-session = Letzte Sitzung
run-active = Aktiv
run-hotkeys = Hotkeys
run-idle = Trainer inaktiv · Mods erst nach dem Start
run-unconfirmed-title = Spiel-Update
run-unconfirmed-body = Der Trainer unterstützt diese Spielversion noch nicht. Manche Mods funktionieren eventuell erst nach einem Trainer-Update. Trotzdem spielen?
run-unconfirmed-skip = Immer spielen
run-ask-cancel = Abbrechen
run-unconfirmed-play = Trotzdem spielen
run-unconfirmed-ask = Bei Spiel-Update fragen
run-unconfirmed-ask-hint = vor dem Start fragen, wenn die Spielversion neuer ist als die vom Trainer unterstützte
run-elevate-title = Spiel läuft als Administrator
run-elevate-body = Impulse muss ebenfalls als Administrator laufen, um sich inklusive Hotkeys und Overlay mit dem Spiel zu verbinden.
run-elevate-restart = Als Administrator neu starten
run-rival-wait = Warte, bis { $app } geschlossen wird
run-rival-close = { $app } schließen
run-rival-elevated = { $app } läuft als Administrator: schließe es selbst und starte dann erneut
run-unstopped = Mods bleiben eventuell aktiv, bis das Spiel neu startet
run-ended = Sitzung beendet: { $why }

## Map

teleport-failed = Teleport fehlgeschlagen: { $why }
map-failed-tag = [ Keine Karte ]
map-failed = Karte nicht verfügbar
map-failed-body = Die Karte konnte nicht geladen werden: { $why }.
map-title = Karte
map-none = Keine interaktive Karte für dieses Spiel
map-link = Karte verknüpfen
map-unlink = Verknüpfung lösen
map-link-title = Karte verknüpfen
map-link-caption = Welcher Eintrag passt zum Spiel?
map-link-empty = Unter diesem Namen gibt es bei keinem Kartenanbieter einen Treffer.
map-refresh = Neu laden
map-tour = Karten-Tour
map-data = Daten
map-download-media = Marker-Medien herunterladen…
map-download-title = Marker-Medien
map-download-region = Diesen Bereich herunterladen…
map-download-whole = Gesamte Karte
map-download-pictures = Vorschauen & Originale
map-download-videos = Videos
map-download-cached = Im Cache
map-download-missing = { $count } nicht verfügbar
map-download-budget = Verfügbar
map-download-estimate = Gesch. Größe
map-download-unknown = Unbekannt
map-download-rate = Geschwindigkeit
map-download-eta = Restzeit
map-download-parallel = Parallele Downloads
map-download-volume = { $size } / ~{ $total }
map-download-speed = { $size }/s
map-download-seconds = ~{ $n } s
map-download-minutes = ~{ $n } min
map-download-hours = ~{ $n } h
map-download-empty = Keine weiteren Marker-Medien zum Herunterladen
map-download-progress = Dateien: { $done } / { $total }
map-download-percent = { $percent }%
map-download-failed = Download fehlgeschlagen: { $count }
map-download-full = Download-Limit erreicht. Prüfe den Cache-Speicher, bevor du fortfährst.
map-download-hint = Lass die Karte geöffnet. Du kannst später fortfahren.
map-import-from = Von { $source } importieren
map-loading-tag = [ Laden ]
map-loading = Karte wird geladen
map-loading-body = Marker und Kartenkacheln werden beim ersten Laden lokal gespeichert.
map-search = Ort, Gruppe oder Stichwort
map-search-in = hier suchen
map-search-key = Ctrl F
map-search-clear = Suche leeren
map-unfinished = Die Karte ist noch in Arbeit: Manche Marker fehlen oder können sich noch ändern.
map-view = Ansicht
map-view-everything = Alles
map-view-nothing = Nichts
map-view-custom = Auswahl
map-view-count = { $view } ({ $count })
map-my-views = Meine Ansichten
map-view-save-current = Aktuelle als Ansicht speichern…
map-view-rename = Umbenennen
map-view-delete = Löschen
map-view-changed = Du hast diese Ansicht geändert
map-view-reset = Zurücksetzen
map-view-update = Aktualisieren
map-view-save-new = Als neu speichern…
map-view-show-only = Nur diese zeigen
map-view-show-all = Alles zeigen
map-view-save = Ansicht speichern
map-view-rename-title = Ansicht umbenennen
map-view-name = Name
map-view-cancel = Abbrechen
map-view-keeps = Was gespeichert wird
map-view-groups = Gruppen auf der Karte
map-view-found = Gefunden-Filter
map-view-all = Alle
map-view-none = Keine
map-view-some = { $names } ({ $shown } von { $all })
map-view-kept = Pro Karte auf diesem PC gespeichert.
map-found = Gefunden
map-found-count = Gefunden
map-found-in = Gefunden · { $group }
map-found-percent = · { $percent }%
map-mark-found = Als gefunden markieren
map-mark-all-found = Alle abhaken
map-clear-found = Gefundene zurücksetzen
map-bulk-mark = { $name } als gefunden markieren?
map-bulk-clear = Gefunden-Markierungen für { $name } zurücksetzen?
map-results-groups = Gruppen
map-results-list = Orte
map-manage-groups = Ausgeblendete und leere Gruppen anzeigen
map-results-only = Nur passende Gruppen anzeigen
map-unfound = Offen
map-back = Zurück zu allen Gruppen
map-on-map = Auf der Karte
map-teleport = Teleport
map-teleportable-only = Nur mit Teleport
map-teleport-here = Teleport hierher
map-teleport-height = Teleport-Höhe
map-teleport-height-hint = Wird zur Höhe von Teleports zu Markern und Punkten der Karte addiert, in Spieleinheiten
map-pin-here = Marker hier setzen
map-pin-shot = Marker hier mit Foto
map-confirm-teleport = Teleport bestätigen
map-delete-pin = Marker löschen
map-delete-pin-hint = Entfernt ihn aus „Meine Marker“
map-confirm-delete = Löschen bestätigen
map-confirm-delete-hint = Zum endgültigen Löschen erneut drücken
map-add-pin = Meinen Marker hier setzen
map-my-pin = Mein Marker
map-my-pins = Meine Marker
# Optional selector: $count
map-pin-name = Mein Marker { $number }
map-name-field = Name des Markers
map-note-field = Notiz
map-no-pins = Per Rechtsklick auf die Karte einen Marker setzen.
map-group = Gruppe
map-group-none = Keine Gruppe
map-group-pick = Gruppe wählen
map-group-search = Gruppe suchen
map-built-in = Integriert
map-my-map = Meine Karte
map-mine = Eigene
map-group-new-in = Neue Gruppe in { $category }…
map-category-new = Neue Kategorie…
map-group-new = Neue Gruppe
map-group-name = Name
map-group-category = Kategorie
map-category-name = Name der neuen Kategorie
map-group-color = Farbe
map-group-color-follows = Wie Kategorie
map-group-cancel = Abbrechen
map-group-save = Gruppe speichern
map-icon = Symbol
map-icon-pick = Symbol wählen
map-icon-search = Symbol suchen
map-icon-default = Standard
map-icon-upload = Hochladen…
map-my-icons = Meine Symbole
map-my-icon = Mein Symbol
map-regions = Regionen
map-layer-regions = Regionen
# Optional selector: $count
map-places = { $count ->
    [one] { $places } Ort
   *[other] { $places } Orte
}
map-no-matches = Keine Treffer. Nach einer Gruppe oder einem kürzeren Begriff suchen.
map-empty-view = Keine Orte passen zu dieser Ansicht.
map-show-more = { $count } weitere anzeigen
map-nearby = Umgebung
map-copy = Kopieren
map-copied = Kopiert
map-hide-group = Alle { $group } auf der Karte ausblenden
map-hide-group-hint = Über das Augensymbol in „Gruppen“ wieder einblenden
map-this-pin = Dieser Marker
map-pin-hide = Diesen Marker ausblenden
map-pin-hide-hint = Nicht auf der Karte und nicht mitgezählt
map-pin-unhide = Diesen Marker zeigen
map-pin-unhide-hint = Wieder auf der Karte und mitgezählt
map-pin-copy = Eigene Kopie erstellen
map-pin-copy-hint = Blendet das Original aus und legt deine Kopie in derselben Gruppe ab
map-add-media = Medien hinzufügen
map-media-remove = Entfernen
map-hidden-pins = Ausgeblendete Marker
map-pin-drag = Alt + Ziehen verschiebt ihn
map-video = Video
map-video-no-av1 = Windows benötigt eine kostenlose Erweiterung für AV1-Videos
map-video-get-av1 = AV1 Video Extension holen
map-photo = Foto
map-layer-labels = Ortsnamen
map-layer-clusters = Nahe Marker bündeln
map-layer-mini-clusters = Auch auf der Minimap
map-layer-rises = Höhen in der Nähe
map-axis-x = X
map-axis-y = Y
map-axis-z = Z
map-open = Karte öffnen
map-sidebar = Seitenleiste umschalten
map-media = Medien
map-follow = Spieler folgen
map-zoom-in = Heranzoomen
map-zoom-out = Herauszoomen
map-layers = Ebenen
map-style = Kartenstil
map-show-on-map = Auf der Karte zeigen
map-player = Spieler
map-player-accent = Theme-Akzent
map-player-size = Größe
map-player-small = Klein
map-player-medium = Mittel
map-player-large = Groß
map-player-shape = Form
map-player-crosshair = Fadenkreuz
map-player-arrow = Pfeil
map-player-dot = Punkt
map-player-cone = Blickkegel
map-player-cone-off = Aus
map-player-cone-short = Kurz
map-player-cone-long = Lang
map-more = Mehr
map-keys-game = Bei aktivem Spiel
map-pin-off = Spiel starten, um deinen Standort zu markieren
map-follow-off = Spiel starten, um zu folgen
map-teleport-off = Spiel starten, um zu teleportieren
map-teleport-no-height = Der Trainer hat deine Höhe noch nicht gemeldet
map-this-spot = Dieser Ort
map-pin-name-new = Mein Marker { $number }
map-teleported = Teleportiert
map-pin-deleted = Marker gelöscht
map-imported = Importiert
map-import-counts = Gefunden { $found } · neue Marker { $added } · aktualisiert { $updated }
map-import-failed = Nicht importiert: { $why }
map-pack-export = Paket exportieren…
map-pack-import = Paket importieren…
map-pack-export-title = Paket exportieren
map-pack-import-title = Paket importieren
map-pack-name = Name
map-pack-author = Autor
map-pack-description = Beschreibung
map-pack-holds = Inhalt
map-pack-counts = Marker { $pins } · Gruppen { $groups } · Kategorien { $categories } · ausgeblendet { $hidden }
map-pack-size = Größe ca. { $size }
map-pack-with-progress = Mit meinem Fortschritt
map-pack-with-views = Mit meinen Ansichten ({ $count })
map-pack-views = Ansichten { $count }
map-pack-take-progress = Mit seinem Fortschritt (fügt nur Gefundene hinzu)
map-pack-save = Exportieren…
map-pack-take = Importieren
map-pack-restore = Wiederherstellen
map-pack-cancel = Abbrechen
map-pack-pick = Paket wählen
map-pack-file = Kartenpaket
map-pack-saved = Paket exportiert
map-pack-not-saved = Nicht exportiert: { $why }
map-pack-taken = Paket importiert
map-pack-restored = Meine Karte wiederhergestellt
map-pack-unreadable = Kein Paket oder beschädigte Datei
map-pack-by = Von { $author } · Revision { $revision }
map-pack-revision = Revision { $revision }
map-pack-elsewhere = Dieses Paket ist für { $map }: öffne diese Karte zum Importieren.
map-pack-own = Deine eigene Karte: „Meine Karte“ wird auf diese Version zurückgesetzt.
map-pack-newer = Aktualisiert dein vorhandenes Paket (Revision { $revision }).
map-pack-older = Älter als dein vorhandenes Paket (Revision { $revision }).
map-pack-same = Du hast diese Revision bereits.
map-pack-remove = Paket entfernen
map-pack-remove-again = Zum Entfernen erneut drücken
map-pack-not-removed = Nicht entfernt: { $why }
map-pack-pin-copy-hint = Frei bearbeitbar; dieser Marker bleibt im Paket
map-pin-show-anyway = Trotzdem zeigen
map-pin-show-anyway-hint = Wieder auf der Karte, obwohl ein Paket ihn ausblendet
map-pin-hidden-by = Ausgeblendet von { $who }
map-hidden-by-you = dir
map-actions = Aktionen
map-group-new-here = Neue Gruppe hier…
map-show-all = Alle zeigen
map-hide-all = Alle ausblenden
map-group-show = Auf der Karte zeigen
map-group-hide = Auf der Karte ausblenden
map-mark-unfound = Als nicht gefunden markieren
map-group-edit = Gruppe bearbeiten…
map-group-edit-title = Gruppe bearbeiten
map-group-delete = Gruppe löschen…
map-group-delete-title = Gruppe löschen
map-group-delete-ask = { $name } löschen? Die Marker bleiben unter „Meine Marker“ erhalten.
map-category-edit = Kategorie bearbeiten…
map-category-new-title = Neue Kategorie
map-category-edit-title = Kategorie bearbeiten
map-category-save = Kategorie speichern
map-category-delete = Kategorie löschen…
map-category-delete-title = Kategorie löschen
map-category-delete-ask = { $name } samt Gruppen löschen? Alle Marker bleiben unter „Meine Marker“ erhalten.
map-pin-delete = Marker löschen…
map-pin-delete-ask = { $name } endgültig löschen?
map-delete = Löschen
map-pack-turn-on = Einschalten
map-pack-turn-off = Ausschalten
map-pack-remove-menu = Paket entfernen…
map-pack-remove-ask = { $name } entfernen? Was du bei den Markern als gefunden markiert hast, bleibt erhalten.
map-pack-remove-yes = Entfernen
map-fold-all = Alle zuklappen
map-unfold-all = Alle aufklappen
map-new = Neu
map-list-which = Welche Marker
map-list-all = Alle
map-list-from-packs = Aus Paketen
map-pack-details = Details…
map-pack-compare = Auf der Karte vergleichen
map-compare-original = Original
map-compare-with-packs = Mit Paketen
map-pack-changes = Änderungen in diesem Paket
map-pack-added = Hinzugefügt
map-pack-hidden = Ausgeblendet
map-pack-replaced = Durch eigene Kopien ersetzt
map-pack-files = Dateien
map-pack-in-group = { $category } / { $group }
map-pack-groups-pins = { $groups ->
    [one] 1 Gruppe
   *[other] { $groups } Gruppen
} · { $pins ->
    [one] 1 Marker
   *[other] { $pins } Marker
}
map-pack-pins = { $count ->
    [one] 1 Marker
   *[other] { $count } Marker
}
map-pack-files-count = { $icons ->
    [one] 1 Symbol
   *[other] { $icons } Symbole
} · { $media ->
    [one] 1 Mediendatei
   *[other] { $media } Mediendateien
}
map-with-key = { $name } ({ $key })
map-keys-map = Auf der Karte
map-find = Suchen
map-sidebar-key = Ctrl B
map-follow-key = F
map-found-key = M
map-teleport-key = T
map-media-turn = Medien wechseln
map-media-turn-key = Shift ← →
map-turn = Karte drehen
map-turn-key = Q E · Ctrl oder Mausrad ziehen
map-north = Norden oben
map-north-key = N
map-route-track = Marker verfolgen
map-route-track-key = R
map-route-stop-tracking = Verfolgung beenden
map-route-next = Nächster offener
map-route-nearest = Nächsten offenen verfolgen
map-sort = Sortieren
map-sort-default = Standard
map-sort-nearest = Nächste zuerst
map-route-stop = Beenden
map-route-off = Spiel starten, um zu verfolgen.
map-route-waiting = Warte auf deine Position
map-side-n = N
map-side-ne = NO
map-side-e = O
map-side-se = SO
map-side-s = S
map-side-sw = SW
map-side-w = W
map-side-nw = NW

## Overlay

overlay-dock-mods = Mods
overlay-dock-map = Karte
overlay-dock-session = Sitzung
overlay-dock-minimap = Minimap
overlay-dock-nearby = In der Nähe
overlay-dock-toasts = Benachrichtigungen
overlay-dock-full = Vollbild
overlay-dock-restore = Vollbild beenden
overlay-nearby-sample-name = Beispiel-Marker
overlay-nearby-sample-group = Seine Gruppe
overlay-nearby-sample-note = Hier steht die Beschreibung des Markers, maximal zwei Zeilen.
overlay-nearby-picture = Bild anzeigen
overlay-nearby-description = Beschreibung anzeigen
overlay-nearby-hotkey = Hotkeys anzeigen
overlay-nearby-hide-after = Popup ausblenden nach
overlay-nearby-never = Nie
overlay-nearby-seconds = { $n } s
overlay-nearby-radius = Radius
overlay-nearby-metres = ~{ $n } m
overlay-minimap-tag = [ Minimap ]
overlay-no-live-map = Keine Live-Karte
overlay-no-live-map-hint = Die Minimap folgt der Spielfigur, wenn das Spiel eine Karte hat und der aktive Trainer die Position erkennen kann.
overlay-ready = Overlay bereit
overlay-ready-open = Drücken zum Öffnen
overlay-found-detail = { $group }, { $name }
overlay-pin-saved = Marker gespeichert
overlay-toasts-show-for = Anzeigedauer
overlay-toasts-sample-map = Beispielkarte
overlay-mods-numbers = Nummern anzeigen
overlay-mods-hotkeys = Hotkeys anzeigen
overlay-mode = Modus
overlay-mode-hint = im Spiel wird das Overlay direkt ins Bild des Spiels gezeichnet, wo das Spiel es zulässt, und das Spiel behält den Fokus
overlay-mode-over = Über dem Spiel
overlay-mode-in-game = Im Spiel
overlay-unavailable = In-Game-Overlay nicht verfügbar
overlay-unavailable-body = Das In-Game-Overlay scheint für dieses Spiel unter Proton nicht verfügbar zu sein. Nutze stattdessen das Remote-Panel: auf dem Handy oder im Browser des Steam-Overlays (Shift+Tab).
overlay-unavailable-off = Overlay für dieses Spiel deaktivieren
overlay-unavailable-ok = OK
overlay-hotkey = Hotkey
overlay-hotkey-hint = Mindestens eine Taste aus Ctrl, Shift, Alt und Win plus eine weitere Taste. Die Kombination darf nicht schon in anderen Apps oder Mods belegt sein. Sie wirkt nur bei aktivem Spielfenster.
overlay-minimap-hotkey = Minimap-Hotkey
overlay-minimap-hotkey-hint = blendet die Minimap ein oder aus, nur bei aktivem Spielfenster
overlay-zoom-in-hotkey = Minimap-Zoom +
overlay-zoom-in-hotkey-hint = zoomt auf der Minimap rein, nur bei aktivem Spielfenster
overlay-zoom-out-hotkey = Minimap-Zoom −
overlay-zoom-out-hotkey-hint = zoomt auf der Minimap raus, nur bei aktivem Spielfenster
overlay-mark-nearby-hotkey = Nahen Marker als gefunden markieren
overlay-mark-nearby-hotkey-hint = markiert den nahen Marker als gefunden
overlay-show-nearby-hotkey = Nahen Marker auf Karte zeigen
overlay-show-nearby-hotkey-hint = öffnet die Overlay-Karte beim nahen Marker
overlay-teleport-nearby-hotkey = Zum nahen Marker teleportieren
overlay-teleport-nearby-hotkey-hint = teleportiert dich zum nahen Marker, sofern der Trainer das unterstützt
overlay-teleport-back-hotkey = Zurückteleportieren
overlay-teleport-back-hotkey-hint = bringt dich zur Position vor dem letzten Teleport zurück
overlay-track-next-hotkey = Nächsten offenen verfolgen
overlay-track-next-hotkey-hint = verfolgt den nächsten offenen Marker und wechselt bei jedem Druck weiter
overlay-dock-tracking = Verfolgung
overlay-tracking-sample = Wähle bei einem Marker „Marker verfolgen“, um ihm hier zu folgen
overlay-teleported-back = Vorherige Position
overlay-back = Zurück
overlay-settings = Overlay-Einstellungen
overlay-heading-up = Minimap dreht sich mit
overlay-minimap-nearby = Nahen Marker hervorheben
overlay-exclusive-title = Exklusives Vollbild
overlay-exclusive-body = Im exklusiven Vollbild kann es sein, dass das Overlay nicht erscheint oder sich das Spiel minimiert. Am besten in den Videoeinstellungen des Spiels auf „Randloses Fenster“ umstellen.
overlay-exclusive-chip = Exklusives Vollbild · auf randlos wechseln
overlay-exclusive-skip = Nicht mehr zeigen
overlay-exclusive-ok = OK
overlay-exclusive-ask-hint = nachfragen, wenn das Overlay über einem Spiel im exklusiven Vollbild geöffnet wird.

## Settings

settings = Einstellungen
settings-find = Einstellungen suchen
settings-find-none = Keine passende Einstellung
settings-appearance = Design
settings-sources = Quellen
settings-overlay = Overlay
settings-hotkeys = Hotkeys
settings-app = App
settings-resources = Speicher
settings-sync = Sync
settings-plugins = Plugins
settings-about = Info
sources-engines = Engines
sources-folders = Ordner
sources-off-kept = Beim Ausschalten verschwindet eine Engine bei allen Spielen. Deine Daten dafür bleiben erhalten, falls du sie wieder einschaltest.
sources-last-on = Eine Engine muss aktiv bleiben
sources-held = Zuerst die Sitzung stoppen
accent = Akzent
accent-hint = Hebt Auswahl und aktive Steuerelemente hervor
sidebar = Seitenleiste
sidebar-hint = was in der Spieleliste vor dem Titel steht
sidebar-number = Nummer
sidebar-thumbnail = Vorschau
badges = Badges
badges-hint = Trainer eines Spiels, wenn zwei Engines aktiv sind
badges-text = Text
badges-dots = Punkte
badges-hidden = Ausgeblendet
panels = Layout
panels-hint = Karte und Sitzung über den Mods oder daneben
panels-top = Oben
panels-side = Daneben
banner = Spielbanner
banner-hint = Das Spielbild hinter dem Titel
language = Sprache
language-hint = Anzeigesprache von Impulse
language-system = System
language-option = { $name } ({ $percent }%)
language-override = Überschrieben
language-folder = Ordner öffnen
language-folder-tip = Öffnet den Ordner mit den Übersetzungsdateien
language-export = Exportieren
language-export-tip = Schreibt die Sprachdatei zum Ergänzen fehlender Übersetzungen, ohne Vorhandenes zu überschreiben
language-reload = Neu laden
language-reload-tip = Lädt Übersetzungsdateien von der Festplatte neu
close-to-tray = In den Tray
close-to-tray-hint = Beim Schließen läuft Impulse im Tray weiter. Beenden über das Tray-Symbol.
hide-from-capture = In Aufnahmen ausblenden
hide-from-capture-hint = Das Impulse-Fenster bleibt in Screenshots, Aufnahmen und Streams ausgeblendet.
hide-from-capture-inside = Blendet nur das Fenster aus: Das In-Game-Overlay wird weiterhin aufgenommen.
proxy = Proxy
proxy-hint = für Downloads, Updates und Google Drive; leer nutzt die Systemeinstellung
proxy-placeholder = Host:Port
proxy-refused = Keine gültige Proxy-Adresse: Die letzte bleibt aktiv
folder-path = Pfad zum Ordner
folder-select = Ordner wählen
folder-choices = Gefundene Ordner
settings-sounds = Töne
sounds-toggle-on = Einschalten
sounds-toggle-on-hint = ein ansteigender Ton beim Einschalten eines Mods
sounds-toggle-off = Ausschalten
sounds-toggle-off-hint = ein abfallender Ton beim Ausschalten eines Mods
sounds-slider = Regler
sounds-slider-hint = ein kurzes Ticken bei jeder Reglerstufe, auch beim Ziehen
sounds-number = Zahlen
sounds-number-hint = ein kurzes Ticken, wenn sich ein Wert ändert
sounds-button = Buttons
sounds-button-hint = ein Klick, wenn ein Mod per Button ausgeführt wird
sounds-selection = Auswahl
sounds-selection-hint = ein Ton beim Wechsel zu einer anderen Option
sounds-rejected = Mod nicht angewendet
sounds-rejected-hint = ein Ton, wenn der Trainer eine Änderung ablehnt
sounds-listen = Anhören
sounds-choose = Stattdessen eine WAV-Datei wählen
sounds-reset = Standardton wiederherstellen
sounds-refused = keine WAV-Datei oder größer als 1 MB
sounds-prompt = WAV-Datei wählen

## Look

look-preset = Vorlagen
look-preset-hint = Design laden oder speichern
look-preset-default = Standard
look-preset-oled = Standard-OLED
look-preset-web = Web
look-preset-winter = Neujahr
look-name = Name
look-save = Speichern
look-rename = Umbenennen
look-delete = Löschen
look-refused-name = Gib einen Namen ein
look-refused-full = Zu viele gespeicherte Designs: lösche eins
look-refused-big = Zu groß zum Speichern
look-accent-auto = Auto
look-mode = Modus
look-mode-hint = Dunkel oder hell
look-mode-dark = Dunkel
look-mode-light = Hell
look-style = Stil
look-style-hint = Weich oder mit HUD-Großbuchstaben und Rahmen
look-style-soft = Weich
look-style-hud = HUD
look-surface = Fläche
look-surface-hint = Wie Panels auf der Seite liegen
look-surface-flat = Flach
look-surface-subtle = Dezent
look-surface-glass = Glas
look-stage = Hintergrund
look-stage-hint = Was hinter allem liegt
look-stage-plain = Schlicht
look-stage-clean = Glatt
look-stage-noisy = Körnig
look-stage-grid = Raster
look-stage-image = Bild
look-stage-video = Video
look-stage-snow = Schnee
look-media = Datei
look-media-none = Keine Datei
look-media-choose = Datei wählen
look-blur = Unschärfe
look-blur-hint = Über dem Bild, in px
look-fps = Max. FPS
look-fps-hint = Bilder pro Sekunde für das Video
look-dim = Abdunklung
look-dim-hint = Wie stark die Seitenfarbe es überdeckt
look-density = Dichte
look-density-hint = Wie viel Platz ein Element einnimmt
look-density-compact = Kompakt
look-density-comfortable = Komfortabel
look-density-spacious = Großzügig
look-motion = Bewegung
look-motion-hint = Wie viel sich auf der Oberfläche bewegt
look-motion-none = Keine
look-motion-reduced = Reduziert
look-motion-full = Voll
look-smooth = Weiches Scrollen
look-smooth-hint = Sanftes Scrollen per Mausrad bei Bewegung „Voll“ (0 = Aus)
look-theme = Theme
look-layout = Layout
look-color = Farbe
look-details = Details
look-advanced = Erweitert
look-lightness = Akzent-Helligkeit
look-lightness-hint = Wie hell die gewählte Farbe ist
look-chroma = Akzent-Sättigung
look-chroma-hint = Wie kräftig sie ist
look-hue = Akzent-Farbton
look-hue-hint = Position auf dem Farbkreis
look-contrast = Kontrast
look-contrast-hint = Wie stark sich Text und Linien abheben
look-ground = Grundton
look-ground-hint = Die Helligkeit der Seite
look-lift = Abhebung
look-lift-hint = Wie stark sich Panels von der Seite abheben
look-pop-lift = Popover-Abhebung
look-pop-lift-hint = Dasselbe für Menüs und Dialoge
look-tint = Färbung
look-tint-hint = Der Akzentton in den Grautönen
look-veil = Schleier
look-veil-hint = Eigene Farbe über dem Hintergrund
look-frost = Frost
look-frost-hint = Die Unschärfe dahinter, in px
look-pop-veil = Popover-Schleier
look-pop-veil-hint = Dasselbe für Menüs und Dialoge
look-pop-frost = Popover-Frost
look-pop-frost-hint = Und deren Unschärfe
look-lens = Linse
look-lens-hint = Wie stark der Rand den Hintergrund bricht
look-radius = Eckenradius
look-radius-hint = Wie rund die Ecken sind, in px
look-text = Textgröße
look-text-hint = Fließtext, in px
look-nose = Spitze
look-nose-hint = Ein Popover zeigt auf sein Ziel
look-font = UI-Schriftart
look-mono = Monospace-Schriftart
look-font-default = Standard
look-font-list = Installierte Schriftarten
look-colors = Farben
look-colors-hint = #RRGGBB, leer zum Ableiten
look-color-page = Seite
look-color-text = Text
look-color-success = Erfolg
look-color-warning = Warnung
look-color-danger = Gefahr
look-color-info = Info
look-color-unset = Abgeleitet
look-file = Theme-Datei
look-file-hint = Das Design als JSON
look-copy = JSON kopieren
look-paste = JSON einfügen
look-reset = Zurücksetzen

## Remote

remote = Remote-Panel
remote-open = Remote-Panel: Impulse vom Handy aus steuern
remote-switch = Handyzugriff
remote-hint = Impulse über ein Handy im selben Netzwerk steuern
remote-map-media = Kartenfotos teilen
remote-map-media-hint = gekoppelte Geräte sehen Fotos an eigenen und Paket-Markern
remote-address = Adresse
remote-address-hint = QR-Code mit der Handykamera scannen. Er ist nur einmal gültig und wird alle fünf Minuten erneuert.
remote-copy-link = Kopplungslink kopieren
remote-failed = keine nutzbare Netzwerkadresse gefunden
remote-network = Netzwerk
remote-network-hint = in dem sich auch das Handy befindet
remote-network-auto = Automatisch
remote-network-auto-on = Automatisch ({ $network })
remote-network-adapter = { $adapter } · { $address }
remote-network-lost = Auf diesem PC gerade nicht verfügbar
remote-network-lost-on = Auf diesem PC gerade nicht verfügbar: läuft über { $network }
remote-devices = Geräte
remote-devices-hint = gekoppelte Handys und Browser; beim Entkoppeln endet der Zugriff sofort
remote-no-devices = noch kein Gerät
remote-device = Gerät { $number }
# $client: the app or browser it paired through, by its own name (Chrome, Impulse).
remote-device-via = { $client } · Gerät { $number }
remote-unknown-device = Browser
remote-revoke = Entkoppeln
remote-trust = Unverschlüsseltes HTTP: Andere im selben Netzwerk können mitlesen. Nur in vertrauenswürdigen Netzwerken nutzen.
remote-blocked = Windows-Firewall blockiert Handys
remote-blocked-body = Impulse in privaten Netzwerken zulassen: Windows fragt nach Administratorrechten.
remote-allow = In Firewall zulassen
remote-allowing = Warte auf Windows
remote-allow-failed = Die Firewall-Regel wurde nicht hinzugefügt: Details im Log.
remote-public = Dieses Netzwerk ist öffentlich
remote-public-body = Windows blockiert Handys in öffentlichen Netzwerken: stelle es auf „Privat“, wenn du ihm vertraust.
remote-network-settings = Netzwerkeinstellungen
remote-app = Impulse für Android
remote-app-body = Scannt den Code und hält den Bildschirm aktiv
remote-app-get = App holen
remote-tips = Wenn sich das Handy nicht verbindet
remote-tip-network = Das Handy muss im selben Netzwerk wie der PC sein. Mobilfunk, Gast-WLAN oder VPN funktionieren dafür nicht.
remote-tip-firewall = Die Windows-Firewall kann Impulse ohne Nachfrage blockieren, besonders in öffentlichen Netzwerken. Das Netzwerkprofil auf „Privat“ umstellen oder eine Ausnahme für Impulse hinzufügen: Windows-Sicherheit > Firewall- & Netzwerkschutz > App durch die Firewall zulassen.
remote-tip-isolation = Manche Router trennen Geräte im WLAN voneinander (AP- oder Client-Isolation). Die Einstellung im Router abschalten oder ein anderes Netzwerk nutzen.
remote-tip-tailscale = Bei Tailscale auf beiden Geräten die Tailscale-Adresse unter „Netzwerk“ wählen.
remote-note-changed = Die Liste hat sich geändert. Bitte noch mal versuchen.
remote-note-not-live = Zuerst das Spiel starten.
remote-note-busy = Es läuft schon eine andere Sitzung oder der Trainer ist noch nicht verfügbar.
remote-start-busy = Es läuft bereits eine andere Sitzung.
remote-start-not-installed = Auf diesem PC nicht installiert.
remote-start-no-trainer = Der Trainer ist noch nicht geladen.
remote-start-not-running = Starte zuerst das Spiel auf dem PC.
remote-run-ended = Sitzung beendet: { $why }. Mods bleiben eventuell aktiv, bis das Spiel neu startet.

## Plugins

plugins-install = Installieren
plugins-install-hint = einen Ordner oder eine .zip mit manifest.json wählen und vor der Installation die Zugriffe bestätigen
plugins-folder = Ordner
plugins-zip = ZIP
plugins-pick-folder = Plugin-Ordner wählen
plugins-pick-zip = ZIP-Datei des Plugins wählen
plugins-none = kein Plugin installiert
plugins-approve-title = { $name } { $version } installieren?
plugins-replaces = ersetzt Version { $version }
plugins-hosts = Lädt von
plugins-links = Links zu
plugins-no-hosts = keine
plugins-new = Neu
plugins-sandbox = Das Plugin läuft in einer Sandbox und darf nur auf die aufgeführten Domains zugreifen. Nur vertrauenswürdige Plugins installieren.
plugins-approve = Zulassen
plugins-cancel = Abbrechen
plugins-version = Version { $version }, belegt { $size }
plugins-remove = Entfernen
plugins-value = Wert

## Resources

media-pictures = Bilder
media-pictures-hint = Bilder zu Spielen und Markern
media-tiles = Kartenkacheln
media-tiles-hint = Kartenhintergründe aus bisher geöffneten Karten
media-videos = Videos
media-videos-hint = Videos zu Markern
resources-reading = Speicherbelegung …
resources-in-use = Belegt
resources-in-use-hint = alles, was Impulse auf diesem PC speichert
resources-clear = Leeren
resources-on-restart = Beim Neustart
resources-clears-on-restart = Leerung beim Neustart
resources-clear-caches = Alle Caches leeren
resources-clear-caches-hint = eigene Daten bleiben erhalten
resources-clear-all = Alles leeren
resources-limit = Medienlimit
resources-limit-hint = Wird das Limit überschritten, löscht Impulse zuerst die am längsten nicht genutzten Mediendateien.
resources-limit-500m = 500 MB
resources-limit-1g = 1 GB
resources-limit-2g = 2 GB
resources-limit-5g = 5 GB
resources-limit-10g = 10 GB
resources-limit-none = Ohne
resources-kept = Eigene Daten
resources-progress = Kartenfortschritt
resources-progress-hint = gefundene und eigene Marker
resources-synced = synchronisiert
resources-hotkeys = Hotkeys
resources-hotkeys-hint = gespeicherte Tastenbelegungen
resources-logs = Logs
resources-logs-hint = bis zu zwei Dateien, einsehbar unter Log
resources-reset = Zurücksetzen
resources-reset-title = Hotkeys zurücksetzen
resources-reset-ask = Alle selbst belegten Tasten werden auf die Standardtasten des Trainers zurückgesetzt.
resources-data-folder = Datenordner
resources-open = Öffnen
resources-map-delete = Löschen
resources-map-shown = Auf dem Bildschirm
resources-delete-title = Kartendaten löschen?
resources-delete-ask = { $name }: Deine Funde, Marker, Gruppen und Pakete werden von diesem PC entfernt.
resources-unused = Ungenutzte Bilder und Clips
resources-unused-hint = von keinem Marker verwendet
resources-clean-up = Bereinigen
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
log-filter = Log filtern
log-follow = Mitscrollen
log-copy-all = Alle kopieren
log-copy = Kopieren ({ $count })
log-copied = Kopiert
log-clear = Leeren
log-folder = Ordner
log-detail-empty = Zeile anklicken: Eintrag lesen und Text markieren

## About

about-version = Version { $version }
about-tagline = Kostenlos und Open Source
about-intro = Impulse wird von einer einzelnen Person in der Freizeit entwickelt. Es ist kostenlos und quelloffen. Ein Stern, ein Fehlerbericht oder ein Kaffee halten das Projekt am Laufen.
about-github = GitHub
about-github-hint = Code lesen, Releases verfolgen und mit einem Stern helfen, dass andere es finden.
about-star = Stern
about-discord = Discord
about-discord-hint = Fragen stellen, ein Spiel oder eine Funktion vorschlagen, mit anderen Nutzern plaudern.
about-join = Beitreten
about-bug = Fehler gefunden?
about-bug-hint = ein Issue eröffnen: was passiert ist und was erwartet wurde. Das Log in der Statusleiste hilft dabei.
about-report = Melden
about-support = Impulse unterstützen
about-support-hint = kostenlos und quelloffen; ein Kaffee bezahlt die Zeit, die in jedes Update fließt.
about-coffee = Kaffee spenden
about-contact = Kontakt
about-contact-hint = für alles andere oder etwas Privates: { $address }
about-email = E-Mail
alpha = Alpha
plugins-alpha-hint = Plugins sind experimentell. Das Format kann sich ändern, und ein Plugin kann nach einem Update nicht mehr funktionieren.

## Updates

update-title = Updates
update-state-idle = Version { $version }
update-state-current = die neueste Version ist installiert: { $version }
update-state-checking = Suche nach Updates...
update-state-available = Version { $version } ist verfügbar
update-state-available-unreached = Version { $version } ist verfügbar, aber der Release-Feed war nicht erreichbar
update-state-downloading = { $version } wird heruntergeladen...
update-state-ready = { $version } ist bereit: Impulse neu starten, um sie zu installieren
update-check-failed = der Release-Feed ist nicht erreichbar
update-install-failed = das Update konnte nicht installiert werden
update-check = Jetzt prüfen
update-changelog = Änderungen
update-channel = Update-Kanal
update-channel-hint = Vorabversionen kommen früher und können instabil sein; der Wechsel zurück zu Stabil installiert nie eine ältere Version
update-channel-stable = Stabil
update-channel-pre = Vorabversion
update-auto = Nach Updates suchen
update-auto-hint = beim Start und alle paar Stunden; abgerufen wird nur die Release-Liste, über dich wird nichts gesendet
update-title-available = Update verfügbar
update-title-new = Neu in { $version }
update-from-to = von { $current } auf { $latest }
update-later = Später
update-restart = Jetzt neu starten
update-close = Schließen
update-busy = ein Trainer läuft: das Update wird installiert, sobald Impulse beendet wird
update-no-notes = keine Versionshinweise
update-chip-available = Update { $version }
update-chip-downloading = Lädt...
update-ask-title = Für das Update auf { $version } neu starten?
update-ask = Sonst wird es installiert, sobald du Impulse beendest.
update-changelog-hint = was sich in jeder Version geändert hat
update-open = Öffnen

## Help

help = Hilfe
help-filter = Hilfe durchsuchen
help-tour = Tour
help-start = Starten
help-no-match = Keine Treffer: frag auf Discord nach
tour-next = Weiter
tour-done = Fertig
tour-back = Zurück
tour-skip = Schritt überspringen
tour-exit = Tour beenden
tour-missing = Nicht auf dem Bildschirm sichtbar: überspringe diesen Schritt oder beende die Tour.
tour-onboarding-title = Erste Schritte
tour-onboarding-keywords = start anfang grundlagen überblick wo tour willkommen einstieg
tour-onboarding-search = Finde hier jedes Spiel mit Trainer, oder drücke überall Ctrl K.
tour-onboarding-search-own = Finde deine Spiele hier oder drücke überall Ctrl K.
tour-onboarding-add = Fehlt ein Spiel in der Liste? Füge es hier über die .exe-Datei hinzu.
tour-onboarding-links = Komm auf unseren Discord für Neuigkeiten, melde Fehler auf GitHub oder unterstütze Impulse als Sponsor.
tour-onboarding-log = Etwas ist schiefgelaufen? Das Log hier zeigt warum. Bitte hänge es an, wenn du ein Issue eröffnest.
tour-onboarding-hotkey = Klicke auf eine Taste, um sie zu belegen. Das Tastatursymbol öffnet weitere Belegungen.
tour-onboarding-hotkeys = Hotkeys funktionieren, während ein Spiel läuft. Rechtsklick auf eine Taste öffnet Optionen.
tour-onboarding-settings = Öffne die Einstellungen, um Overlay, Hotkeys, Töne, Sprache und Aussehen von Impulse anzupassen.
tour-onboarding-remote = Steuere deine Mods vom Handy oder über den Webbrowser im Steam-Overlay.
tour-onboarding-help = Kommst du nicht weiter? Touren und Antworten findest du hier, und auch mit F1.
tour-map-title = Die Karte
tour-map-view = Wähle hier aus, was die Karte zeigt, oder speichere deine gesetzten Filter als Ansicht, um sie mit einem Klick wieder aufzurufen. Pakete können eigene Ansichten mitbringen.
tour-map-menus = Rechtsklicke auf eine Zeile, um nur diese Gruppe zu zeigen, alle ihre Marker als gefunden zu markieren oder eine eigene Gruppe zu bearbeiten. Rechtsklicke auf die Karte, um dort einen eigenen Marker zu setzen oder dich dorthin zu teleportieren, wenn der Trainer es kann.
tour-map-layers = Ändere den Kartenstil und wähle, was angezeigt wird.
tour-map-more = Dieses Menü enthält Marker an deiner Position, Pakete und die Tasten der Karte. Öffne es, um fortzufahren.
tour-map-pin-here = Setze im laufenden Spiel einen Marker genau dort, wo du stehst, auf Wunsch mit Screenshot. Für beides gibt es Hotkeys, die auch im Spiel funktionieren.
tour-map-packs = Ist die Karte veraltet oder fehlen Kleinigkeiten? Ein Paket von anderen Spielern fügt neue Marker hinzu, blendet entfernte aus und korrigiert verschobene Positionen. Importiere hier ein Paket oder exportiere dein eigenes zum Teilen. Du kannst jedes Paket jederzeit abschalten; deine eigenen Marker bleiben unverändert.
tour-map-again = Du kannst diese Tour jederzeit hier erneut starten.
answer-missing-game-title = Mein Spiel steht nicht in der Liste
answer-missing-game-body = Impulse listet die Spiele auf, die deine Launcher kennen. Ist ein Spiel woanders installiert, klicke auf „+ Spiel“ und wähle seine .exe-Datei.
answer-missing-game-keywords = nicht gefunden fehlt liste hinzufügen exe ausführbar datei erkennen installiert
answer-hotkeys-title = Hotkeys reagieren nicht
answer-hotkeys-body = Hotkeys funktionieren, während ein Trainer läuft. Prüfe unter Einstellungen > Hotkeys, ob sie aktiviert sind; „Im Spiel“ reagiert nur, wenn das Spielfenster aktiv ist.
answer-hotkeys-keywords = hotkeys tasten tastatur funktioniert nicht geht nicht
answer-overlay-title = Das Overlay wird nicht angezeigt
answer-overlay-body = Im exklusiven Vollbild wird das Overlay eventuell nicht angezeigt: stelle das Spiel auf „Randloses Fenster“ um. In den Spieloptionen (⋯) schaltest du das Overlay zwischen „Im Spiel“ und „Über dem Spiel“ um.
answer-overlay-keywords = overlay hud nicht sichtbar vollbild exklusiv randlos fenster

## Wand

wand-store-maps = Karten
wand-store-maps-hint = Marker, Regionen und Symbole
wand-store-catalog = Katalog
wand-store-catalog-hint = Spiele und Kontoname
wand-store-trainers = Trainer
wand-store-trainers-hint = Cheatlisten
wand-store-trainer-files = Trainerdateien
wand-store-trainer-files-hint = Trainer-DLLs vom CDN
wand-store-browser = Browser
wand-store-browser-hint = WebView2-Cache
wand-engine = Wand-Trainer
wand-mod-broken = Dieser Mod ist für diesen Trainer als defekt markiert.
wand-engine-hint = Trainer aus dem Wand-Katalog, ausgeführt über die Wand-Runtime. Benötigt dein Wand-Konto und die zugehörigen Komponenten.
wand-engine-tag = Wand
wand-engine-about = Trainer aus dem Wand-Katalog für Tausende Spiele, mit Versionshinweisen, Prüfung deiner Spielversion, Karten mit deinem Standort und dem In-Game-Overlay.
wand-engine-needs-account = dein Wand-Konto
wand-engine-needs-parts = Wands Komponenten, werden beim Klick auf „Herunterladen“ geladen
wand-folder = Wand-Ordner
wand-folder-hint = aus diesem Ordner lädt Impulse die Trainerdateien
wand-folder-empty = keine Trainerdateien von Wand in diesem Ordner
wand-folder-unset = die Trainerdateien von Wand fehlen
wand-part-files = Trainerdateien
wand-part-files-site = Wand von der Website installieren und dort anmelden (empfohlen)
wand-part-files-about = Wands Dateien zum Ausführen von Trainern, ca. 70 MB
wand-part-browser = WebView2 Runtime
wand-part-browser-about = Microsofts Browser für die Anmeldung, ca. 300 MB
tables-name = Cheat-Tabellen
tables-kind = Cheat-Engine-Tabelle
tables-kind-about = Eine Tabelle ist eine .CT-Datei, die Spieler teilen. Dein eigenes Cheat Engine führt sie im Hintergrund aus; sie passt eventuell nicht zu jeder Spielversion.
tables-kind-off = „Aus“ stellt den Spielcode wieder her, nicht Werte, die ein Mod geschrieben hat
tables-engine = CE-Tabellen
tables-engine-hint = Tabellen, die du importierst oder die über Plugins kommen, ausgeführt von deinem eigenen Cheat Engine im Hintergrund. Erfordert ein installiertes Cheat Engine.
tables-engine-tag = CE
tables-engine-about = Geteilte Spielertabellen (.CT-Dateien) für Spiele ohne Katalog-Support oder bessere Trainer. Dein eigenes Cheat Engine führt sie im Hintergrund aus.
tables-engine-needs-install = Cheat Engine, von dir installiert
tables-engine-needs-tables = selbst heruntergeladene Tabellen oder ein Plugin dafür
tables-folder = Cheat-Engine-Ordner
tables-folder-hint = von hier wird Cheat Engine für Cheat-Tabellen kopiert
tables-folder-empty = kein Cheat Engine in diesem Ordner
tables-folder-ours = das ist die eigene Kopie von Impulse, wähle den Installationsordner von Cheat Engine
tables-folder-old = Cheat Engine { $version } ist zu alt, Tabellen brauchen { $oldest } oder neuer
tables-part-about = führt Cheat-Tabellen aus, ca. 90 MB
tables-part-site = Von der Website des Entwicklers herunterladen
tables-read-failed = Cheat Engine konnte diese Tabelle nicht lesen
tables-start-failed = Cheat Engine ist nicht gestartet
tables-get-changed = das heruntergeladene Installationsprogramm ist nicht das von Cheat Engine, das Impulse kennt
tables-get-unfinished = das Cheat-Engine-Installationsprogramm wurde nicht abgeschlossen
tables-not-a-table = keine Cheat-Engine-Tabelle
tables-step-checked = Datei geprüft
tables-step-checked-detail = eine Cheat-Engine-Tabelle, { $count ->
    [one] { $count } Eintrag
   *[other] { $count } Einträge
}
tables-step-copying = Cheat Engine wird für Impulse kopiert
tables-step-copying-detail = nur einmalig beim ersten Mal
tables-step-reading = Tabelle wird gelesen
tables-step-reading-detail = dauert etwa eine Sekunde
tables-taken = Diese Datei ist bereits die Tabelle { $name }
tables-changed = Diese Tabelle hat sich geändert, seit die Datei geprüft wurde
tables-ce-closed = Cheat Engine wurde geschlossen
tables-set-refused = Die Tabelle passt eventuell nicht zu dieser Spielversion
tables-unreached = Noch nicht erreicht: spiele weiter und versuche es erneut
tables-text-long = { $count ->
    [one] Höchstens 1 Zeichen
   *[other] Höchstens { $count } Zeichen
}
tables-bytes-long = { $count ->
    [one] Höchstens 1 Byte
   *[other] Höchstens { $count } Bytes
}
tables-bytes-bad = Hex-Bytes, z. B. 90 90 ??
tables-ungrouped = Allgemeines
tables-freeze = Einfrieren
tables-unsupported-lua = Lua
tables-unsupported-other = ein anderer Typ
tables-lua-about = { $count ->
    [one] Ein Eintrag in { $name } führt Lua aus
   *[other] { $count } Einträge in { $name } führen Lua aus
}. Lua kann auf diesem PC alles tun, was du auch kannst. Vertraue dieser Tabelle nur, wenn du ihrer Quelle vertraust.
tables-lua-about-start = { $count ->
    [0] { $name } führt beim Start Lua aus
    [one] { $name } führt beim Start Lua aus, ebenso ein Eintrag
   *[other] { $name } führt beim Start Lua aus, ebenso { $count } Einträge
}. Lua kann auf diesem PC alles tun, was du auch kannst. Vertraue dieser Tabelle nur, wenn du ihrer Quelle vertraust.
tables-trust-changed = Diese Tabelle hat sich inzwischen geändert
wand-files-unsigned = eine heruntergeladene Datei ist nicht von WeMod signiert
wand-browser-unfinished = das WebView2-Installationsprogramm wurde nicht abgeschlossen
wand-category-challenge = Challenge-Mods
wand-category-enemies = Gegner
wand-category-game = Spiel
wand-category-inventory = Inventar
wand-category-physics = Physik
wand-category-player = Spieler
wand-category-stats = Stats
wand-category-teleport = Teleport
wand-category-vehicles = Fahrzeuge
wand-category-weapons = Waffen
wand-signed-out = deine Wand-Sitzung ist abgelaufen: melde dich erneut an
wand-not-installed = du bist nicht bei Wand angemeldet
wand-login-refused = E-Mail, Benutzername oder Passwort falsch
wand-login-unchecked = die Sicherheitsprüfung wurde nicht akzeptiert, versuche es erneut
wand-login-unfinished = die Sicherheitsprüfung wurde nicht abgeschlossen, versuche es erneut
wand-form-google = Ein mit Google erstelltes Konto hat noch kein Passwort: setze es zurück, um eins festzulegen.
wand-form-wine = Oder kopiere %APPDATA%\wemod von einem bei Wand angemeldeten Windows-PC nach ~/.local/share/impulse/Roaming/wemod und starte neu.
wand-probe-failed = auch der Verbindungstest zu Wand ist fehlgeschlagen. Prüfe deine Verbindung sowie deine VPN- oder Proxy-Einstellungen
wand-probe-ok = der Verbindungstest zu Wand war erfolgreich, aber die API-Anfrage ist aus unbekanntem Grund fehlgeschlagen
wand-proxy-missing = im Wand-Ordner fehlt GameLauncher.exe, Wand aktualisieren oder den aktuellen Ordner festlegen
wand-proxy-failed = das Spiel konnte nicht für den Start ohne seinen Anti-Cheat vorbereitet werden
wand-proxy-restart = der Anti-Cheat des Spiels läuft: Spiel schließen und mit dem Trainer starten
wand-service-silent = der Wand-Dienst hat nicht geantwortet, Wand aktualisieren oder den aktuellen Ordner festlegen
wand-service-taken = im Spiel läuft noch ein anderer Trainer: starte das Spiel neu und versuche es erneut
wand-activate-unsupported = dieser Trainer braucht Wands eigene Ladeart, die noch nicht unterstützt wird
wand-trainer-file-missing = Trainer-Datei nicht gefunden (404): Spiel erneut öffnen oder den Trainer einmal in Wand starten

## Panel

panel-drawer-close = Schließen
panel-enter-fullscreen = Vollbild aktivieren
panel-exit-fullscreen = Vollbild beenden
panel-search-clear = Suchfeld leeren
panel-link-open = Online
panel-link-connecting = Verbinde …
panel-link-lost = Offline
panel-connection-title = Verbindung
panel-connection-pairing = Zum Koppeln in der Titelleiste von Impulse auf das Handy-Symbol klicken und den QR-Code mit dem neuen Gerät scannen.
panel-connection-follows = Sprache und Design folgen Impulse.
panel-connection-address = PC
panel-connection-link = Verbindung
panel-connection-since = Seit
panel-link-lost-body = Verbindung verloren. Die Mods warten, bis Impulse wieder antwortet.
panel-placeholder-refused = Kopplung fehlgeschlagen
panel-placeholder-refused-body = Der Code wurde schon benutzt, ist abgelaufen oder es gab zu viele Versuche. Den aktuellen QR-Code in Impulse scannen.
panel-placeholder-outdated = Seite neu laden
panel-placeholder-outdated-body = Impulse wurde aktualisiert. Das Remote-Panel muss neu geladen werden.
panel-placeholder-reload = Neu laden
panel-placeholder-offline = Nicht verbunden
panel-offline-step-1 = Öffne Impulse auf deinem PC.
panel-offline-step-2 = Klicke auf das Handy-Symbol in der Titelleiste.
panel-offline-step-3 = Schalte den Handyzugriff ein und scanne den QR-Code.
panel-offline-step-4 = Lass dieses Gerät im selben Netzwerk.
panel-placeholder-connecting = Verbindung zu Impulse wird hergestellt
panel-placeholder-pick = Spiel auswählen
panel-placeholder-pick-body = Kein Spiel geöffnet. Ein Spiel aus der Bibliothek auswählen.
panel-placeholder-browse = Bibliothek öffnen
panel-library-title = Bibliothek
panel-library-count = { $count ->
    [one] { $count } Spiel
   *[other] { $count } Spiele
}
panel-library-search = Spiele suchen
panel-library-playing = Wird gespielt
panel-library-favorites = Favoriten
panel-library-all = Alle Spiele
panel-library-live = Live
panel-library-no-match = Keine Treffer für „{ $query }“
panel-library-empty = Die Bibliothek ist leer.
panel-game-start = Spiel und Trainer starten
panel-game-stop = Trainer stoppen
panel-game-favorite = Zu den Favoriten hinzufügen
panel-game-unfavorite = Aus den Favoriten entfernen
panel-run-idle = Trainer inaktiv
panel-run-starting = Startet
panel-run-live = Trainer aktiv
panel-run-stopping = Stoppt
panel-run-failed = Fehlgeschlagen
panel-run-start = Starten
panel-run-attach = Verbinden
panel-run-stop = Stoppen
panel-session = Sitzung
panel-session-on = { $on }/{ $toggles } an
panel-sheet-none = Noch kein Trainer
panel-sheet-none-body = Für dieses Spiel gibt es noch keinen Trainer. Sobald einer verfügbar ist, markiert Impulse das Spiel in der Bibliothek.
panel-sheet-pending = Cheatliste wird geladen
panel-sheet-failed = Cheatliste nicht geladen
panel-sheet-search = Mods suchen
panel-sheet-start-first = Das Spiel starten, um die Mods zu nutzen.
panel-sheet-no-match = Keine Treffer für „{ $query }“
panel-sheet-refused = { $count ->
    [one] 1 Mod wurde nicht angewendet: Der Trainer passt eventuell nicht zu dieser Spielversion
   *[other] { $count } Mods wurden nicht angewendet: Der Trainer passt eventuell nicht zu dieser Spielversion
}
panel-sheet-refused-body = Sie sind unten für diese Sitzung markiert.
panel-sheet-matches = { $count ->
    [one] { $count } Treffer
   *[other] { $count } Treffer
}
panel-section-mods = { $count ->
    [one] { $count } Mod
   *[other] { $count } Mods
}
panel-section-unsupported = { $count } nicht unterstützt: { $kinds }
panel-section-unsupported-found = { $count } nicht unterstützt
panel-cheat-pin = { $name } anheften
panel-cheat-unpin = { $name } lösen
panel-cheat-keys = Hotkeys: { $keys }
panel-cheat-collections = Sammlungen: { $names }
panel-off = Aus
panel-on = An
panel-cheat-waits = Zuerst { $name } einschalten
panel-cheat-unsupported = Nicht unterstützt
panel-cheat-refused = Nicht angewendet
panel-cheat-sent = { $value } gesendet
panel-cheat-game = Spiel { $value }
panel-actions-reset = Reset
panel-collections-all = Alle
panel-collections-activate = Einschalten
panel-collections-off = Ausschalten
panel-collections-empty = Noch keine Mods enthalten
panel-reset-title = Alle Mods ausschalten?
panel-reset-body = Alle Mods werden jetzt ausgeschaltet. Angeheftete Mods und Sammlungen bleiben.
panel-cancel = Abbrechen
panel-control-press = Ausführen
panel-control-apply = Übernehmen
panel-control-add = Hinzufügen
panel-control-choose = Wählen…
panel-control-send = Senden
panel-control-value-placeholder = Wert
panel-control-text-placeholder = Text
panel-control-bytes-placeholder = Hex-Bytes
panel-control-staged = Nicht angewendet
panel-control-value = { $name }: Wert
panel-control-decrease = { $name } verringern
panel-control-increase = { $name } erhöhen
panel-control-no-options = Keine Optionen
panel-notes = Hinweise
panel-note-dismiss = Schließen
panel-scan = QR-Code scannen
panel-map = Karte
panel-map-loading = Karte wird geladen
panel-map-failed = Karte kann nicht geladen werden
panel-map-retry = Erneut versuchen
panel-map-missing = Einige Kacheln fehlen
panel-map-browse = Orte
panel-map-search = Orte und Gruppen suchen
panel-map-search-in = In dieser Gruppe suchen
panel-map-view = Ansicht
panel-map-view-count = { $view } ({ $count })
panel-map-built-in = Integriert
panel-map-my-views = Meine Ansichten
panel-map-everything = Alles
panel-map-nothing = Nichts
panel-map-custom = Auswahl
panel-map-unlisted = Gespeicherte Ansicht
panel-map-changed = Geändert
panel-map-found = Gefunden
panel-map-unfound = Offen
panel-map-found-in = Gefunden · { $group }
panel-map-progress = { $done } / { $total } · { $percent }%
panel-map-on-map = Auf der Karte
panel-map-show-only = Nur diese zeigen
panel-map-teleportable = Nur mit Teleport
panel-map-my-pins = Meine Marker
panel-map-pack-pins = Paket-Marker
panel-map-manage = Ausgeblendete und leere Gruppen anzeigen
panel-map-matches = Nur passende Gruppen anzeigen
panel-map-layers = Ebenen
panel-map-style = Kartenstil
panel-map-labels = Ortsnamen
panel-map-regions = Regionen
panel-map-clusters = Nahe Marker bündeln
panel-map-groups = Gruppen
panel-map-empty = Keine passenden Orte
panel-map-zoom-in = Heranzoomen
panel-map-zoom-out = Herauszoomen
panel-map-tilt = Neigen
panel-map-fit = Ansicht zurücksetzen
panel-map-card-failed = Details können nicht geladen werden
panel-map-photo = Foto
panel-map-photo-failed = Foto kann nicht geladen werden
panel-map-mine = Mein Marker
panel-map-above = Oberirdisch
panel-map-below = Unterirdisch
panel-map-stack = Orte hier
panel-map-next = Weiter
panel-map-previous = Zurück
panel-map-track = Verfolgen
panel-map-stop = Beenden
panel-map-follow = Spieler folgen
panel-map-unfollow = Nicht mehr folgen
panel-map-teleport = Teleport
panel-map-teleport-confirm = Zu { $name } teleportieren?
panel-map-start = Trainer läuft nicht
panel-map-teleport-done = Teleportiert
panel-map-no-fix = Warte auf Spielerposition
panel-map-no-height = Spielerhöhe nicht verfügbar
panel-map-refused = Aktion fehlgeschlagen. Prüfe die Karte auf deinem PC.

## Android app

android-pair-title = Mit PC koppeln
android-pair-body = Klicke in Impulse auf deinem PC auf das Handy-Symbol in der Titelleiste und scanne den QR-Code.
android-scan = QR-Code scannen
android-scan-prompt = Kamera auf den QR-Code in Impulse richten
android-scan-wrong = Kein Impulse-QR-Code
android-connecting = Verbinde mit Impulse
android-unreachable-title = Impulse nicht erreichbar
android-unreachable-body = Prüfe, ob Impulse mit aktiviertem Handyzugriff im selben Netzwerk geöffnet ist.
android-retry = Erneut versuchen
android-camera-off-title = Kein Kamerazugriff
android-camera-off-body = Erlaube den Kamerazugriff in den Einstellungen, um den QR-Code zu scannen.
android-network-off-title = Kein Zugriff aufs lokale Netzwerk
android-network-off-body = Erlaube in den Einstellungen Geräte in der Nähe, um deinen PC zu erreichen.
android-settings = Einstellungen öffnen
android-webview-old-title = Android System WebView aktualisieren
android-webview-old-body = Diese Version ist zu alt, um das Panel anzuzeigen.
android-update = Aktualisieren
android-app-update = Eine neue Version der App ist da
android-app-update-failed = Die Aktualisierung ist fehlgeschlagen
android-close = Schließen

## SYNC
sync-title = Deine Karten auf jedem PC
sync-intro = Einmal mit Google anmelden. Gefundene und eigene Marker folgen dir auf jeden PC mit Impulse.
sync-connect = Google Drive verbinden
sync-reconnect = Neu verbinden
sync-waiting = Anmeldung im Browser abschließen.
sync-open-again = Browser erneut öffnen
sync-cancel = Abbrechen
sync-refused = Es wurde nichts verbunden.
sync-not-connected = Die Anmeldung hat nicht geklappt. Versuch es noch einmal.
sync-unreachable = Google Drive war nicht erreichbar.
sync-note-folder = Nur ein eigener versteckter Ordner von Impulse in deinem Drive. Deine anderen Dateien bleiben unberührt.
sync-note-newest = Die neueste Änderung gewinnt, Marker für Marker. Ohne Nachfrage.
sync-note-disconnect = Jederzeit trennbar. Was synchronisiert wurde, bleibt auf diesem PC.
sync-kept = Synchronisiert
sync-kind-maps = Kartenfortschritt und Marker
sync-kind-maps-hint = gefundene Marker, eigene Marker, Gruppen, Symbole
sync-kind-files = Bilder und Clips
sync-kind-files-hint = die Medien an deinen Markern
sync-kind-keys = Hotkeys
sync-kind-keys-hint = die Tasten der App und jedes Trainers
sync-connected = Google Drive, verbunden
sync-disconnect = Trennen
sync-state-synced = Synchronisiert
sync-state-synced-now = Gerade synchronisiert
sync-state-synced-minutes = Vor { $n } Min. synchronisiert
sync-state-synced-hours = Vor { $n } Std. synchronisiert
sync-state-syncing = Wird synchronisiert
sync-state-unchecked = Noch nicht synchronisiert
sync-state-offline = Offline
sync-state-signed-out = Erneut anmelden
sync-state-full = Google Drive ist voll
sync-state-failed = Letzter Sync fehlgeschlagen
sync-about-synced = prüft alle paar Minuten und bei Änderungen
sync-about-manual = automatischer Sync ist aus
sync-about-checking = prüft Google Drive
sync-about-progress = Karte { $done } von { $of }
sync-about-files = Bilder und Clips, { $done } von { $of }
sync-about-writing = speichert in Google Drive
sync-about-offline = Änderungen warten hier, bis wieder eine Verbindung besteht
sync-about-offline-manual = klicke auf „Jetzt synchronisieren“, sobald du wieder online bist
sync-about-failed = neuer Versuch in ein paar Minuten
sync-about-failed-manual = klicke auf „Jetzt synchronisieren“, um es erneut zu versuchen
sync-about-unchecked = klicke auf „Jetzt synchronisieren“, um lokale Änderungen hochzuladen
sync-about-pending = die erste Prüfung steht noch aus
sync-signed-out-title = Google akzeptiert die gespeicherte Anmeldung nicht mehr.
sync-signed-out-hint = Nichts geht verloren: Änderungen warten auf diesem PC.
sync-full-title = Google Drive ist voll.
sync-full-hint = Nichts wird synchronisiert, bis wieder Platz ist.
sync-files-full-hint = Bilder und Clips warten auf Speicherplatz. Fortschritt und Marker werden weiter synchronisiert.
sync-now = Jetzt synchronisieren
sync-in-drive = In Google Drive
sync-in-drive-hint = alles, was Impulse dort ablegt
sync-in-drive-of = alles, was Impulse dort ablegt, von deinen { $size }
sync-auto = Automatisch synchronisieren
sync-auto-hint = bei Änderungen, beim Start und alle paar Minuten
sync-stays = Bleibt auf jedem PC: Kamera und Ansicht, Installationen, Fenster.
sync-privacy = Datenschutzerklärung
