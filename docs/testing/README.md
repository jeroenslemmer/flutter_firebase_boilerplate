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

## Ontwikkelmelding

1. Start een debugversie via `dart tool/flutter_dev.dart -d chrome` of
   gebruik de apparaat-ID van de Mac, iOS-simulator of Android-emulator.
2. Vergelijk op het inlogscherm de taak en revisie met
   `lib/core/test_revision.dart`. Controleer na inloggen dezelfde melding
   op Home en vergelijk het nummer met **Menu → Info**. Controleer ook
   een smal scherm en opnieuw starten met een bestaande sessie.
3. Bij een lege taak of revisie 000 hoort geen melding te staan.
   Test de verborgen stand met `--dart-define=SHOW_DEV_WORK=false`.
   Gewone profiel- en releasebuilds verbergen de melding standaard.
   Gebruik alleen voor interne tests desgewenst
   `--dart-define=SHOW_DEV_WORK=true`. Publiceer die testbuild niet.

## Gezamenlijke webtest

[Firebase Preview test](https://base-app-f5a6e--test-lfnhpc4r.web.app)
is openbaar en gebruikt de gedeelde Firebase-backend. Gebruik testaccounts.
Controleer de revisie op het inlogscherm. Controleer aanmelding en herstel
apart, want een herstelmail kan naar de live omgeving verwijzen.
Publiceer met toestemming steeds naar hetzelfde kanaal vóór de vervaldatum.
Controleer de teruggegeven URL en datum. Voor een webpreview volstaat
de werkmap. Voor macOS, iOS en Android op de andere Mac is een gepushte
testcommit met dezelfde code en revisie nodig.

Voer vanuit de projectmap met de aangemelde Firebase CLI de volgende
stappen uit. Stop bij fouten. Gebruik de aparte buildmap alleen voor previews.

```sh
dart tool/flutter_dev.dart build web --release --dart-define=SHOW_DEV_WORK=true --output=build/preview/web
python3 tool/testing/prepare_preview.py
node tool/testing/preview_update_test.cjs
(cd build/preview && firebase hosting:channel:deploy test --project base-app-f5a6e --expires 30d)
```


De voorbereiding voegt alleen in de preview een revisiebestand, updatecontrole en cache-instellingen toe. Voer deze stap na iedere verse webbuild uit. Bij het hervatten van een oudere preview vanaf 3.018 kan de gebruiker de nieuwe versie laden of doorgaan. Controleer bij een oudere installatie eerst de revisie na volledig afsluiten en openen via het beginscherm. Vergelijk met de actuele kanaal-URL in Safari.
