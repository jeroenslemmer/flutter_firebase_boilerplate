# Flutter-upgrade en verse checkout

## Uitgangssituatie op 11 december 2026

De oorspronkelijke checkout stond schoon op `main`, gelijk aan de lokaal
bekende `origin/main`, op commit `d9b914a`. De builds zijn gestart vanuit
een verse worktree op dezelfde commit. De repo bevat geen CI-workflow. Android
heeft geen productflavors en iOS en macOS hebben één gedeeld schema (`Runner`).
De repositoryrunner geeft Git- en versiegegevens door vanuit `pubspec.yaml`
(`1.0.0+3`).

| Tool | Uitgangsversie |
| --- | --- |
| Flutter / Dart | 3.41.6 / 3.11.4 |
| macOS / Xcode / CocoaPods | 26.4.1 / 26.4 (17E192) / 1.16.2 |
| Gradle / AGP / Kotlin / Google Services | 8.14 / 8.11.1 / 2.2.20 / 4.4.4 |
| Android Studio JDK / Android SDK-buildtools / NDK | 21.0.10 / 36.1.0 / 28.2.13676358 |
| Firebase Apple SDK / GoogleSignIn | 12.15.0 / 9.2.0 |

Het uitgangspunt gebruikt `pubspec.lock`, `ios/Podfile.lock`,
`macos/Podfile.lock` en de Android Gradle-wrapperconfiguratie. De aparte
Firebase Functions- en Security Rules-tests hebben eigen npm-lockbestanden.

```sh
flutter pub get --enforce-lockfile
flutter analyze --no-pub
flutter test --no-pub
dart tool/check_translations.dart
dart tool/flutter_dev.dart build web --release --no-pub
dart tool/flutter_dev.dart build macos --debug --no-pub
dart tool/flutter_dev.dart build ios --simulator --debug --no-pub
dart tool/flutter_dev.dart build apk --debug --no-pub
```

Alle bovenstaande controles zijn geslaagd. De macOS-app startte. Ook de
Android-releasebundel voor Play is gebouwd en de handtekening is geverifieerd.
Die laatste build gebruikte tijdelijke verwijzingen naar de bestaande lokale
signingbestanden. Voor de vier standaardbuilds waren geen genegeerde bestanden
uit de oorspronkelijke checkout nodig.

## Versies na de upgrade

| Onderdeel | Versie |
| --- | --- |
| Flutter / Dart | 3.50.3 / 3.14.3 |
| Gradle / AGP / Kotlin / Google Services | 9.9.4 / 9.5.3 / 2.5.0 / 4.6.0 |
| Firebase Android BoM | 35.3.0 |
| Firebase Apple SDK / GoogleSignIn | 13.2.0 / 10.1.0 via Swift Package Manager |
| Firebase JS SDK | 13.3.0 via FlutterFire |
| Minimale OS-versies | Android API 24, iOS 15, macOS 12 |

Alle directe Dart-packages zijn opgelost naar hun nieuwste stabiele versie.
De belangrijkste wijzigingen zijn Riverpod 3.5.0, GoRouter 18.2.0, Firebase
Core 5.2.0, Auth 7.1.0 en Cloud Firestore 7.2.0. Material en Cupertino gebruiken
hun eigen packages (1.13.0 en 1.1.8). Zie `pubspec.lock` voor de volledige lijst.

- Flutter 3.50.3 legt `material_color_utilities` 0.13.0 en `test_api` 0.7.14
  vast. Pub kan daardoor 0.13.1 en 0.7.16 niet oplossen.
- De Swift-manifesten van FlutterFire vereisen Firebase Apple SDK **exact**
  13.2.0. De zelfstandige SDK 13.3.0 kan pas mee zodra FlutterFire die accepteert.
- `firebase_core_web` 4.2.0 laadt Firebase JS 13.3.0 als ondersteunde versie.
  JS 13.5.0 vergt een handmatige runtime-override buiten de ondersteunde
  FlutterFire-combinatie.
- De Android NDK-versie volgt Flutter 3.50.3. AGP 9.5.3 gebruikt ingebouwde
  Kotlin. Kotlin 2.5.0 is getest met deze Gradle- en AGP-versies, die boven
  de volledig ondersteunde bovengrenzen in de Kotlin-matrix liggen.
- Swift Package Manager beheert alle Apple-plugins. CocoaPods is verwijderd.
  De Xcode-projecten en workspaces hebben eigen `Package.resolved`-bestanden
  omdat Flutter beide ingangen gebruikt. Bouw de eerste Apple-targets na
  elkaar om een race in de gedeelde SwiftPM-downloadcache te voorkomen.

[Flutter 3.50-migraties](https://docs.flutter.dev/release/breaking-changes) ·
[Swift Package Manager](https://docs.flutter.dev/packages-and-plugins/swift-package-manager/for-app-developers) ·
[Kotlin-compatibiliteit](https://kotlinlang.org/docs/gradle-configure-project.html)

## Installatie voor Rene

1. Installeer [Flutter 3.50.3 stable](https://docs.flutter.dev/install/archive)
   met de meegeleverde Dart 3.14.3. Zet de `bin`-map in het pad van je terminal
   en controleer met `flutter --version`.
2. Installeer [Xcode](https://developer.apple.com/xcode/system-requirements/)
   met een iOS-simulatorruntime. Op de oorspronkelijke Mac is Xcode 26.4
   (17E192) gebruikt. Verifieer Xcode 27.2 (27B52) op Rene’s Mac met macOS
   26.6 of hoger. Voor een afzonderlijke Xcode-installatie kun je
   `DEVELOPER_DIR` per terminal zetten op de betreffende
   `Xcode.app/Contents/Developer`. Open de app eenmaal om de eerste
   installatie en licentie af te ronden.
3. Installeer Android Studio en gebruik de meegeleverde JDK 21 (hier 21.0.10).
   Installeer Android SDK Platforms 35 en 36, Build-Tools 36.0.0, Platform-Tools,
   Command-line Tools en NDK 28.2.13676358 via SDK Manager. Accepteer de SDK-licenties
   met `flutter doctor --android-licenses`. Flutter schrijft
   `android/local.properties` en genereert de Gradle-wrapperbestanden.
4. Open een verse checkout van de upgradebranch zodra die beschikbaar is en
   voer `flutter doctor -v` uit. Voer vervolgens het blok met buildcommando’s
   hierboven uit. Chrome is nodig om de webapp te testen. Sla de Dart- en
   Swift-lockbestanden mee op bij wijzigingen aan packages.

Stap je over met een bestaande werkmap, voer dan eerst `flutter clean` uit.
Oude CocoaPods-buildproducten kunnen anders bij de macOS-linkstap worden
meegenomen. Gebruik voor alle builds `flutter pub get --enforce-lockfile`
zoals hierboven.

De Firebase-clientconfiguratie voor het bestaande project staat al in Git
(`lib/firebase_options.dart`, `android/app/google-services.json` en de
Apple-plists bij de Runner-targets). Er is geen aanvullende Firebase-CLI-login
nodig voor lokale builds. De release- en debugvarianten gebruiken dezelfde
bestaande app-ID’s. Voor macOS en een fysieke iPhone moet Xcode toegang hebben
tot de juiste signingidentiteit en ontwikkelprofielen. Zie de
[Apple-ondertekening](authentication-setup.md#macos-ondertekening).
De iOS-simulator vereist geen persoonlijk provisioningprofiel.

Voor een Play-bundel gebruik je de bestaande private signingconfiguratie volgens
de [Android-distributiehandleiding](android-test-distribution.md), gevolgd door
`dart tool/flutter_dev.dart build appbundle --release --no-pub`. De APK-debugbuild
heeft genoeg aan de gewone lokale debugkeystore. Google-inloggen op Android
kan van de geregistreerde vingerafdruk van die debugkeystore afhangen. Laat
een eventuele Firebase-wijziging vooraf goedkeuren.

Controleer op Rene’s Mac per platform het inlogscherm, **Menu → Info**,
Firebase-inloggen, het lezen van het Firestore-profiel en wachtwoordherstel.
Gebruik een bestaand testaccount. Test ook de native terugkeer na
wachtwoordherstel op een simulator of testtoestel.

## Gecontroleerd op de oorspronkelijke Mac

De tweede checkout bevatte de upgrade-diff en lockbestanden, zonder
overgenomen buildproducten, lokale Android-instellingen of signingbestanden.

| Doel | Build | Startcontrole |
| --- | --- | --- |
| Web | Release geslaagd vanuit de verse checkout | Inlogscherm met Google-knop in Chrome |
| macOS | Debug geslaagd vanuit de verse checkout | App gestart, Dart VM actief |
| iOS | Debug voor simulator geslaagd vanuit de verse checkout | Inlogscherm op iPhone 17 Pro-simulator met iOS 26.4 |
| Android | Debug geslaagd vanuit de verse checkout | Definitieve debug-APK toont inlogscherm op tijdelijke Pixel 8-emulator |
| Android Play | Releasebundel geslaagd in de upgradecheckout | Handtekening geverifieerd met `jarsigner` |

Analyse, 25 Flutter-tests, 14 Firestore-regeltests op de lokale demo-emulator
en vertaalcontrole (100 teksten in drie talen) zijn geslaagd. Inloggen met een
echt testaccount, Firestore-profielen, een fysiek getekende iOS-build en
wachtwoordherstel vragen nog afzonderlijke acceptatie.
