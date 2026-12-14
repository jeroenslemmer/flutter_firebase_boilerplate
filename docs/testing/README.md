# Lokaal testen

[Spiekbrief voor bouwen en testen](cheatsheet.md) · Snel een build maken, de app starten of een fout onderzoeken.

Gebruik op beide Macs de toolchain uit de [installatiehandleiding](../flutter-upgrade.md).
Start in de projectmap.

```sh
dart tool/testing/run.dart                   # alle Flutter-stappen
dart tool/testing/run.dart checks            # analyse, tests en vertalingen
dart tool/testing/run.dart builds            # de vier builds
dart tool/testing/run.dart AUTO-IOS AUTO-WEB # alleen iOS en web
dart tool/testing/run.dart AUTO-FIRESTORE    # alleen de Firestore-regels
dart tool/testing/run.dart all AUTO-FIRESTORE # Flutter en Firestore in één run
```

| Code | Controle | Resultaat |
| --- | --- | --- |
| `AUTO-PUB` | Installeer vanuit de lockfile | Draait vóór de Flutter-stappen |
| `AUTO-ANALYZE` | Flutter-analyse | Analyzer zonder meldingen |
| `AUTO-TESTS` | Flutter-tests | Aantal geslaagde tests |
| `AUTO-TRANSLATIONS` | Vertaalcontrole | Geldige vertalingen |
| `AUTO-WEB` | Web-releasebuild | `build/web/` |
| `AUTO-MACOS` | macOS-debugbuild | `build/macos/Build/Products/Debug/` |
| `AUTO-IOS` | iOS-simulatordebugbuild | `build/ios/iphonesimulator/Runner.app` |
| `AUTO-ANDROID` | Android-debugbuild | `build/app/outputs/flutter-apk/app-debug.apk` |
| `AUTO-FIRESTORE` | Firestore Security Rules | Tests tegen de lokale Firestore-emulator |

Elke uitvoering krijgt een eigen map onder `.test-logs/`. Daar staan
`summary.log` en een log per uitgevoerde stap, bijvoorbeeld `AUTO-IOS.log`.
Ook mislukte commando’s worden gelogd. De runner voert overige geselecteerde
stappen uit als een stap faalt. Als de lockfile-installatie faalt, worden de
geselecteerde Flutter-stappen als geblokkeerd gemeld. Bij een fout is de exitstatus 1.
Vermeld bij een probleem de stapcode en voeg zo nodig het bijbehorende log toe
zonder eventuele lokale accountgegevens. De logmap valt buiten Git en blijft
beschikbaar na `flutter clean`.

`AUTO-FIRESTORE` is opt-in. De stap gebruikt Node.js 20+ en JDK 21+,
installeert met `npm ci` uit `firebase-tests/package-lock.json` en start
via `npm test` de lokale Firestore-emulator voor
`demo-flutter-firebase-boilerplate`. Voor een losse Firestore-run is
`AUTO-PUB` overgeslagen. Installatie- en testuitvoer staan samen in
`AUTO-FIRESTORE.log`.

De runner bouwt lokaal. Voor installatie, aanmelden en wachtwoordherstel is
er een afzonderlijke [handmatige acceptatieprocedure](acceptatie.md).
