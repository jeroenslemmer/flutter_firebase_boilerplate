# Android-testversies delen

## Interne test via Google Play

De Play-app **Base App Test** gebruikt Android-pakketnaam `app.baseapp.f5a6e`
en heeft een eigen Android-registratie binnen Firebase-project `base-app-f5a6e`.
De eerdere debug-APK met de voorbeeldpakketnaam is een aparte installatie.

Bouw met `dart tool/flutter_dev.dart build appbundle --release`. Upload
`build/app/outputs/bundle/release/app-release.aab` in Play Console onder
**Intern testen → Nieuwe release**. Gebruik Play App Signing, voeg de
testaccounts toe en deel de deelname-link zodra de release beschikbaar is.
Verhoog het buildnummer in `pubspec.yaml` voor volgende uploads.

De lokale uploadsleutel en het wachtwoord staan in de door Git genegeerde
bestanden `android/play-upload.p12` en `android/key.properties`. Bewaar een
beveiligde back-up van beide. Voeg voor Google-inloggen op een via Play
geïnstalleerde build de SHA-1 van het **app-ondertekeningscertificaat** uit
Play Console toe aan de nieuwe Android-app in Firebase. Download daarna
opnieuw `google-services.json` en test Google-inloggen op het toestel.
Test ook wachtwoordherstel via Chrome en terugkeer via **Inloggen op app**.

## Android-testversie delen buiten Google Play

## APK bouwen

Vanuit de projectmap:

```sh
dart tool/flutter_dev.dart build apk --release
```

Het bestand staat vervolgens in `build/app/outputs/flutter-apk/app-release.apk`.
Deze universele APK bevat de ondersteunde Android-architecturen; testers hoeven
niet zelf een variant te kiezen. Opnieuw bouwen vervangt het bestand op dit pad.

Het releasecommando gebruikt de uploadsleutel als de lokale signingconfiguratie
aanwezig is. Gebruik voor een lokale debugtest `dart tool/flutter_dev.dart build apk --debug`.
Android vereist dezelfde handtekening om een bestaande installatie bij te
werken. Verwijderen van de bestaande app kan lokale appgegevens wissen.

De APK bevat de bestaande Firebase-configuratie en gebruikt het echte project;
het is geen lokale emulatorversie. Gebruik persoonlijke testaccounts en fictieve
gegevens. Google-login vereist dat het certificaat waarmee deze APK is getekend
in Firebase is geregistreerd; een geslaagde build bewijst dat niet.
Zie ook [authenticatie instellen](authentication-setup.md).

## Eenvoudig delen met een paar testers

Deel het APK-bestand via een toegestane downloadlink op eigen HTTPS-webspace,
OneDrive of Google Drive. De tester downloadt de APK op de Android-telefoon,
opent die en volgt de Android-installatiestappen. Android kan toestemming
vragen voor **Onbekende apps installeren** voor de gebruikte browser of
bestandsapp. Beheerde toestellen kunnen dit verbieden; volg het organisatiebeleid.

Bij hosting op eigen webspace: upload alleen de APK naar een aparte downloadmap,
zonder een bestaande website te overschrijven, en deel de HTTPS-downloadlink.
Een link of APK wordt door deze build niet automatisch geüpload of verzonden.
Buiten de Play Store zijn updates via zo'n losse downloadlink handmatig.

## Firebase App Distribution

Voor meerdere testers en herhaalde versies kan Firebase App Distribution worden
gebruikt. Upload de APK in Firebase Console → App Distribution, selecteer testers
en voeg release notes toe. Verspreiden verstuurt uitnodigingen; doe dit pas als de
ontvangers en verzending expliciet zijn afgesproken. Google Play-publicatie is
voor APK-distributie niet nodig.

Officiële uitleg:

- https://firebase.google.com/docs/app-distribution/android/distribute-console
- https://developer.android.com/distribute/marketing-tools/alternative-distribution
- https://developer.android.com/studio/publish

## Platformen en acceptatie

Een APK is uitsluitend voor Android. Web, macOS en iOS kunnen dit bestand niet
installeren; de broncode voor die platformen wordt bij deze build niet aangepast.
Test op een echte Android-telefoon: installeren, opstarten, aanmelden, profiel
laden, taal/thema, verificatie- en herstelmails en opnieuw installeren als update.
De APK-build alleen is geen bevestiging dat deze handmatige controles slagen.

## Laatst gemaakte test-APK (28 oktober 2026)

- Releasebuild geslaagd: versie `1.0.0`, buildnummer `1`, circa 53,6 MB.
- Ondersteunt Android API 24+ en ARM32, ARM64 en x86_64.
- Handtekening gecontroleerd met `apksigner verify`: geldig, Android Debug-certificaat.
- APK-metadata gecontroleerd met `aapt dump badging`.
- Deze oplevering is niet op een fysiek Android-apparaat geïnstalleerd of getest.
- Geen functionele code gewijzigd; web, macOS en iOS zijn daarom niet opnieuw gebouwd.
