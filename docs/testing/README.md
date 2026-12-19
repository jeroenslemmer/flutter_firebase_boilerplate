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

Noteer de commit van de geteste build.

## Testinformatie

Bouw met `dart tool/flutter_dev.dart`. Debug en lokaal starten gebruiken
standaard development. Release en profile gebruiken standaard publication.
Gebruik voor een gedeelde test expliciet `APP_BUILD_KIND=acceptance`.
De runner controleert dan een schone werkmap en dezelfde commit op de
gekoppelde remote branch. Gebruik voor lokale controles development.

Voor testbuilds leest de runner met de aangemelde GitHub CLI open issues met
het label **Te accepteren**. Bij ontwikkeling komen open verwijzingen als
`#14` uit de laatste commit erbij. Voor een specifieke selectie, bijvoorbeeld
bij ongecommitte werk of de eerste aanbieding, vervangt `APP_TEST_ISSUES`
de automatische selectie. Geef alleen nummers op die in deze build zitten.
De runner haalt titels op en neemt uitsluitend nummers en titels op in de app.
Zonder verbinding kan de standaard ontwikkelbuild terugvallen op nummers
uit de laatste commit. Acceptatie vereist een niet-lege selectie.

```sh
APP_TEST_ISSUES=14,7 dart tool/flutter_dev.dart -d chrome
APP_BUILD_KIND=acceptance APP_TEST_ISSUES=14,7 dart tool/flutter_dev.dart -d macos
```

Vervang zo nodig de apparaat-ID en de voorbeeldselectie. Houd testbuilds buiten
productie. Controleer op alle vier platformen **Test** via
[MAN-TEST en MAN-INFO](acceptatie.md). GitHub wordt alleen bij het bouwen
geraadpleegd. Controleer ook zonder verbinding na het laden van de app.

## Gezamenlijke webtest

[Firebase Preview test](https://base-app-f5a6e--test-lfnhpc4r.web.app)
is openbaar en gebruikt de gedeelde Firebase-backend. Gebruik testaccounts.
Controleer commit en issues via **Test**. Controleer aanmelding en herstel
apart, want een herstelmail kan naar de live omgeving verwijzen.
Publiceer met toestemming steeds naar hetzelfde kanaal vóór de vervaldatum.
Controleer de teruggegeven URL en datum. Gebruik voor acceptatie op alle platformen dezelfde gedeelde commit.
Controleer vóór publicatie dat alle opgenomen issuetitels openbaar mogen zijn.

Voer vanuit de projectmap met de aangemelde Firebase CLI de volgende
stappen uit. Stop bij fouten. Gebruik de aparte buildmap alleen voor previews.

```sh
APP_BUILD_KIND=acceptance dart tool/flutter_dev.dart build web --release --output=build/preview/web
python3 tool/testing/prepare_preview.py
node tool/testing/preview_update_test.cjs
(cd build/preview && firebase hosting:channel:deploy test --project base-app-f5a6e --expires 30d)
```


Gebruik voor een lokale proef `APP_BUILD_KIND=development` en sla de
deploy over. De runner schrijft build-info.json buiten de hostingmap.
De voorbereiding vergelijkt commit en tijd met de webbundel en gebruikt de
korte commit en UTC-bouwtijd als unieke identificatie. Het numerieke veld
revision in preview-version.json houdt oudere previews vanaf 3.018 bereikbaar.

Test openen, hervatten en opnieuw online komen. Bij dezelfde versie verschijnt
geen melding. Een nieuwe build geeft eenmaal de keuze om te vernieuwen of uit
te stellen. Controleer dat uitstellen invoer bewaart, vernieuwen de nieuwe
build laadt en herstelroutes onder /auth/ geen melding geven.
