## Shared

off = Off
on = On
decrease = Diminuer
increase = Augmenter
reveal = Afficher le mot de passe
previous = Précédent
next = Suivant
close = Fermer
clear-filter = Effacer le filtre
cancel = Annuler
done = Terminé
day = { $day } { $month ->
    [1] janv.
    [2] févr.
    [3] mars
    [4] avr.
    [5] mai
    [6] juin
    [7] juil.
    [8] août
    [9] sept.
    [10] oct.
    [11] nov.
   *[12] déc.
} { $year }
# A number's marks: between thousands, before decimals.
number-group = { " " }
number-decimal = ,

## Tray: Windows menu words

tray-open = Ouvrir Impulse
tray-stop = Arrêter tous les trainers
tray-overlay = Overlay
tray-quit = Quitter

## Failures: a kind's words fit after "It could not be loaded:"

failure-offline = pas de connexion
failure-server = le serveur n'a pas envoyé le fichier : réessayez plus tard
failure-no-browser = Microsoft Edge WebView2 Runtime n'est pas installé
failure-signed-out = déconnecté
failure-full = espace insuffisant
failure-not-found = introuvable
failure-unsupported = pas encore pris en charge
failure-setup-needed = il manque un réglage : voir Paramètres > Sources
failure-game-not-found = le jeu est introuvable
failure-launch-failed = le launcher n'a pas pu lancer le jeu : voir le log
failure-not-started = le jeu ne s'est pas lancé à temps : vérifiez son launcher, puis réessayez
failure-not-running = le jeu n'a pas été lancé à temps : lancez-le vous-même, puis réessayez
failure-external-launch = ce trainer ne fonctionne qu'avec un jeu que vous lancez vous-même : lancez-le, puis appuyez sur Attacher
failure-game-exited = le jeu s'est fermé avant que le trainer n'y entre
failure-refused = refusé
failure-elevated = le jeu s'exécute en tant qu'administrateur : relancez Impulse en tant qu'administrateur
failure-protected = la protection du jeu bloque les trainers
failure-needs-64 = le trainer demande la version 64 bits du jeu : lancez celle-ci
failure-needs-32 = le trainer demande la version 32 bits du jeu : lancez celle-ci
failure-load-failed = le trainer n'a pas pu être chargé dans le jeu : voir le log
failure-trainer-failed = le trainer n'a pas démarré dans le jeu : voir le log
failure-restart = le jeu est déjà lancé : fermez-le, puis lancez-le d'ici
failure-internal = erreur inattendue : voir le log
failure-place = { $why } : voir Paramètres > Sources

## Page

catalog-failed-tag = [ Indispo ]
catalog-failed = Catalogue indisponible
catalog-failed-body = Téléchargement impossible : { $why }. Impulse réessaiera au prochain démarrage.
trouble-network-blocked-title = L'accès à Internet d'Impulse est bloqué
trouble-network-blocked = Un pare-feu ou un antivirus le bloque (erreur Windows 10013). Autorisez Impulse.exe dans ses réglages, puis redémarrez Impulse.
library-filter = filtrer
picker-filter = nom du jeu
picker-find-filter = jeu, paramètre ou action
page-search-everything = tout rechercher
page-search-key = Ctrl K
page-add-game = Ajouter un jeu
page-get-on = Obtenir sur { $store }
page-add-manually = Ajouter le jeu manuellement...
page-signed-out = Non connecté
page-admin = Exécuté en tant qu'administrateur : les jeux lancés en mode administrateur s'attachent aussi
page-overlay = Overlay
# page-process = Process
page-overlay-mode = Mode d'overlay
page-hotkeys = Raccourcis
page-inherited = { $value } · Par défaut
page-star = Ajouter aux favoris
page-unstar = Retirer des favoris
page-hide = Masquer de la liste
page-unhide = Afficher dans la liste
page-hidden = { $name } masqué de la liste
page-folder = Ouvrir le dossier du jeu
page-launcher = Ouvrir dans { $launcher }
page-source = Options du jeu
page-menu-game = Jeu
# page-game-source = Game source
page-engines = Moteurs
page-tab-none = Aucun
page-tab-mods = { $count ->
    [one] { $count } mod
   *[other] { $count } mods
}
page-tables = Tables
page-tables-yours = Vos tables
page-table-import = Importer une table…
page-table-all = Toutes les tables
page-table-settings = Paramètres
page-table-remove = Retirer de ce jeu
page-table-none = Aucune table pour l'instant
page-table-yours = Votre fichier
page-table-removed = { $name } retirée de ce jeu
page-undo = Annuler
page-table-mods = { $count ->
    [one] { $count } mod
   *[other] { $count } mods
}
page-table-wait = { $count } en attente
page-as-settings = Comme dans les paramètres
page-custom = Perso
page-live = Actif
page-active = { $active ->
    [one] { $active }/{ $total } actif
   *[other] { $active }/{ $total } actifs
}
page-idle = Inactif
page-log = Log
page-hotkeys-on = Raccourcis on
page-hotkeys-off = Raccourcis off
disclaimer-title = Avant de commencer
disclaimer-lead = Impulse est une appli non officielle pour votre compte { $sources }, ni créée ni approuvée par { $sources }.
disclaimer-does = Ce que fait Impulse
disclaimer-does-sign-in = Se connecte à votre compte.
disclaimer-does-ask = Récupère vos jeux, trainers et cartes depuis { $sources }.
disclaimer-does-download = Télécharge les composants manquants uniquement quand vous cliquez sur Télécharger.
disclaimer-does-local = Conserve votre connexion et vos paramètres sur ce PC.
disclaimer-not = Ce qu'Impulse ne fait pas
disclaimer-not-password = Enregistrer votre mot de passe ou l'envoyer ailleurs qu'à { $sources }.
disclaimer-not-change = Modifier votre compte ou votre appli { $sources }.
disclaimer-not-analytics = Collecter des données d'analyse ou envoyer quoi que ce soit sur vous à ses développeurs.
disclaimer-ban-risk = Les trainers et tables peuvent vous faire bannir des jeux en ligne. Les tables sont réservées au mode solo. Utilisez-les à vos risques et périls.
disclaimer-everyone = Pour tous
disclaimer-account = Votre compte { $sources }
disclaimer-turn-off = Désactiver
disclaimer-understand = J'ai compris
first-step-engines = Moteurs
first-step-agree = Accord
first-step-setup = Configuration
engines-title = Que doit lancer Impulse ?
engines-body = Choisissez-en un ou les deux. Vous pourrez changer ce choix dans Paramètres > Sources. Rien n'est téléchargé ni affiché pour un moteur désactivé.
engines-needs = Requis
engines-both = Les deux : un jeu passe de l'un à l'autre
first-setup-title = Configuration
first-continue = Continuer
first-back = Retour
first-finish = Terminer
first-finish-without = Terminer sans
first-folder-pick = Choisir son dossier...
first-folder-change = Choisir un autre dossier...
first-sign-in = Se connecter à { $sources }
first-signed-in = Connecté en tant que { $name }
disclaimer-accept = J'accepte
disclaimer-exit = Quitter
signed-out-title = Connexion impossible
signed-out-body = Impulse n'a pas pu se connecter à { $sources }. Vérifiez que l'appli est installée sur ce PC, que vous êtes connecté à votre compte et que vous avez accès à Internet, puis réessayez. Les trainers ne seront disponibles qu'une fois la connexion rétablie.
signed-out-no-browser = Impulse passe par Microsoft Edge WebView2 Runtime pour joindre { $sources }, mais il n'est pas installé sur ce PC. Installez-le, puis réessayez. Les trainers ne pourront pas charger tant qu'il ne fonctionnera pas.
signed-out-get-browser = Obtenir WebView2
signed-out-retry = Réessayer
signed-out-why = Raison : { $why }
signed-out-trying = Connexion…
signed-out-close = Fermer
signed-out-form-title = Connexion
signed-out-unofficial = Connexion non officielle
signed-out-form-body = Impulse n'est pas créé par { $sources }. Votre mot de passe est envoyé uniquement à { $sources } et n'est pas conservé.
signed-out-login = E-mail ou nom d'utilisateur
signed-out-password = Mot de passe
signed-out-sign-in = Se connecter
signed-out-confirm = Confirmez que vous êtes humain dans la petite fenêtre
signed-out-no-account = Pas de compte ?
signed-out-sign-up = Créer un compte
signed-out-reset = Mot de passe oublié ?
setup-title = Composants
setup-title-missing = Manquants
setup-body = Impulse en a besoin pour vous connecter et lancer les trainers.
setup-missing = Absent de ce PC
setup-download = Télécharger
setup-update = Mettre à jour vers { $version }
setup-cancel = Annuler
setup-retry = Réessayer
setup-why = Raison : { $why }
setup-installing = Installation…
setup-progress = { $done } sur { $total } Mo
setup-progress-open = { $done } Mo
setup-check = Rechercher des mises à jour
setup-checking = Recherche…
setup-current = Tout est à jour
page-minimize = Réduire
page-maximize = Agrandir
page-restore = Restaurer

## Library

library-favorites = Favoris
library-games = Jeux
library-hidden = Masqués
library-show-hidden = Afficher les jeux masqués
library-no-match = Aucun résultat
library-filtered = { $shown } sur { $total }
library-no-trainers = Masqués par le filtre de trainer
library-show-all = Inclure tous les jeux
library-add = Jeu
library-add-game = Ajouter un jeu
library-resize = Redimensionner la liste des jeux
library-live = Actif
library-waiting = En attente
library-update = MAJ
library-no-trainer = Sans trainer
library-engine-count = { $engine } { $count }
library-menu = Options de la liste
library-actions = Actions du jeu
library-start-alone = Lancer sans mods
library-sort = Tri
library-sort-played = Dernière partie
library-played-on = Dernière partie le { $date }
library-sort-most = Les plus joués
library-sort-name = Nom A-Z
library-sort-name-back = Nom Z-A
library-trainer-only = Uniquement les jeux avec trainer
library-scanning-tag = [ Analyse ]
library-scanning = Recherche des jeux installés
library-scanning-body = Impulse compare le catalogue aux jeux installés via vos lanceurs.
library-empty-tag = [ Aucun jeu ]
library-empty = Aucun jeu installé détecté
library-empty-body = Impulse cherche les jeux pour lesquels un trainer est disponible parmi ceux installés via Steam, Epic, GOG, Ubisoft, Xbox, Rockstar ou EA.
# library-source-own = Own .exe
# library-source-show = Show in folder
library-source-add = Ajouter .exe
library-source-change = Changer .exe
library-source-remove = Retirer .exe
library-source-trainer = Changer de trainer...
library-source-own-trainer = Son propre trainer
library-source-import = Importer une { $name }...
library-import-pick = Choisir un fichier
library-imported = { $name } est désormais le trainer de ce jeu
library-held = Un jeu en cours l'utilise
import-title = Importation de { $name }
import-replace-title = Remplacer { $name } ?
import-done = { $name } importée
import-unlinked = { $name } importée, non définie comme trainer de ce jeu
import-failed = Non importée
import-replace-failed = Le nouveau fichier n'a pas été utilisé
import-copied = { $done } sur { $total }
import-holds = Ce qu'elle contient
import-wait-hint = réglables une fois leur script activé
import-hotkeys = { $count ->
    [one] 1 raccourci dans le fichier
   *[other] { $count } raccourcis dans le fichier
}
import-hotkeys-hint = modifiez-les comme pour n'importe quel trainer
import-single = Solo uniquement : écrit dans la mémoire du jeu.
import-checked = { $file } a été vérifié.
import-mods = Mods
import-added = { $count ->
    [one] { $count } ajouté
   *[other] { $count } ajoutés
}
import-removed = { $count ->
    [one] { $count } retiré
   *[other] { $count } retirés
}
import-kept = { $count ->
    [one] { $count } conservé
   *[other] { $count } conservés
}
import-yours = Vos éléments
import-yours-kept = Les raccourcis, épingles et collections des mods conservés restent en place
import-serves = { $count ->
    [one] Utilisée par 1 jeu
   *[other] Utilisée par { $count } jeux
}
import-replace = Remplacer
import-replaced = { $name } remplacée
import-stays = { $name } reste inchangée.
import-another = Choisir un autre fichier
import-more = { $count ->
    [one] { $names } et 1 autre
   *[other] { $names } et { $count } autres
}
sources-tables-empty = Aucune table pour l'instant
sources-tables-empty-hint = Importez-en une depuis l'onglet Cheat Engine d'un jeu, ou déposez un fichier .CT sur la fenêtre.
sources-table-serves = utilisée par { $games }
sources-table-serves-none = utilisée par aucun jeu pour l'instant
sources-table-replace = Remplacer par un fichier plus récent
sources-table-show = Afficher le fichier
sources-table-delete = Supprimer
sources-table-delete-title = Supprimer { $name } ?
sources-table-delete-serves = { $count ->
    [one] Elle est utilisée par { $games }.
   *[other] Elle est utilisée par { $count } jeux : { $games }.
}
sources-table-delete-serves-none = Elle n'est utilisée par aucun jeu pour l'instant.
sources-table-delete-goes = Ses épingles, raccourcis et collections sont supprimés avec elle. Le fichier sur votre disque reste.
sources-table-not-deleted = Non supprimée : { $why }
sources-table-code-trusted = Code approuvé
sources-table-code-off = Code désactivé
sources-table-code-trust = Approuver son code
sources-table-code-keep-off = Garder son code désactivé
sources-table-code-failed = Non modifié : { $why }
code-title = Cette table exécute son propre code
code-cheats = Entrées qui l'exécutent
code-more = { $count ->
    [one] et 1 autre
   *[other] et { $count } autres
}
code-hint = Demandé une seule fois par table. Si vous les désactivez, elles restent indiquées comme non prises en charge. Modifiable dans Paramètres > Sources.
code-keep-off = Les désactiver
code-trust = Faire confiance à cette table
library-source-version = Version
library-version-current-latest = Dernière
library-version-newest = { $date } (dernière)
library-version-undated = Sans date
library-version-loading = Chargement...
library-version-none = Aucune version listée
library-version-reset = Un trainer plus récent est sorti : la version choisie a été réinitialisée

## Picker

picker-title = Ajouter un jeu
picker-owned = Plusieurs jeux correspondent : lequel ?
picker-unowned = Jeu non identifié : recherchez-le par nom
picker-in-library = { $store }  En bibliothèque
picker-prompt = Choisir le fichier .exe du jeu
picker-trainer-title = Choisir un trainer
picker-trainer = Ses autres boutiques d'abord, puis par nom : un trainer d'une autre version peut ne pas convenir
picker-in-use = Utilisé
picker-find-title = Rechercher
picker-find = Jeux, paramètres et actions · ↑ ↓ pour choisir, Entrée pour ouvrir
picker-switch = Passer à { $engine }
picker-recent = Récents
picker-none = Aucun résultat
add-program = Programme
add-trainer = Trainer
add-change = Changer
add-yes = Ajouter
add-named-catalog = Nommé { $name }, d'après le catalogue
add-named-folder = Nommé { $name }, d'après son dossier
add-match-name = { $engine } : { $name }
add-match = la correspondance du catalogue
add-no-trainer = pas encore de trainer
add-in-library = dans votre bibliothèque
add-find = Chercher dans le catalogue...
add-find-hint = aucune correspondance : choisissez-le par nom
add-import-hint = un fichier { $files } que vous avez téléchargé
add-none = Aucun pour l'instant
add-none-hint = ajoutez-en un plus tard sur sa page

## Drop

drop-import = Déposer pour importer
drop-import-for = { $kind } pour { $game }
drop-open = Ouvrez d'abord un jeu
drop-busy = Arrêtez d'abord le trainer
drop-open-for = Puis déposez la { $kind } ici
drop-add = Déposer pour ajouter un jeu
drop-refused = Déposez un seul fichier : { $types }

## Cheats

cheats-failed-tag = [ Sans données ]
cheats-failed = Liste des mods indisponible
cheats-failed-body = Téléchargement impossible : { $why }. Impulse réessaiera la prochaine fois que vous ouvrirez ce jeu.
cheats-filter = rechercher des mods, chemins ou raccourcis
cheats-all = Tous
cheats-layout = Affichage
cheats-auto = Auto
cheats-list = Liste
cheats-grid = Tableau
cheats-collection = Collection
cheats-toggle = Interrupteur
cheats-reveal = Localiser dans la liste
cheats-match = { $name } { $count }
cheats-state = Valeur / état
cheats-filter-key = Ctrl F
cheats-pinned = Épinglés
cheats-kept = Une fois téléchargée, la liste reste sur votre PC.
cheats-notes = À lire avant de jouer
cheats-no-trainer-tag = [ Aucun trainer ]
cheats-no-trainer = Pas encore de trainer pour { $game }
cheats-no-trainer-body = Dès qu'un trainer sortira pour ce jeu, Impulse l'indiquera dans votre bibliothèque.
cheats-other-store = Il n'y en a pas encore pour cette boutique, mais la version { $store } du jeu en a un. Les versions peuvent différer d'une boutique à l'autre, il se peut donc qu'il ne convienne pas à la vôtre.
cheats-use-trainer = Utiliser le trainer { $store }
cheats-other-trainer = Autre trainer...
cheats-not-installed = Non installé · ajoutez le jeu pour utiliser ses mods
cheats-loading-tag = [ Chargement ]
cheats-loading = Chargement des mods
# Optional selector: $count
cheats-shown = { $count ->
    [one] { $shown } mod
   *[other] { $shown } mods
}
cheats-filtered = { $total ->
    [one] { $shown } sur { $total } mod
   *[other] { $shown } sur { $total } mods
}
cheats-hidden = { $count ->
    [one] Options de la liste · 1 masqué
   *[other] Options de la liste · { $count } masqués
}
cheats-clashes = { $count ->
    [one] Options de la liste · 1 raccourci en conflit
   *[other] Options de la liste · { $count } raccourcis en conflit
}
cheats-all-hidden = Toutes les catégories sont masquées
cheats-no-visible-match = Aucun résultat dans les catégories visibles
cheats-no-match = Aucun mod trouvé
cheats-no-pinned = Aucun mod épinglé ne correspond
cheats-no-active = Aucun mod actif ne correspond
cheats-no-saved = Aucun mod gardé ne correspond
cheats-updated = Jeu mis à jour
cheats-updated-body = Le jeu est plus récent que le trainer. Certains mods risquent de ne pas fonctionner tant que le trainer n'aura pas été mis à jour.
cheats-retired = Trainer abandonné
cheats-retired-body = Il n'est plus mis à jour et risque de ne fonctionner qu'avec d'anciennes versions du jeu.
cheats-refused = { $count ->
    [one] 1 mod n'a pas pu s'appliquer : le trainer ne correspond peut-être pas à cette version du jeu
   *[other] { $count } mods n'ont pas pu s'appliquer : le trainer ne correspond peut-être pas à cette version du jeu
}
cheats-refused-body = Ils sont signalés ci-dessous pour cette session.
cheats-refused-show = Les afficher
cheats-refused-all = Tout afficher
cheats-set = OK
cheats-add = Ajouter
cheats-apply = Appliquer
cheats-choose = Choisir…
cheats-set-done = OK
cheats-send = Envoyer
cheats-actions = Actions
cheats-sent = Envoyé
cheats-game = Jeu
cheats-game-tip = Dans le jeu : { $value }
cheats-sent-tip = Envoyé : { $value }
cheats-value = valeur
cheats-text = texte
cheats-bytes = octets hex
cheats-not-applied = Non appliqué
cheats-execute = Lancer
cheats-execute-done = Fait
cheats-save = Garder
# Optional selector: $count
cheats-saved = { $count ->
    [one] { $saved } gardé
   *[other] { $saved } gardés
}
cheats-save-tip = Les mods encore actifs en fin de session se réactivent à la suivante.
cheats-unsaved = Le trainer ne permet pas de conserver ce mod avec Garder.
cheats-unsave = Retirer des gardés
cheats-reset = Reset
cheats-reset-all = Tout réinitialiser
cheats-clear-saved = Effacer les gardés
cheats-menu = Options de la liste
cheats-menu-categories = Catégories
cheats-menu-keyboard = Clavier
cheats-menu-numpad = Déplacer le pavé numérique vers Alt + chiffres
cheats-numpad-moved = { $count ->
    [one] { $count } touche déplacée hors du pavé numérique
   *[other] { $count } touches déplacées hors du pavé numérique
}
cheats-menu-reset-hotkeys = Réinitialiser les raccourcis
cheats-menu-reset-filters = Afficher toutes les catégories
cheats-reset-hotkeys-ask = Toutes les touches attribuées pour { $name } reviennent à celles du trainer.
cheats-menu-unset-hotkeys = Effacer tous les raccourcis
cheats-unset-hotkeys-ask = Aucun raccourci de { $name } ne reste attribué, pas même ceux du trainer.
cheats-collection-empty = Vide : clic droit sur un mod pour l'ajouter, ou appuyez sur Modifier
cheats-edit = Modifier
cheats-delete = Supprimer
cheats-name-field = nom
cheats-cancel = Annuler
cheats-name = Nom
cheats-icon = Icône
cheats-color = Couleur
cheats-look = Couleur et icône
cheats-create = Créer
cheats-collect-live = { $count ->
    [one] Ajouter le mod actif
   *[other] Ajouter les { $count } mods actifs
}
cheats-collection-with = { $count ->
    [one] Avec { $count } mod
   *[other] Avec { $count } mods
}
cheats-edited = { $count ->
    [one] { $count } mod · jeu inchangé
   *[other] { $count } mods · jeu inchangé
}
cheats-take = Récupérer du jeu
cheats-take-tip = Les mods actuellement actifs, avec leurs valeurs
cheats-done = Terminé
cheats-only-shown = affiché uniquement
cheats-activate = Activer
cheats-turn-off = Désactiver
cheats-start-first = Lancez d'abord le jeu
cheats-delete-collection = Supprimer la collection
cheats-delete-collection-ask = Supprimer { $name } ? Ses mods restent inchangés.
cheats-collections = Collections
cheats-several = { $name } ({ $count })
cheats-leave = Retirer de { $name }
cheats-new-collection = Nouvelle collection
cheats-new-collection-of = Nouvelle collection…
cheats-pin = Épingler
cheats-unpin = Désépingler
cheats-waits = Activez d'abord { $name }
cheats-unsupported = Non pris en charge
cheats-on = { $count ->
    [one] { $count } actif
   *[other] { $count } actifs
}
cheats-unsupported-fold = { $count } non pris en charge : { $kinds }
cheats-unsupported-count = { $count } non pris en charge
cheats-table-title = Aucune table pour { $game }
cheats-table-drop = ou déposez un fichier sur la fenêtre
cheats-table-imported = importée le { $day }
cheats-table-work = { $count ->
    [one] { $count } fonctionne
   *[other] { $count } fonctionnent
}
cheats-table-wait = { $count ->
    [one] { $count } attend un script
   *[other] { $count } attendent un script
}

## Hotkeys

hotkeys-press-keys = Appuyez
hotkeys-off = Off
hotkeys-in-game = En jeu
hotkeys-global = Global
hotkeys-enabled = Raccourcis
hotkeys-enabled-hint = active les raccourcis du trainer pendant la session
hotkeys-works-in = Contexte
hotkeys-works-in-hint = en jeu : uniquement quand le jeu est au premier plan
hotkeys-bind-hint = Esc annuler · Bksp par défaut · Del effacer
hotkeys-bind-hint-required = Esc annuler · Bksp par défaut
hotkeys-clash-tip = Déclenche aussi : { $names } · Clic droit pour corriger
hotkeys-conflict = Raccourcis : conflit
hotkeys-special = Raccourcis : blocage ou maintien actif
hotkeys-conflict-special = Raccourcis : conflit · blocage ou maintien actif
hotkeys-menu = Raccourci
hotkeys-change = Changer les touches
hotkeys-unset = Effacer
hotkeys-default = Par défaut : { $keys }
hotkeys-none = aucun
hotkeys-unset-other = Effacer { $name }
hotkeys-block = Ne pas transmettre au jeu
hotkeys-blocked-tip = Le jeu ne reçoit pas cet appui
hotkeys-hold = Actif tant que maintenu
hotkeys-held-tip = Actif uniquement tant que maintenu
hotkeys-blocked-held-tip = Actif uniquement tant que maintenu · Le jeu ne reçoit pas cet appui
hotkeys-app = Raccourcis de l'app
hotkeys-app-hint = touches de l'overlay et de la carte
hotkeys-group-pins = Repères sur la carte
hotkeys-pin-here-hint = pose un repère à votre position
hotkeys-pin-shot-hint = pose un repère à votre position, avec une capture d'écran
hotkeys-reset-app = Réinitialiser les raccourcis de l'app
hotkeys-reset-app-ask = Tous les raccourcis de l'app reviennent à leur valeur par défaut.
hotkeys-unset-app = Effacer les raccourcis de l'app
hotkeys-unset-app-ask = Aucun raccourci de l'app ne reste attribué, sauf celui de l'overlay.
hotkeys-button = Raccourcis
hotkeys-set-to = Définir sur { $value }
hotkeys-toggle-values = Alterner { $first } ↔ { $second }
hotkeys-second-value = Seconde valeur
hotkeys-add-value = Ajouter une touche de valeur
hotkeys-remove = Retirer
hotkeys-bind-hint-value = Esc annuler · Del effacer

## Trainer

trainer-none = Aucun trainer
trainer-mods = { $count ->
    [one] { $count } mod
   *[other] { $count } mods
}
trainer-from = Trainer { $store }
trainer-version = v{ $version }
trainer-version-unknown = Version inconnue
trainer-not-installed = Non installé
trainer-update-pending = MAJ en attente
trainer-sessions = { $count ->
    [one] { $count } session
   *[other] { $count } sessions
}
trainer-played-min = { $count } min de jeu
# Optional selector: $count
trainer-played-hours = { $hours } h de jeu

## Run

run-conflict-title = Utiliser les deux trainers ?
run-conflict-body = Des mods qui modifient la même chose peuvent entrer en conflit. Activez une seule version de chaque mod.
run-incompatible = Ces moteurs ne peuvent pas fonctionner ensemble.
run-first-only = Lancez ce trainer en premier. Il doit démarrer le jeu.
# run-needs-launch = This trainer needs to launch the game itself. That does not work on Linux.
run-switching = un moteur s'active ou se désactive, réessayez dans un instant
run-preparing = Préparation du trainer
run-launching = Lancement du jeu
run-waiting = Attente du jeu
# run-waiting-for = Waiting for { $exe }
# run-process-choose = Choose process
# run-process-auto = Auto
# run-process-running = Running
# run-process-none = No programs with a window
run-attaching = Chargement du trainer
run-stopping = Arrêt du trainer
run-stop = Stop
run-launch = Jouer + trainer
run-attach = Attacher
run-start-game = Lancer le jeu
run-start-first = Lancez le jeu, puis Attacher
# run-quit-first = Quit Impulse, start the game, then open Impulse beside it
run-running = { $exe } est lancé
run-enter = Entrée
run-session = Session
run-last-session = Dernière session
run-active = Actifs
run-hotkeys = Raccourcis
run-idle = Lancez le jeu pour utiliser les mods
run-unconfirmed-title = Jeu mis à jour
run-unconfirmed-body = Le jeu est plus récent que le trainer. Certains mods risquent de ne pas fonctionner tant que le trainer n'aura pas été mis à jour. Jouer quand même ?
run-unconfirmed-skip = Toujours jouer
run-ask-cancel = Annuler
run-unconfirmed-play = Jouer quand même
run-unconfirmed-ask = Demander après une mise à jour
run-unconfirmed-ask-hint = demander avant de lancer quand le jeu est plus récent que la version prise en charge par le trainer
run-elevate-title = Le jeu s'exécute en tant qu'administrateur
run-elevate-body = Impulse doit aussi s'exécuter en tant qu'administrateur pour s'y connecter, raccourcis et overlay compris.
run-elevate-restart = Relancer en tant qu'administrateur
run-rival-wait = Attente de la fermeture de { $app }
run-rival-close = Fermer { $app }
run-rival-elevated = { $app } s'exécute en tant qu'administrateur : fermez-le vous-même, puis relancez
run-unstopped = Les mods peuvent rester actifs jusqu'au redémarrage du jeu
run-ended = La session s'est arrêtée : { $why }

## Map

teleport-failed = Téléportation impossible : { $why }
map-failed-tag = [ Pas de carte ]
map-failed = Carte indisponible
map-failed-body = Chargement impossible : { $why }.
map-title = Carte
map-none = Pas de carte interactive pour ce jeu
map-link = Lier une carte
map-unlink = Dissocier la carte
map-link-title = Lier une carte
map-link-caption = Quel titre correspond à ce jeu ?
map-link-empty = Aucune carte trouvée pour ce titre.
map-refresh = Actualiser
map-tour = Visite de la carte
map-data = Données
map-download-media = Télécharger les médias des repères…
map-download-title = Médias des repères
map-download-region = Télécharger cette zone…
map-download-whole = Toute la carte
map-download-pictures = Aperçus et originaux
map-download-videos = Vidéos
map-download-cached = En cache
map-download-missing = { $count ->
    [one] { $count } indisponible
   *[other] { $count } indisponibles
}
map-download-budget = Disponible
map-download-estimate = Taille est.
map-download-unknown = Inconnu
map-download-rate = Vitesse
map-download-eta = Temps restant
map-download-parallel = Téléchargements simultanés
map-download-volume = { $size } / ~{ $total }
map-download-speed = { $size }/s
map-download-seconds = ~{ $n } s
map-download-minutes = ~{ $n } min
map-download-hours = ~{ $n } h
map-download-empty = Aucun média de repère à télécharger
map-download-progress = Fichiers : { $done } / { $total }
map-download-percent = { $percent } %
map-download-failed = Échec du téléchargement : { $count }
map-download-full = Limite de téléchargement atteinte. Vérifiez l'espace du cache avant de reprendre.
map-download-hint = Gardez la carte ouverte. Vous pourrez reprendre plus tard.
map-import-from = Importer depuis { $source }
map-loading-tag = [ Chargement ]
map-loading = Chargement de la carte
map-loading-body = Au premier chargement, le fond de carte et les repères sont enregistrés sur votre PC.
map-search = rechercher un lieu, un groupe ou un mot-clé
map-search-in = chercher ici
map-search-key = Ctrl F
map-search-clear = Effacer la recherche
map-unfinished = Carte en cours de création : certains repères peuvent manquer ou changer de place.
map-view = Vue
map-view-everything = Tout
map-view-nothing = Rien
map-view-custom = Perso
map-view-count = { $view } ({ $count })
map-my-views = Mes vues
map-view-save-current = Enregistrer comme vue…
map-view-rename = Renommer
map-view-delete = Supprimer
map-view-changed = Vous avez modifié cette vue
map-view-reset = Rétablir
map-view-update = Mettre à jour
map-view-save-new = Enregistrer comme nouvelle vue…
map-view-show-only = N'afficher que ceci
map-view-show-all = Tout afficher
map-view-save = Enregistrer la vue
map-view-rename-title = Renommer la vue
map-view-name = Nom
map-view-cancel = Annuler
map-view-keeps = Ce qu'elle conserve
map-view-groups = Groupes sur la carte
map-view-found = Filtre des trouvés
map-view-all = Tous
map-view-none = Aucun
map-view-some = { $names } ({ $shown } sur { $all })
map-view-kept = Conservée par carte, sur ce PC.
map-found = Trouvé
map-found-count = Trouvés
map-found-in = Trouvés · { $group }
map-found-percent = · { $percent } %
map-mark-found = Marquer comme trouvé
map-mark-all-found = Tout marquer comme trouvé
map-clear-found = Effacer les trouvés
map-bulk-mark = Marquer { $name } comme trouvé ?
map-bulk-clear = Effacer les trouvés de { $name } ?
map-results-groups = Groupes
map-results-list = Lieux
map-manage-groups = Afficher les groupes masqués et vides
map-results-only = N'afficher que les groupes correspondants
map-unfound = À trouver
map-back = Retour aux groupes
map-on-map = Sur la carte
map-teleport = Téléporter
map-teleportable-only = Téléportables uniquement
map-teleport-here = Téléporter ici
map-teleport-height = Hauteur de téléportation
map-teleport-height-hint = S'ajoute à la hauteur d'une téléportation vers les repères et points de la carte, en unités du jeu
map-pin-here = Repère ici
map-pin-shot = Repère ici (capture)
map-confirm-teleport = Confirmer la téléportation
map-delete-pin = Supprimer le repère
map-delete-pin-hint = Le retire de Mes repères
map-confirm-delete = Confirmer la suppression
map-confirm-delete-hint = Appuyez encore pour supprimer définitivement
map-add-pin = Ajouter mon repère ici
map-my-pin = Mon repère
map-my-pins = Mes repères
# Optional selector: $count
map-pin-name = Mon repère { $number }
map-name-field = nom du repère
map-note-field = note
map-no-pins = Clic droit sur la carte pour en ajouter.
map-group = Groupe
map-group-none = Aucun groupe
map-group-pick = Choisir un groupe
map-group-search = Rechercher un groupe
map-built-in = De base
map-my-map = Ma carte
map-mine = À moi
map-group-new-in = Nouveau groupe dans { $category }…
map-category-new = Nouvelle catégorie…
map-group-new = Nouveau groupe
map-group-name = Nom
map-group-category = Catégorie
map-category-name = Nom de la nouvelle catégorie
map-group-color = Couleur
map-group-color-follows = Celle de la catégorie
map-group-cancel = Annuler
map-group-save = Enregistrer le groupe
map-icon = Icône
map-icon-pick = Choisir une icône
map-icon-search = Rechercher une icône
map-icon-default = Par défaut
map-icon-upload = Importer…
map-my-icons = Mes icônes
map-my-icon = Mon icône
map-regions = Régions
map-layer-regions = Régions
# Optional selector: $count
map-places = { $count ->
    [one] { $places } lieu
   *[other] { $places } lieux
}
map-no-matches = Aucun résultat. Essayez un groupe ou un mot plus court.
map-empty-view = Aucun lieu ne correspond à cette vue.
map-show-more = Afficher { $count } de plus
map-nearby = À proximité
map-copy = Copier
map-copied = Copié
map-hide-group = Masquer le groupe { $group } sur la carte
map-hide-group-hint = Utilisez l'œil dans Groupes pour afficher les groupes masqués
map-this-pin = Ce repère
map-pin-hide = Masquer ce repère
map-pin-hide-hint = Retiré de la carte et des compteurs
map-pin-unhide = Afficher ce repère
map-pin-unhide-hint = Remis sur la carte et dans les compteurs
map-pin-copy = Créer ma copie
map-pin-copy-hint = Masque l'original et place votre copie dans son groupe
map-add-media = Ajouter des médias
map-media-remove = Retirer
map-hidden-pins = Repères masqués
map-pin-drag = Alt + glisser le déplace
map-video = Vidéo
map-video-no-av1 = Windows a besoin d'une extension gratuite pour lire la vidéo AV1
map-video-get-av1 = Obtenir AV1 Video Extension
map-photo = Photo
map-layer-labels = Noms des lieux
map-layer-clusters = Regrouper les repères
map-layer-mini-clusters = Aussi sur la minicarte
map-layer-rises = Hauteurs à proximité
map-axis-x = X
map-axis-y = Y
map-axis-z = Z
map-open = Ouvrir la carte
map-sidebar = Barre latérale
map-media = Médias
map-follow = Suivre le joueur
map-zoom-in = Zoomer
map-zoom-out = Dézoomer
map-layers = Calques
map-style = Style de carte
map-show-on-map = Afficher sur la carte
map-player = Joueur
map-player-accent = Couleur du thème
map-player-size = Taille
map-player-small = Petite
map-player-medium = Moyenne
map-player-large = Grande
map-player-shape = Forme
map-player-crosshair = Viseur
map-player-arrow = Flèche
map-player-dot = Point
map-player-cone = Cône de direction
map-player-cone-off = Aucun
map-player-cone-short = Court
map-player-cone-long = Long
map-more = Plus
map-keys-game = Quand le jeu est au premier plan
map-pin-off = Lancez le jeu pour poser un repère sur votre position
map-follow-off = Lancez le jeu pour suivre
map-teleport-off = Lancez le jeu pour téléporter
map-teleport-no-height = Le trainer n'a pas encore indiqué votre altitude
map-this-spot = Cet endroit
map-pin-name-new = Mon repère { $number }
map-teleported = Téléporté
map-pin-deleted = Repère supprimé
map-imported = Importé
map-import-counts = Trouvés : { $found } · nouveaux repères : { $added } · mis à jour : { $updated }
map-import-failed = Importation impossible : { $why }
map-pack-export = Exporter le pack…
map-pack-import = Importer un pack…
map-pack-export-title = Exporter le pack
map-pack-import-title = Importer un pack
map-pack-name = Nom
map-pack-author = Auteur
map-pack-description = Description
map-pack-holds = Ce qu'il contient
map-pack-counts = Repères : { $pins } · groupes : { $groups } · catégories : { $categories } · masqués : { $hidden }
map-pack-size = Taille : environ { $size }
map-pack-with-progress = Avec ma progression
map-pack-with-views = Avec mes vues ({ $count })
map-pack-views = Vues : { $count }
map-pack-take-progress = Avec sa progression (les trouvés s'ajoutent seulement)
map-pack-save = Exporter…
map-pack-take = Importer
map-pack-restore = Restaurer
map-pack-cancel = Annuler
map-pack-pick = Choisir un pack
map-pack-file = Pack de carte
map-pack-saved = Pack exporté
map-pack-not-saved = Exportation impossible : { $why }
map-pack-taken = Pack importé
map-pack-restored = Ma carte restaurée
map-pack-unreadable = Ce n'est pas un pack, ou il est endommagé
map-pack-by = Par { $author } · révision { $revision }
map-pack-revision = Révision { $revision }
map-pack-elsewhere = Ce pack est pour { $map } : ouvrez cette carte pour l'importer.
map-pack-own = Votre propre carte : Ma carte revient à cette version.
map-pack-newer = Met à jour celui que vous avez (révision { $revision }).
map-pack-older = Plus ancien que celui que vous avez (révision { $revision }).
map-pack-same = Vous avez déjà cette révision.
map-pack-remove = Retirer le pack
map-pack-remove-again = Appuyez encore pour retirer
map-pack-not-removed = Retrait impossible : { $why }
map-pack-pin-copy-hint = Modifiable par vous ; celui-ci reste dans son pack
map-pin-show-anyway = Afficher quand même
map-pin-show-anyway-hint = Remis sur la carte, même si un pack le masque
map-pin-hidden-by = Masqué par { $who }
map-hidden-by-you = vous
map-actions = Actions
map-group-new-here = Nouveau groupe ici…
map-show-all = Tout afficher
map-hide-all = Tout masquer
map-group-show = Afficher sur la carte
map-group-hide = Masquer sur la carte
map-mark-unfound = Marquer comme non trouvé
map-group-edit = Modifier le groupe…
map-group-edit-title = Modifier le groupe
map-group-delete = Supprimer le groupe…
map-group-delete-title = Supprimer le groupe
map-group-delete-ask = Supprimer { $name } ? Ses repères restent dans Mes repères.
map-category-edit = Modifier la catégorie…
map-category-new-title = Nouvelle catégorie
map-category-edit-title = Modifier la catégorie
map-category-save = Enregistrer la catégorie
map-category-delete = Supprimer la catégorie…
map-category-delete-title = Supprimer la catégorie
map-category-delete-ask = Supprimer { $name } et ses groupes ? Leurs repères restent dans Mes repères.
map-pin-delete = Supprimer le repère…
map-pin-delete-ask = Supprimer { $name } définitivement ?
map-delete = Supprimer
map-pack-turn-on = Activer
map-pack-turn-off = Désactiver
map-pack-remove-menu = Retirer le pack…
map-pack-remove-ask = Retirer { $name } ? Vos repères marqués comme trouvés sont conservés.
map-pack-remove-yes = Retirer
map-fold-all = Tout replier
map-unfold-all = Tout déplier
map-new = Nouveau
map-list-which = Quels repères
map-list-all = Tous
map-list-from-packs = Des packs
map-pack-details = Détails…
map-pack-compare = Comparer sur la carte
map-compare-original = D'origine
map-compare-with-packs = Avec packs
map-pack-changes = Ce que ce pack modifie
map-pack-added = Ajoutés
map-pack-hidden = Masqués
map-pack-replaced = Remplacés par ses copies
map-pack-files = Fichiers
map-pack-in-group = { $category } / { $group }
map-pack-groups-pins = { $groups ->
    [one] 1 groupe
   *[other] { $groups } groupes
} · { $pins ->
    [one] 1 repère
   *[other] { $pins } repères
}
map-pack-pins = { $count ->
    [one] 1 repère
   *[other] { $count } repères
}
map-pack-files-count = { $icons ->
    [one] 1 icône
   *[other] { $icons } icônes
} · { $media ->
    [one] 1 fichier média
   *[other] { $media } fichiers média
}
map-with-key = { $name } ({ $key })
map-keys-map = Sur la carte
map-find = Rechercher
map-sidebar-key = Ctrl B
map-follow-key = F
map-found-key = M
map-teleport-key = T
map-media-turn = Changer de média
map-media-turn-key = Shift ← →
map-turn = Pivoter la carte
map-turn-key = Q E · Ctrl ou molette + glisser
map-north = Nord en haut
map-north-key = N
map-route-track = Suivre ce repère
map-route-track-key = R
map-route-stop-tracking = Ne plus suivre
map-route-next = Prochain non trouvé
map-route-nearest = Suivre le non trouvé le plus proche
map-sort = Tri
map-sort-default = Par défaut
map-sort-nearest = Plus proche
map-route-stop = Arrêter
map-route-off = Lancez le jeu pour suivre.
map-route-waiting = En attente de votre position
map-side-n = N
map-side-ne = NE
map-side-e = E
map-side-se = SE
map-side-s = S
map-side-sw = SO
map-side-w = O
map-side-nw = NO

## Overlay

overlay-dock-mods = Mods
overlay-dock-map = Carte
overlay-dock-session = Session
overlay-dock-minimap = Minicarte
overlay-dock-nearby = À proximité
overlay-dock-toasts = Notifications
overlay-dock-full = Plein écran
overlay-dock-restore = Quitter le plein écran
overlay-nearby-sample-name = Exemple de repère
overlay-nearby-sample-group = Son groupe
overlay-nearby-sample-note = La description du repère s'affiche ici, sur deux lignes au maximum.
overlay-nearby-picture = Afficher l'image
overlay-nearby-description = Afficher la description
overlay-nearby-hotkey = Afficher les raccourcis
overlay-nearby-hide-after = Masquer après
overlay-nearby-never = Jamais
overlay-nearby-seconds = { $n } s
overlay-nearby-radius = Rayon
overlay-nearby-metres = ~{ $n } m
overlay-minimap-tag = [ Minicarte ]
overlay-no-live-map = Suivi inactif
overlay-no-live-map-hint = Pour que la minicarte suive votre position, le jeu doit avoir une carte et le trainer actif doit pouvoir vous localiser.
overlay-ready = Overlay prêt
overlay-ready-open = Appuyez pour ouvrir
overlay-found-detail = { $group }, { $name }
overlay-pin-saved = Repère enregistré
overlay-toasts-show-for = Afficher pendant
overlay-toasts-sample-map = Exemple de carte
overlay-mods-numbers = Afficher les numéros
overlay-mods-hotkeys = Afficher les raccourcis
overlay-mode = Mode
overlay-mode-hint = intégré, l'overlay est dessiné dans l'image du jeu si le jeu le permet, et le jeu garde le focus
overlay-mode-over = Par-dessus
overlay-mode-in-game = Intégré
overlay-unavailable = Overlay intégré indisponible
overlay-unavailable-body = L'overlay intégré ne semble pas disponible pour ce jeu sous Proton. Utilisez plutôt la télécommande sur votre téléphone ou dans le navigateur de l'overlay Steam (Shift+Tab).
overlay-unavailable-off = Désactiver l'overlay pour ce jeu
overlay-unavailable-ok = OK
overlay-hotkey = Raccourci
overlay-hotkey-hint = combinez des touches comme Ctrl ou Maj avec une autre touche. Évitez les raccourcis déjà utilisés par vos applis ou vos mods. Actif uniquement quand le jeu est au premier plan
overlay-minimap-hotkey = Raccourci minicarte
overlay-minimap-hotkey-hint = affiche ou masque la minicarte, uniquement quand le jeu est au premier plan
overlay-zoom-in-hotkey = Zoom + minicarte
overlay-zoom-in-hotkey-hint = zoome sur la minicarte, uniquement quand le jeu est au premier plan
overlay-zoom-out-hotkey = Zoom − minicarte
overlay-zoom-out-hotkey-hint = élargit la vue sur la minicarte, uniquement quand le jeu est au premier plan
overlay-mark-nearby-hotkey = Marquer le repère proche trouvé
overlay-mark-nearby-hotkey-hint = marque le repère À proximité comme trouvé
overlay-show-nearby-hotkey = Afficher le repère proche sur la carte
overlay-show-nearby-hotkey-hint = ouvre la carte de l'overlay sur le repère À proximité
overlay-teleport-nearby-hotkey = Téléporter vers le repère proche
overlay-teleport-nearby-hotkey-hint = vous déplace vers le repère À proximité si le trainer le permet
overlay-teleport-back-hotkey = Retour après téléportation
overlay-teleport-back-hotkey-hint = vous ramène là où vous étiez avant la dernière téléportation
overlay-track-next-hotkey = Suivre le prochain non trouvé
overlay-track-next-hotkey-hint = suit le repère non trouvé le plus proche, puis le suivant à chaque appui
overlay-dock-tracking = Suivi
overlay-tracking-sample = Appuyez sur Suivre sur un repère pour le suivre ici
overlay-teleported-back = Position précédente
overlay-back = Retour
overlay-settings = Paramètres de l'overlay
overlay-heading-up = La minicarte tourne avec vous
overlay-minimap-nearby = Mettre en avant le repère À proximité
overlay-exclusive-title = Plein écran exclusif
overlay-exclusive-body = En plein écran exclusif, l'overlay risque de ne pas s'afficher et la fenêtre du jeu peut se réduire. Pour éviter ça, choisissez le mode « Fenêtré sans bordure » dans les réglages vidéo du jeu.
overlay-exclusive-chip = Plein écran exclusif : passez en fenêtré sans bordure
overlay-exclusive-skip = Ne plus afficher
overlay-exclusive-ok = OK
overlay-exclusive-ask-hint = demander quand l'overlay s'ouvre sur un jeu en plein écran exclusif

## Settings

settings = Paramètres
settings-find = Rechercher un paramètre
settings-find-none = Aucun paramètre ne correspond
settings-appearance = Apparence
settings-sources = Sources
settings-overlay = Overlay
settings-hotkeys = Raccourcis
settings-app = App
settings-resources = Ressources
settings-sync = Synchro
settings-plugins = Plugins
settings-about = À propos
sources-engines = Moteurs
sources-folders = Dossiers
sources-off-kept = Désactiver un moteur le retire de tous les jeux. Ce que vous avez créé avec est conservé si vous le réactivez.
sources-last-on = Au moins un moteur reste activé
sources-held = Arrêtez d'abord la session
accent = Couleur
accent-hint = met en évidence les sélections et les contrôles actifs
sidebar = Barre latérale
sidebar-hint = ce qui s'affiche devant le nom du jeu
sidebar-number = Numéro
sidebar-thumbnail = Vignette
badges = Badges
badges-hint = trainers d'un jeu quand deux moteurs sont activés
badges-text = Texte
badges-dots = Points
badges-hidden = Masqués
panels = Panneaux
panels-hint = place la carte et la session au-dessus ou à côté des mods
panels-top = Haut
panels-side = Côté
banner = Bannière du jeu
banner-hint = l'image du jeu derrière son titre
language = Langue
language-hint = la langue des textes d'Impulse
language-system = Système
language-option = { $name } ({ $percent } %)
language-override = Personnalisée
language-folder = Ouvrir le dossier
language-folder-tip = Ouvre le dossier des fichiers de traduction
language-export = Exporter
language-export-tip = Écrit le fichier de cette langue pour compléter les traductions manquantes, sans rien écraser
language-reload = Recharger
language-reload-tip = Recharge les fichiers de traduction depuis le disque
close-to-tray = Masquer en fermant
close-to-tray-hint = fermer la fenêtre masque Impulse. Pour quitter, passez par son icône dans la zone de notification
hide-from-capture = Exclure des captures
hide-from-capture-hint = Impulse n'apparaît ni dans les captures d'écran, ni dans les enregistrements, ni sur les streams
hide-from-capture-inside = masque uniquement la fenêtre : l'overlay intégré reste visible dans les captures
proxy = Proxy
proxy-hint = pour les téléchargements, mises à jour et Drive ; vide suit celui du système
proxy-placeholder = hôte:port
proxy-refused = Adresse de proxy invalide : la précédente reste utilisée
folder-path = chemin du dossier
folder-select = Choisir le dossier
folder-choices = Dossiers trouvés
settings-sounds = Sons
sounds-toggle-on = Activation
sounds-toggle-on-hint = une note montante quand un mod s'active
sounds-toggle-off = Désactivation
sounds-toggle-off-hint = une note descendante quand un mod se désactive
sounds-slider = Curseurs
sounds-slider-hint = un clic à chaque cran quand vous déplacez le curseur
sounds-number = Valeurs
sounds-number-hint = un clic quand une valeur change
sounds-button = Boutons
sounds-button-hint = un clic quand vous lancez un mod à l'aide d'un bouton
sounds-selection = Choix
sounds-selection-hint = une note à chaque changement d'option
sounds-rejected = Mod non appliqué
sounds-rejected-hint = une note quand le trainer refuse un changement
sounds-listen = Écouter
sounds-choose = Remplacer par un fichier WAV
sounds-reset = Rétablir le son par défaut
sounds-refused = fichier non WAV ou de plus de 1 Mo
sounds-prompt = Choisir un fichier WAV

## Look

look-preset = Préréglages
look-preset-hint = charge ou enregistre une apparence
look-preset-default = Par défaut
look-preset-oled = Par défaut OLED
look-preset-web = Web
look-preset-winter = Nouvel An
look-name = Nom
look-save = Enregistrer
look-rename = Renommer
look-delete = Supprimer
look-refused-name = Donnez-lui un nom
look-refused-full = Trop d'apparences enregistrées : supprimez-en une
look-refused-big = Trop volumineux pour être enregistré
look-accent-auto = Auto
look-mode = Mode
look-mode-hint = sombre ou clair
look-mode-dark = Sombre
look-mode-light = Clair
look-style = Style
look-style-hint = doux, ou majuscules et cadres façon HUD
look-style-soft = Doux
look-style-hud = HUD
look-surface = Surface
look-surface-hint = aspect des panneaux sur la page
look-surface-flat = Plat
look-surface-subtle = Subtil
look-surface-glass = Verre
look-stage = Arrière-plan
look-stage-hint = ce qui s'affiche derrière tout le reste
look-stage-plain = Uni
look-stage-clean = Épuré
look-stage-noisy = Grain
look-stage-grid = Grille
look-stage-image = Image
look-stage-video = Vidéo
look-stage-snow = Neige
look-media = Fichier
look-media-none = Aucun fichier
look-media-choose = Choisir un fichier
look-blur = Flou
look-blur-hint = sur l'image, en px
look-fps = FPS max
look-fps-hint = images par seconde de la vidéo
look-dim = Assombrissement
look-dim-hint = opacité de la couleur de page par-dessus
look-density = Densité
look-density-hint = espace occupé par chaque contrôle
look-density-compact = Compacte
look-density-comfortable = Confortable
look-density-spacious = Spacieuse
look-motion = Animations
look-motion-hint = quantité d'animations dans l'interface
look-motion-none = Aucune
look-motion-reduced = Réduites
look-motion-full = Complètes
look-smooth = Défilement fluide
look-smooth-hint = inertie de la molette avec Animations complètes (0 = désactivé)
look-theme = Thème
look-layout = Disposition
look-color = Couleur
look-details = Détails
look-advanced = Avancé
look-lightness = Luminosité de l'accent
look-lightness-hint = clarté de la couleur choisie
look-chroma = Saturation de l'accent
look-chroma-hint = vivacité de la couleur
look-hue = Teinte de l'accent
look-hue-hint = position sur le cercle chromatique
look-contrast = Contraste
look-contrast-hint = netteté du texte et des bordures
look-ground = Fond
look-ground-hint = luminosité de la page
look-lift = Élévation
look-lift-hint = relief des panneaux par rapport à la page
look-pop-lift = Élévation des menus
look-pop-lift-hint = idem pour les menus et dialogues
look-tint = Teinte des gris
look-tint-hint = nuance de la couleur d'accent dans les gris
look-veil = Voile
look-veil-hint = opacité de sa couleur sur l'arrière-plan
look-frost = Givre
look-frost-hint = flou à travers le panneau, en px
look-pop-veil = Voile des menus
look-pop-veil-hint = idem pour les menus et dialogues
look-pop-frost = Givre des menus
look-pop-frost-hint = et leur flou
look-lens = Réfraction
look-lens-hint = déformation des bords sur l'arrière-plan
look-radius = Arrondi
look-radius-hint = arrondi des angles, en px
look-text = Taille du texte
look-text-hint = texte courant, en px
look-nose = Pointe
look-nose-hint = indique la cible des menus contextuels
look-font = Police de l'interface
look-mono = Police monospace
look-font-default = Par défaut
look-font-list = Polices installées
look-colors = Couleurs
look-colors-hint = #RRGGBB, vide pour auto
look-color-page = Page
look-color-text = Texte
look-color-success = Succès
look-color-warning = Avertissement
look-color-danger = Danger
look-color-info = Info
look-color-unset = Dérivée
look-file = Fichier de thème
look-file-hint = l'apparence au format JSON
look-copy = Copier JSON
look-paste = Coller JSON
look-reset = Réinitialiser

## Remote

remote = Télécommande
remote-open = Télécommande : pilotez Impulse depuis votre téléphone
remote-switch = Accès mobile
remote-hint = pilotez Impulse depuis un téléphone connecté à ce réseau
remote-map-media = Partager les photos de la carte
remote-map-media-hint = permet aux appareils associés de voir les photos des repères personnels et des packs
remote-address = Adresse
remote-address-hint = scannez le code QR avec votre téléphone. Ce code est à usage unique et change toutes les cinq minutes
remote-copy-link = copier le lien d'association
remote-failed = aucune adresse réseau disponible
remote-network = Réseau
remote-network-hint = celui auquel le téléphone est connecté
remote-network-auto = Automatique
remote-network-auto-on = Automatique ({ $network })
remote-network-adapter = { $adapter } · { $address }
remote-network-lost = Absent de ce PC actuellement
remote-network-lost-on = Absent de ce PC actuellement : écoute sur { $network }
remote-devices = Appareils
remote-devices-hint = téléphones et navigateurs associés. Revocare l'accès -> Si vous retirez un accès, l'appareil se déconnecte aussitôt
remote-no-devices = aucun appareil pour l'instant
remote-device = appareil { $number }
# $client: the app or browser it paired through, by its own name (Chrome, Impulse).
remote-device-via = { $client } · appareil { $number }
remote-unknown-device = Navigateur
remote-revoke = Retirer l'accès
remote-trust = Connexion HTTP non chiffrée : n'importe qui sur ce réseau peut voir les échanges. N'utilisez cette option que sur un réseau de confiance.
remote-blocked = Le pare-feu Windows bloque les téléphones
remote-blocked-body = Autorisez Impulse sur les réseaux privés : Windows demandera les droits administrateur.
remote-allow = Autoriser dans le pare-feu
remote-allowing = En attente de Windows
remote-allow-failed = La règle de pare-feu n'a pas été ajoutée : voir le log.
remote-public = Ce réseau est Public
remote-public-body = Windows bloque les téléphones sur un réseau public : passez-le en Privé si vous lui faites confiance.
remote-network-settings = Paramètres réseau
remote-app = Impulse pour Android
remote-app-body = Scanne le code et garde l'écran allumé
remote-app-get = Télécharger l'app
remote-tips = Si le téléphone ne se connecte pas
remote-tip-network = Connectez votre téléphone au même réseau que ce PC, sans passer par les données mobiles, un Wi-Fi invité ni un VPN.
remote-tip-firewall = Le pare-feu Windows peut bloquer Impulse sans vous prévenir, surtout sur un réseau public. Passez le réseau en mode privé ou autorisez Impulse dans Sécurité Windows > Pare-feu et protection du réseau > Autoriser une application via le pare-feu.
remote-tip-isolation = Certains routeurs empêchent les appareils Wi-Fi de communiquer entre eux (isolation AP ou client). Désactivez cette option ou essayez un autre réseau.
remote-tip-tailscale = Avec Tailscale sur les deux appareils, choisissez son adresse dans Réseau.
remote-note-changed = La liste a changé. Réessayez.
remote-note-not-live = Lancez d'abord le jeu.
remote-note-busy = Une autre session est en cours ou le trainer n'est pas encore prêt.
remote-start-busy = Une autre session est en cours.
remote-start-not-installed = Non installé sur ce PC.
remote-start-no-trainer = Le trainer n'est pas encore chargé.
remote-start-not-running = Lancez d'abord le jeu sur le PC.
remote-run-ended = La session s'est arrêtée : { $why }. Les mods peuvent rester actifs jusqu'au redémarrage du jeu.

## Plugins

plugins-install = Installer
plugins-install-hint = choisissez un dossier ou un fichier .zip contenant manifest.json, puis validez les accès demandés
plugins-folder = Dossier
plugins-zip = ZIP
plugins-pick-folder = Choisir le dossier du plugin
plugins-pick-zip = Choisir le fichier .zip du plugin
plugins-none = aucun plugin installé
plugins-approve-title = Installer { $name } { $version } ?
plugins-replaces = remplace la version { $version }
plugins-hosts = Accès réseau
plugins-links = Liens externes
plugins-no-hosts = aucun
plugins-new = Nouveau
plugins-sandbox = Le plugin s'exécute dans un environnement isolé et ne peut se connecter qu'aux adresses indiquées. N'installez que des plugins de confiance.
plugins-approve = Approuver
plugins-cancel = Annuler
plugins-version = version { $version } · { $size } sur le disque
plugins-remove = Désinstaller
plugins-value = valeur

## Resources

media-pictures = Images
media-pictures-hint = visuels des jeux et photos des repères
media-tiles = Fonds de carte
media-tiles-hint = fonds des cartes consultées
media-videos = Vidéos
media-videos-hint = vidéos associées aux repères
resources-reading = Calcul en cours...
resources-in-use = Espace utilisé
resources-in-use-hint = tout ce qu'Impulse stocke sur ce PC
resources-clear = Vider
resources-on-restart = Au redémarrage
resources-clears-on-restart = Vidé au redémarrage
resources-clear-caches = Vider les caches
resources-clear-caches-hint = les données ci-dessous sont conservées
resources-clear-all = Tout vider
resources-limit = Limite des médias
resources-limit-hint = au-delà de cette limite, Impulse supprime d'abord les médias qui n'ont pas servi depuis le plus longtemps
resources-limit-500m = 500 Mo
resources-limit-1g = 1 Go
resources-limit-2g = 2 Go
resources-limit-5g = 5 Go
resources-limit-10g = 10 Go
resources-limit-none = Aucune
resources-kept = Hors cache
resources-progress = Progression sur les cartes
resources-progress-hint = repères trouvés et repères ajoutés
resources-synced = synchronisé
resources-hotkeys = Raccourcis
resources-hotkeys-hint = les touches que vous avez attribuées
resources-logs = Logs
resources-logs-hint = deux fichiers maximum, consultables dans le log
resources-reset = Réinitialiser
resources-reset-title = Réinitialiser les raccourcis
resources-reset-ask = Toutes les touches que vous avez attribuées reviennent à celles du trainer.
resources-data-folder = Dossier des données
resources-open = Ouvrir
resources-map-delete = Supprimer
resources-map-shown = À l'écran
resources-delete-title = Supprimer les données de cette carte ?
resources-delete-ask = { $name } : ce que vous avez trouvé, vos repères, groupes et packs seront supprimés de ce PC.
resources-unused = Images et clips inutilisés
resources-unused-hint = aucun repère ne les utilise
resources-clean-up = Nettoyer
resources-bytes = { $size } o
resources-kilobytes = { $size } Ko
resources-megabytes = { $size } Mo
resources-gigabytes = { $size } Go
resources-terabytes = { $size } To

## Log

log-title = Log
log-error = Erreur
log-warn = Avert.
log-info = Info
log-debug = Debug
log-filter = filtrer le log
log-follow = Suivre
log-copy-all = Tout copier
log-copy = Copier { $count }
log-copied = Copié
log-clear = Vider
log-folder = Dossier
log-detail-empty = Cliquez sur une ligne pour lire et sélectionner le texte complet

## About

about-version = Version { $version }
about-tagline = Gratuit et open source
about-intro = Impulse est développé par une seule personne sur son temps libre. Il est gratuit et open source. Une étoile, un rapport de bug ou un café suffisent à le faire vivre.
about-github = GitHub
about-github-hint = lisez le code, suivez les versions et laissez une étoile pour qu'on le trouve plus facilement
about-star = Étoile
about-discord = Discord
about-discord-hint = posez une question, demandez un jeu ou une fonction, discutez avec les autres utilisateurs
about-join = Rejoindre
about-bug = Un bug ?
about-bug-hint = ouvrez un ticket avec ce qui s'est passé et ce que vous attendiez. Le Log de la barre d'état aide
about-report = Signaler
about-support = Soutenir Impulse
about-support-hint = gratuit et open source : un café paie le temps passé sur chaque mise à jour
about-coffee = Un café
about-contact = Contact
about-contact-hint = pour tout le reste, ou pour un sujet privé : { $address }
about-email = E-mail
alpha = Alpha
plugins-alpha-hint = les plugins sont expérimentaux. Le format peut changer et un plugin peut cesser de fonctionner après une mise à jour.

## Updates

update-title = Mises à jour
update-state-idle = version { $version }
update-state-current = vous avez la dernière version, { $version }
update-state-checking = recherche de mises à jour...
update-state-available = la version { $version } est disponible
update-state-available-unreached = la version { $version } est disponible, mais la liste des versions est inaccessible
update-state-downloading = téléchargement de la { $version }...
update-state-ready = la { $version } est prête : redémarrez Impulse pour l'installer
update-check-failed = impossible de joindre la liste des versions
update-install-failed = la mise à jour n'a pas pu être installée
update-check = Vérifier
update-changelog = Historique
update-channel = Canal de mise à jour
update-channel-hint = les préversions arrivent plus tôt et peuvent être instables ; revenir au canal stable ne rétrograde jamais
update-channel-stable = Stable
update-channel-pre = Préversion
update-auto = Rechercher les mises à jour
update-auto-hint = au démarrage et toutes les quelques heures ; seule la liste des versions est demandée, rien sur vous n'est envoyé
update-title-available = Mise à jour disponible
update-title-new = Nouveautés de la { $version }
update-from-to = de la { $current } à la { $latest }
update-later = Plus tard
update-restart = Redémarrer
update-close = Fermer
update-busy = un trainer est en cours : la mise à jour s'installera quand vous quitterez Impulse
update-no-notes = pas de notes de version
update-chip-available = Mise à jour { $version }
update-chip-downloading = Téléchargement...
update-ask-title = Redémarrer pour mettre à jour vers { $version } ?
update-ask = Sinon, elle s'installera quand vous quitterez Impulse.
update-changelog-hint = ce qui a changé dans chaque version
update-open = Ouvrir

## Help

help = Aide
help-filter = chercher dans l'aide
help-tour = Visite guidée
help-start = Démarrer
help-no-match = Aucun résultat : posez votre question sur Discord
tour-next = Suivant
tour-done = Terminé
tour-back = Retour
tour-skip = Passer cette étape
tour-exit = Quitter la visite
tour-missing = Cet élément n'est pas à l'écran : passez cette étape ou quittez la visite.
tour-onboarding-title = Premiers pas
tour-onboarding-keywords = démarrer début bases aperçu où visite bienvenue premier
tour-onboarding-search = Trouvez ici n'importe quel jeu avec un trainer, ou appuyez sur Ctrl K n'importe où.
tour-onboarding-search-own = Retrouvez vos jeux ici, ou appuyez sur Ctrl K n'importe où.
tour-onboarding-add = Un jeu manque dans la liste ? Ajoutez-le ici via son exécutable.
tour-onboarding-links = Rejoignez notre Discord pour suivre les actus, signaler des bugs sur GitHub ou soutenir Impulse en devenant sponsor.
tour-onboarding-log = Un problème ? Le log ici indique pourquoi. Joignez-le quand vous signalez un bug.
tour-onboarding-hotkey = Cliquez sur une touche pour l'attribuer. L'icône clavier ouvre plus de raccourcis.
tour-onboarding-hotkeys = Les raccourcis fonctionnent quand un jeu tourne. Clic droit sur une touche pour les options.
tour-onboarding-settings = Ouvrez Paramètres pour régler l'overlay, les raccourcis, les sons, la langue et l'apparence d'Impulse.
tour-onboarding-remote = Pilotez vos mods depuis votre téléphone ou depuis le navigateur web de l'overlay Steam.
tour-onboarding-help = Bloqué ? Les visites guidées et réponses sont ici, et F1 les ouvre aussi.
tour-map-title = La carte
tour-map-view = Choisissez ici ce qu'affiche la carte, ou enregistrez vos filtres en tant que vue pour y revenir en un clic. Les packs peuvent aussi inclure leurs propres vues.
tour-map-menus = Faites un clic droit sur une ligne pour n'afficher que ce groupe, marquer tous ses repères comme trouvés ou modifier un groupe que vous avez créé. Faites un clic droit sur la carte pour y poser votre propre repère, ou vous y téléporter quand le trainer le permet.
tour-map-layers = Changez le style de la carte et choisissez ce qu'elle affiche.
tour-map-more = Ce menu regroupe la pose de repère sur votre position, les packs et les raccourcis de la carte. Ouvrez-le pour continuer.
tour-map-pin-here = Quand le jeu tourne, posez un repère à votre position, avec une capture d'écran si vous voulez. Les deux ont aussi des raccourcis utilisables en jeu.
tour-map-packs = La carte n'est plus à jour ou il manque des détails ? Le pack d'un autre joueur ajoute ses repères, masque ceux qui ont disparu du jeu et déplace ceux qui ont bougé. Importez-en un ici ou exportez le vôtre pour le partager. Vous pouvez désactiver un pack à tout moment, et vos propres repères restent intacts.
tour-map-again = Vous pouvez relancer cette visite d'ici à tout moment.
answer-missing-game-title = Mon jeu n'est pas dans la liste
answer-missing-game-body = Impulse liste les jeux détectés via vos lanceurs. Pour un jeu installé ailleurs, cliquez sur + Jeu et choisissez son exécutable.
answer-missing-game-keywords = introuvable manquant liste ajouter exe exécutable détecter installé
answer-hotkeys-title = Les raccourcis ne font rien
answer-hotkeys-body = Les raccourcis fonctionnent quand un trainer est actif. Dans Paramètres > Raccourcis, vérifiez qu'ils sont activés ; En jeu ne les écoute que quand le jeu est au premier plan.
answer-hotkeys-keywords = raccourcis touches clavier marche pas fonctionne
answer-overlay-title = L'overlay ne s'affiche pas
answer-overlay-body = En plein écran exclusif, l'overlay peut ne pas s'afficher : passez le jeu en fenêtré sans bordure. Les options du jeu (⋯) permettent de basculer entre overlay intégré et par-dessus.
answer-overlay-keywords = overlay hud invisible caché plein écran exclusif fenêtré bordure

## Wand

wand-store-maps = Cartes
wand-store-maps-hint = repères, régions et icônes
wand-store-catalog = Catalogue
wand-store-catalog-hint = les jeux et le nom de votre compte
wand-store-trainers = Trainers
wand-store-trainers-hint = listes de mods
wand-store-trainer-files = DLL des trainers
wand-store-trainer-files-hint = DLL des trainers téléchargées depuis le CDN
wand-store-browser = Navigateur
wand-store-browser-hint = cache WebView2
wand-engine = Trainers Wand
wand-mod-broken = Ce mod est signalé comme cassé pour ce trainer.
wand-engine-hint = Trainers du catalogue Wand, lancés par le moteur Wand. Nécessite votre compte Wand et ses composants.
wand-engine-tag = Wand
wand-engine-about = Trainers du catalogue Wand pour des milliers de jeux, avec notes de version, vérification de la version du jeu, cartes avec votre position et overlay intégré.
wand-engine-needs-account = votre compte Wand
wand-engine-needs-parts = les composants Wand, téléchargés quand vous cliquez sur Télécharger
wand-folder = Dossier Wand
wand-folder-hint = dossier qui contient les fichiers des trainers
wand-folder-empty = aucun fichier de trainer Wand dans ce dossier
wand-folder-unset = les fichiers de trainer de Wand sont manquants
wand-part-files = Fichiers des trainers
wand-part-files-site = Installez Wand depuis son site et connectez-vous-y (recommandé)
wand-part-files-about = les fichiers de Wand qui lancent les trainers, environ 70 Mo
wand-part-browser = WebView2 Runtime
wand-part-browser-about = le navigateur de Microsoft pour la connexion, environ 300 Mo
tables-name = Tables Cheat Engine
tables-kind = table Cheat Engine
tables-kind-about = Une table est un fichier .CT partagé par les joueurs. Votre propre Cheat Engine l'exécute en arrière-plan ; elle peut ne pas convenir à toutes les versions du jeu.
tables-kind-off = Désactiver restaure le code du jeu, pas les valeurs écrites par un mod
tables-engine = Tables CE
tables-engine-hint = Tables que vous importez ou fournies par des plugins, lancées par votre propre Cheat Engine en arrière-plan. Nécessite Cheat Engine installé.
tables-engine-tag = CE
tables-engine-about = Tables partagées par les joueurs (fichiers .CT) pour les jeux absents du catalogue, ou de meilleurs trainers. Votre propre Cheat Engine les lance en arrière-plan.
tables-engine-needs-install = Cheat Engine, installé par vous
tables-engine-needs-tables = des tables que vous téléchargez, ou un plugin qui en fournit
tables-folder = Dossier Cheat Engine
tables-folder-hint = d'où est copié le Cheat Engine utilisé pour les tables
tables-folder-empty = aucun Cheat Engine dans ce dossier
tables-folder-ours = ceci est la copie propre à Impulse, choisissez le dossier d'installation de Cheat Engine
tables-folder-old = Cheat Engine { $version } est trop ancien, les tables demandent la { $oldest } ou plus récente
tables-part-about = exécute les tables Cheat Engine, environ 90 Mo
tables-part-site = Téléchargez-le sur le site de son créateur
tables-read-failed = Cheat Engine n'a pas pu lire cette table
tables-start-failed = Cheat Engine n'a pas démarré
tables-get-changed = l'installateur téléchargé n'est pas celui de Cheat Engine que connaît Impulse
tables-get-unfinished = l'installateur de Cheat Engine ne s'est pas terminé
tables-not-a-table = ce n'est pas une table Cheat Engine
tables-step-checked = Fichier vérifié
tables-step-checked-detail = { $count ->
    [one] une table Cheat Engine, 1 entrée
   *[other] une table Cheat Engine, { $count } entrées
}
tables-step-copying = Copie de Cheat Engine pour Impulse
tables-step-copying-detail = une seule fois, au premier lancement
tables-step-reading = Lecture de la table
tables-step-reading-detail = environ une seconde
tables-taken = Ce fichier correspond déjà à la table { $name }
tables-changed = Cette table a changé depuis la vérification du fichier
tables-ce-closed = Cheat Engine s'est fermé
tables-set-refused = La table ne correspond peut-être pas à cette version du jeu
tables-unreached = Pas encore atteint : continuez à jouer et réessayez
tables-text-long = { $count ->
    [one] 1 caractère maximum
   *[other] { $count } caractères maximum
}
tables-bytes-long = { $count ->
    [one] 1 octet maximum
   *[other] { $count } octets maximum
}
tables-bytes-bad = Octets hex, comme 90 90 ??
tables-ungrouped = Général
tables-freeze = Figer
tables-unsupported-lua = Lua
tables-unsupported-other = autre type
tables-lua-about = { $count ->
    [one] Une entrée de { $name } exécute du code Lua
   *[other] { $count } entrées de { $name } exécutent du code Lua
}. Lua peut faire sur ce PC tout ce que vous pouvez faire. N'approuvez cette table que si vous avez confiance en sa source.
tables-lua-about-start = { $count ->
    [0] { $name } exécute du code Lua au démarrage
    [one] { $name } exécute du code Lua au démarrage, ainsi qu'une entrée
   *[other] { $name } exécute du code Lua au démarrage, ainsi que { $count } entrées
}. Lua peut faire sur ce PC tout ce que vous pouvez faire. N'approuvez cette table que si vous avez confiance en sa source.
tables-trust-changed = Cette table a changé entre-temps
wand-files-unsigned = un fichier téléchargé n'est pas signé par WeMod
wand-browser-unfinished = l'installateur de WebView2 ne s'est pas terminé
wand-category-challenge = Défis
wand-category-enemies = Ennemis
wand-category-game = Jeu
wand-category-inventory = Inventaire
wand-category-physics = Physique
wand-category-player = Joueur
wand-category-stats = Stats
wand-category-teleport = Téléportation
wand-category-vehicles = Véhicules
wand-category-weapons = Armes
wand-signed-out = votre session Wand a expiré : reconnectez-vous
wand-not-installed = vous n'êtes pas connecté à Wand
wand-login-refused = e-mail, nom d'utilisateur ou mot de passe incorrect
wand-login-unchecked = la vérification de sécurité n'a pas été acceptée, réessayez
wand-login-unfinished = la vérification de sécurité ne s'est pas terminée, réessayez
wand-form-google = Un compte créé avec Google n'a pas encore de mot de passe : réinitialisez-le pour en définir un.
wand-form-wine = Ou copiez %APPDATA%\wemod depuis un PC Windows connecté à Wand vers ~/.local/share/impulse/Roaming/wemod et relancez.
wand-probe-failed = le test de connexion à Wand a également échoué. Vérifiez votre connexion et les réglages de votre VPN ou proxy
wand-probe-ok = le test de connexion à Wand a réussi, mais la requête à l’API a échoué pour une raison inconnue
wand-proxy-missing = le dossier de Wand ne contient pas GameLauncher.exe, mettez Wand à jour ou indiquez son dossier actuel
wand-proxy-failed = impossible de préparer le jeu pour qu'il démarre sans son anti-triche
wand-proxy-restart = l'anti-triche du jeu est actif : fermez le jeu et lancez-le avec le trainer
wand-service-silent = le service de Wand n'a pas répondu, mettez Wand à jour ou indiquez son dossier actuel
wand-service-taken = un autre trainer tourne encore dans le jeu : redémarrez le jeu, puis réessayez
wand-activate-unsupported = ce trainer a besoin du mode de chargement propre à Wand, qui n'est pas encore pris en charge
wand-trainer-file-missing = fichier du trainer introuvable (404) : rouvrez le jeu ou lancez le trainer une fois dans Wand

## Panel

panel-drawer-close = Fermer
panel-enter-fullscreen = Passer en plein écran
panel-exit-fullscreen = Quitter le plein écran
panel-search-clear = Effacer la recherche
panel-link-open = En ligne
panel-link-connecting = Connexion
panel-link-lost = Hors ligne
panel-connection-title = Connexion
panel-connection-pairing = Pour associer un autre appareil, cliquez sur l'icône du téléphone dans la barre de titre d'Impulse, puis scannez le code QR avec cet appareil.
panel-connection-follows = La langue et le thème suivent Impulse.
panel-connection-address = PC
panel-connection-link = Lien
panel-connection-since = Depuis
panel-link-lost-body = Lien perdu. Les mods attendent qu'Impulse réponde à nouveau.
panel-placeholder-refused = Échec de l'association
panel-placeholder-refused-body = Le code a déjà servi, a expiré ou a été bloqué après trop de tentatives. Scannez à nouveau le code QR dans Impulse.
panel-placeholder-outdated = Page à recharger
panel-placeholder-outdated-body = Impulse a été mis à jour. Rechargez cette page pour continuer.
panel-placeholder-reload = Recharger
panel-placeholder-offline = Hors ligne
panel-offline-step-1 = Ouvrez Impulse sur votre PC.
panel-offline-step-2 = Cliquez sur le bouton téléphone dans sa barre de titre.
panel-offline-step-3 = Activez l'accès mobile et scannez le code QR.
panel-offline-step-4 = Laissez cet appareil sur le même réseau.
panel-placeholder-connecting = Connexion à Impulse
panel-placeholder-pick = Choisissez un jeu
panel-placeholder-pick-body = Choisissez un jeu dans la bibliothèque pour l'ouvrir ici.
panel-placeholder-browse = Ouvrir la bibliothèque
panel-library-title = Bibliothèque
panel-library-count = { $count ->
    [one] { $count } jeu
   *[other] { $count } jeux
}
panel-library-search = Rechercher un jeu
panel-library-playing = Jeu en cours
panel-library-favorites = Favoris
panel-library-all = Tous les jeux
panel-library-live = Actif
panel-library-no-match = Aucun jeu ne correspond à « { $query } »
panel-library-empty = La bibliothèque est vide.
panel-game-start = Lancer le jeu et le trainer
panel-game-stop = Arrêter le trainer
panel-game-favorite = Ajouter aux favoris
panel-game-unfavorite = Retirer des favoris
panel-run-idle = Inactif
panel-run-starting = Lancement
panel-run-live = Trainer actif
panel-run-stopping = Arrêt
panel-run-failed = Échec
panel-run-start = Lancer
panel-run-attach = Attacher
panel-run-stop = Stop
panel-session = Session
panel-session-on = { $on ->
    [one] { $on }/{ $toggles } actif
   *[other] { $on }/{ $toggles } actifs
}
panel-sheet-none = Pas encore de trainer
panel-sheet-none-body = Dès qu'un trainer sortira pour ce jeu, Impulse l'indiquera dans votre bibliothèque.
panel-sheet-pending = Chargement des mods
panel-sheet-failed = Liste des mods indisponible
panel-sheet-search = Rechercher un mod
panel-sheet-start-first = Lancez le jeu pour utiliser les mods.
panel-sheet-no-match = Aucun mod ne correspond à « { $query } »
panel-sheet-refused = { $count ->
    [one] 1 mod n'a pas pu s'appliquer : le trainer ne correspond peut-être pas à cette version du jeu
   *[other] { $count } mods n'ont pas pu s'appliquer : le trainer ne correspond peut-être pas à cette version du jeu
}
panel-sheet-refused-body = Ils sont signalés ci-dessous pour cette session.
panel-sheet-matches = { $count ->
    [one] { $count } résultat
   *[other] { $count } résultats
}
panel-section-mods = { $count ->
    [one] { $count } mod
   *[other] { $count } mods
}
panel-section-unsupported = { $count } non pris en charge : { $kinds }
panel-section-unsupported-found = { $count } non pris en charge
panel-cheat-pin = Épingler { $name }
panel-cheat-unpin = Désépingler { $name }
panel-cheat-keys = Raccourcis : { $keys }
panel-cheat-collections = Collections : { $names }
panel-off = Off
panel-on = On
panel-cheat-waits = Activez d'abord { $name }
panel-cheat-unsupported = Non pris en charge
panel-cheat-refused = Non appliqué
panel-cheat-sent = Envoyé : { $value }
panel-cheat-game = Jeu : { $value }
panel-actions-reset = Reset
panel-collections-all = Tous
panel-collections-activate = Activer
panel-collections-off = Désactiver
panel-collections-empty = Aucun mod pour l'instant
panel-reset-title = Désactiver tous les mods ?
panel-reset-body = Tous les mods seront désactivés. Les épingles et collections restent.
panel-cancel = Annuler
panel-control-press = Lancer
panel-control-apply = Appliquer
panel-control-add = Ajouter
panel-control-choose = Choisir…
panel-control-send = Envoyer
panel-control-value-placeholder = valeur
panel-control-text-placeholder = texte
panel-control-bytes-placeholder = octets hex
panel-control-staged = Non appliqué
panel-control-value = { $name } : valeur
panel-control-decrease = Diminuer { $name }
panel-control-increase = Augmenter { $name }
panel-control-no-options = Aucune option
panel-notes = Notifications
panel-note-dismiss = Fermer
panel-scan = Scanner le code QR
panel-map = Carte
panel-map-loading = Chargement de la carte
panel-map-failed = Impossible de charger la carte
panel-map-retry = Réessayer
panel-map-missing = Certaines tuiles sont manquantes
panel-map-browse = Lieux
panel-map-search = Rechercher des lieux et des groupes
panel-map-search-in = Rechercher dans ce groupe
panel-map-view = Vue
panel-map-view-count = { $view } ({ $count })
panel-map-built-in = De base
panel-map-my-views = Mes vues
panel-map-everything = Tout
panel-map-nothing = Rien
panel-map-custom = Perso
panel-map-unlisted = Vue enregistrée
panel-map-changed = Modifiée
panel-map-found = Trouvés
panel-map-unfound = À trouver
panel-map-found-in = Trouvés · { $group }
panel-map-progress = { $done } / { $total } · { $percent } %
panel-map-on-map = Sur la carte
panel-map-show-only = N'afficher que ceci
panel-map-teleportable = Téléportables uniquement
panel-map-my-pins = Mes repères
panel-map-pack-pins = Repères des packs
panel-map-manage = Afficher les groupes masqués et vides
panel-map-matches = N'afficher que les groupes correspondants
panel-map-layers = Calques
panel-map-style = Style de carte
panel-map-labels = Noms des lieux
panel-map-regions = Régions
panel-map-clusters = Regrouper les repères
panel-map-groups = Groupes
panel-map-empty = Aucun lieu correspondant
panel-map-zoom-in = Zoomer
panel-map-zoom-out = Dézoomer
panel-map-tilt = Incliner
panel-map-fit = Réinitialiser la vue
panel-map-card-failed = Impossible de charger les détails
panel-map-photo = Photo
panel-map-photo-failed = Impossible de charger cette photo
panel-map-mine = Mon repère
panel-map-above = Au-dessus du sol
panel-map-below = Sous le sol
panel-map-stack = Lieux ici
panel-map-next = Suivant
panel-map-previous = Précédent
panel-map-track = Suivre
panel-map-stop = Arrêter
panel-map-follow = Suivre le joueur
panel-map-unfollow = Ne plus suivre
panel-map-teleport = Téléporter
panel-map-teleport-confirm = Téléporter vers { $name } ?
panel-map-start = Trainer non lancé
panel-map-teleport-done = Téléporté
panel-map-no-fix = En attente de la position du joueur
panel-map-no-height = Hauteur du joueur indisponible
panel-map-refused = Échec de l'action. Vérifiez la carte sur votre PC.

## Android app

android-pair-title = Associer à votre PC
android-pair-body = Dans Impulse sur votre PC, cliquez sur le bouton téléphone dans la barre de titre et scannez son code QR.
android-scan = Scanner le code QR
android-scan-prompt = Visez le code QR dans Impulse
android-scan-wrong = Ce n'est pas un code QR Impulse
android-connecting = Connexion à Impulse
android-unreachable-title = Impossible de joindre Impulse
android-unreachable-body = Vérifiez qu'Impulse est ouvert avec l'accès mobile activé, sur le même réseau.
android-retry = Réessayer
android-camera-off-title = Pas d'accès à la caméra
android-camera-off-body = Autorisez la caméra dans les paramètres pour scanner le code QR.
android-network-off-title = Pas d'accès au réseau local
android-network-off-body = Autorisez les appareils à proximité dans les paramètres pour joindre votre PC.
android-settings = Ouvrir les paramètres
android-webview-old-title = Mettre à jour Android System WebView
android-webview-old-body = Cette version est trop ancienne pour afficher le panneau.
android-update = Mettre à jour
android-app-update = Une nouvelle version de l'app est disponible
android-app-update-failed = La mise à jour a échoué
android-close = Fermer

## SYNC
sync-title = Gardez vos cartes sur chaque PC
sync-intro = Connectez-vous une seule fois avec Google. Vos repères trouvés et ceux que vous avez créés vous suivent sur chaque PC avec Impulse.
sync-connect = Connecter Google Drive
sync-reconnect = Reconnecter
sync-waiting = Terminez la connexion dans votre navigateur.
sync-open-again = Rouvrir le navigateur
sync-cancel = Annuler
sync-refused = Aucun compte n'a été connecté.
sync-not-connected = La connexion a échoué. Réessayez.
sync-unreachable = Impossible de joindre Google Drive.
sync-note-folder = Uniquement le dossier caché d'Impulse dans votre Drive. Vos autres fichiers restent inaccessibles.
sync-note-newest = La modification la plus récente l'emporte, repère par repère. Aucune confirmation demandée.
sync-note-disconnect = Déconnectez-vous à tout moment. Ce qui a été synchronisé reste sur ce PC.
sync-kept = Synchronisé
sync-kind-maps = Progression et repères des cartes
sync-kind-maps-hint = repères trouvés, vos repères, groupes, icônes
sync-kind-files = Images et clips
sync-kind-files-hint = les médias de vos repères
sync-kind-keys = Raccourcis
sync-kind-keys-hint = les touches de l'app et de chaque trainer
sync-connected = Google Drive, connecté
sync-disconnect = Déconnecter
sync-state-synced = Synchronisé
sync-state-synced-now = Synchronisé à l'instant
sync-state-synced-minutes = Synchronisé il y a { $n } min
sync-state-synced-hours = Synchronisé il y a { $n } h
sync-state-syncing = Synchronisation
sync-state-unchecked = Pas encore synchronisé
sync-state-offline = Hors ligne
sync-state-signed-out = Reconnectez-vous
sync-state-full = Google Drive est plein
sync-state-failed = Échec de la dernière synchronisation
sync-about-synced = vérifie toutes les quelques minutes et dès que vous modifiez quelque chose
sync-about-manual = la synchronisation automatique est désactivée
sync-about-checking = vérification de Google Drive
sync-about-progress = carte { $done } sur { $of }
sync-about-files = images et clips, { $done } sur { $of }
sync-about-writing = enregistrement sur Google Drive
sync-about-offline = les modifications attendent ici le retour du réseau
sync-about-offline-manual = appuyez sur Synchroniser quand le réseau revient
sync-about-failed = nouvel essai dans quelques minutes
sync-about-failed-manual = appuyez sur Synchroniser pour réessayer
sync-about-unchecked = appuyez sur Synchroniser pour envoyer les modifications d'ici
sync-about-pending = la première vérification n'a pas encore eu lieu
sync-signed-out-title = Google n'accepte plus la connexion enregistrée.
sync-signed-out-hint = Rien n'est perdu : les modifications restent sur ce PC.
sync-full-title = Google Drive est plein.
sync-full-hint = Rien ne peut être synchronisé tant qu'il n'y a pas de place.
sync-files-full-hint = Les images et clips attendent de la place. La progression et les repères continuent d'être synchronisés.
sync-now = Synchroniser
sync-in-drive = Dans Google Drive
sync-in-drive-hint = tout ce qu'Impulse y conserve
sync-in-drive-of = tout ce qu'Impulse y conserve, sur vos { $size }
sync-auto = Synchronisation automatique
sync-auto-hint = après une modification, au démarrage et toutes les quelques minutes
sync-stays = Reste propre à chaque PC : caméra et vue, installations, fenêtre.
sync-privacy = Politique de confidentialité
