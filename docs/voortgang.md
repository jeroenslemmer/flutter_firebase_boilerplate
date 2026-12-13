# Voortgang en hervatten

Laatst bijgewerkt op 13 december 2026.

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
- Volgende stap vóór publicatie: test een getekende build op een fysieke
  iPhone en Android-toestel, inclusief inloggen en wachtwoordherstel.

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
