# Voortgang en hervatten

Laatst bijgewerkt op 16 december 2026.

## Testrevisies · 16 december 2026

- Vanaf main 2e54c7a: 3.001 voegde de revisie aan Info toe. 3.002 toont
  de taak en revisie op inlogscherm en Home in debug. Zie [logboek](testrevisies.md).
- Analyse, vertalingen, 36 tests en 7 extra controles met verborgen melding geslaagd.
  Web-release gebouwd zonder taaktekst. macOS-debug gebouwd en gestart vanuit
  de Codex-werkmap. iOS-simulator en Android-debug gebouwd. Handmatige
  acceptatie op alle vier open. Alle 15 bestanden zijn overgezet naar de vaste projectmap
  `~/projecten/flutter_firebase_boilerplate` en byte voor byte gecontroleerd.
  De eerdere builds en tests zijn daar nog niet herhaald.
- Firebase Preview test: 3.002 gepubliceerd met melding, geldig tot 15 januari
  2027. HTML, bootstrap en main.dart.js gelijk aan de lokale preview.
  Zie [webtest](testing/README.md#gezamenlijke-webtest). Login nog te testen.
- Voor de andere platforms is een testcommit en push nodig. Nog niet uitgevoerd. Volgende stap:
  vergelijk op macOS de melding op Home met Info (3.002). Houd de eerdere
  hersteltest met twee accounts apart.

## Overdracht tussen beide Macs · 13 december 2026

Controleer op elke Mac eerst `git status -sb`. Haal bij een schone werkmap
de laatste versie van main op met `git pull --ff-only origin main`. Controleer
de recente commits en draai `dart tool/testing/run.dart checks`.

### Beveiliging stap 1 · wachtwoordherstel

- Native herstelregistratie gebruikt per aanvraag een nieuwe salt en SHA-256
  in plaats van de leesbare UID (cedf11c). Dit is geen versleuteling.
- Web onthoudt het bevestigde hersteladres (f24c5a2), controleert de cache
  opnieuw (779a8e6) en gebruikt de e-mailhint bij een onthouden adres (fa91aab).
  Hosting gepubliceerd. Beide routes en vier webbestanden live gecontroleerd.
- Laatste controle vóór overdracht geslaagd: analyse, 35 Flutter-tests en
  vertalingen. Geen nieuwe platformbuild tijdens de overdracht.
- Web: herstel geslaagd in incognito. Na de laatste wijziging verscheen het
  adres ook in het normale profiel na verversen. Volledige herhaling in dat
  profiel en de aparte geautomatiseerde Chrome-test blijven open.
- macOS: reguliere hersteltest geslaagd vóór de laatste webcorrecties.
  Android 16-emulator en iOS-simulator: herstel, terugkeer, ingevuld adres
  en opnieuw inloggen bevestigd. Fysieke apparaten nog niet getest.
- [Spiekbrief](testing/cheatsheet.md) toegevoegd (cc5ee76). macOS-projectformaat
  apart bijgewerkt (ac1d97a), projectbestand met plutil gecontroleerd.

### Eerstvolgende test

Vraag op de iOS-simulator uitgelogd herstel aan voor testaccount A, meld in
de app B aan en keer na herstel van A terug. B moet ingelogd blijven.
Herhaal op Android en macOS, controleer hergebruik van de link en test op
web dat de browserflow geen andere sessie afmeldt. Zie de
[herstelhandleiding](native-password-recovery-return.md). Noteer resultaten
per platform vóór stap 2 (Secure Storage). Gebruik voor de fysieke iPhone op
woensdag 16 december de [testprocedure](testing/cheatsheet.md).

## Handmatige starttest · 13 december 2026

- [MAN-INSTANCE](testing/acceptatie.md#starttest-per-platform) is nu een
  vaste controle voor web, macOS, iOS en Android. Meerdere webtabbladen
  zijn toegestaan. Windows en Linux volgen bij toekomstige ondersteuning.
- Alleen de testprocedure is uitgebreid. Geen nieuwe tests uitgevoerd.
  De eerdere macOS-uitkomst staat hieronder. Web, iOS en Android staan open.
- Volgende stap: neem de starttest en terugkeer via de herstellink mee
  bij de fysieke iPhone-test op woensdag 16 december.

## Eén macOS-app tegelijk · 13 december 2026

- De macOS-app vergrendelt vóór Flutter-start een bestand per bundel-ID
  in de appcontainer. Een tweede start stopt en probeert de bestaande
  app te activeren.
- Swift-typecontrole met FlutterMacOS en een vervangende pluginregistratie
  geslaagd. Een losse Swift-proef blokkeerde tien extra processen en
  liet herstart toe na geforceerd en normaal afsluiten.
- AUTO-MACOS bleef in de sandbox geblokkeerd bij SwiftPM. De nieuwe
  debugbuild van 18.40 draaide met de vergrendeling actief.
- [MAN-INSTANCE](testing/acceptatie.md) op macOS: de tweede start bracht
  de bestaande sessie terug. Eén proces hield zowel de appvergrendeling
  als de Firestore-vergrendeling vast. Web, iOS en Android zijn ongewijzigd.
- Afzonderlijke wijziging `Prevent duplicate macOS app launches`. Laat de
  lokale Xcode-projectwijziging en de e-mailfunctie buiten die commit.
- Volgende stap: bevestig ook de normale herstart van de app na ⌘Q.

## Laatst gebruikte e-mailadres · 13 december 2026

- Op `main` vanaf `be58f01` vullen login en herstel het lokaal onthouden
  adres in, ook na uitloggen. Eigen invoer krijgt voorrang. Een geslaagde
  herstelaanvraag werkt het adres bij. Het wachtwoord wordt niet opgeslagen.
- Analyse, 29 tests en vertalingen geslaagd na correctie van de testlistener.
  Web-release en Android-debug gebouwd (Android met `GRADLE_OPTS=-Dorg.gradle.daemon=false`).
  Ook macOS-debug en iOS-simulator zijn in Terminal gebouwd (exitcode 0).
  Zie `.test-logs/2026-12-13T16-30-53.107332Z-tvgkK8/summary.log`.
- MAN-EMAIL op macOS handmatig getest zonder gemelde problemen.
  Web, iOS en Android zijn nog niet handmatig bevestigd.
  De fysieke iPhone-test staat gepland voor woensdag 16 december.
- Bij de eerste MAN-EMAIL-test op macOS crashte de oudere Xcode-app bij het openen van
  de lokale Firestore-database. De app uit de projectmap hield het
  databasebestand vergrendeld.
- Afzonderlijke wijziging `Remember the last email for sign-in and password recovery`.
  Houd de bestaande lokale Xcode-wijziging buiten deze commit.
- Volgende stap: bevestig [MAN-EMAIL](testing/acceptatie.md) op web, iOS en Android.

## Eerdere upgrade en acceptatie

- Doel: de upgrade op `6c555a8` accepteren op beide Macs vóór een merge.
- Rene: builds, starts, inloggen, Firestore-profielen, Info en volledig
  wachtwoordherstel bevestigd op web, macOS, iOS-simulator en Android-emulator.
  macOS-ondertekening geverifieerd. Zie testverslag in `11846ff`.
- Jeroen: aparte checkout op `6c555a8`, Flutter 3.50.3 / Dart 3.14.3 en Xcode 26.4.
  Lockfile, analyse, 25 Flutter-tests, 14 lokale Firestore-regeltests en
  vertaalcontrole geslaagd. Web-release, iOS-simulator en Android-debug zijn
  gebouwd en tonen het inlogscherm. Analyse slaagde na het apart zetten van
  de tijdens de regeltests geïnstalleerde npm-templates.
- macOS: automatische signing hersteld met `-allowProvisioningUpdates`.
  Oude macOS-buildproducten zijn apart gezet. De standaard Flutter-debugbuild
  is daarna geslaagd. `codesign --verify --deep --strict` valideerde de app
  en frameworks. De app is geopend, zonder vraag om Apple-login.
- Web bij Jeroen afgevinkt. Wachtwoordherstel, inloggen, Info en het
  Firestore-profiel zijn bevestigd. Info werkt in Safari en Chrome.
- iOS-simulator bij Jeroen afgevinkt. Jeroen bevestigt de volledige
  acceptatie, inclusief profiel, Info en de wachtwoordherstelroute.
- Android-emulator bij Jeroen afgevinkt. Fysiek toetsenbord aangezet op de
  tijdelijke Pixel 8. Jeroen bevestigt daarna de volledige acceptatie.
- macOS bij Jeroen afgevinkt. Inloggen, Firestore-profiel, Info en
  wachtwoordherstel zijn door Jeroen bevestigd.
- Beide Macs zijn afgevinkt voor de vier geteste platforms op `6c555a8`.
- Commitgrens: upgrade en acceptatieverslagen gemerged naar `main` na
  expliciet akkoord. Er is geen deployment uitgevoerd.
- Fysiek Android op Galaxy A35 afgevinkt met de debug-APK van `main`
  (`64f327a`). Inloggen, profiel, Info en wachtwoordherstel via Chrome,
  inclusief warme en koude terugkeer, zijn bevestigd. Play-distributie
  en Google-inloggen vielen buiten deze debugtest.
- Volgende stap vóór publicatie: getekende build en acceptatie op
  Rene’s fysieke iPhone. Er is niets gedeployed.

## Lokale testprocedure · 13 december 2026

- Doel: één reproduceerbare lokale run op beide Macs met afzonderlijke
  stapcodes. Zie [testprocedure](testing/README.md) en
  [handmatige acceptatie](testing/acceptatie.md).
- Volledige run op Jeroens Mac geslaagd in een verse checkout: lockfile,
  analyse, 25 Flutter-tests, 100 vertalingen en builds voor web, macOS,
  iOS-simulator en Android. Losse selectie en foutafhandeling gecontroleerd.
  De apps zijn in deze ronde niet opnieuw gestart voor acceptatie.
- Runner op Jeroens Mac afgevinkt op `main` (`68d50d0`), met Flutter
  3.50.3 en Dart 3.14.3. Alle acht stapcodes slaagden in één run vanuit
  zijn normale werkmap: lockfile, analyse, 25 Flutter-tests, 100 vertalingen
  en builds voor web, macOS, iOS-simulator en Android.
- De eerste run strandde bij `AUTO-MACOS` op oude buildproducten. Na het
  apart zetten daarvan slaagden de losse macOS-build en de volledige run.
  Dit is buildvalidatie. Handmatige appacceptatie staat hierboven.
- Rene’s Mac · 13 december 2026 · schone clone van `main` op `68d50d0`,
  Flutter 3.50.3, Dart 3.14.3 en Xcode 27.2. De eerste volledige run eindigde met
  exitcode 1. Zie `.test-logs/2026-12-13T15-22-24.194118Z-asP86G/summary.log`.
- Geslaagd: AUTO-PUB, AUTO-ANALYZE, AUTO-TESTS (25) en AUTO-TRANSLATIONS
  (100 teksten in drie talen).
- Builds: AUTO-WEB (release) en AUTO-ANDROID (debug-APK) geslaagd.
  AUTO-MACOS (debug) en AUTO-IOS (simulator) mislukt bij het oplossen van
  Swift-packages door Xcode in de Codex-sandbox
  (`sandbox-exec: sandbox_apply: Operation not permitted`).
- Herhaling in Terminal buiten de sandbox op dezelfde commit geslaagd.
  AUTO-PUB, AUTO-MACOS en AUTO-IOS eindigden met exitcode 0. De overige
  vijf stappen zijn overgeslagen. Daarmee zijn alle acht stappen over
  beide runs geslaagd. Zie `.test-logs/2026-12-13T15-27-40.946737Z-kAYNfd/summary.log`.
- Losse selectie geslaagd (exitcode 0). AUTO-PUB en AUTO-TRANSLATIONS
  geslaagd, zes overige stappen als overgeslagen gemeld. Zie
  `.test-logs/2026-12-13T15-24-02.798515Z-brfvFG/summary.log`.
- Handmatige acceptatie op alle vier platforms buiten deze ronde.
  De fysieke iPhone-test staat voor woensdag 16 december gepland.
- Commitgrens: alleen het testverslag van de lokale runner op Rene’s Mac.
- Volgende stap: bouw en test woensdag de getekende app op de fysieke iPhone.

## Rene’s Mac · 12 december 2026

- De acceptatietest betreft commit `6c555a8` op `codex/flutter-stable-upgrade`.
- Geïnstalleerd: Flutter 3.50.3 / Dart 3.14.3, Xcode 27.2 (27B52),
  Android Studio Rabbit 3 en de Android SDK met NDK 28.2.13676358.
  Flutter gebruikt Temurin 21.0.13.1 omdat Android Studio JDK 25 meelevert.
  VS Code 1.150.0 heeft beide Dart Code-extensies.
- De lockfile-installatie, analyse, 25 Flutter-tests en de controle van
  100 vertalingen in drie talen zijn geslaagd.
- Web, macOS, iOS-simulator en Android-emulator zijn gebouwd en gestart.
  Firebase-inloggen, het Firestore-profiel en Menu → Info zijn per platform
  gecontroleerd. De volledige wachtwoordhersteltest is op alle vier geslaagd,
  inclusief opnieuw inloggen. De macOS-test gebruikte Safari.
- Een schone macOS-build verholp het ontbrekende tijdelijke signingbestand
  in het Firestore-framework. `codesign --verify --deep --strict` valideerde
  de app en de ingebouwde frameworks vanuit de lokale Terminal.
- Chrome op de Pixel 8 rendert de gehoste herstelpagina met softwarematige
  grafische versnelling (SwiftShader). Fysieke toetsenbordinvoer staat aan.
- Houd de lokale Xcode-herschrijving van het macOS-projectbestand buiten de
  merge. De testnotities zijn lokaal bijgewerkt. Fysieke apparaten en
  distributie op Rene’s Mac vielen buiten deze acceptatieronde.
