# Spiekbrief voor bouwen en testen

**Snel controleren** → `checks` · **Alles bouwen en testen** → geen argumenten · **Zelf uitproberen** → [App starten](#app-starten)

## Begin in Terminal

Op Rene’s Mac staat de ontwikkelversie onder `projecten`. Controleer de map,
branch en commit vóór elke testronde.

```sh
cd ~/projecten/flutter_firebase_boilerplate
pwd
git status -sb
git log -1 --oneline
```

Nieuwe Mac of problemen met de omgeving? Controleer met `flutter --version`
en `flutter doctor -v`. De [afgesproken toolchain](../flutter-upgrade.md)
gebruikt Flutter 3.50.3 en Dart 3.14.3.

## Bouwen en automatisch testen

Kies **één regel**. De runner installeert eerst de pakketten uit de lockfile
(`AUTO-PUB`). De volledige run start geen apps en voert geen deployment uit.

| Doel | Commando |
| --- | --- |
| Analyse, Flutter-tests, vertalingen en vier builds | `dart tool/testing/run.dart` |
| Alleen analyse, Flutter-tests en vertalingen | `dart tool/testing/run.dart checks` |
| Alleen de vier builds | `dart tool/testing/run.dart builds` |
| Eén of meer stappen herhalen | `dart tool/testing/run.dart AUTO-MACOS AUTO-IOS` |
| Alleen vertalingen | `dart tool/testing/run.dart AUTO-TRANSLATIONS` |
| Eén testbestand, bijvoorbeeld het e-mailadres | `flutter test test/last_email_test.dart` |
| Firestore-regels apart testen met de lokale emulator | `(cd firebase-tests && npm ci && npm test)` |

Voor de regeltests heb je Node.js 20+ en JDK 21+ nodig.
[Alle stapcodes en uitvoerpaden](README.md)

## App starten

| Platform | Commando |
| --- | --- |
| Web in Chrome | `dart tool/flutter_dev.dart -d chrome --web-hostname localhost --web-port 7357` |
| macOS | `dart tool/flutter_dev.dart -d macos` |
| iOS-simulator, Android-emulator of Android-toestel | `dart tool/flutter_dev.dart -d APPARAAT_ID` |
| [Fysieke iPhone met ondertekening](../authentication-setup.md#ios-test-op-een-fysieke-iphone) | `dart tool/flutter_dev.dart --profile -d APPARAAT_ID` |

Start de simulator of emulator of verbind het toestel. Voer `flutter devices`
uit en vervang `APPARAAT_ID` door de juiste ID. `AUTO-IOS` bouwt voor de simulator.
Kies voor de fysieke iPhone eerst in Xcode **Runner → Signing & Capabilities → Team**.

Tijdens een debugrun in Terminal werkt **r** voor hot reload, **R** voor
hot restart en **q** om te stoppen.

### Tekst van de Mac naar de iPhone-simulator kopiëren

Als plakken vanaf de Mac niet werkt, laat dan één simulator draaien.

1. Zet `pbpaste | xcrun simctl pbcopy booted` in een nieuw Terminal-tabblad.
   Druk **nog niet op Enter**.
2. Kopieer de gewenste tekst op je Mac met **⌘C**.
3. Ga terug naar Terminal en druk op **Enter**.
4. Houd het invoerveld in de simulator ingedrukt en kies **Plak**.

## Handmatig controleren

- **Inloggen** · Controleer profiel en **Menu → Info**. Log uit en herstart.
  Het vorige e-mailadres hoort ingevuld te zijn en het wachtwoordveld leeg.
- **Herstel** · Controleer het adres bij **Wachtwoord vergeten**. Test de
  terugkeer uit de herstelmail met de app op de achtergrond en volledig gesloten.
- **Tweede start op macOS** · Laat de app draaien. Open een tweede Terminal-venster
  in de projectmap en voer het volgende commando uit.

```sh
open -n build/macos/Build/Products/Debug/flutter_firebase_boilerplate.app
```

De bestaande sessie hoort vooraan te komen. Sluit met **⌘Q** en controleer
of de app opnieuw start. Zie de [volledige acceptatielijst](acceptatie.md)
voor de verwachte resultaten per platform.

## Als een stap mislukt

De runner toont de logmap bovenaan. Lees de laatste samenvatting vanuit de projectmap.

```sh
logmap=$(ls -dt .test-logs/*/ | head -1)
cat "${logmap}summary.log"
open "$logmap"
```

| Melding | Eerste stap |
| --- | --- |
| `overgeslagen` | De stap viel buiten de selectie. |
| `geblokkeerd door pub` | Lees eerst `AUTO-PUB.log`. |
| `mislukt` | Open het log met dezelfde stapcode, bijvoorbeeld `AUTO-IOS.log`. |
| SwiftPM meldt `sandbox_apply: Operation not permitted` in Codex | Herhaal in de gewone Mac-terminal met `dart tool/testing/run.dart AUTO-MACOS AUTO-IOS`. |
| Gradle krijgt geen toegang tot `fileHashes.lock` | Probeer `GRADLE_OPTS="-Dorg.gradle.daemon=false" dart tool/testing/run.dart AUTO-ANDROID`. |

Noteer in [voortgang](../voortgang.md) de commit, het platform en de stapcode.
Houd de build en de handmatige test apart, bijvoorbeeld `AUTO-IOS` geslaagd
en `MAN-IPHONE` nog open.
