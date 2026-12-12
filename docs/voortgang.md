# Voortgang en hervatten

Laatst bijgewerkt op 11 december 2026.

- Doel: de stabiele Flutter-upgrade reproduceerbaar maken op de oorspronkelijke
  Mac en op Rene’s Mac.
- Uitgangspunt: alle vijf builds geslaagd op `d9b914a`. De oorspronkelijke
  checkout op `main` is schoon.
- Upgrade: Flutter 3.50.3, Dart 3.14.3, recente Dart- en Android-dependencies
  en Swift Package Manager voor Apple. Zie de [buildinstructies](flutter-upgrade.md).
- Validatie: analyse, 25 Flutter-tests, 14 lokale Firestore-regeltests en
  vertaalcontrole geslaagd. Web-release, macOS-debug, iOS-simulator en Android-debug
  bouwen vanaf een verse checkout. De Play-bundel is gebouwd en de handtekening
  is geverifieerd. Zie de handleiding voor de afzonderlijke starttests.
- Extern: accountacceptatie, fysiek getekende iOS-build en herhaling met Xcode
  27.2 op Rene’s Mac staan open. Er is niets gedeployed.
- Lokaal: Gradle installeerde Platform 35 en Build-Tools 36.0.0 automatisch in de
  globale Android SDK. De eindbuilds gebruikten een afzonderlijke SDK-kopie.
  Automatische goedkeuringscontrole blokkeerde het terugzetten.
- Commitgrens: `Upgrade Flutter and platform dependencies` op
  `codex/flutter-stable-upgrade`, apart van `main`.
- Volgende stap: installeer de ontwikkelomgeving op Rene’s Mac en herhaal
  de build- en accountchecks op de upgradebranch vóór een merge.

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
- Volgende stap: merge de geteste upgradecommit na expliciet akkoord.
