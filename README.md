# flutter_firebase_boilerplate

A new Flutter project.

## Starten

Zonder sessie verschijnt **WatchApp** boven het logo, gevolgd door **Welkom** en onderaan de compacte knoppen **Inloggen** en **Nieuw account**. Deze openen de bestaande formulieren. Met een geldige sessie opent de persoonlijke Home direct. E-mailverificatie en herstel via een link blijven beschikbaar.

## App-taal

Kies na het inloggen **Menu → Instellingen → App-taal** en selecteer Deens, Duits, Engels, Frans, Italiaans, Nederlands, Noors (Bokmål), Pools, Portugees, Spaans of Zweeds. De lijst is alfabetisch gesorteerd op de namen in de actieve taal. De taal wordt per account bewaard. Na uitloggen gebruikt het welkomstscherm de laatst gebruikte taal op dit apparaat of in dit browserprofiel. Zonder eerdere keuze is dat Nederlands. Na inloggen heeft de taal van het account voorrang.

## WatchApp-icoon

Alle schermen op web, Android, iOS en macOS gebruiken hetzelfde WatchApp-beeldmerk. Home, profiel en alle aanmeld- en herstelschermen tonen het logo met het gekozen verloop (standaard oranje). Het zijmenu heeft een effen achtergrond in de gekozen modus. Controleer bij Inloggen dat de titel en velden onder het logo staan, en de twee tekstlinks naast elkaar onder de laatste knop staan. Kies via Instellingen → Kleurenschema uit Klassiek, Oceaan, Bos, Lavendel en Koraal. De drie stalen tonen bovenkleur, primaire kleur en oppervlak. De keuze wordt per apparaat bewaard. Klap in het zijmenu Instellingen en daarna Thema uit. Controleer de opties Systeem, Licht en Donker en klap beide onderdelen weer in. Controleer na opnieuw openen of de keuze is bewaard. Home toont alleen de accountnaam onder Welkom. Controleer ook de leesbaarheid bij inloggen met geopend toetsenbord en bij het scrollen door het profiel. De gekozen achtergrond vervaagt van 100% bovenaan naar 0% onderaan.

Vanaf Android 8 gebruikt het startscherm een adaptief pictogram met een oranje achtergrond. Controleer na installatie dat er geen witte rand rond het beeldmerk verschijnt.

Het bronlogo staat in `assets/branding/watchapp.png`. Genereer de formaten op macOS
met `swift tool/generate_watchapp_icons.swift` vanuit de projectmap. De app gebruikt de
platformiconen in Android mipmap, de Apple AppIcon-sets en de Windows-resource.
Controleer na een nieuwe installatie het beginscherm of Dock. Controleer op
web het tabblad, het Apple Touch-icoon en de iconen in `web/manifest.json`.
Verhoog bij een nieuw favicon ook de cacheversie in `web/index.html`.

## Werk hervatten

Zeg tegen Codex **“Pak de draad op”**. De actuele overdracht staat in
[voortgang en volgende stap](docs/voortgang.md). Codex controleert die tegen de
repository, geeft een korte terugblik en hervat de afgesproken stap.
De vaste werk- en overdrachtsafspraken staan in [AGENTS.md](AGENTS.md).

Op macOS kan per gebruiker één exemplaar met dezelfde bundel-ID draaien.
Sluit de app met ⌘Q voordat je wisselt tussen een Xcode- en Flutter-build.
Zie [de handmatige starttest](docs/testing/acceptatie.md).

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Roadmap

### Fase 1
- [x] Firebase Authentication met verificatie, herstel en accountverwijdering
- [x] Firestore user profile
- [x] Email/password login
- [x] Google Sign-In (web via Firebase-popup)
- [x] Google Sign-In (iOS)
- [ ] Google Sign-In (macOS, knop getest, accountaanmelding nog te controleren)
- [ ] Google Sign-In (Android: OAuth-configuratie aanwezig; apparaatacceptatie nog nodig)
- [x] Instelbare Apple-knop voor web, Android, iOS en macOS

De inlogknoppen zijn op alle vier de platforms even breed en afgerond, zonder
logo. E-mail en Google staan standaard aan. Apple staat uit totdat de app
ervoor is ingericht. Zie [inlogmethoden kiezen](docs/authentication-setup.md#inlogmethoden-kiezen).

Na een aanmelding of geslaagde herstelaanvraag onthoudt de app het
e-mailadres lokaal. Bij inloggen en wachtwoordherstel blijft het adres
bewerkbaar. Ook na uitloggen en herstarten is het zichtbaar voor iedereen
die dezelfde app of hetzelfde browserprofiel gebruikt. Deze functie slaat
geen wachtwoord op. Na een geslaagde reset bewaart **Inloggen op web** het
door Firebase bevestigde adres ook op het domein van de herstelpagina.
Bij een onthouden adres vraagt het webinlogveld de browser om een
e-mailadres, zoals het herstelscherm. Bij de eerste aanmelding en in de
native apps blijft de suggestie voor een gebruikersnaam beschikbaar.

Voor tests op een fysieke iPhone met een Personal Team gebruiken iOS Debug en Profile
geen Sign in with Apple-entitlement. Zie [iOS-authenticatie instellen](docs/authentication-setup.md).

### Fase 2
- [ ] Settings
- [ ] Meertaligheid
- [ ] Theme support
- [ ] Offline caching

### Fase 3
- [ ] Push notifications
- [ ] Crash reporting
- [ ] Analytics

## Installatie

Zie de [buildinstructies voor een verse checkout](docs/flutter-upgrade.md) voor de
SDK-versies, lokale configuratie en buildcommando’s voor de vier platforms.

## Test

[Spiekbrief voor bouwen en testen](docs/testing/cheatsheet.md) · Commando’s per platform, logs en foutmeldingen.

Draai lokaal analyse, Flutter-tests, vertaalcontrole en de vier builds met:

```sh
dart tool/testing/run.dart
```

Kies losse onderdelen met bijvoorbeeld `checks`, `builds` of `AUTO-IOS`.
Logs en de samenvatting per uitvoering staan in `.test-logs/`.
Zie de [testprocedure](docs/testing/README.md) voor de stapcodes en
de [handmatige acceptatie](docs/testing/acceptatie.md) voor de vervolgtests.

Appgebruikers hebben alleen toegang tot hun eigen profiel. De regels blokkeren het opvragen van de gebruikerslijst en directe clienttoegang tot beheerrollen en auditgegevens.

Firestore Security Rules apart: `dart tool/testing/run.dart AUTO-FIRESTORE`.

Meldt de macOS-build `No profiles for … were found`? Zie
[macOS-ondertekening](docs/authentication-setup.md#macos-ondertekening).

Voor de Firestore-tests zijn Node.js 20+ en JDK 21+ nodig. De tests draaien
uitsluitend tegen een lokale `demo-*` Firebase-emulator.

Lees voor iedere app die van deze boilerplate wordt afgeleid eerst het
[Firestore-protocol](docs/firestore-derived-app-protocol.md).

Volg daarnaast de
[authenticatie-instructies](docs/authentication-setup.md) voor de Firebase-,
Google- en Apple-configuratie van iedere afgeleide app.

Vertalingen worden via aparte Git-branches aangeleverd. Zie de
[Git-workflow voor vertalingen](docs/translation-workflow.md). Controleer een
wijziging met `dart run tool/check_translations.dart`.

Start de lokale vertaaleditor in VS Code via **Terminal → Run Task →
Translations: Edit English**.

## Release

De aparte beheerwebapp ondersteunt admins, gebruikersbeheerders en users, met
accountbeheer en het aanpassen van Firestore-profielen. Zie
[installatie, beveiliging en platformtests](docs/admin-web-app-setup.md).
Beheer wordt afzonderlijk gedeployed; de gewone appdeployment publiceert deze niet.
Voor eigen hosting, zoals een Strato-subdomein, maak je met
`python3 tool/package_admin_web.py` een uploadpakket. Zie de
[Strato-installatiehandleiding](docs/admin-strato-install.md).

- web app (host): `dart tool/flutter_dev.dart build web --release`

Authenticatiemails gebruiken de browserhandler `/auth/action` op web, macOS,
iOS en Android. Zie [configuratie en acceptatietests](docs/authentication-setup.md#6-gedeelde-action-url), inclusief de vereiste Firebase Support-wijziging.

Voor de terugkeer na wachtwoordherstel bewaren native apps een tijdelijke
vergelijkingswaarde met een willekeurige salt in plaats van de leesbare gebruikers-ID.

Nieuwe herstelmails vanuit de native apps kunnen na succes via **Inloggen op app**
naar het native inlogscherm terugkeren. Hiervoor zijn de nieuwe native builds
en de nieuwe gehoste webhandler nodig. Zie
[native terugkeer na wachtwoordherstel](docs/native-password-recovery-return.md)
voor installatie, deployment, instellingen per afgeleide app en platformtests.

## Beheerapp lokaal testen op Windows

Maak met `python3 tool/package_admin_windows.py` een deelbaar testpakket.
Pak `build/admin-windows-test.zip` op de Windows-pc uit en start `start.cmd`.
Node.js 22 en Java 21+ zijn eenmalig nodig; Blaze en productieaccounts niet.
Zie [de Windows-testhandleiding](docs/admin-windows-test.md).

## Ontwikkeling en acceptatie

Volg op beide Macs de [acht werkafspraken](docs/github-issues.md).
[GitHub Issues](https://github.com/jeroenslemmer/flutter_firebase_boilerplate/issues)
bevat per wijziging [teststappen met verwachte resultaten](docs/github-issues.md#een-testbaar-issue-schrijven),
de actuele testmatrix en historie. Begin bij **Vooraf** in het issue en
vermeld bij een afwijking het stapnummer en wat je zag. Vermeld het
issue in commits en registreer de werkelijk geteste commit. Vanaf drie open
acceptaties volgt een waarschuwing, bij vijf geldt een stop op nieuw werk
behoudens de afgesproken uitzonderingen.

Het [migratieplan](docs/migratie-issues.md) beschrijft de overgang.

## App-informatie

In ontwikkel- en acceptatiebuilds opent **Test** rechtsboven op Welkom,
Inloggen en Home een dialoog met de open tests voor dit platform en deze testsoort, commit, bouwtijd,
versie, buildnummer, buildsoort, branch en platform. De gegevens zijn bij
het bouwen vastgelegd en blijven offline beschikbaar. Tik op een issue om de
voorbereiding en de genummerde handelingen met het verwachte resultaat te
bekijken. Tik opnieuw om het in te klappen. Ook afgekeurde tests en
hertests blijven zichtbaar. De testvoorraad begrenst de lijst niet. Zie de
[buildopties en controles](docs/testing/README.md#testinformatie).

**Menu → Info** toont appnaam, versie, buildnummer, bouwdatum, platform
en licenties. Alleen testbuilds tonen daar ook Git-gegevens en buildsoort.
Bij ongecommitte code staat naast de commit `+ lokaal`.

Start of bouw vanaf de hoofdmap met `dart tool/flutter_dev.dart`. Gebruik
`dart tool/flutter_dev.dart build <platform> [opties]` voor de build.
De runner leest het gedeelde buildnummer uit `pubspec.yaml`, verwerkt
eventueel `--build-name` en stempelt de actuele bouwtijd. Gebruik voor een volgende
Play-upload een goedgekeurde build met een hoger buildnummer. De runner weigert
een afwijkend `--build-number`. Bij een rechtstreeks `flutter build` of
`flutter run` ontbreken de door de runner aangeleverde gegevens.

## Android-testversie delen

Zie [Android-testdistributie](docs/android-test-distribution.md) voor de interne
testtrack op Google Play, APK-downloadlinks, Firebase App Distribution en signing.

De webpreview controleert bij hervatten of er een andere testbuild beschikbaar is. Zie [testprocedure](docs/testing/README.md).
