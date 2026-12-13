# Na wachtwoordherstel terug naar de native app

Nieuwe herstelmails die vanuit de macOS-, iOS- of Android-app worden aangevraagd,
bevatten een platformmarkering in de Firebase `continueUrl`. Het wachtwoord wordt
nog steeds op de HTTPS-herstelpagina gewijzigd. Na succes verschijnt **Inloggen op
app**. Eén klik opent de geïnstalleerde app op hetzelfde apparaat. De browser of
het besturingssysteem kan hiervoor toestemming vragen; er is geen automatische
sprong zonder klik.

Bij mails zonder geldige platformmarkering blijft **Inloggen op web** de
primaire knop voor de webapp. **Inloggen op app** staat daar als tweede optie.
Zo kan ook een oudere herstelmail terugleiden naar een geïnstalleerde app.
De optie verschijnt uitsluitend na geslaagd wachtwoordherstel.
De daadwerkelijke retourlink is `baseapp-f5a6e://auth/login`: zonder account,
wachtwoord, herstelcode of willekeurige retourbestemming.

## Als de app niet opent

De succesmelding en de knop voor inloggen in de browser blijven beschikbaar. Open de
native app eventueel handmatig. De browser kan niet betrouwbaar vaststellen of
de app geïnstalleerd is en een geweigerde systeemprompt is geen herstelprobleem.
De webknop geeft het app-adres direct door aan de browser bij de klik.
Controleer bij een hertest na een
Hosting-deploy eerst in een nieuw incognitovenster of de actuele build laadt.
Dit mechanisme installeert geen app en heeft geen uitgestelde terugkeer na een
latere installatie. Open een iPhone-herstelmail op de iPhone als je naar de
iPhone-app wilt terugkeren; een link op de Mac opent hoogstens de Mac-app.

De vaste link is geen bewijs van geslaagd herstel en geeft geen toegang tot een
account. Hij laat de normale authenticatie gelden. Alleen als op dit apparaat
in het afgelopen uur een herstelmail is aangevraagd vanuit dezelfde lokale
authsessie, wist de ontvanger die lokale Firebase-sessie om het inlogscherm te
tonen. Een andere inmiddels aangemelde gebruiker wordt niet uitgelogd. In dat
geval kan de normale router naar het bestaande startscherm gaan. Er worden geen
tokens via de link overgedragen en er vindt geen automatische aanmelding plaats.

## Lokale controle en regressietest

Android, iOS en macOS bewaren per aanvraag 16 willekeurige bytes als salt,
een SHA-256-hash van de salt en de gebruikers-ID (of null) en het tijdstip.
Dit is geen encryptie. De app controleert de leeftijd bij terugkeer en verwijdert
de registratie bij het uitlezen. Zonder terugkeer blijft die staan tot een
volgende aanvraag. Ook oude registraties met een leesbare ID worden pas bij
terugkeer verwijderd of bij een nieuwe aanvraag overschreven. Ze leiden na
een update niet tot automatisch uitloggen. De herstelmail blijft bruikbaar.

Voer op elk native platform met testaccounts een herstel uit, herhaal de link
en test een accountwissel vóór terugkeer. Alleen de eerste terugkeer binnen
een uur voor hetzelfde account mag uitloggen. Controleer op web dat herstel
in de browser blijft en geen lokale terugkeerregistratie aanmaakt.
`test/recovery_return_test.dart` draait mee met de standaardtests.

## Configuratie per afgeleide app

| Instelling | Boilerplate | Aanpassen voor een afgeleide app |
| --- | --- | --- |
| HTTPS-origin | `https://base-app-f5a6e.web.app` | Eigen HTTPS-origin; `EMAIL_ACTION_ORIGIN` in alle builds |
| Native URL-schema | `baseapp-f5a6e` | Een eigen unieke naam; `NATIVE_RETURN_SCHEME` in alle builds én native registraties |
| Native retourpad | `://auth/login` | Vast pad behouden; de ontvanger accepteert alleen dit exacte adres |
| Continue URL | `/auth/return?target=macos`, `ios` of `android` | Alleen platformmarkering; geen zelfgekozen URL als parameter |

Native registraties staan in:

- `ios/Runner/Info.plist`: aparte `CFBundleURLTypes`-registratie naast Google.
- `macos/Runner/Info.plist`: dezelfde aparte registratie naast Google.
- `android/app/src/main/AndroidManifest.xml`: VIEW/BROWSABLE-intentfilter.

De eigen Flutter-linkontvanger gebruikt `app_links`. Daarom zijn de ingebouwde
Flutter-deeplinkhandlers expliciet uitgezet op iOS en Android; Google Sign-In
blijft via zijn eigen plugin en bestaande URL-schema werken. Voer na wijziging
een volledige rebuild/installatie uit; hot reload registreert geen nieuw schema.

Een custom URL-schema is niet door domeineigendom geverifieerd. Gebruik een
unieke naam per afgeleide app, stuur er geen geheimen doorheen en test met alleen
de bedoelde app geïnstalleerd. Als geverifieerde HTTPS-appkoppeling nodig is,
vereist dat apart Universal Links/App Links en domeinassociatiebestanden.

Firebase Authentication → Settings → Authorized domains moet de host van de
HTTPS-origin bevatten. De gedeelde Action URL blijft naar de bestaande
`/auth/action`-handler wijzen. Deze wijziging vereist geen nieuwe Support-aanvraag,
Firestore-regels of Functions. Pas bestaande Firebase-configuratie per afgeleide
app aan volgens [authenticatie instellen](authentication-setup.md).

Voor een afgeleide app met andere waarden, bijvoorbeeld:

```sh
dart tool/flutter_dev.dart build web --release --dart-define=EMAIL_ACTION_ORIGIN=https://app.example.com --dart-define=NATIVE_RETURN_SCHEME=com.example.myapp
```

Gebruik dezelfde twee defines bij native builds/runs. De definitie van het schema
wijzigt de plist/AndroidManifest-registratie niet automatisch: werk die ook bij.

## Bouwen en publiceren

Voor deze boilerplate zijn de standaardwaarden al ingesteld:

```sh
flutter pub get
flutter gen-l10n
flutter analyze
flutter test
dart tool/flutter_dev.dart build web --release
dart tool/flutter_dev.dart build macos --debug
dart tool/flutter_dev.dart build ios --simulator --debug
dart tool/flutter_dev.dart build apk --debug
```

De browserhandler moet met de nieuwe webbuild naar de gebruikersapp-Hosting
worden gepubliceerd voordat nieuwe echte mails de knop tonen. Controleer het
project en de commitgrens vóór deployment:

```sh
firebase deploy --project base-app-f5a6e --only hosting
```

Publiceer hiermee niet de aparte beheerapp. Herbouw/installeer ook de native app:
de oude versie stuurt nog geen platformmarkering en registreert geen retourlink.

## Handmatige acceptatie

Voer op **macOS, iOS en Android** elk afzonderlijk uit:

1. Vraag in de nieuw gebouwde native app een nieuwe herstelmail voor een eigen
   e-mail/wachtwoord-testaccount aan.
2. Open de link in de browser op hetzelfde apparaat. Stel zelf een nieuw
   wachtwoord in; deel de link en het wachtwoord niet.
3. Klik op **Inloggen op app**, bevestig eventueel de systeemprompt en controleer
   dat het native inlogscherm verschijnt. Meld je met het nieuwe wachtwoord aan.
4. Herhaal met de native app volledig afgesloten vóór het klikken (koude start).
   Gebruik een release/profilebuild waar iOS debugstart buiten Flutter-tooling
   wordt beperkt. Test een fysieke iPhone en Android naast simulators.
5. Weiger de systeemprompt of test zonder geïnstalleerde app: de webfallback en
   handmatige instructie blijven beschikbaar. Geen onterechte succesmelding.
6. Controleer dat een afwijkende URL, extra queryparameter of Google-callback
   geen Firebase-sessie wist. Test Google-login opnieuw na de linkconfiguratie.

Vraag op **web** een nieuwe herstelmail aan, wijzig het wachtwoord en kies
**Inloggen op web**. Controleer dat **Inloggen op app** als tweede optie verschijnt op de
succespagina. Controleer na **Inloggen op web** het ingevulde hersteladres
en het lege wachtwoordveld zonder browser-autofill. Herhaal met een ander
eerder opgeslagen adres op het hostingdomein.

Controleer ook in het normale browserprofiel met automatisch invullen aan.
Open /login opnieuw zonder nieuwe herstelmail. Controleer of het adres
zichtbaar en bewerkbaar is. Wis het veld, kies **Wachtwoord vergeten** en
controleer of het opgeslagen adres daar verschijnt. Ga terug zonder verzenden.
Het bewust gewiste veld blijft leeg tot de pagina opnieuw wordt geladen.
Controleer ook oude mails, ongeldige/verlopen codes en NL/EN/FR.
Een al gebruikte herstelcode hoort bij opnieuw openen te worden geweigerd.

De tests isoleren Firebase en de URL-launcher: ze bewijzen geen echte mailflow,
OS-systeemprompt of appstart. De actuele uitgevoerde checks en nog openstaande
acceptatie staan in [voortgang](voortgang.md).

## Bronnen

- [Firebase: state in e-mailacties](https://firebase.google.com/docs/auth/flutter/passing-state-in-email-actions)
- [app_links: platformconfiguratie](https://pub.dev/packages/app_links)
- [url_launcher: browserbeperkingen](https://pub.dev/packages/url_launcher)
