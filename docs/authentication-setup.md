# Authenticatie instellen voor een afgeleide app

Deze boilerplate bevat e-mail/wachtwoord, Google-login, Apple-login,
e-mailverificatie, wachtwoordherstel en accountverwijdering. De code is
generiek, maar iedere afgeleide app heeft eigen Firebase- en Apple-instellingen
nodig.

## 1. Firebase-project

1. Maak of selecteer het Firebase-project van de afgeleide app.
2. Registreer de Android-, iOS-, macOS- en web-apps met hun definitieve
   bundle- en package-identifiers.
3. Genereer de FlutterFire-configuratie opnieuw:

   ```sh
   flutterfire configure
   ```

4. Activeer in **Firebase Console → Authentication → Sign-in method**:
   - Email/Password
   - Google
   - Apple voor apps die op iOS worden uitgebracht
5. Controleer onder **Settings → Authorized domains** alle webdomeinen.
6. Pas onder **Templates** de afzender, verificatiemail en resetmail aan op de
   naam en huisstijl van de afgeleide app.

Gebruik nooit Firebase-configuratie of OAuth-client-id's van de boilerplate in
een productie-app.

## Inlogmethoden kiezen

Stel per afgeleide app en per build in welke knoppen het inlogscherm toont.
De waarden werken op Android, iOS, macOS en web.

| Flutter-optie | Standaard | Op het inlogscherm |
| --- | --- | --- |
| `LOGIN_EMAIL` | `true` | E-mail en wachtwoord, registratie en wachtwoordherstel |
| `LOGIN_GOOGLE` | `true` | Inloggen met Google |
| `LOGIN_APPLE` | `false` | Inloggen met Apple |

Bewaar de gewenste waarden in een JSON-bestand per app, bijvoorbeeld
`login.json` met `{"LOGIN_EMAIL": true, "LOGIN_GOOGLE": true, "LOGIN_APPLE": true}`.
Gebruik steeds hetzelfde bestand voor de betreffende builds. Zet er geen
geheimen in. Voer na aanpassingen een nieuwe build uit.

```sh
dart tool/flutter_dev.dart -d macos --dart-define-from-file=login.json
dart tool/flutter_dev.dart build web --dart-define-from-file=login.json
dart tool/flutter_dev.dart build apk --debug --dart-define=LOGIN_GOOGLE=false
```

Houd ten minste één werkende methode aan. Als alles uitstaat, verschijnt
een melding. Deze instellingen regelen alleen het inlogscherm. Ze wijzigen
geen Firebase-providers, sessies of toegang voor bestaande accounts.
Bij `LOGIN_EMAIL=false` verdwijnen de e-mailvelden, de registratielink en
wachtwoordherstel op het inlogscherm. **Nieuw account** op Welkom en de
route `/register` blijven beschikbaar. Deze optie blokkeert geen registratie
bij Firebase.

Test met alle drie de knoppen, daarna elke methode afzonderlijk. Controleer
ook dat een sociaal account zonder ingevulde e-mail kan aanmelden.

## 2. Google-login

- Android: registreer de debug- en release-SHA-certificaten in Firebase.
  Download daarna opnieuw `google-services.json` naar `android/app/`.
  Controleer dat de Android OAuth-client bij de package-id en het gebruikte
  SHA-1-certificaat hoort en dat ook een web OAuth-client (`client_type: 3`)
  aanwezig is. `AuthService` gebruikt deze web client-id als `serverClientId`
  om een Firebase ID-token te verkrijgen. Gebruik hier geen Android client-id.
- iOS/macOS: controleer URL schemes en het gegenereerde
  `GoogleService-Info.plist`.
- Web gebruikt Firebase Auth via `signInWithPopup(GoogleAuthProvider())`.
  Controleer in Firebase Authentication of Google actief is en het webdomein
  is toegestaan. Test in Safari of de Google-knop even breed en afgerond is
  als Inloggen, zonder logo. Controleer accountkeuze, annuleren, opnieuw
  aanmelden en terugkeer naar Home. De webclient-ID in AuthService blijft
  nodig voor Android.

## 3. Apple-login

1. Activeer **Sign in with Apple** voor de App ID in Apple Developer.
2. Activeer Apple als provider in Firebase Authentication en vul zo nodig de
   Service ID, Team ID, Key ID en private key in.
3. Open `ios/Runner.xcworkspace` en controleer bij **Signing & Capabilities** dat
   Sign in with Apple gekoppeld is aan het juiste team en bundle-id.
4. Voor macOS open je `macos/Runner.xcworkspace`. Gebruik een geschikt
   ontwikkelteam en voeg **Sign in with Apple** toe aan Runner voor de
   gewenste buildconfiguratie. Controleer dat het ondertekende profiel
   `com.apple.developer.applesignin` toestaat. Het huidige persoonlijke
   debugprofiel bevat dit recht niet.
5. Registreer voor web en Android de Apple Services ID met het Firebase
   auth-domein en de terugkeer-URL `https://<auth-domein>/__/auth/handler`.
   Controleer in Firebase ook de toegestane webdomeinen en de SHA-1 van
   de Android-app. Web gebruikt een pop-up en Android de browser via Firebase.
6. Activeer `--dart-define=LOGIN_APPLE=true` alleen voor ingerichte builds.
   Controleer op ieder platform de Apple-knop, accountkeuze, annuleren en
   terugkeer naar Home. Vergelijk bij hetzelfde Apple-account ook de Firebase-UID.

## 4. Firestore en accountverwijdering

Bij iedere succesvolle login maakt de app zo nodig `users/{uid}` aan. Bij
accountverwijdering wordt eerst opnieuw geauthenticeerd, daarna het
Firestore-profiel verwijderd en ten slotte het Firebase Auth-account.

Breidt een afgeleide app gebruikersdata uit naar subcollecties, uploads of
andere collecties, voer de totale verwijdering dan uit via een beveiligde
backend/Cloud Function. Een mobiele client kan geen betrouwbare recursieve
verwijdering garanderen. Volg daarnaast
`docs/firestore-derived-app-protocol.md` voor opslag en rules.

## 5. Acceptatietest

- Registreer een e-mailaccount en controleer dat de verificatiemail aankomt.
- Controleer dat toegang geblokkeerd blijft tot het adres geverifieerd is.
- Test opnieuw verzenden en wachtwoordherstel in Nederlands en Engels.
- Test Google-login op web, macOS, iOS en Android. Test Android zowel met
  de debughandtekening als met de release-/Play App Signing-handtekening.
  Controleer na Google-login dat Firebase Auth een gebruiker heeft en dat het
  profiel geladen wordt. Een geslaagde build bewijst de OAuth-configuratie niet.
- Test Apple-login op een echt Apple-apparaat met de productie-identifiers.
- Controleer dat `users/{uid}` na iedere login bestaat.
- Verwijder elk accounttype en controleer Firebase Auth én Firestore.
- Draai `flutter analyze`, `flutter test` en de Firestore Rules-tests.

## 6. Gedeelde Action URL

De browserhandler `/auth/action` ondersteunt `resetPassword`, `verifyEmail`,
`recoverEmail` en `verifyAndChangeEmail`. Onbekende modes en ontbrekende codes
worden afgewezen. E-maillink-login (`signIn`) is niet geïmplementeerd.
De app biedt zelf geen functie om een e-mailadres te wijzigen.

Op web, macOS, iOS en Android opent de e-mailactie in de browser; native
app-links zijn niet nodig. Na verificatie keer je terug naar de app en kies je
**Ik heb mijn e-mailadres bevestigd**, of log je opnieuw in. De Firebase-
configuratie komt uit de app; `apiKey` uit de URL wordt niet gebruikt.
Een eventuele `continueUrl` wordt niet automatisch geopend.

Nieuwe native aanvragen voor wachtwoordherstel geven nu een gecontroleerde
platformmarkering mee. Na geslaagd herstel biedt de nieuwe handler **Inloggen op
app** met een vaste retourlink. Installatie van de nieuwe native builds en
deployment van de nieuwe webhandler zijn hiervoor vereist. Zie
[native terugkeer na wachtwoordherstel](native-password-recovery-return.md).
Bij geslaagd wachtwoordherstel zonder geldige markering blijft de web-inlogknop
primair en verschijnt **Inloggen op app** als tweede optie. Verificatie behoudt de
bestaande inlogknop.

Ingebruikname voor dit project:

1. Bouw met `dart tool/flutter_dev.dart build web` en deploy met `firebase deploy --only hosting`.
2. Controleer `https://base-app-f5a6e.web.app/auth/action` en controleer dat
   `base-app-f5a6e.web.app` onder Authorized domains staat.
3. Vraag bij `EMAIL_TEMPLATE_UPDATE_NOT_ALLOWED` Firebase Support om de gedeelde
   Action URL te wijzigen. Geef de huidige URL uit de Console, de exacte gewenste
   URL, bevestiging van bereikbaarheid en Authorized domains, en expliciete
   toestemming voor review en toepassing. Vraag de mailinhoud te behouden.
   Bevestig bereikbaarheid en instellingen pas na controle.
4. Test met nieuwe echte mails na de wijziging; oude mails kunnen de oude URL
   bevatten. Een build bewijst de Firebase-instellingen niet.

Handmatige acceptatie, afzonderlijk op web, macOS, iOS en Android:

- Registreer een account, open de verificatiemail en controleer daarna de
  verificatiestatus in de oorspronkelijke app. Test een uitgelogde browser.
- Vraag wachtwoordherstel aan, stel via de mail een nieuw wachtwoord in en
  log daarmee in op het oorspronkelijke platform.
- Test gebruikte, verlopen en beschadigde links: duidelijke foutmelding en
  instructie om een nieuwe mail aan te vragen.
- Test NL, EN en FR, ingelogde en uitgelogde browsers en onbekende modes.
- Indien adreswijziging elders gebruikt wordt: test `verifyAndChangeEmail` en
  `recoverEmail` met echte Firebase-mails.

Vervang domein en Firebase-project voor iedere afgeleide app.

### Actuele herstelteststatus 4 november 2026

Update 4 november: de live Firebase Console toont voor verificatie en herstel
de gewenste `https://base-app-f5a6e.web.app/auth/action`. De gebruiker meldt dat
de webflow goed lijkt te werken. Een herhaalde macOS-debugbuild en runtime zijn
na Xcode-profielcontrole geslaagd; de gebruiker bevestigt ook succesvol
wachtwoordherstel en opnieuw aanmelden in de macOS-app.

Op 4 november zijn ook debugbuild en runtime op de iPhone 17 Pro-simulator en
debugbuild, installatie en runtime op de Pixel 8-emulator geslaagd. De gebruiker
bevestigt geslaagd Android-wachtwoordherstel na de hieronder beschreven
emulatorherstart. iOS-herstelacceptatie en fysieke iOS-/Android-tests staan nog
open. Dit bevestigt geen inboxbezorging; Gmail-spamonderzoek is geparkeerd.
De knop **Terug naar inloggen**
opent het web-inlogscherm; terugkeren naar de native app gebeurt nu handmatig.

#### Wit scherm in Chrome op de Android-emulator

Tijdens deze test bleef de gehoste herstelpagina wit in zowel de Gmail-
browserweergave als Chrome. Logs toonden WebGL-fouten en overschreden grafische
geheugenlimieten. Stop eerst de bestaande Pixel 8-emulator en start hem opnieuw:

```sh
"$HOME/Library/Android/sdk/emulator/emulator" -avd Pixel_8 -gpu host -feature -Vulkan -no-snapshot
```

Pas het SDK-pad en de AVD-naam aan voor je installatie. Dit wist geen appgegevens
en verandert de blijvende AVD-configuratie niet. Na deze herstart bevestigde de
gebruiker een werkende hersteltest. Bij een ander systeem kan een andere
grafische modus nodig zijn; zie de
[Android-handleiding](https://developer.android.com/studio/run/emulator-troubleshooting#cannot-open-webpage-correctly).
Een tijdelijke opslagfout bij herinstallatie is met het opruimen van appcaches
verholpen. Er is geen appcode gewijzigd of opnieuw naar Hosting gedeployed.

### Historische verificatiestatus 27 oktober 2026

Onderstaande resultaten en externe instellingen zijn een momentopname;
de herstelteststatus hierboven is recenter.

- `flutter analyze`: geslaagd; `flutter test`: 19 tests geslaagd.
- Webrelease en Android debug-APK: gebouwd.
- iOS: simulator-debugbuild gebouwd; geen fysieke-apparaattest uitgevoerd.
- Firebase Hosting: handler gedeployed. In de browser zijn ontbrekende en
  ongeldige verificatiecodes getest, inclusief `lang=en`.
- macOS: build zonder ondertekening geslaagd. De normale debugbuild blokkeert
  op een ontbrekend provisioningprofiel; ondertekend draaien is niet getest.
- Echte e-mailacties op de vier platforms moeten nog worden getest na de
  gedeelde Action URL-wijziging door Support. Authorized domains is live
  gecontroleerd: `base-app-f5a6e.web.app` staat in de lijst. De huidige Action
  URL is `https://base-app-f5a6e.firebaseapp.com/__/auth/action`.
  Zie `firebase-support-action-url.md` voor het ingevulde antwoord.

De schermtests controleren succesvolle verificatie, adresherstel en
adresbevestiging, afwijzing van ongeldige/verlopen codes en wachtwoordherstel
met overeenkomende bevestiging. Ze gebruiken een testcontroller zonder Firebase
en bewijzen geen live codevalidatie of e-mailbezorging. Deze gedeelde Flutter-
schermlogica wordt gebruikt op web, macOS, iOS en Android; de aanvullende tests
zijn geen afzonderlijke apparaattests. Er is bij deze testuitbreiding geen
productiecode gewijzigd.


## 7. Beheer en rollen

De aparte [beheerwebapp](admin-web-app-setup.md) gebruikt dezelfde Authentication-
accounts en Firestore-profielen. Beheerrollen zijn geen door gebruikers wijzigbare
profielvelden. De handleiding beschrijft bootstrap, rechten, deployment en
acceptatietests op web, macOS, iOS en Android.

## macOS-ondertekening

Bij `No profiles for … were found` heeft Xcode een ontwikkelprofiel voor de
macOS-bundle-ID nodig. Meld je zo nodig in Xcode aan bij het Apple-account voor
het team onder **Runner → Signing & Capabilities**. Laat Xcode het profiel
ophalen door **Runner** eenmaal op **My Mac** te bouwen met automatische
ondertekening. Bouw daarna opnieuw met `dart tool/flutter_dev.dart build macos --debug`.

## iOS-test op een fysieke iPhone

Kies in Xcode bij **Runner → Signing & Capabilities** je Personal Team
en gebruik automatische signing. Installeer vanuit de projectmap met
`dart tool/flutter_dev.dart --profile -d <device-id>`. Open de app eenmaal, sluit hem
helemaal af en test vervolgens **Open de app** vanuit Safari na
wachtwoordherstel. Profile kan zelfstandig starten.

iOS Debug en Profile bevatten standaard geen Sign in with Apple-entitlement.
Voor een Apple Sign-In-test is een geschikt team nodig. Release gebruikt
`Runner/Runner.entitlements`. Voor een test in Debug of Profile moet
`CODE_SIGN_ENTITLEMENTS` voor die configuratie naar dat bestand verwijzen.
