# Voortgang en hervatten

Laatst bijgewerkt: 4 november 2026. Zeg **“Pak de draad op”** om hiermee te hervatten.
Dit is een overdracht, geen bevestiging van de actuele productieomgeving.

## Huidig doel

De uitgevoerde Action URL-hersteltests documenteren en als aparte commit afronden.
Gmail-spamonderzoek is op verzoek van de gebruiker geparkeerd.
Het hervatprotocol is gecommit als `c1dcde4`; de werkmap was schoon bij aanvang.
Gewenste vervolgstap: vanuit de browser terug naar het native inlogscherm.
Dit is nog niet ingebouwd; eerst huidige tests/documentatie afronden en committen,
daarna een platformvoorstel ter beoordeling uitwerken.

## Vastgestelde stand

- Laatste commit bij reconstructie: `ec06ca5` (`deployment admin app`, 28 oktober).
  Deze bevat onder meer Strato- en Windows-testpakketten; de commitnaam bewijst
  geen daadwerkelijke productiedeployment.
- Aanwezig: Flutter-authenticatie en e-mailactiehandler, Firestore-profielen,
  instellingen voor taal/thema en aparte beheerwebsite met backend en rolbeheer.
- Bestaand ongecommit werk bij aanvang: Android-distributiesectie in `README.md`
  en `docs/android-test-distribution.md`. Inmiddels afzonderlijk gecommit als
  `9e3333d` (`Document Android test distribution`); gecontroleerd op 4 november.
- Deze sessie: hervatprotocol in `AGENTS.md`, dit bestand en een README-verwijzing.
- De README-roadmap bevat nog open vinkjes voor al aanwezige taal-/thema-instellingen.
  Beoordeel de acceptatie vóór die vinkjes later te actualiseren.

## Validatie en open acceptatie

Geen appcode gewijzigd. Op 4 november blokkeerde `flutter run -d macos` eerst
op het ontwikkelprofiel. Na openen van Xcode toont Debug een beheerd profiel;
de herhaalde build is geslaagd en de Flutter-runtime draait. Automatisch naar
de voorgrond halen mislukte. De gebruiker bevestigt vervolgens geslaagd
wachtwoordherstel op macOS en Android (emulator).

| Platform/onderdeel | Bestaand bewijs en resterend werk |
| --- | --- |
| Web | Op 4 november toont de live Firebase Console voor verificatie en wachtwoordherstel `https://base-app-f5a6e.web.app/auth/action`. Publieke handler opent en wijst ontbrekende codes af. Gebruiker meldt dat de webflow goed lijkt te werken; herstelmail komt bij een Gmail-tester in spam. Volledige verificatie-/resetacceptatie nog afzonderlijk bevestigen. Oudere automatische tests niet opnieuw uitgevoerd. |
| macOS | Debugbuild en runtime op 4 november geslaagd na Xcode-profielcontrole. Gebruiker bevestigt succesvolle herstelmailtest en opnieuw aanmelden in de macOS-app. |
| iOS | Op 4 november debugbuild en runtime op iPhone 17 Pro-simulator (iOS 26.4) geslaagd. Herstelmailacceptatie door gebruiker nog open. Fysieke iPhone en beheerprofielacceptatie blijven afzonderlijk open. |
| Android | Op 4 november debugbuild, installatie en runtime op Pixel 8-emulator geslaagd. Na aangepaste grafische emulatorstart bevestigt gebruiker dat de hersteltest perfect werkt. Fysieke installatie, update en auth-/profielacceptatie blijven afzonderlijk open. |
| Windows-testpakket | Volgens handleiding lokaal op macOS gecontroleerd; `start.cmd` en automatisch browseropenen op echte Windows-pc nog open. |

Bronnen: [beheerontwerp](admin-web-app-design.md),
[Windows-testhandleiding](admin-windows-test.md),
[Android-distributie](android-test-distribution.md).

## Handmatige en externe acties

- Action URL: gewenste URL op 4 november live gezien in beide mailtemplates.
  Het [Support-concept](firebase-support-action-url.md) beschrijft de historische
  aanvraag; de oude URL daarin is geen actuele configuratie. Support-afhandeling
  zelf en Authorized domains deze sessie niet gecontroleerd. Herstel op macOS en
  Android-emulator is bevestigd; iOS-herstel en overige e-mailacties blijven open volgens
  [authenticatie-instructies](authentication-setup.md).
- Gmail-spam: geparkeerd. Gebruiker meldt SPF/DKIM PASS en DMARC FAIL; ook bij
  een tweede Gmail-ontvanger met inboxbezorging is DMARC FAIL. Afzender is het
  standaard Firebase-domein. Geen volledige headers onderzocht; oorzaak onbekend.
  Geen DNS-, afzender- of Firebase-instellingen gewijzigd.
  Eigen afzenderdomein met Firebase-DNS-verificatie is een mogelijke vervolgstap,
  per afgeleide app; geen garantie op inboxbezorging. Zie
  [Firebase](https://firebase.google.com/docs/auth/email-custom-domain) en
  [Gmail-richtlijnen](https://support.google.com/mail/answer/81126?hl=en).
- Productiebeheer: actuele billing, backenddeployment, rollen en hosting zijn
  deze sessie niet gecontroleerd. Volg [beheerinstallatie](admin-web-app-setup.md)
  en [Strato-installatie](admin-strato-install.md); lokale tests bewijzen geen
  productieacceptatie. Vraag zo nodig alleen naar stappen die buiten Git zijn gedaan.

## Commitgrens en volgende stap

Android-documentatie en hervatprotocol zijn afzonderlijk gecommit (`9e3333d`,
`c1dcde4`). Deze sessie past alleen deze overdracht aan binnen het Action
URL-onderzoek. De tijdelijke Xcode-projectwijziging is na `pod install` niet
meer aanwezig; alleen deze overdracht en de authenticatiehandleiding staan open.
De documentatie van deze testronde is klaar voor een aparte commit:
`Document password recovery acceptance tests`. Begin geen losstaande
functionaliteit voordat deze twee bestanden zijn gecommit.

### Android-emulator: wit browserscherm opgelost in deze test

Screenshots
tonen een wit scherm in zowel Gmail-browserweergave als Chrome. Browserlogs tonen
WebGL `GL_INVALID_OPERATION` en overschreden tile-geheugenlimieten. Emulator is
herstart met `-gpu host -feature -Vulkan -no-snapshot`; startlog bevestigt host-GPU
en uitgeschakelde Vulkan. Geen appcode of blijvende AVD-configuratie gewijzigd.
Herinstallatie blokkeerde tijdelijk op onvoldoende interne emulatoropslag.
Flutter verwijderde daarbij de oude testapp. Na `adb shell pm trim-caches 1G`
is herinstallatie en runtime geslaagd; eventueel opnieuw aanmelden in de app.
Gebruiker bevestigt na herstart dat Android perfect werkt. Dit ondersteunt een
emulatorrenderprobleem; er is geen appcodefix of productiedeployment uitgevoerd.
Zie de [Android-workaround](https://developer.android.com/studio/run/emulator-troubleshooting#cannot-open-webpage-correctly).
De knop “Terug naar inloggen” opent momenteel het web-inlogscherm. Automatisch
terugkeren naar de native app ontbreekt op macOS, iOS en Android. De iOS-build
draait, maar succesvolle herstelacceptatie is nog niet bevestigd.

**Volgende stap:** commit de twee documentatiebestanden. Bevestig daarna het
resterende iOS-herstelresultaat; werk vóór implementatie van native terugkeer
een voorstel voor web, macOS, iOS en Android uit ter beoordeling.
