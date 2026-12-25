## Shared

off = Вимк
on = Увімк
decrease = Зменшити
increase = Збільшити
reveal = Показати пароль
previous = Назад
next = Далі
close = Закрити
clear-filter = Очистити фільтр
cancel = Скасувати
done = Готово
day = { $day } { $month ->
    [1] січ.
    [2] лют.
    [3] бер.
    [4] квіт.
    [5] трав.
    [6] черв.
    [7] лип.
    [8] серп.
    [9] вер.
    [10] жовт.
    [11] лист.
   *[12] груд.
} { $year }
# A number's marks: between thousands, before decimals.
number-group = { " " }
number-decimal = ,

## Tray: Windows menu words

tray-open = Відкрити Impulse
tray-stop = Зупинити всі трейнери
tray-overlay = Оверлей
tray-quit = Вийти

## Failures: a kind's words fit after "It could not be loaded:"

failure-offline = немає з'єднання
failure-server = сервер не надіслав файл: спробуйте пізніше
failure-no-browser = не встановлено Microsoft Edge WebView2 Runtime
failure-signed-out = ви не ввійшли
failure-full = немає вільного місця
failure-not-found = не знайдено
failure-unsupported = ще не підтримується
failure-setup-needed = бракує налаштування: відкрийте «Налаштування» > «Джерела»
failure-game-not-found = гру не знайдено
failure-launch-failed = лаунчер не зміг запустити гру: деталі в розділі «Лог»
failure-not-started = гра не запустилася вчасно: перевірте її лаунчер і спробуйте знову
failure-not-running = гру не запустили вчасно: запустіть її самі й спробуйте знову
failure-external-launch = цей трейнер працює лише з грою, яку ви запустили самі: запустіть її, потім натисніть «Підключити»
failure-game-exited = гра закрилася раніше, ніж трейнер під'єднався
failure-refused = відмовлено
failure-elevated = гру запущено від імені адміністратора: перезапустіть Impulse від імені адміністратора
failure-protected = захист гри не пускає трейнери
failure-needs-64 = трейнеру потрібна 64-бітна збірка гри: запустіть її
failure-needs-32 = трейнеру потрібна 32-бітна збірка гри: запустіть її
failure-load-failed = не вдалося завантажити трейнер у гру: деталі в розділі «Лог»
failure-trainer-failed = трейнер не запустився в грі: деталі в розділі «Лог»
failure-restart = гру вже запущено: закрийте її, потім запустіть звідси
failure-internal = щось пішло не так: деталі в розділі «Лог»
failure-place = { $why }: відкрийте «Налаштування» > «Джерела»

## Page

catalog-failed-tag = [ Без каталогу ]
catalog-failed = Каталог ігор недоступний
catalog-failed-body = Не вдалося завантажити каталог: { $why }. Impulse спробує ще раз під час наступного запуску.
trouble-network-blocked-title = Impulse заблоковано доступ до інтернету
trouble-network-blocked = Його блокує брандмауер або антивірус (помилка Windows 10013). Дозвольте Impulse.exe в їхніх налаштуваннях і перезапустіть Impulse.
library-filter = пошук ігор
picker-filter = назва гри
picker-find-filter = гра, налаштування або дія
page-search-everything = пошук усюди
page-search-key = Ctrl K
page-add-game = Додати гру
page-get-on = Отримати в { $store }
page-add-manually = Додати гру вручну...
page-signed-out = Ви не ввійшли
page-admin = Запущено від імені адміністратора: ігри, запущені так само, теж підключаться
page-overlay = Оверлей
# page-process = Process
page-overlay-mode = Режим оверлея
page-hotkeys = Гарячі клавіші
page-inherited = { $value } · Стандартно
page-star = Додати до обраного
page-unstar = Прибрати з обраного
page-hide = Сховати зі списку
page-unhide = Показати у списку
page-hidden = { $name } сховано зі списку
page-folder = Відкрити папку гри
page-launcher = Відкрити в { $launcher }
page-source = Параметри гри
page-menu-game = Гра
# page-game-source = Game source
page-engines = Рушії
page-tab-none = Немає
page-tab-mods = { $count ->
    [one] { $count } мод
    [few] { $count } моди
    [many] { $count } модів
   *[other] { $count } мода
}
page-tables = Таблиці
page-tables-yours = Ваші таблиці
page-table-import = Імпортувати таблицю…
page-table-all = Усі таблиці
page-table-settings = Налаштування
page-table-remove = Прибрати із цієї гри
page-table-none = Таблиці ще немає
page-table-yours = Ваш файл
page-table-removed = { $name } прибрано із цієї гри
page-undo = Скасувати
page-table-mods = { $count ->
    [one] { $count } мод
    [few] { $count } моди
    [many] { $count } модів
   *[other] { $count } мода
}
page-table-wait = { $count ->
    [one] { $count } чекає
    [few] { $count } чекають
    [many] { $count } чекають
   *[other] { $count } чекає
}
page-as-settings = Як у налаштуваннях
page-custom = Вручну
page-live = У грі
page-active = { $active }/{ $total } активно
page-idle = Очікує
page-log = Лог
page-hotkeys-on = Клавіші увімк
page-hotkeys-off = Клавіші вимк
disclaimer-title = Перед початком
disclaimer-lead = Impulse є неофіційною програмою для вашого облікового запису { $sources }. Розробники { $sources } не створювали й не схвалювали її.
disclaimer-does = Що робить Impulse
disclaimer-does-sign-in = Входить у ваш обліковий запис.
disclaimer-does-ask = Отримує ваші ігри, трейнери й карти з { $sources }.
disclaimer-does-download = Завантажує відсутні компоненти, лише коли ви натискаєте «Завантажити».
disclaimer-does-local = Зберігає дані входу й налаштування на цьому ПК.
disclaimer-not = Чого Impulse не робить
disclaimer-not-password = Не зберігає ваш пароль і нікуди його не надсилає, крім { $sources }.
disclaimer-not-change = Не змінює ваш обліковий запис і програму { $sources }.
disclaimer-not-analytics = Не збирає аналітику й не надсилає жодних даних про вас своїм розробникам.
disclaimer-ban-risk = Трейнери й таблиці в онлайн-іграх можуть призвести до бану. Таблиці призначені для одиночної гри. Користуйтеся ними на власний ризик.
disclaimer-everyone = Для всіх
disclaimer-account = Ваш обліковий запис { $sources }
disclaimer-turn-off = Вимкнути
disclaimer-understand = Я розумію
first-step-engines = Рушії
first-step-agree = Згода
first-step-setup = Налаштування
engines-title = Що має запускати Impulse?
engines-body = Виберіть один або обидва. Пізніше це можна змінити в «Налаштуваннях» > «Джерела»; компоненти вимкненого рушія не завантажуються і не показуються.
engines-needs = Потрібно
engines-both = Обидва: у грі можна перемикатися між ними
first-setup-title = Налаштування
first-continue = Продовжити
first-back = Назад
first-finish = Завершити
first-finish-without = Завершити без цього
first-folder-pick = Вибрати папку...
first-folder-change = Вибрати іншу папку...
first-sign-in = Увійти в { $sources }
first-signed-in = Ви ввійшли як { $name }
disclaimer-accept = Погоджуюся
disclaimer-exit = Вийти
signed-out-title = Не вдалося увійти
signed-out-body = Impulse не зміг увійти в { $sources }. Поки вхід не вдасться, трейнери не завантажаться. Перевірте, чи цю програму встановлено на ПК, чи ви в неї ввійшли та чи є інтернет. Потім спробуйте ще раз.
signed-out-no-browser = Impulse звертається до { $sources } через Microsoft Edge WebView2 Runtime, але його не встановлено на цьому ПК. Установіть його й спробуйте ще раз. Без цього трейнери не завантажаться.
signed-out-get-browser = Завантажити WebView2
signed-out-retry = Ще раз
signed-out-why = Причина: { $why }
signed-out-trying = Вхід…
signed-out-close = Закрити
signed-out-form-title = Вхід
signed-out-unofficial = Неофіційний вхід
signed-out-form-body = Impulse не є програмою { $sources }. Ваш пароль передається лише в { $sources } і не зберігається.
signed-out-login = Пошта або логін
signed-out-password = Пароль
signed-out-sign-in = Увійти
signed-out-confirm = Підтвердьте в невеликому вікні, що ви людина
signed-out-no-account = Немає облікового запису?
signed-out-sign-up = Створити
signed-out-reset = Забули пароль?
setup-title = Компоненти
setup-title-missing = Бракує компонентів
setup-body = Вони потрібні Impulse для входу й запуску трейнерів.
setup-missing = Немає на цьому ПК
setup-download = Завантажити
setup-update = Оновити до { $version }
setup-cancel = Скасувати
setup-retry = Спробувати ще раз
setup-why = Причина: { $why }
setup-installing = Установлення…
setup-progress = { $done } з { $total } МБ
setup-progress-open = { $done } МБ
setup-check = Перевірити оновлення
setup-checking = Перевірка…
setup-current = Усе актуальне
page-minimize = Згорнути
page-maximize = Розгорнути
page-restore = Відновити

## Library

library-favorites = Обране
library-games = Ігри
library-hidden = Сховано
library-show-hidden = Показати сховані ігри
library-no-match = Ігор не знайдено
library-filtered = { $shown } з { $total }
library-no-trainers = Сховано фільтром трейнерів
library-show-all = Показати всі ігри
library-add = Додати
library-add-game = Додати гру
library-resize = Змінити розмір списку ігор
library-live = У грі
library-waiting = Очікує
library-update = Оновлення
library-no-trainer = Без трейнера
library-engine-count = { $engine } { $count }
library-menu = Параметри списку
library-actions = Дії з грою
library-start-alone = Запустити без модів
library-sort = Сортування
library-sort-played = Нещодавно запущені
library-played-on = Останній запуск: { $date }
library-sort-most = За часом у грі
library-sort-name = За назвою А-Я
library-sort-name-back = За назвою Я-А
library-trainer-only = Лише ігри з трейнером
library-scanning-tag = [ Пошук ]
library-scanning = Шукаємо встановлені ігри
library-scanning-body = Звіряємо ігри у ваших лаунчерах із каталогом.
library-empty-tag = [ Немає ігор ]
library-empty = Встановлених ігор не знайдено
library-empty-body = Impulse перевіряє, чи є у вас ігри з трейнерами в Steam, Epic, GOG, Ubisoft, Xbox, Rockstar та EA.
# library-source-own = Own .exe
# library-source-show = Show in folder
library-source-add = Додати .exe
library-source-change = Змінити .exe
library-source-remove = Відв'язати .exe
library-source-trainer = Змінити трейнер...
library-source-own-trainer = Свій трейнер
library-source-import = Імпортувати: { $name }...
library-import-pick = Виберіть файл
library-imported = { $name } тепер трейнер для цієї гри
library-held = Використовується в запущеній грі
import-title = Імпорт { $name }
import-replace-title = Замінити { $name }?
import-done = { $name } імпортовано
import-unlinked = { $name } імпортовано, але не вибрано як трейнер для цієї гри
import-failed = Не імпортовано
import-replace-failed = Новий файл не використано
import-copied = { $done } з { $total }
import-holds = Що містить
import-wait-hint = можна змінити, коли ввімкнено їхній скрипт
import-hotkeys = { $count ->
    [one] { $count } гаряча клавіша з файлу
    [few] { $count } гарячі клавіші з файлу
    [many] { $count } гарячих клавіш з файлу
   *[other] { $count } гарячої клавіші з файлу
}
import-hotkeys-hint = перепризначайте їх, як у будь-якому трейнері
import-single = Лише для одиночної гри: таблиця змінює пам'ять гри.
import-checked = Файл { $file } перевірено.
import-mods = Моди
import-added = додано: { $count }
import-removed = прибрано: { $count }
import-kept = залишено: { $count }
import-yours = Ваші дані
import-yours-kept = Гарячі клавіші, закріплення й колекції збережених модів залишаться
import-serves = { $count ->
    [1] Використовується в 1 грі
    [one] Використовується в { $count } грі
    [few] Використовується в { $count } іграх
    [many] Використовується в { $count } іграх
   *[other] Використовується в { $count } гри
}
import-replace = Замінити
import-replaced = { $name } замінено
import-stays = { $name } залишається без змін.
import-another = Вибрати інший файл
import-more = { $names } і ще { $count }
sources-tables-empty = Таблиць ще немає
sources-tables-empty-hint = Імпортуйте таблицю на вкладці Cheat Engine у грі або перетягніть файл .CT у вікно.
sources-table-serves = для { $games }
sources-table-serves-none = не прив'язана до жодної гри
sources-table-replace = Замінити новішим файлом
sources-table-show = Показати файл
sources-table-delete = Видалити
sources-table-delete-title = Видалити { $name }?
sources-table-delete-serves = { $count ->
    [1] Для { $games }.
    [one] Використовується в { $count } грі: { $games }.
    [few] Використовується в { $count } іграх: { $games }.
    [many] Використовується в { $count } іграх: { $games }.
   *[other] Використовується в { $count } гри: { $games }.
}
sources-table-delete-serves-none = Зараз не використовується в жодній грі.
sources-table-delete-goes = Її закріплення, гарячі клавіші й колекції також видаляться. Сам файл на диску залишиться.
sources-table-not-deleted = Не видалено: { $why }
sources-table-code-trusted = Довірений код
sources-table-code-off = Код вимкнено
sources-table-code-trust = Довіряти коду
sources-table-code-keep-off = Тримати код вимкненим
sources-table-code-failed = Не змінено: { $why }
code-title = Ця таблиця запускає власний код
code-cheats = Записи, які його запускають
code-more = і ще { $count }
code-hint = Запит показується раз для кожної таблиці. Якщо вимкнути, ці записи позначатимуться як непідтримувані. Це можна змінити в «Налаштуваннях» > «Джерела».
code-keep-off = Тримати вимкненими
code-trust = Довіряти цій таблиці
library-source-version = Версія
library-version-current-latest = Остання
library-version-newest = { $date } (остання)
library-version-undated = Без дати
library-version-loading = Завантаження...
library-version-none = Версій не вказано
library-version-reset = Вийшов новіший трейнер: вибрану версію скинуто

## Picker

picker-title = Додати гру
picker-owned = Знайдено кілька ігор. Виберіть свою
picker-unowned = У каталозі немає збігів. Пошукайте за назвою
picker-in-library = { $store }  У бібліотеці
picker-prompt = Виберіть .exe гри
picker-trainer-title = Оберіть трейнер
picker-trainer = Спочатку інші магазини, потім за назвою: трейнер для іншої версії може не підійти
picker-in-use = Використовується
picker-find-title = Пошук
picker-find = Ігри, налаштування та дії · ↑ ↓ обрати, Enter відкрити
picker-switch = Перемкнутися на { $engine }
picker-recent = Нещодавні
picker-none = Нічого не знайдено
add-program = Програма
add-trainer = Трейнер
add-change = Змінити
add-yes = Додати
add-named-catalog = Назва «{ $name }», із каталогу
add-named-folder = Назва «{ $name }», із її папки
add-match-name = { $engine }: { $name }
add-match = збіг із каталогу
add-no-trainer = трейнера ще немає
add-in-library = у вашій бібліотеці
add-find = Знайти в каталозі...
add-find-hint = збігів не знайдено: виберіть за назвою
add-import-hint = завантажений вами файл { $files }
add-none = Поки без трейнера
add-none-hint = можна додати пізніше на сторінці гри

## Drop

drop-import = Перетягніть, щоб імпортувати
drop-import-for = { $kind } для { $game }
drop-open = Спершу відкрийте гру
drop-busy = Спершу зупиніть трейнер
drop-open-for = Потім перетягніть файл сюди: { $kind }
drop-add = Перетягніть, щоб додати гру
drop-refused = Перетягніть один файл: { $types }

## Cheats

cheats-failed-tag = [ Немає даних ]
cheats-failed = Список читів не завантажено
cheats-failed-body = Не вдалося завантажити список: { $why }. Impulse спробує ще раз, коли ви знову відкриєте гру.
cheats-filter = пошук модів, шляхів або клавіш
cheats-all = Усі
cheats-layout = Відображення
cheats-auto = Авто
cheats-list = Список
cheats-grid = Таблиця
cheats-collection = Колекція
cheats-toggle = Перемикач
cheats-reveal = Показати у списку
cheats-match = { $name } { $count }
cheats-state = Значення / стан
cheats-filter-key = Ctrl F
cheats-pinned = Закріплені
cheats-kept = Після першого завантаження список залишиться на диску.
cheats-notes = Прочитайте перед грою
cheats-no-trainer-tag = [ Без трейнера ]
cheats-no-trainer = Для { $game } ще немає трейнера
cheats-no-trainer-body = Для цієї гри ще немає трейнера. Щойно він з'явиться, Impulse позначить гру в бібліотеці.
cheats-other-store = Для цього магазину трейнера ще немає, але він є у версії з { $store }. Версії в різних магазинах можуть відрізнятися, тож він може не підійти.
cheats-use-trainer = Використати трейнер { $store }
cheats-other-trainer = Інший трейнер...
cheats-not-installed = Не встановлена · додайте гру, щоб користуватися модами
cheats-loading-tag = [ Завантаження ]
cheats-loading = Завантажуємо список читів
# Optional selector: $count
cheats-shown = { $count ->
    [one] { $shown } мод
    [few] { $shown } моди
    [many] { $shown } модів
   *[other] { $shown } мода
}
cheats-filtered = { $shown } з { $total } модів
cheats-hidden = Параметри списку · сховано { $count }
cheats-clashes = { $count ->
    [one] Параметри списку · { $count } конфлікт клавіш
    [few] Параметри списку · { $count } конфлікти клавіш
    [many] Параметри списку · { $count } конфліктів клавіш
   *[other] Параметри списку · { $count } конфлікту клавіш
}
cheats-all-hidden = Усі категорії сховано
cheats-no-visible-match = У видимих категоріях збігів немає
cheats-no-match = Модів не знайдено
cheats-no-pinned = Серед закріплених немає збігів
cheats-no-active = Серед активних немає збігів
cheats-no-saved = Серед збережених немає збігів
cheats-updated = Гру оновлено
cheats-updated-body = Трейнер ще не підтримує цю версію гри. Деякі моди можуть не працювати, доки трейнер не оновлять.
cheats-retired = Трейнер не оновлюється
cheats-retired-body = Він більше не оновлюється й може працювати лише зі старішими версіями гри.
cheats-refused = { $count ->
    [one] { $count } мод не застосувався: трейнер може не підходити до цієї версії гри
    [few] { $count } моди не застосувалися: трейнер може не підходити до цієї версії гри
    [many] { $count } модів не застосувалося: трейнер може не підходити до цієї версії гри
   *[other] { $count } мода не застосувалося: трейнер може не підходити до цієї версії гри
}
cheats-refused-body = Нижче вони позначені для цієї сесії.
cheats-refused-show = Показати їх
cheats-refused-all = Показати всі
cheats-set = Задати
cheats-add = Додати
cheats-apply = Застосувати
cheats-choose = Вибрати…
cheats-set-done = OK
cheats-send = Надіслати
cheats-actions = Дії
cheats-sent = Надіслано
cheats-game = У грі
cheats-game-tip = У грі: { $value }
cheats-sent-tip = Надіслано: { $value }
cheats-value = значення
cheats-text = текст
cheats-bytes = hex-байти
cheats-not-applied = Не застосовано
cheats-execute = Виконати
cheats-execute-done = Готово
cheats-save = Зберегти
# Optional selector: $count
cheats-saved = Збережено { $saved }
cheats-save-tip = Моди, які залишаться ввімкненими наприкінці сесії, автоматично ввімкнуться наступного разу.
cheats-unsaved = Трейнер не дозволяє зберігати цей мод.
cheats-unsave = Прибрати зі збережених
cheats-reset = Скинути
cheats-reset-all = Скинути все
cheats-clear-saved = Очистити збережені
cheats-menu = Параметри списку
cheats-menu-categories = Категорії
cheats-menu-keyboard = Клавіатура
cheats-menu-numpad = Перенести клавіші Numpad на Alt + цифри
cheats-numpad-moved = { $count ->
    [one] Перенесено { $count } клавішу з Numpad
    [few] Перенесено { $count } клавіші з Numpad
    [many] Перенесено { $count } клавіш із Numpad
   *[other] Перенесено { $count } клавіші з Numpad
}
cheats-menu-reset-hotkeys = Скинути гарячі клавіші
cheats-menu-reset-filters = Показати всі категорії
cheats-reset-hotkeys-ask = Усі призначені вами клавіші для { $name } повернуться до стандартних у трейнері.
cheats-menu-unset-hotkeys = Очистити всі гарячі клавіші
cheats-unset-hotkeys-ask = Усі гарячі клавіші для { $name } буде знято, зокрема стандартні.
cheats-collection-empty = Порожньо: клацніть правою кнопкою на моді, щоб додати його, або натисніть «Змінити»
cheats-edit = Змінити
cheats-delete = Видалити
cheats-name-field = назва
cheats-cancel = Скасувати
cheats-name = Назва
cheats-icon = Значок
cheats-color = Колір
cheats-look = Колір і значок
cheats-create = Створити
cheats-collect-live = { $count ->
    [1] Додати ввімкнений мод
    [one] Додати { $count } увімкнений мод
    [few] Додати { $count } увімкнені моди
    [many] Додати { $count } увімкнених модів
   *[other] Додати { $count } увімкненого мода
}
cheats-collection-with = { $count ->
    [one] З { $count } модом
    [few] З { $count } модами
    [many] З { $count } модами
   *[other] З { $count } мода
}
cheats-edited = { $count ->
    [one] { $count } мод · гра без змін
    [few] { $count } моди · гра без змін
    [many] { $count } модів · гра без змін
   *[other] { $count } мода · гра без змін
}
cheats-take = Узяти з гри
cheats-take-tip = Моди, які зараз увімкнені, з їхніми значеннями
cheats-done = Готово
cheats-only-shown = лише у списку
cheats-activate = Увімкнути
cheats-turn-off = Вимкнути
cheats-start-first = Спершу запустіть гру
cheats-delete-collection = Видалити колекцію
cheats-delete-collection-ask = Видалити «{ $name }»? Її моди залишаться без змін.
cheats-collections = Колекції
cheats-several = { $name } ({ $count })
cheats-leave = Прибрати з «{ $name }»
cheats-new-collection = Нова колекція
cheats-new-collection-of = Нова колекція…
cheats-pin = Закріпити
cheats-unpin = Відкріпити
cheats-waits = Спершу ввімкніть «{ $name }»
cheats-unsupported = Не підтримується
cheats-on = Увімкнено: { $count }
cheats-unsupported-fold = Не підтримується: { $count } ({ $kinds })
cheats-unsupported-count = Не підтримується: { $count }
cheats-table-title = Для { $game } ще немає таблиці
cheats-table-drop = або перетягніть файл у вікно
cheats-table-imported = імпортовано { $day }
cheats-table-work = працює: { $count }
cheats-table-wait = чекають на скрипт: { $count }

## Hotkeys

hotkeys-press-keys = Натисніть клавіші
hotkeys-off = Вимк
hotkeys-in-game = У грі
hotkeys-global = Усюди
hotkeys-enabled = Гарячі клавіші
hotkeys-enabled-hint = гарячі клавіші трейнера під час гри
hotkeys-works-in = Де діють
hotkeys-works-in-hint = у режимі «У грі» клавіші діють, лише коли вікно гри активне
hotkeys-bind-hint = Esc скасувати · Bksp стандартна · Del зняти
hotkeys-bind-hint-required = Esc скасувати · Bksp стандартна
hotkeys-clash-tip = Також спрацьовує: { $names } · Клацніть правою, щоб виправити
hotkeys-conflict = Клавіші: конфлікт
hotkeys-special = Клавіші: блокування або утримання
hotkeys-conflict-special = Клавіші: конфлікт · блокування або утримання
hotkeys-menu = Гаряча клавіша
hotkeys-change = Змінити клавіші
hotkeys-unset = Зняти
hotkeys-default = Стандартна: { $keys }
hotkeys-none = немає
hotkeys-unset-other = Зняти з «{ $name }»
hotkeys-block = Не передавати у гру
hotkeys-blocked-tip = Гра не отримує це натискання
hotkeys-hold = Лише поки утримуєте
hotkeys-held-tip = Увімкнено, лише поки утримуєте
hotkeys-blocked-held-tip = Увімкнено, лише поки утримуєте · Гра не отримує це натискання
hotkeys-app = Клавіші програми
hotkeys-app-hint = клавіші оверлея та карти
hotkeys-group-pins = Мітки карти
hotkeys-pin-here-hint = ставить мітку там, де ви стоїте
hotkeys-pin-shot-hint = ставить мітку там, де ви стоїте, зі знімком
hotkeys-reset-app = Скинути клавіші програми
hotkeys-reset-app-ask = Усі гарячі клавіші програми повернуться до стандартних.
hotkeys-unset-app = Зняти клавіші програми
hotkeys-unset-app-ask = Усі гарячі клавіші програми буде знято, крім клавіші оверлея.
hotkeys-button = Клавіші
hotkeys-set-to = Задати { $value }
hotkeys-toggle-values = Перемикати { $first } ↔ { $second }
hotkeys-second-value = Друге значення
hotkeys-add-value = Додати клавішу для значення
hotkeys-remove = Прибрати
hotkeys-bind-hint-value = Esc скасувати · Del зняти

## Trainer

trainer-none = Немає трейнера
trainer-mods = { $count ->
    [one] { $count } мод
    [few] { $count } моди
    [many] { $count } модів
   *[other] { $count } мода
}
trainer-from = Трейнер { $store }
trainer-version = v{ $version }
trainer-version-unknown = Версія невідома
trainer-not-installed = Не встановлена
trainer-update-pending = Оновлення ще немає
trainer-sessions = { $count ->
    [one] { $count } сесія
    [few] { $count } сесії
    [many] { $count } сесій
   *[other] { $count } сесії
}
trainer-played-min = { $count } хв у грі
# Optional selector: $count
trainer-played-hours = { $hours } год у грі

## Run

run-conflict-title = Використовувати обидва трейнери?
run-conflict-body = Моди, які змінюють те саме, можуть конфліктувати. Вмикайте лише одну версію кожного мода.
run-incompatible = Ці рушії не можуть працювати разом.
run-first-only = Запустіть цей трейнер першим: він має сам запустити гру.
# run-needs-launch = This trainer needs to launch the game itself. That does not work on Linux.
run-switching = рушій перемикається, спробуйте за мить
run-preparing = Підготовка трейнера
run-launching = Запуск гри
run-waiting = Чекаємо на гру
# run-waiting-for = Waiting for { $exe }
# run-process-choose = Choose process
# run-process-auto = Auto
# run-process-running = Running
# run-process-none = No programs with a window
run-attaching = Підключення трейнера
run-stopping = Зупинка трейнера
run-stop = Стоп
run-launch = Гра + трейнер
run-attach = Підключити
run-start-game = Запустити гру
run-start-first = Запустіть гру, потім натисніть «Підключити»
# run-quit-first = Quit Impulse, start the game, then open Impulse beside it
run-running = { $exe } запущено
run-enter = Enter
run-session = Сесія
run-last-session = Остання сесія
run-active = Активно
run-hotkeys = Клавіші
run-idle = Запустіть трейнер, щоб користуватися модами
run-unconfirmed-title = Гру оновлено
run-unconfirmed-body = Трейнер ще не підтримує цю версію гри. Деякі моди можуть не працювати, доки трейнер не оновлять. Однаково запустити?
run-unconfirmed-skip = Запускати завжди
run-ask-cancel = Скасувати
run-unconfirmed-play = Однаково запустити
run-unconfirmed-ask = Питати після оновлення гри
run-unconfirmed-ask-hint = питати перед запуском, якщо версія гри новіша за ту, що підтримує трейнер
run-elevate-title = Гру запущено від імені адміністратора
run-elevate-body = Щоб підключитися до гри разом із гарячими клавішами та оверлеєм, Impulse теж потрібно запустити від імені адміністратора.
run-elevate-restart = Перезапустити від імені адміністратора
run-rival-wait = Чекаємо на закриття { $app }
run-rival-close = Закрити { $app }
run-rival-elevated = Програму { $app } запущено від імені адміністратора: закрийте її самі й запустіть гру знову
run-unstopped = Моди можуть лишатися активними до перезапуску гри
run-ended = Сесію зупинено: { $why }

## Map

teleport-failed = Телепорт не вдався: { $why }
map-failed-tag = [ Без карти ]
map-failed = Карта недоступна
map-failed-body = Не вдалося завантажити карту: { $why }.
map-title = Карта
map-none = Для цієї гри немає інтерактивної карти
map-link = Прив'язати карту
map-unlink = Відв'язати карту
map-link-title = Прив'язати карту
map-link-caption = Виберіть свою гру зі списку
map-link-empty = Не знайшли карт для гри з такою назвою.
map-refresh = Оновити
map-tour = Огляд карти
map-data = Дані
map-download-media = Завантажити медіа міток…
map-download-title = Медіа міток
map-download-region = Завантажити цей регіон…
map-download-whole = Уся карта
map-download-pictures = Мініатюри й оригінали
map-download-videos = Відео
map-download-cached = У кеші
map-download-missing = Недоступно: { $count }
map-download-budget = Доступно
map-download-estimate = Орієнт. розмір
map-download-unknown = Невідомо
map-download-rate = Швидкість
map-download-eta = Залишилося
map-download-parallel = Одночасні завантаження
map-download-volume = { $size } / ~{ $total }
map-download-speed = { $size }/с
map-download-seconds = ~{ $n } с
map-download-minutes = ~{ $n } хв
map-download-hours = ~{ $n } год
map-download-empty = Усі медіа міток уже завантажено
map-download-progress = Файли: { $done } / { $total }
map-download-percent = { $percent }%
map-download-failed = Не вдалося завантажити: { $count }
map-download-full = Досягнуто ліміту завантаження. Перевірте вільне місце в кеші, перш ніж продовжити.
map-download-hint = Не закривайте карту. Продовжити можна пізніше.
map-import-from = Імпортувати з { $source }
map-loading-tag = [ Завантаження ]
map-loading = Завантажуємо карту
map-loading-body = Після першого завантаження мітки й тайли залишаться на диску.
map-search = місце, група або ключове слово
map-search-in = пошук тут
map-search-key = Ctrl F
map-search-clear = Очистити пошук
map-unfinished = Карту ще доповнюють: деяких міток може бракувати, а їхнє розташування може змінитися.
map-view = Показ
map-view-everything = Усе
map-view-nothing = Нічого
map-view-custom = Вибране
map-view-count = { $view } ({ $count })
map-my-views = Мої види
map-view-save-current = Зберегти поточний як вид…
map-view-rename = Перейменувати
map-view-delete = Видалити
map-view-changed = Ви змінили цей вид
map-view-reset = Скинути
map-view-update = Оновити
map-view-save-new = Зберегти як новий…
map-view-show-only = Показати лише це
map-view-show-all = Показати все
map-view-save = Зберегти вид
map-view-rename-title = Перейменувати вид
map-view-name = Назва
map-view-cancel = Скасувати
map-view-keeps = Що зберігається
map-view-groups = Групи на карті
map-view-found = Фільтр знайденого
map-view-all = Усі
map-view-none = Немає
map-view-some = { $names } ({ $shown } з { $all })
map-view-kept = Зберігається окремо для кожної карти на цьому ПК.
map-found = Знайдено
map-found-count = Знайдено
map-found-in = Знайдено · { $group }
map-found-percent = · { $percent }%
map-mark-found = Позначити як знайдену
map-mark-all-found = Позначити всі як знайдені
map-clear-found = Очистити знайдені
map-bulk-mark = Позначити все в «{ $name }» як знайдене?
map-bulk-clear = Прибрати позначки «Знайдено» з «{ $name }»?
map-results-groups = Групи
map-results-list = Місця
map-manage-groups = Показувати сховані та порожні групи
map-results-only = Показувати лише відповідні групи
map-unfound = Незнайдені
map-back = Назад до всіх груп
map-on-map = На карті
map-teleport = Телепорт
map-teleportable-only = Лише з телепортом
map-teleport-here = Телепорт сюди
map-teleport-height = Висота телепорту
map-teleport-height-hint = Додається до висоти телепорту до міток і місць карти, в одиницях гри
map-pin-here = Мітка тут
map-pin-shot = Мітка тут зі знімком
map-confirm-teleport = Підтвердити телепорт
map-delete-pin = Видалити мітку
map-delete-pin-hint = Прибирає її з «Моїх міток»
map-confirm-delete = Підтвердити видалення
map-confirm-delete-hint = Натисніть ще раз, щоб видалити назавжди
map-add-pin = Додати свою мітку тут
map-my-pin = Моя мітка
map-my-pins = Мої мітки
# Optional selector: $count
map-pin-name = Моя мітка { $number }
map-name-field = назва мітки
map-note-field = нотатка
map-no-pins = Щоб додати мітку, клацніть правою кнопкою миші на карті.
map-group = Група
map-group-none = Без групи
map-group-pick = Виберіть групу
map-group-search = Знайти групу
map-built-in = Вбудовані
map-my-map = Моя карта
map-mine = Моє
map-group-new-in = Нова група в «{ $category }»…
map-category-new = Нова категорія…
map-group-new = Нова група
map-group-name = Назва
map-group-category = Категорія
map-category-name = Назва нової категорії
map-group-color = Колір
map-group-color-follows = Як у категорії
map-group-cancel = Скасувати
map-group-save = Зберегти групу
map-icon = Значок
map-icon-pick = Виберіть значок
map-icon-search = Знайти значок
map-icon-default = Стандартний
map-icon-upload = Завантажити…
map-my-icons = Мої значки
map-my-icon = Мій значок
map-regions = Регіони
map-layer-regions = Регіони
# Optional selector: $count
map-places = { $count ->
    [one] { $places } місце
    [few] { $places } місця
    [many] { $places } місць
   *[other] { $places } місця
}
map-no-matches = Нічого не знайдено. Спробуйте ввести назву групи або коротше слово.
map-empty-view = Для цього виду немає місць.
map-show-more = Показати ще { $count }
map-nearby = Поруч
map-copy = Копіювати
map-copied = Скопійовано
map-hide-group = Сховати всю групу «{ $group }» на карті
map-hide-group-hint = Щоб показати сховані групи, натисніть значок ока в «Групах»
map-this-pin = Ця мітка
map-pin-hide = Сховати цю мітку
map-pin-hide-hint = Прибирає з карти й із підрахунку
map-pin-unhide = Показати цю мітку
map-pin-unhide-hint = Повертає на карту й до підрахунку
map-pin-copy = Зробити свою копію
map-pin-copy-hint = Ховає оригінал і додає вашу копію до цієї групи
map-add-media = Додати медіа
map-media-remove = Прибрати
map-hidden-pins = Сховані мітки
map-pin-drag = Перенесення: Alt + перетягнути
map-video = Відео
map-video-no-av1 = Для відтворення відео AV1 у Windows потрібне безкоштовне розширення
map-video-get-av1 = Отримати AV1 Video Extension
map-photo = Фото
map-layer-labels = Назви місць
map-layer-clusters = Об'єднувати мітки поруч
map-layer-mini-clusters = Також на мінікарті
map-layer-rises = Висоти поруч
map-axis-x = X
map-axis-y = Y
map-axis-z = Z
map-open = Відкрити карту
map-sidebar = Перемкнути бічну панель
map-media = Медіа
map-follow = Стежити за гравцем
map-zoom-in = Наблизити
map-zoom-out = Віддалити
map-layers = Шари
map-style = Стиль карти
map-show-on-map = Показати на карті
map-player = Гравець
map-player-accent = Акцент теми
map-player-size = Розмір
map-player-small = Малий
map-player-medium = Середній
map-player-large = Великий
map-player-shape = Форма
map-player-crosshair = Перехрестя
map-player-arrow = Стрілка
map-player-dot = Крапка
map-player-cone = Конус напрямку
map-player-cone-off = Вимк
map-player-cone-short = Короткий
map-player-cone-long = Довгий
map-more = Ще
map-keys-game = Коли вікно гри активне
map-pin-off = Запустіть гру, щоб поставити мітку там, де ви стоїте
map-follow-off = Запустіть гру, щоб увімкнути стеження
map-teleport-off = Запустіть гру, щоб телепортуватися
map-teleport-no-height = Трейнер ще не повідомив висоту позиції
map-this-spot = Це місце
map-pin-name-new = Моя мітка { $number }
map-teleported = Телепортовано
map-pin-deleted = Мітку видалено
map-imported = Імпортовано
map-import-counts = Знайдено: { $found } · нові мітки: { $added } · оновлено: { $updated }
map-import-failed = Не імпортовано: { $why }
map-pack-export = Експортувати пак…
map-pack-import = Імпортувати пак…
map-pack-export-title = Експортувати пак
map-pack-import-title = Імпортувати пак
map-pack-name = Назва
map-pack-author = Автор
map-pack-description = Опис
map-pack-holds = Що містить
map-pack-counts = Мітки: { $pins } · групи: { $groups } · категорії: { $categories } · сховані: { $hidden }
map-pack-size = Розмір приблизно { $size }
map-pack-with-progress = З моїм прогресом
map-pack-with-views = З моїми видами ({ $count })
map-pack-views = Види: { $count }
map-pack-take-progress = З його прогресом (знайдене лише додається)
map-pack-save = Експортувати…
map-pack-take = Імпортувати
map-pack-restore = Відновити
map-pack-cancel = Скасувати
map-pack-pick = Виберіть пак
map-pack-file = Пак карти
map-pack-saved = Пак експортовано
map-pack-not-saved = Не експортовано: { $why }
map-pack-taken = Пак імпортовано
map-pack-restored = «Мою карту» відновлено
map-pack-unreadable = Це не пак або файл пошкоджено
map-pack-by = Автор: { $author } · версія { $revision }
map-pack-revision = Версія { $revision }
map-pack-elsewhere = Цей пак для «{ $map }»: відкрийте ту карту, щоб імпортувати його.
map-pack-own = Ваш власний пак: «Моя карта» повернеться до цієї версії.
map-pack-newer = Оновлює наявний (версія { $revision }).
map-pack-older = Старіший за наявний (версія { $revision }).
map-pack-same = У вас уже є ця версія.
map-pack-remove = Видалити пак
map-pack-remove-again = Натисніть ще раз, щоб видалити
map-pack-not-removed = Не видалено: { $why }
map-pack-pin-copy-hint = Копію можна змінювати; оригінал залишиться в паку
map-pin-show-anyway = Усе одно показати
map-pin-show-anyway-hint = Повертає на карту, хоча пак її ховає
map-pin-hidden-by = Хто сховав: { $who }
map-hidden-by-you = ви
map-actions = Дії
map-group-new-here = Нова група тут…
map-show-all = Показати всі
map-hide-all = Сховати всі
map-group-show = Показати на карті
map-group-hide = Сховати на карті
map-mark-unfound = Позначити як незнайдену
map-group-edit = Змінити групу…
map-group-edit-title = Змінити групу
map-group-delete = Видалити групу…
map-group-delete-title = Видалити групу
map-group-delete-ask = Видалити групу «{ $name }»? Її мітки залишаться в «Моїх мітках».
map-category-edit = Змінити категорію…
map-category-new-title = Нова категорія
map-category-edit-title = Змінити категорію
map-category-save = Зберегти категорію
map-category-delete = Видалити категорію…
map-category-delete-title = Видалити категорію
map-category-delete-ask = Видалити категорію «{ $name }» та її групи? Їхні мітки залишаться в «Моїх мітках».
map-pin-delete = Видалити мітку…
map-pin-delete-ask = Видалити «{ $name }» назавжди?
map-delete = Видалити
map-pack-turn-on = Увімкнути
map-pack-turn-off = Вимкнути
map-pack-remove-menu = Видалити пак…
map-pack-remove-ask = Видалити пак «{ $name }»? Ваші позначки «Знайдено» на його мітках залишаться.
map-pack-remove-yes = Видалити
map-fold-all = Згорнути все
map-unfold-all = Розгорнути все
map-new = Нове
map-list-which = Які мітки
map-list-all = Усі
map-list-from-packs = З паків
map-pack-details = Деталі…
map-pack-compare = Порівняти на карті
map-compare-original = Оригінал
map-compare-with-packs = З паками
map-pack-changes = Що змінює цей пак
map-pack-added = Додано
map-pack-hidden = Сховано
map-pack-replaced = Замінено копіями пака
map-pack-files = Файли
map-pack-in-group = { $category } / { $group }
map-pack-groups-pins = { $groups ->
    [one] { $groups } група
    [few] { $groups } групи
    [many] { $groups } груп
   *[other] { $groups } групи
} · { $pins ->
    [one] { $pins } мітка
    [few] { $pins } мітки
    [many] { $pins } міток
   *[other] { $pins } мітки
}
map-pack-pins = { $count ->
    [one] { $count } мітка
    [few] { $count } мітки
    [many] { $count } міток
   *[other] { $count } мітки
}
map-pack-files-count = { $icons ->
    [one] { $icons } значок
    [few] { $icons } значки
    [many] { $icons } значків
   *[other] { $icons } значка
} · { $media ->
    [one] { $media } медіафайл
    [few] { $media } медіафайли
    [many] { $media } медіафайлів
   *[other] { $media } медіафайлу
}
map-with-key = { $name } ({ $key })
map-keys-map = На карті
map-find = Пошук
map-sidebar-key = Ctrl B
map-follow-key = F
map-found-key = M
map-teleport-key = T
map-media-turn = Перемкнути медіа
map-media-turn-key = Shift ← →
map-turn = Повернути карту
map-turn-key = Q E · Ctrl або тягти коліщатком
map-north = Північ угорі
map-north-key = N
map-route-track = Відстежувати мітку
map-route-track-key = R
map-route-stop-tracking = Припинити відстеження
map-route-next = Наступна незнайдена
map-route-nearest = Відстежувати найближчу незнайдену
map-sort = Сортування
map-sort-default = Стандартне
map-sort-nearest = Найближчі
map-route-stop = Зупинити
map-route-off = Запустіть гру, щоб відстежувати.
map-route-waiting = Чекаємо на вашу позицію
map-side-n = Пн
map-side-ne = ПнСх
map-side-e = Сх
map-side-se = ПдСх
map-side-s = Пд
map-side-sw = ПдЗх
map-side-w = Зх
map-side-nw = ПнЗх

## Overlay

overlay-dock-mods = Моди
overlay-dock-map = Карта
overlay-dock-session = Сесія
overlay-dock-minimap = Мінікарта
overlay-dock-nearby = Поруч
overlay-dock-toasts = Сповіщення
overlay-dock-full = На весь екран
overlay-dock-restore = Вийти з повного екрана
overlay-nearby-sample-name = Приклад мітки
overlay-nearby-sample-group = Її група
overlay-nearby-sample-note = Тут буде опис мітки, не більше двох рядків.
overlay-nearby-picture = Показувати зображення
overlay-nearby-description = Показувати опис
overlay-nearby-hotkey = Показувати гарячі клавіші
overlay-nearby-hide-after = Ховати картку через
overlay-nearby-never = Ніколи
overlay-nearby-seconds = { $n } с
overlay-nearby-radius = Радіус
overlay-nearby-metres = ~{ $n } м
overlay-minimap-tag = [ Мінікарта ]
overlay-no-live-map = Без мінікарти
overlay-no-live-map-hint = Мінікарта показує, де ви, якщо для гри є карта, а запущений трейнер може визначити вашу позицію.
overlay-ready = Оверлей готовий
overlay-ready-open = Натисніть, щоб відкрити
overlay-found-detail = { $group }, { $name }
overlay-pin-saved = Мітку збережено
overlay-toasts-show-for = Показувати
overlay-toasts-sample-map = Приклад карти
overlay-mods-numbers = Показувати номери
overlay-mods-hotkeys = Показувати гарячі клавіші
overlay-mode = Режим
overlay-mode-hint = у режимі «У грі» оверлей малюється просто в зображенні гри, якщо гра це дозволяє, і фокус лишається у гри
overlay-mode-over = Поверх гри
overlay-mode-in-game = У грі
overlay-unavailable = Оверлей у грі недоступний
overlay-unavailable-body = Схоже, оверлей у грі для цієї гри під Proton недоступний. Натомість скористайтеся пультом: на телефоні або в браузері оверлея Steam (Shift+Tab).
overlay-unavailable-off = Вимкнути оверлей для цієї гри
overlay-unavailable-ok = OK
overlay-hotkey = Клавіша
overlay-hotkey-hint = комбінація з однієї клавіші та модифікаторів, яку не використовують інші програми чи моди; працює, лише коли вікно гри активне
overlay-minimap-hotkey = Клавіша мінікарти
overlay-minimap-hotkey-hint = показує або ховає мінікарту, лише коли вікно гри активне
overlay-zoom-in-hotkey = Мінікарта +
overlay-zoom-in-hotkey-hint = збільшує масштаб мінікарти, лише коли вікно гри активне
overlay-zoom-out-hotkey = Мінікарта −
overlay-zoom-out-hotkey-hint = зменшує масштаб мінікарти, лише коли вікно гри активне
overlay-mark-nearby-hotkey = Позначити мітку поруч
overlay-mark-nearby-hotkey-hint = позначає мітку «Поруч» як знайдену
overlay-show-nearby-hotkey = Показати мітку поруч на карті
overlay-show-nearby-hotkey-hint = відкриває карту оверлея на мітці «Поруч»
overlay-teleport-nearby-hotkey = Телепорт до мітки поруч
overlay-teleport-nearby-hotkey-hint = переміщує вас до мітки «Поруч», якщо трейнер це підтримує
overlay-teleport-back-hotkey = Телепорт назад
overlay-teleport-back-hotkey-hint = повертає вас туди, де ви були до останнього телепорту
overlay-track-next-hotkey = Відстежувати наступну незнайдену
overlay-track-next-hotkey-hint = відстежує найближчу незнайдену мітку, а з кожним натисканням перемикає на наступну
overlay-dock-tracking = Відстеження
overlay-tracking-sample = Натисніть «Відстежувати мітку», щоб стежити за нею тут
overlay-teleported-back = На попереднє місце
overlay-back = Назад
overlay-settings = Налаштування оверлея
overlay-heading-up = Мінікарта повертається за вами
overlay-minimap-nearby = Підсвічувати мітку поруч
overlay-exclusive-title = Ексклюзивний повний екран
overlay-exclusive-body = В ексклюзивному повноекранному режимі оверлей може не з'явитися, а гра може згорнутися. Щоб оверлей працював краще, виберіть віконний режим без рамки в налаштуваннях графіки гри.
overlay-exclusive-chip = Ексклюзивний екран: виберіть режим без рамки
overlay-exclusive-skip = Більше не показувати
overlay-exclusive-ok = OK
overlay-exclusive-ask-hint = питати, коли оверлей відкривається поверх гри в ексклюзивному повноекранному режимі

## Settings

settings = Налаштування
settings-find = пошук у налаштуваннях
settings-find-none = Налаштувань не знайдено
settings-appearance = Вигляд
settings-sources = Джерела
settings-overlay = Оверлей
settings-hotkeys = Клавіші
settings-app = Програма
settings-resources = Ресурси
settings-sync = Синхронізація
settings-plugins = Плагіни
settings-about = Про Impulse
sources-engines = Рушії
sources-folders = Папки
sources-off-kept = Якщо вимкнути рушій, він зникне з усіх ігор. Усе створене вами збережеться, доки не ввімкнете його знову.
sources-last-on = Один рушій має бути ввімкнений
sources-held = Спершу зупиніть сесію
accent = Акцент
accent-hint = виділяє вибрані й активні елементи
sidebar = Бічна панель
sidebar-hint = що показувати перед назвою гри
sidebar-number = Номер
sidebar-thumbnail = Мініатюра
badges = Позначки
badges-hint = трейнери гри, коли ввімкнено обидва рушії
badges-text = Текст
badges-dots = Крапки
badges-hidden = Сховано
panels = Панелі
panels-hint = карта й сесія над модами або поряд із ними
panels-top = Зверху
panels-side = Збоку
banner = Банер гри
banner-hint = зображення гри за її назвою
language = Мова
language-hint = мова інтерфейсу Impulse
language-system = Системна
language-option = { $name } ({ $percent }%)
language-override = Перевизначено
language-folder = Відкрити папку
language-folder-tip = Відкрити папку з файлами перекладів
language-export = Експортувати
language-export-tip = Зберегти файл цієї мови, щоб перекласти відсутнє; наявний не перезаписується
language-reload = Перезавантажити
language-reload-tip = Перезавантажити файли перекладів із диска
close-to-tray = Згортати в трей
close-to-tray-hint = закриття вікна ховає Impulse; вийти можна через значок у треї
hide-from-capture = Не показувати в записах
hide-from-capture-hint = вікна Impulse не буде на знімках екрана, записах і стрімах
hide-from-capture-inside = ховає лише вікно: оверлей у грі й далі потрапляє в запис
proxy = Проксі
proxy-hint = для завантажень, оновлень і Drive; якщо порожньо, береться системний
proxy-placeholder = хост:порт
proxy-refused = Це не адреса проксі: залишається попередня
folder-path = шлях до папки
folder-select = Виберіть папку
folder-choices = Знайдені папки
settings-sounds = Звуки
sounds-toggle-on = Увімкнення
sounds-toggle-on-hint = тон підвищується, коли вмикаєте мод
sounds-toggle-off = Вимкнення
sounds-toggle-off-hint = тон знижується, коли вимикаєте мод
sounds-slider = Повзунки
sounds-slider-hint = клацання на кожній поділці, поки рухаєте повзунок
sounds-number = Числа
sounds-number-hint = клацання щоразу, коли змінюється число
sounds-button = Кнопки
sounds-button-hint = клацання під час виконання мода з кнопкою
sounds-selection = Вибір
sounds-selection-hint = звук, коли вибираєте інший варіант
sounds-rejected = Мод не застосовано
sounds-rejected-hint = сигнал, коли трейнер відхиляє зміну
sounds-listen = Прослухати
sounds-choose = Вибрати свій WAV-файл
sounds-reset = Повернути стандартний звук
sounds-refused = потрібен WAV-файл розміром до 1 МБ
sounds-prompt = Виберіть WAV-файл

## Look

look-preset = Пресети
look-preset-hint = Завантажити або зберегти вигляд
look-preset-default = Стандартний
look-preset-oled = Стандартний-OLED
look-preset-web = Веб
look-preset-winter = Новий рік
look-name = Назва
look-save = Зберегти
look-rename = Перейменувати
look-delete = Видалити
look-refused-name = Введіть назву
look-refused-full = Забагато збережених виглядів: видаліть один
look-refused-big = Завеликий для збереження
look-accent-auto = Авто
look-mode = Режим
look-mode-hint = Темний або світлий
look-mode-dark = Темний
look-mode-light = Світлий
look-style = Стиль
look-style-hint = М'який або HUD із великими літерами та рамками
look-style-soft = М'який
look-style-hud = HUD
look-surface = Поверхня
look-surface-hint = Як панелі лежать поверх сторінки
look-surface-flat = Пласка
look-surface-subtle = Легка
look-surface-glass = Скло
look-stage = Тло
look-stage-hint = Що розташовано позаду всього
look-stage-plain = Однотонне
look-stage-clean = Чисте
look-stage-noisy = Зернисте
look-stage-grid = Сітка
look-stage-image = Зображення
look-stage-video = Відео
look-stage-snow = Сніг
look-media = Файл
look-media-none = Файл не вибрано
look-media-choose = Вибрати файл
look-blur = Розмиття
look-blur-hint = Поверх зображення, у px
look-fps = Макс. fps
look-fps-hint = Кадрів за секунду для відео
look-dim = Затемнення
look-dim-hint = Наскільки перекривається кольором сторінки
look-density = Щільність
look-density-hint = Скільки місця займають елементи
look-density-compact = Компактна
look-density-comfortable = Зручна
look-density-spacious = Простора
look-motion = Анімація
look-motion-hint = Скільки руху в інтерфейсі
look-motion-none = Вимкнено
look-motion-reduced = Зменшена
look-motion-full = Повна
look-smooth = Плавна прокрутка
look-smooth-hint = Плавний рух коліщатком за повної анімації (0 = вимк)
look-theme = Тема
look-layout = Макет
look-color = Колір
look-details = Деталі
look-advanced = Додатково
look-lightness = Світлота акценту
look-lightness-hint = Наскільки світлий вибраний колір
look-chroma = Насиченість акценту
look-chroma-hint = Наскільки яскравий колір
look-hue = Відтінок акценту
look-hue-hint = Положення на колірному колі
look-contrast = Контраст
look-contrast-hint = Наскільки чітко виділяються текст і межі
look-ground = Основа
look-ground-hint = Світлота сторінки
look-lift = Підняття
look-lift-hint = Наскільки панелі виділяються над сторінкою
look-pop-lift = Підняття меню
look-pop-lift-hint = Те саме для меню й діалогів
look-tint = Тонування
look-tint-hint = Домішка акцентного кольору в сірих тонах
look-veil = Вуаль
look-veil-hint = Власний колір поверх того, що позаду
look-frost = Матовість
look-frost-hint = Розмиття позаду, у px
look-pop-veil = Вуаль меню
look-pop-veil-hint = Те саме для меню й діалогів
look-pop-frost = Матовість меню
look-pop-frost-hint = І розмиття позаду них
look-lens = Лінза
look-lens-hint = Наскільки край викривляє фон позаду
look-radius = Заокруглення
look-radius-hint = Радіус кутів, у px
look-text = Розмір тексту
look-text-hint = Основний текст, у px
look-nose = Хвостик
look-nose-hint = Спливне вікно вказує на свій елемент
look-font = Шрифт інтерфейсу
look-mono = Моноширинний шрифт
look-font-default = Стандартний
look-font-list = Установлені шрифти
look-colors = Кольори
look-colors-hint = #RRGGBB, порожнє значення вираховується автоматично
look-color-page = Сторінка
look-color-text = Текст
look-color-success = Успіх
look-color-warning = Попередження
look-color-danger = Небезпека
look-color-info = Інфо
look-color-unset = Авто
look-file = Файл теми
look-file-hint = Вигляд у форматі JSON
look-copy = Копіювати JSON
look-paste = Вставити JSON
look-reset = Скинути

## Remote

remote = Пульт
remote-open = Пульт: керуйте Impulse з телефона
remote-switch = Доступ з телефона
remote-hint = керуйте Impulse з телефона в тій самій мережі
remote-map-media = Ділитися фото з карти
remote-map-media-hint = дозволити прив'язаним пристроям бачити фото на власних мітках і мітках паків
remote-address = Адреса
remote-address-hint = відскануйте QR-код камерою телефона. Код одноразовий і оновлюється кожні п'ять хвилин
remote-copy-link = скопіювати посилання для прив'язки
remote-failed = не вдалося знайти мережеву адресу для підключення
remote-network = Мережа
remote-network-hint = та сама, до якої підключено телефон
remote-network-auto = Автоматично
remote-network-auto-on = Автоматично ({ $network })
remote-network-adapter = { $adapter } · { $address }
remote-network-lost = Зараз недоступна на цьому ПК
remote-network-lost-on = Зараз недоступна на цьому ПК: працює через { $network }
remote-devices = Пристрої
remote-devices-hint = прив'язані телефони й браузери. Якщо забрати доступ, пристрій одразу від'єднається
remote-no-devices = пристроїв поки немає
remote-device = пристрій { $number }
# $client: the app or browser it paired through, by its own name (Chrome, Impulse).
remote-device-via = { $client } · пристрій { $number }
remote-unknown-device = Браузер
remote-revoke = Забрати доступ
remote-trust = HTTP без шифрування: будь-хто в цій мережі може бачити, що передається. Користуйтеся пультом лише в мережах, яким довіряєте.
remote-blocked = Брандмауер Windows блокує телефони
remote-blocked-body = Дозвольте роботу Impulse у приватних мережах: Windows запитає права адміністратора.
remote-allow = Дозволити в брандмауері
remote-allowing = Чекаємо на відповідь Windows
remote-allow-failed = Правило брандмауера не додано: деталі в розділі «Лог».
remote-public = Ця мережа загальнодоступна
remote-public-body = У загальнодоступній мережі Windows блокує телефони: зробіть її приватною, якщо довіряєте їй.
remote-network-settings = Параметри мережі
remote-app = Impulse для Android
remote-app-body = Сканує код і не дає екрану згаснути
remote-app-get = Завантажити застосунок
remote-tips = Якщо телефон не підключається
remote-tip-network = Підключіть телефон до тієї ж мережі, що й ПК. Не використовуйте мобільний інтернет, гостьовий Wi-Fi чи VPN.
remote-tip-firewall = Брандмауер Windows може заблокувати Impulse без попередження, особливо в загальнодоступній мережі. Змініть тип мережі на приватний або додайте Impulse до дозволених програм: Безпека Windows > Брандмауер і захист мережі > Дозволити роботу з програмою через брандмауер.
remote-tip-isolation = Деякі роутери не дають пристроям у Wi-Fi бачити одне одного. Вимкніть ізоляцію AP або клієнтів у налаштуваннях роутера чи спробуйте іншу мережу.
remote-tip-tailscale = Якщо Tailscale увімкнено на обох пристроях, виберіть його адресу в пункті «Мережа».
remote-note-changed = Список змінився. Спробуйте ще раз.
remote-note-not-live = Спершу запустіть гру.
remote-note-busy = Уже запущено іншу сесію або трейнер ще недоступний.
remote-start-busy = Зараз іде інша сесія.
remote-start-not-installed = Не встановлено на цьому ПК.
remote-start-no-trainer = Трейнер ще не завантажено.
remote-start-not-running = Спершу запустіть гру на ПК.
remote-run-ended = Сесію зупинено: { $why }. Моди можуть лишатися активними до перезапуску гри.

## Plugins

plugins-install = Встановити
plugins-install-hint = виберіть папку або .zip із manifest.json і підтвердьте, до яких адрес плагін матиме доступ
plugins-folder = Папка
plugins-zip = ZIP
plugins-pick-folder = Виберіть папку плагіна
plugins-pick-zip = Виберіть .zip плагіна
plugins-none = плагінів немає
plugins-approve-title = Встановити { $name } { $version }?
plugins-replaces = замінює версію { $version }
plugins-hosts = Завантажує з
plugins-links = Відкриває посилання на
plugins-no-hosts = немає
plugins-new = Новий
plugins-sandbox = Плагін працює в пісочниці й має доступ лише до вказаних адрес. Встановлюйте лише плагіни, яким довіряєте.
plugins-approve = Дозволити
plugins-cancel = Скасувати
plugins-version = версія { $version } · { $size } на диску
plugins-remove = Видалити
plugins-value = значення

## Resources

media-pictures = Зображення
media-pictures-hint = обкладинки ігор і фото на мітках
media-tiles = Тайли карт
media-tiles-hint = фрагменти карт, які ви відкривали
media-videos = Відео
media-videos-hint = відео на мітках
resources-reading = Рахуємо обсяг...
resources-in-use = Зайнято
resources-in-use-hint = усе, що Impulse зберігає на цьому ПК
resources-clear = Очистити
resources-on-restart = Після перезапуску
resources-clears-on-restart = Очиститься після перезапуску
resources-clear-caches = Очистити весь кеш
resources-clear-caches-hint = ваші дані зі списку нижче збережуться
resources-clear-all = Очистити все
resources-limit = Ліміт медіа
resources-limit-hint = якщо медіафайли займають більше місця, ніж дозволено, першими видаляються ті, які найдовше не відкривали
resources-limit-500m = 500 МБ
resources-limit-1g = 1 ГБ
resources-limit-2g = 2 ГБ
resources-limit-5g = 5 ГБ
resources-limit-10g = 10 ГБ
resources-limit-none = Без ліміту
resources-kept = Ваші дані
resources-progress = Прогрес на картах
resources-progress-hint = знайдені та власні мітки
resources-synced = синхронізовано
resources-hotkeys = Гарячі клавіші
resources-hotkeys-hint = призначені вами комбінації клавіш
resources-logs = Логи
resources-logs-hint = до двох файлів; записи можна переглянути в розділі «Лог»
resources-reset = Скинути
resources-reset-title = Скинути гарячі клавіші
resources-reset-ask = Усі призначені вами комбінації повернуться до стандартних у трейнері.
resources-data-folder = Папка з даними
resources-open = Відкрити
resources-map-delete = Видалити
resources-map-shown = На екрані
resources-delete-title = Видалити дані цієї карти?
resources-delete-ask = { $name }: знайдене, ваші мітки, групи й паки зникнуть із цього ПК.
resources-unused = Невикористані зображення й кліпи
resources-unused-hint = жодна мітка на них не посилається
resources-clean-up = Очистити
resources-bytes = { $size } Б
resources-kilobytes = { $size } КБ
resources-megabytes = { $size } МБ
resources-gigabytes = { $size } ГБ
resources-terabytes = { $size } ТБ

## Log

log-title = Лог
log-error = Error
log-warn = Warn
log-info = Info
log-debug = Debug
log-filter = пошук у записах
log-follow = Автопрокрутка
log-copy-all = Копіювати все
log-copy = Копіювати { $count }
log-copied = Скопійовано
log-clear = Очистити
log-folder = Папка
log-detail-empty = Виберіть рядок, щоб прочитати й виділити весь запис

## About

about-version = Версія { $version }
about-tagline = Безкоштовно і з відкритим кодом
about-intro = Impulse робить одна людина у вільний час. Він безкоштовний і має відкритий вихідний код. Зірка на GitHub, звіт про помилку чи чашка кави допомагають проєкту жити.
about-github = GitHub
about-github-hint = читайте код, стежте за релізами й поставте зірку, щоб проєкт знаходили частіше
about-star = Зірка
about-discord = Discord
about-discord-hint = поставте запитання, попросіть гру чи функцію, поспілкуйтеся з іншими користувачами
about-join = Приєднатися
about-bug = Знайшли помилку?
about-bug-hint = створіть issue: що сталося і чого ви очікували. Допоможе Лог із рядка стану
about-report = Повідомити
about-support = Підтримати Impulse
about-support-hint = безкоштовно і з відкритим кодом: чашка кави оплачує час, який іде на кожне оновлення
about-coffee = Почастувати кавою
about-contact = Контакт
about-contact-hint = усе інше або особисте питання: { $address }
about-email = Пошта
alpha = Альфа
plugins-alpha-hint = плагіни експериментальні: формат може змінитися, а плагін може перестати працювати після оновлення

## Updates

update-title = Оновлення
update-state-idle = версія { $version }
update-state-current = у вас остання версія, { $version }
update-state-checking = перевіряємо оновлення...
update-state-available = доступна версія { $version }
update-state-available-unreached = доступна версія { $version }, але не вдалося зв'язатися зі списком релізів
update-state-downloading = завантажуємо { $version }...
update-state-ready = версія { $version } готова: перезапустіть Impulse, щоб встановити її
update-check-failed = не вдалося зв'язатися зі списком релізів
update-install-failed = не вдалося встановити оновлення
update-check = Перевірити
update-changelog = Що нового
update-channel = Канал оновлень
update-channel-hint = пре-релізи приходять раніше й можуть бути нестабільними; повернення на стабільний канал ніколи не знижує версію
update-channel-stable = Стабільний
update-channel-pre = Пре-реліз
update-auto = Перевіряти оновлення
update-auto-hint = під час запуску й раз на кілька годин; запитується лише список релізів, нічого про вас не надсилається
update-title-available = Доступне оновлення
update-title-new = Що нового в { $version }
update-from-to = з { $current } на { $latest }
update-later = Пізніше
update-restart = Перезапустити
update-close = Закрити
update-busy = працює трейнер: оновлення встановиться, коли ви вийдете з Impulse
update-no-notes = опису релізу немає
update-chip-available = Оновлення { $version }
update-chip-downloading = Завантаження...
update-ask-title = Перезапустити, щоб оновити до { $version }?
update-ask = Інакше оновлення встановиться, коли ви вийдете з Impulse.
update-changelog-hint = що змінилося в кожній версії
update-open = Відкрити

## Help

help = Довідка
help-filter = пошук у довідці
help-tour = Огляд
help-start = Почати
help-no-match = Нічого не знайдено: запитайте в Discord
tour-next = Далі
tour-done = Готово
tour-back = Назад
tour-skip = Пропустити крок
tour-exit = Завершити огляд
tour-missing = Цього елемента немає на екрані: пропустіть крок або завершіть огляд.
tour-onboarding-title = Початок роботи
tour-onboarding-keywords = старт початок основи огляд знайомство де що
tour-onboarding-search = Тут можна знайти будь-яку гру з трейнером або натиснути Ctrl K будь-де у програмі.
tour-onboarding-search-own = Знаходьте свої ігри тут або натисніть Ctrl K будь-де у програмі.
tour-onboarding-add = Гри немає у списку? Додайте її тут, вибравши .exe-файл.
tour-onboarding-links = Приєднуйтеся до нашого Discord, щоб стежити за новинами, повідомляйте про помилки на GitHub або підтримайте Impulse як спонсор.
tour-onboarding-log = Щось пішло не так? Причину видно тут, у лозі. Додайте його, коли повідомлятимете про помилку.
tour-onboarding-hotkey = Клацніть на позначці клавіші, щоб призначити комбінацію. Значок клавіатури відкриває додаткові прив'язки.
tour-onboarding-hotkeys = Гарячі клавіші працюють, поки запущено гру. Клацніть правою кнопкою на позначці клавіші, щоб відкрити параметри.
tour-onboarding-settings = Відкрийте «Налаштування», щоб налаштувати оверлей, клавіші, звуки, мову й вигляд Impulse.
tour-onboarding-remote = Керуйте модами з телефона або з браузера в оверлеї Steam.
tour-onboarding-help = Маєте запитання? Огляди й відповіді завжди тут, а ще їх відкриває F1.
tour-map-title = Карта
tour-map-view = Тут можна вибрати, що показувати на карті, або зберегти вибрані фільтри як вид і повертатися до них в один клік. Паки теж можуть додавати власні види.
tour-map-menus = Клацніть правою кнопкою на рядку, щоб показати лише цю групу, позначити всі її мітки як знайдені або змінити створену вами групу. Клацніть правою кнопкою на карті, щоб поставити там свою мітку або телепортуватися, якщо трейнер це підтримує.
tour-map-layers = Змініть стиль карти й виберіть, що на ній показувати.
tour-map-more = У цьому меню є мітки на вашій позиції, паки та клавіші карти. Відкрийте його, щоб продовжити.
tour-map-pin-here = Поки гра запущена, ставте мітку там, де стоїте, за бажання зі знімком екрана. Для обох дій є гарячі клавіші, які працюють і в грі.
tour-map-packs = Карта застаріла або на ній бракує дрібних знахідок? Пак від іншого гравця додає його мітки, ховає зниклі з гри й пересуває ті, що змістилися. Імпортуйте пак тут або експортуйте свій, щоб поділитися ним. Пак можна будь-коли вимкнути, а ваші власні мітки залишаться без змін.
tour-map-again = Звідси можна будь-коли пройти цей огляд знову.
answer-missing-game-title = Моєї гри немає у списку
answer-missing-game-body = Impulse показує ігри, про які знають ваші лаунчери. Якщо гру встановлено в іншому місці, натисніть «+ Додати» й виберіть її .exe-файл.
answer-missing-game-keywords = не знайдено немає список додати exe файл виявлення встановлені
answer-hotkeys-title = Гарячі клавіші не працюють
answer-hotkeys-body = Гарячі клавіші працюють, лише коли запущено трейнер. Перевірте в розділі «Налаштування» > «Клавіші», чи їх увімкнено. Режим «У грі» діє, лише коли вікно гри активне.
answer-hotkeys-keywords = гарячі клавіші клавіатура не працює
answer-overlay-title = Оверлей не з'являється
answer-overlay-body = В ексклюзивному повноекранному режимі оверлей може не з'являтися: перемкніть гру на віконний режим без рамки. У параметрах гри (⋯) можна перемикати оверлей між режимами «У грі» та «Поверх гри».
answer-overlay-keywords = оверлей hud не видно повний екран ексклюзивний без рамки

## Wand

wand-store-maps = Карти
wand-store-maps-hint = мітки, регіони та значки
wand-store-catalog = Каталог
wand-store-catalog-hint = список ігор та ім'я вашого облікового запису
wand-store-trainers = Трейнери
wand-store-trainers-hint = списки читів
wand-store-trainer-files = Файли трейнерів
wand-store-trainer-files-hint = DLL трейнерів із CDN
wand-store-browser = Браузер
wand-store-browser-hint = кеш WebView2
wand-engine = Трейнери Wand
wand-mod-broken = Цей мод позначено як неробочий для цього трейнера.
wand-engine-hint = Трейнери з каталогу Wand, які запускаються середовищем Wand. Потрібен ваш обліковий запис Wand і його компоненти.
wand-engine-tag = Wand
wand-engine-about = Трейнери з каталогу Wand для тисяч ігор: з описом версій, перевіркою збірки гри, картами з вашою позицією та оверлеєм у грі.
wand-engine-needs-account = ваш обліковий запис Wand
wand-engine-needs-parts = компоненти Wand, які завантажуються після натискання «Завантажити»
wand-folder = Папка Wand
wand-folder-hint = звідси Impulse бере файли трейнерів
wand-folder-empty = у цій папці немає файлів трейнерів Wand
wand-folder-unset = відсутні файли трейнерів Wand
wand-part-files = Файли трейнерів
wand-part-files-site = Установіть Wand із його сайту й увійдіть там (рекомендовано)
wand-part-files-about = Файли Wand для запуску трейнерів, приблизно 70 МБ
wand-part-browser = WebView2 Runtime
wand-part-browser-about = Браузер Microsoft для входу в обліковий запис, приблизно 300 МБ
tables-name = Таблиці читів
tables-kind = Таблиця Cheat Engine
tables-kind-about = Таблиця є файлом .CT, яким діляться гравці. Її непомітно запускає ваш Cheat Engine; вона може підходити не до кожної версії гри.
tables-kind-off = Вимкнення відновлює код гри, але не значення, які змінив мод
tables-engine = Таблиці CE
tables-engine-hint = Імпортовані вами або додані плагінами таблиці, які непомітно запускає ваш Cheat Engine. Потрібно встановити Cheat Engine.
tables-engine-tag = CE
tables-engine-about = Таблиці, якими діляться гравці (файли .CT) для ігор без каталогу або як кращі трейнери. Їх непомітно запускає ваш Cheat Engine.
tables-engine-needs-install = встановлений вами Cheat Engine
tables-engine-needs-tables = завантажені вами таблиці або плагін, який їх додає
tables-folder = Папка Cheat Engine
tables-folder-hint = звідси копіюється Cheat Engine для таблиць читів
tables-folder-empty = у цій папці немає Cheat Engine
tables-folder-ours = це власна копія Impulse, виберіть папку встановленого Cheat Engine
tables-folder-old = Cheat Engine { $version } застарий, для таблиць потрібен { $oldest } або новіший
tables-part-about = запускає таблиці читів, приблизно 90 МБ
tables-part-site = Завантажте з сайту розробника
tables-read-failed = Cheat Engine не зміг прочитати цю таблицю
tables-start-failed = Cheat Engine не запустився
tables-get-changed = завантажений інсталятор не збігається з відомим Impulse інсталятором Cheat Engine
tables-get-unfinished = інсталятор Cheat Engine не завершив роботу
tables-not-a-table = це не таблиця Cheat Engine
tables-step-checked = Файл перевірено
tables-step-checked-detail = таблиця Cheat Engine, записів: { $count }
tables-step-copying = Копіювання Cheat Engine для Impulse
tables-step-copying-detail = один раз, лише під час першого запуску
tables-step-reading = Читання таблиці
tables-step-reading-detail = близько секунди
tables-taken = Цей файл уже додано як таблицю { $name }
tables-changed = Ця таблиця змінилася після перевірки файлу
tables-ce-closed = Cheat Engine закрився
tables-set-refused = Таблиця може не підходити до цієї версії гри
tables-unreached = Ще не досягнуто: пограйте далі й спробуйте знову
tables-text-long = { $count ->
    [one] Щонайбільше { $count } символ
    [few] Щонайбільше { $count } символи
    [many] Щонайбільше { $count } символів
   *[other] Щонайбільше { $count } символу
}
tables-bytes-long = { $count ->
    [one] Щонайбільше { $count } байт
    [few] Щонайбільше { $count } байти
    [many] Щонайбільше { $count } байтів
   *[other] Щонайбільше { $count } байта
}
tables-bytes-bad = Hex-байти, наприклад 90 90 ??
tables-ungrouped = Загальні
tables-freeze = Заморозити
tables-unsupported-lua = Lua
tables-unsupported-other = інший тип
tables-lua-about = { $count ->
    [1] Один запис у { $name } запускає Lua
    [one] { $count } запис у { $name } запускає Lua
    [few] { $count } записи в { $name } запускають Lua
    [many] { $count } записів у { $name } запускають Lua
   *[other] { $count } запису в { $name } запускають Lua
}. Lua може робити на цьому ПК усе, що й ви. Довіряйте цій таблиці, лише якщо впевнені в її джерелі.
tables-lua-about-start = { $count ->
    [0] { $name } запускає Lua під час старту
    [1] { $name } запускає Lua під час старту, як і один запис
    [one] { $name } запускає Lua під час старту, як і { $count } запис
    [few] { $name } запускає Lua під час старту, як і { $count } записи
    [many] { $name } запускає Lua під час старту, як і { $count } записів
   *[other] { $name } запускає Lua під час старту, як і { $count } запису
}. Lua може робити на цьому ПК усе, що й ви. Довіряйте цій таблиці, лише якщо впевнені в її джерелі.
tables-trust-changed = Тим часом ця таблиця змінилася
wand-files-unsigned = завантажений файл не має підпису WeMod
wand-browser-unfinished = інсталятор WebView2 не завершив роботу
wand-category-challenge = Випробування
wand-category-enemies = Вороги
wand-category-game = Гра
wand-category-inventory = Інвентар
wand-category-physics = Фізика
wand-category-player = Гравець
wand-category-stats = Показники
wand-category-teleport = Телепорт
wand-category-vehicles = Транспорт
wand-category-weapons = Зброя
wand-signed-out = ваша сесія Wand завершилася: увійдіть знову
wand-not-installed = ви не ввійшли у Wand
wand-login-refused = неправильні пошта, логін або пароль
wand-login-unchecked = перевірку безпеки не прийнято, спробуйте ще раз
wand-login-unfinished = перевірку безпеки не завершено, спробуйте ще раз
wand-form-google = Обліковий запис, створений через Google, ще не має пароля: скиньте його, щоб задати новий.
wand-form-wine = Або скопіюйте %APPDATA%\wemod із ПК на Windows, де виконано вхід у Wand, до ~/.local/share/impulse/Roaming/wemod і запустіть програму знову.
wand-probe-failed = перевірка з'єднання з Wand теж не вдалася. Перевірте підключення, налаштування VPN або проксі
wand-probe-ok = перевірка з'єднання з Wand пройшла, але запит до API не вдався з невідомої причини
wand-proxy-missing = у папці Wand немає GameLauncher.exe, оновіть Wand або вкажіть його поточну папку
wand-proxy-failed = не вдалося підготувати гру до запуску без античита
wand-proxy-restart = античит гри запущено: закрийте гру та запустіть її з трейнером
wand-service-silent = служба Wand не відповіла, оновіть Wand або вкажіть його поточну папку
wand-service-taken = у грі досі працює інший трейнер: перезапустіть гру й спробуйте знову
wand-activate-unsupported = цьому трейнеру потрібен власний спосіб завантаження Wand, його поки не підтримано
wand-trainer-file-missing = файл трейнера не знайдено (404): відкрийте гру знову чи запустіть трейнер один раз у Wand

## Panel

panel-drawer-close = Закрити
panel-enter-fullscreen = На весь екран
panel-exit-fullscreen = Вийти з повного екрана
panel-search-clear = Очистити пошук
panel-link-open = Онлайн
panel-link-connecting = Підключення
panel-link-lost = Офлайн
panel-connection-title = Підключення
panel-connection-pairing = Щоб прив'язати ще один пристрій, натисніть значок телефона вгорі вікна Impulse на ПК. Відскануйте QR-код пристроєм, який хочете підключити.
panel-connection-follows = Мова й тема тут такі самі, як в Impulse.
panel-connection-address = ПК
panel-connection-link = Зв'язок
panel-connection-since = Підключено з
panel-link-lost-body = Зв'язок втрачено. Моди зачекають, доки Impulse знову відповість.
panel-placeholder-refused = Не вдалося прив'язати пристрій
panel-placeholder-refused-body = Код уже використано, він більше не діє або було забагато спроб. Ще раз відскануйте QR-код в Impulse.
panel-placeholder-outdated = Оновіть сторінку
panel-placeholder-outdated-body = Impulse оновився. Ця сторінка ще зі старої версії.
panel-placeholder-reload = Оновити
panel-placeholder-offline = Немає підключення
panel-offline-step-1 = Відкрийте Impulse на ПК.
panel-offline-step-2 = Натисніть кнопку з телефоном у верхній панелі вікна.
panel-offline-step-3 = Увімкніть доступ із телефона й відскануйте QR-код.
panel-offline-step-4 = Тримайте цей пристрій у тій самій мережі.
panel-placeholder-connecting = Підключаємося до Impulse
panel-placeholder-pick = Виберіть гру
panel-placeholder-pick-body = Гру не відкрито. Виберіть гру в бібліотеці.
panel-placeholder-browse = Відкрити бібліотеку
panel-library-title = Бібліотека
panel-library-count = { $count ->
    [one] { $count } гра
    [few] { $count } гри
    [many] { $count } ігор
   *[other] { $count } гри
}
panel-library-search = Пошук ігор
panel-library-playing = У грі
panel-library-favorites = Обране
panel-library-all = Усі ігри
panel-library-live = У грі
panel-library-no-match = Немає ігор за запитом «{ $query }»
panel-library-empty = Бібліотека порожня.
panel-game-start = Запустити гру й трейнер
panel-game-stop = Зупинити трейнер
panel-game-favorite = Додати до обраного
panel-game-unfavorite = Прибрати з обраного
panel-run-idle = Не запущено
panel-run-starting = Запускаємо
panel-run-live = Трейнер активний
panel-run-stopping = Зупиняємо
panel-run-failed = Помилка
panel-run-start = Запустити
panel-run-attach = Підключити
panel-run-stop = Зупинити
panel-session = Сесія
panel-session-on = { $on }/{ $toggles } увімкнено
panel-sheet-none = Трейнера ще немає
panel-sheet-none-body = Для цієї гри ще немає трейнера. Щойно він з'явиться, Impulse позначить гру в бібліотеці.
panel-sheet-pending = Завантажуємо список читів
panel-sheet-failed = Список читів не завантажено
panel-sheet-search = Пошук модів
panel-sheet-start-first = Запустіть гру, щоб користуватися модами.
panel-sheet-no-match = Немає модів за запитом «{ $query }»
panel-sheet-refused = { $count ->
    [one] { $count } мод не застосувався: трейнер може не підходити до цієї версії гри
    [few] { $count } моди не застосувалися: трейнер може не підходити до цієї версії гри
    [many] { $count } модів не застосувалося: трейнер може не підходити до цієї версії гри
   *[other] { $count } мода не застосувалося: трейнер може не підходити до цієї версії гри
}
panel-sheet-refused-body = Нижче вони позначені для цієї сесії.
panel-sheet-matches = { $count ->
    [one] { $count } збіг
    [few] { $count } збіги
    [many] { $count } збігів
   *[other] { $count } збігу
}
panel-section-mods = { $count ->
    [one] { $count } мод
    [few] { $count } моди
    [many] { $count } модів
   *[other] { $count } мода
}
panel-section-unsupported = Не підтримується: { $count } ({ $kinds })
panel-section-unsupported-found = Не підтримується: { $count }
panel-cheat-pin = Закріпити «{ $name }»
panel-cheat-unpin = Відкріпити «{ $name }»
panel-cheat-keys = Клавіші: { $keys }
panel-cheat-collections = Колекції: { $names }
panel-off = Вимк
panel-on = Увімк
panel-cheat-waits = Спершу ввімкніть «{ $name }»
panel-cheat-unsupported = Не підтримується
panel-cheat-refused = Не застосовано
panel-cheat-sent = Надіслано { $value }
panel-cheat-game = У грі: { $value }
panel-actions-reset = Скинути
panel-collections-all = Усі
panel-collections-activate = Увімкнути
panel-collections-off = Вимкнути
panel-collections-empty = У ній ще немає модів
panel-reset-title = Вимкнути всі моди?
panel-reset-body = Усі моди зараз вимкнуться. Закріплення й колекції залишаться.
panel-cancel = Скасувати
panel-control-press = Активувати
panel-control-apply = Застосувати
panel-control-add = Додати
panel-control-choose = Вибрати…
panel-control-send = Надіслати
panel-control-value-placeholder = значення
panel-control-text-placeholder = текст
panel-control-bytes-placeholder = hex-байти
panel-control-staged = Не застосовано
panel-control-value = { $name }: значення
panel-control-decrease = Зменшити значення «{ $name }»
panel-control-increase = Збільшити значення «{ $name }»
panel-control-no-options = Немає варіантів
panel-notes = Примітки
panel-note-dismiss = Закрити
panel-scan = Сканувати QR-код
panel-map = Карта
panel-map-loading = Завантажуємо карту
panel-map-failed = Не вдалося завантажити карту
panel-map-retry = Спробувати ще раз
panel-map-missing = Деяких тайлів бракує
panel-map-browse = Місця
panel-map-search = Пошук місць і груп
panel-map-search-in = Пошук у цій групі
panel-map-view = Показ
panel-map-view-count = { $view } ({ $count })
panel-map-built-in = Вбудовані
panel-map-my-views = Мої види
panel-map-everything = Усе
panel-map-nothing = Нічого
panel-map-custom = Вибране
panel-map-unlisted = Збережений вид
panel-map-changed = Змінено
panel-map-found = Знайдено
panel-map-unfound = Незнайдені
panel-map-found-in = Знайдено · { $group }
panel-map-progress = { $done } / { $total } · { $percent }%
panel-map-on-map = На карті
panel-map-show-only = Показати лише це
panel-map-teleportable = Лише з телепортом
panel-map-my-pins = Мої мітки
panel-map-pack-pins = Мітки паків
panel-map-manage = Показувати сховані та порожні групи
panel-map-matches = Показувати лише відповідні групи
panel-map-layers = Шари
panel-map-style = Стиль карти
panel-map-labels = Назви місць
panel-map-regions = Регіони
panel-map-clusters = Об'єднувати мітки поруч
panel-map-groups = Групи
panel-map-empty = Місць не знайдено
panel-map-zoom-in = Наблизити
panel-map-zoom-out = Віддалити
panel-map-tilt = Нахил
panel-map-fit = Скинути вид
panel-map-card-failed = Не вдалося завантажити деталі
panel-map-photo = Фото
panel-map-photo-failed = Не вдалося завантажити це фото
panel-map-mine = Моя мітка
panel-map-above = Над землею
panel-map-below = Під землею
panel-map-stack = Місця тут
panel-map-next = Далі
panel-map-previous = Назад
panel-map-track = Відстежувати
panel-map-stop = Зупинити
panel-map-follow = Стежити за гравцем
panel-map-unfollow = Припинити стеження
panel-map-teleport = Телепорт
panel-map-teleport-confirm = Телепортуватися до «{ $name }»?
panel-map-start = Трейнер не запущено
panel-map-teleport-done = Телепортовано
panel-map-no-fix = Чекаємо на позицію гравця
panel-map-no-height = Висота гравця недоступна
panel-map-refused = Дія не вдалася. Перевірте карту на ПК.

## Android app

android-pair-title = Підключення до ПК
android-pair-body = В Impulse на ПК натисніть кнопку з телефоном у верхній панелі вікна й відскануйте QR-код.
android-scan = Сканувати QR-код
android-scan-prompt = Наведіть камеру на QR-код в Impulse
android-scan-wrong = Це не QR-код Impulse
android-connecting = Підключаємося до Impulse
android-unreachable-title = Не вдається підключитися до Impulse
android-unreachable-body = Перевірте, чи Impulse відкритий із увімкненим доступом з телефона і в тій самій мережі.
android-retry = Спробувати ще раз
android-camera-off-title = Немає доступу до камери
android-camera-off-body = Дозвольте доступ до камери в налаштуваннях, щоб сканувати QR-код.
android-network-off-title = Немає доступу до локальної мережі
android-network-off-body = Дозвольте пошук пристроїв поруч у налаштуваннях, щоб підключитися до ПК.
android-settings = Відкрити налаштування
android-webview-old-title = Оновіть Android System WebView
android-webview-old-body = Ця версія надто стара для показу пульта.
android-update = Оновити
android-app-update = Вийшла нова версія застосунку
android-app-update-failed = Не вдалося оновити
android-close = Закрити

## SYNC
sync-title = Ваші карти на кожному ПК
sync-intro = Увійдіть через Google один раз. Знайдені та власні мітки будуть із вами на кожному ПК з Impulse.
sync-connect = Підключити Google Drive
sync-reconnect = Підключити знову
sync-waiting = Завершіть вхід у браузері.
sync-open-again = Відкрити браузер ще раз
sync-cancel = Скасувати
sync-refused = Нічого не підключено.
sync-not-connected = Не вдалося ввійти. Спробуйте ще раз.
sync-unreachable = Не вдалося зв'язатися з Google Drive.
sync-note-folder = Лише прихована папка Impulse у вашому Google Drive. До інших файлів доступу немає.
sync-note-newest = Перемагає найновіша зміна, окремо для кожної мітки. Без зайвих запитань.
sync-note-disconnect = Відключитися можна будь-коли. Синхронізовані дані залишаться на цьому ПК.
sync-kept = Що синхронізується
sync-kind-maps = Прогрес на картах і мітки
sync-kind-maps-hint = знайдені мітки, ваші мітки, групи, значки
sync-kind-files = Зображення й кліпи
sync-kind-files-hint = медіафайли на ваших мітках
sync-kind-keys = Гарячі клавіші
sync-kind-keys-hint = клавіші програми й кожного трейнера
sync-connected = Google Drive, підключено
sync-disconnect = Відключити
sync-state-synced = Синхронізовано
sync-state-synced-now = Синхронізовано щойно
sync-state-synced-minutes = Синхронізовано { $n } хв тому
sync-state-synced-hours = Синхронізовано { $n } год тому
sync-state-syncing = Синхронізація
sync-state-unchecked = Ще не синхронізовано
sync-state-offline = Офлайн
sync-state-signed-out = Увійдіть знову
sync-state-full = У Google Drive закінчилося місце
sync-state-failed = Остання синхронізація не вдалася
sync-about-synced = перевіряє кожні кілька хвилин і коли ви щось змінюєте
sync-about-manual = автосинхронізацію вимкнено
sync-about-checking = перевіряємо Google Drive
sync-about-progress = карта { $done } з { $of }
sync-about-files = зображення й кліпи, { $done } з { $of }
sync-about-writing = зберігаємо в Google Drive
sync-about-offline = зміни чекають тут, доки повернеться мережа
sync-about-offline-manual = натисніть «Синхронізувати», коли повернеться мережа
sync-about-failed = спробуємо знову за кілька хвилин
sync-about-failed-manual = натисніть «Синхронізувати», щоб спробувати ще раз
sync-about-unchecked = натисніть «Синхронізувати», щоб надіслати зміни з цього ПК
sync-about-pending = перша перевірка ще не запускалася
sync-signed-out-title = Google більше не приймає збережений вхід.
sync-signed-out-hint = Нічого не втрачено: зміни чекають на цьому ПК.
sync-full-title = У Google Drive закінчилося місце.
sync-full-hint = Нічого не синхронізуватиметься, доки не з'явиться місце.
sync-files-full-hint = Зображення й кліпи чекають, коли з'явиться місце. Прогрес і мітки синхронізуються далі.
sync-now = Синхронізувати
sync-in-drive = У Google Drive
sync-in-drive-hint = усе, що Impulse там зберігає
sync-in-drive-of = усе, що Impulse там зберігає, з ваших { $size }
sync-auto = Синхронізувати автоматично
sync-auto-hint = після змін, під час запуску й кожні кілька хвилин
sync-stays = Залишається на кожному ПК: камера й види, установлені ігри, вікно.
sync-privacy = Політика конфіденційності
