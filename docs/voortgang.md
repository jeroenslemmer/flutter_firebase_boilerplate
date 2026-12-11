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
