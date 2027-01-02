# Notes for the author of RustyEngine

[English](#english) · [Polski](#polski)

## English

Hi! This fork builds on RustyEngine 2.1.0 (`373ca95`). You remain the main author: your name, the licence, the program name and all links are unchanged. I am added as a co-author (`authors` in `Cargo.toml`, "Contributors" in the README).

### How to merge

**Please merge the branch `for-upstream`, not `master`.** The code is the same, except that the built-in updater is on and the README has no note about it being off. `master` keeps the updater off, because your releases would replace the fork's build. These notes are only in `master`.

**Please do not squash or rebase.** A normal merge keeps my commits in the history. On GitHub the option is called "Create a merge commit". From the command line:

```
git fetch --no-tags https://github.com/TonoSmono/RustyEngine-T.git for-upstream
git merge --no-ff FETCH_HEAD
```

- `--no-tags` matters: the tag `v1.1.0` in the fork points to another commit than yours.
- As of `373ca95` there are no conflicts.
- `912ead6` renames the program and `a038605` takes that back. Together they change nothing.
- The version is 2.2.0 in `Cargo.toml`, `Cargo.lock` and `installer/rusty-engine.iss`. Change it if you plan another number.

### Problems in 2.1.0 fixed in this fork

What the last column means:
- **PC**: checked on my PC (Intel Core i5-14400F, Intel Arc B580, Apex 5 with a 128×40 OLED, Windows 11).
- **Images**: checked in rendered frames or editor screenshots and by automated tests, not on the keyboard.
- **Code**: the cause was found in the code and the fix is covered by tests or review only.

| What happened in 2.1.0 | How to reproduce | Fixed in | Checked |
|---|---|---|---|
| The CPU clock never moved and always showed the base clock. | Show "CPU clock" and put load on the CPU: an i5-14400F stays at 2500 MHz while Task Manager shows about 4000. | `d2fe972` | PC |
| With Windows in light mode the editor mixed light and dark colours, and some texts were hard to read. | Set Windows to light mode and open the editor. | `2c1dbaf`, `df5b361` | PC |
| The floating pill was on by default and stayed on top with just the program name when no wireless device was connected. | Start with new settings and no wireless devices. | `2c1dbaf`, `d22819f` | PC |
| The banner promised CPU temperatures after a restart as administrator, but PawnIO was used only for AMD. | Run on an Intel CPU without HWiNFO64 and press the button in the banner. | `0a69297` | PC |
| Intel graphics cards showed no data. | Run on a PC with Intel Arc. | `b6344b1` | PC |
| HWiNFO64 values for the CPU and motherboard were missing when HWiNFO64 ran in another language. | Switch HWiNFO64 to a language other than English and turn on Shared Memory. | `38b554c` | PC |
| Disk activity never had a value. | Show "Disk activity" on any screen. | `d2fe972`, `d267a3c` | PC |
| The shortcut, the exe and the installer had the old icon, the window and the tray the new one. | Install the program and compare the icons. | `7567a19` | PC |
| A left click on the tray icon opened the menu, and then a click anywhere else opened the editor. The menu is on the right button only now. | Left-click the tray icon, then click the desktop. | `23bf3fd` | PC |
| The editor offered options that did nothing, such as a progress bar for a clock. | Choose "Time" in the two-line layout and turn the progress bar on. The text moves up and no bar appears. | `373ee13` | PC (editor), Images (OLED) |
| "Dividers" did nothing in the progress bar layout. | Choose that layout and turn dividers on. | `b5cd509` | Images |
| Texts on the OLED covered each other. | Put two dates, or a long label and a wide value, into one field. | `14e9a62` | Images |
| Ukrainian and German letters were shown as "?" on the OLED. | Type a label in Cyrillic or with "ä". | `ae4fd04` | Images |
| The graph was distorted: a metric was stored several times per tick, once for every place that used it. | Show "CPU load" on a graph screen and on one more screen. The graph runs too fast and has steps. | `d2fe972` | Code |
| The disk temperature always came from disk 0. | Choose a drive that is on another physical disk. | `d2fe972` | Code |
| The GPU hot spot and the GPU fan speed in RPM never had a value. | Show either of them. | `d2fe972` (hot spot, from HWiNFO64), `b6344b1` (RPM, Intel only) | RPM: PC. Hot spot: Code |
| Alert thresholds were always in °C, and the alert text was always in English. | Choose °F or another language and run the test alert. | `ae4fd04` | Code |
| A failed import, export or save showed no message. | Import a broken JSON file. | `d22819f` | Code |
| The laptop battery was offered on desktop PCs, and a UPS could pass for one. | Open the metric list on a desktop PC. | `14e9a62` | Desktop: PC. UPS and laptop: Code |
| The sensor, label, decimals, network adapter and drive existed in the settings file, but not in the editor. | Look for them in the editor. | `d22819f` | PC |

### What needs administrator rights

**Intel CPU temperature and power need administrator rights and the PawnIO driver.** Without the rights, opening PawnIO fails with `0x80070005`. The values then stay empty, unless HWiNFO64 is running with Shared Memory on. Autostart as administrator works only when the program is installed in Program Files. This rule is yours and I kept it.

Intel graphics cards need no administrator rights. Their data comes from `ControlLib.dll`, which the graphics driver installs.

### Still open

- **Mouse DPI** is read only from Incott and Logitech mice. Other mice, such as the wired Rival 300S, show nothing.
- **The GPU hot spot** comes only from HWiNFO64. My Arc B580 has no such sensor, so I never saw a value.
- **Motherboard temperature and case fans** still need HWiNFO64.
- **The old C# version's entry in SteelSeries GG** ("Resource Monitor by MM", `DOTNET_RESOURCE_MONITOR`) stays after moving to RustyEngine. I removed mine by hand through the GameSense API.

### Not tested

- Wireless mice, headsets, keyboards and controllers, and the pill with a real device. I have no wireless devices.
- Laptops.
- AMD CPUs and NVIDIA cards after my changes. The NVIDIA reader now returns a shared type, so a quick look is worthwhile.
- GitHub Actions. They have never run in the fork. I ran the build, tests, clippy and fmt locally.
- The updater in `for-upstream` with a real release.
- The German and Czech texts and the new Polish and Ukrainian ones have had no separate proofreading. I would be glad if you checked the Polish.

### New, and up to you

- Presets, Undo (Ctrl+Z), a switch for each field, a choice of window theme, and main switches for wireless devices and the pill.
- German and Czech.
- The floating pill is now off by default, and its theme follows Windows. Saved choices are kept.
- The time and the date can share a field only with each other, except in the large layout.
- The package also contains the signed `IntelMSR.bin` from PawnIO.Modules, the same release you already use.

Full list of changes: `git log 373ca95..for-upstream`.

---

## Polski

Cześć! Ten fork powstał na bazie RustyEngine 2.1.0 (`373ca95`). Głównym autorem pozostajesz Ty: Twoje imię i nazwisko, licencja, nazwa programu i wszystkie linki są bez zmian. Ja jestem dopisany jako współautor (`authors` w `Cargo.toml`, sekcja „Contributors” w README).

### Jak scalić zmiany

**Scal proszę gałąź `for-upstream`, a nie `master`.** Kod jest ten sam, tylko wbudowane aktualizacje są włączone, a w README nie ma uwagi o ich wyłączeniu. W `master` są wyłączone, bo Twoje wydania zastąpiłyby wersję z forka. Te notatki są tylko w `master`.

**Proszę nie używać opcji squash ani rebase.** Zwykłe scalenie zachowa moje commity w historii. Na GitHubie ta opcja nazywa się „Create a merge commit”. Z wiersza poleceń:

```
git fetch --no-tags https://github.com/TonoSmono/RustyEngine-T.git for-upstream
git merge --no-ff FETCH_HEAD
```

- `--no-tags` jest ważne: tag `v1.1.0` w forku wskazuje na inny commit niż Twój.
- Względem `373ca95` nie ma konfliktów.
- `912ead6` zmienia nazwę programu, a `a038605` to cofa. Razem niczego nie zmieniają.
- Wersja 2.2.0 jest wpisana w `Cargo.toml`, `Cargo.lock` i `installer/rusty-engine.iss`. Zmień ją, jeśli planujesz inny numer.

### Problemy w 2.1.0 naprawione w tym forku

Co oznacza ostatnia kolumna:
- **PC**: sprawdzone na moim komputerze (Intel Core i5-14400F, Intel Arc B580, Apex 5 z OLED 128×40, Windows 11).
- **Obrazy**: sprawdzone na wygenerowanych klatkach lub zrzutach edytora i w testach automatycznych, nie na klawiaturze.
- **Kod**: przyczyna znaleziona w kodzie, a poprawka sprawdzona tylko testami lub przeglądem kodu.

| Co się działo w 2.1.0 | Jak odtworzyć | Naprawione w | Sprawdzone |
|---|---|---|---|
| Taktowanie CPU nigdy się nie zmieniało, zawsze było widać bazowe. | Pokaż taktowanie CPU i obciąż procesor: i5-14400F stoi na 2500 MHz, a Menedżer zadań pokazuje około 4000. | `d2fe972` | PC |
| Przy jasnym motywie Windows edytor mieszał jasne i ciemne kolory, a część tekstów była słabo czytelna. | Ustaw jasny motyw Windows i otwórz edytor. | `2c1dbaf`, `df5b361` | PC |
| Pływająca pigułka była domyślnie włączona i wisiała na wierzchu z samą nazwą programu, gdy nie było urządzeń bezprzewodowych. | Uruchom z nowymi ustawieniami i bez urządzeń bezprzewodowych. | `2c1dbaf`, `d22819f` | PC |
| Baner obiecywał temperatury CPU po uruchomieniu jako administrator, ale PawnIO działało tylko z AMD. | Uruchom na procesorze Intel bez HWiNFO64 i kliknij przycisk w banerze. | `0a69297` | PC |
| Karty graficzne Intel nie pokazywały danych. | Uruchom na komputerze z Intel Arc. | `b6344b1` | PC |
| Brakowało wartości CPU i płyty głównej z HWiNFO64, gdy działał w innym języku. | Przełącz HWiNFO64 na język inny niż angielski i włącz Shared Memory. | `38b554c` | PC |
| Aktywność dysku nigdy nie miała wartości. | Pokaż aktywność dysku na dowolnym ekranie. | `d2fe972`, `d267a3c` | PC |
| Skrót, plik exe i instalator miały starą ikonę, a okno i zasobnik nową. | Zainstaluj program i porównaj ikony. | `7567a19` | PC |
| Lewy przycisk na ikonie w zasobniku otwierał menu, a potem kliknięcie w dowolnym miejscu otwierało edytor. Teraz menu jest tylko pod prawym przyciskiem. | Kliknij ikonę w zasobniku lewym przyciskiem, a potem pulpit. | `23bf3fd` | PC |
| Edytor pokazywał opcje, które nic nie robiły, np. pasek postępu dla zegara. | Wybierz godzinę w układzie dwóch linii i włącz pasek postępu. Tekst przesuwa się w górę, a paska nie ma. | `373ee13` | PC (edytor), Obrazy (OLED) |
| Separatory nie działały w układzie pasków postępu. | Wybierz ten układ i włącz separatory. | `b5cd509` | Obrazy |
| Teksty na OLED nachodziły na siebie. | Ustaw w jednym polu dwie daty albo długą etykietę i szeroką wartość. | `14e9a62` | Obrazy |
| Litery ukraińskie i niemieckie były na OLED pokazywane jako „?”. | Wpisz etykietę cyrylicą albo z literą „ä”. | `ae4fd04` | Obrazy |
| Wykres był zniekształcony: metryka zapisywała się kilka razy na cykl, raz dla każdego miejsca, w którym była użyta. | Pokaż obciążenie CPU na ekranie z wykresem i na jeszcze jednym. Wykres biegnie za szybko i ma schodki. | `d2fe972` | Kod |
| Temperatura dysku zawsze pochodziła z dysku 0. | Wybierz partycję, która leży na innym dysku fizycznym. | `d2fe972` | Kod |
| Hot spot GPU i obroty wentylatora GPU w RPM nigdy nie miały wartości. | Pokaż jedną z tych metryk. | `d2fe972` (hot spot, z HWiNFO64), `b6344b1` (RPM, tylko Intel) | RPM: PC. Hot spot: Kod |
| Progi alarmów były zawsze w °C, a tekst alarmu zawsze po angielsku. | Wybierz °F lub inny język i uruchom alarm testowy. | `ae4fd04` | Kod |
| Nieudany import, eksport lub zapis nie pokazywał żadnego komunikatu. | Zaimportuj uszkodzony plik JSON. | `d22819f` | Kod |
| Bateria laptopa była dostępna na komputerach stacjonarnych, a UPS mógł zostać za nią uznany. | Otwórz listę metryk na komputerze stacjonarnym. | `14e9a62` | Komputer stacjonarny: PC. UPS i laptop: Kod |
| Czujnik, etykieta, miejsca po przecinku, karta sieciowa i dysk były w pliku ustawień, ale nie w edytorze. | Poszukaj ich w edytorze. | `d22819f` | PC |

### Co wymaga uprawnień administratora

**Temperatura i pobór mocy CPU Intel wymagają uprawnień administratora i sterownika PawnIO.** Bez uprawnień otwarcie PawnIO kończy się błędem `0x80070005`. Wartości są wtedy puste, chyba że działa HWiNFO64 z włączonym Shared Memory. Autostart jako administrator działa tylko wtedy, gdy program jest zainstalowany w Program Files. To Twoja zasada i jej nie zmieniałem.

Karty graficzne Intel nie wymagają uprawnień administratora. Dane pochodzą z biblioteki `ControlLib.dll`, którą instaluje sterownik karty.

### Nadal nierozwiązane

- **DPI myszy** jest odczytywane tylko z myszy Incott i Logitech. Inne, np. przewodowa Rival 300S, nic nie pokazują.
- **Hot spot GPU** pochodzi tylko z HWiNFO64. Mój Arc B580 nie ma takiego czujnika, więc nigdy nie widziałem tej wartości.
- **Temperatura płyty głównej i wentylatory obudowy** nadal wymagają HWiNFO64.
- **Wpis starej wersji C# w SteelSeries GG** („Resource Monitor by MM”, `DOTNET_RESOURCE_MONITOR`) zostaje po przejściu na RustyEngine. Swój usunąłem ręcznie przez GameSense API.

### Nieprzetestowane

- Bezprzewodowe myszy, słuchawki, klawiatury i kontrolery oraz pigułka z prawdziwym urządzeniem. Nie mam urządzeń bezprzewodowych.
- Laptopy.
- Procesory AMD i karty NVIDIA po moich zmianach. Odczyt NVIDIA zwraca teraz wspólny typ, więc warto na to zerknąć.
- GitHub Actions. W forku nigdy nie były uruchamiane. Build, testy, clippy i fmt uruchamiałem lokalnie.
- Aktualizacje w gałęzi `for-upstream` z prawdziwym wydaniem.
- Teksty niemieckie i czeskie oraz nowe polskie i ukraińskie nie przeszły osobnej korekty. Będę wdzięczny za sprawdzenie polskich.

### Nowości, o których decydujesz Ty

- Presety, cofanie zmian (Ctrl+Z), przełącznik dla każdego pola, wybór motywu okna oraz główne przełączniki urządzeń bezprzewodowych i pigułki.
- Język niemiecki i czeski.
- Pływająca pigułka jest teraz domyślnie wyłączona, a jej motyw dopasowuje się do Windows. Zapisane ustawienia zostają.
- Godzina i data mogą być w jednym polu tylko ze sobą, poza dużym układem.
- Paczka zawiera też podpisany moduł `IntelMSR.bin` z PawnIO.Modules, z tego samego wydania, którego już używasz.

Pełna lista zmian: `git log 373ca95..for-upstream`.
