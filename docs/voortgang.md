# Voortgang en hervatten

Laatst bijgewerkt op 9 december 2026. Zeg **“Pak de draad op”** om hiermee te hervatten.

## Webreleasebuild op 9 december

De lokale releasebuild vanaf `b405748` is geslaagd en staat in `build/web`.
De build is niet gedeployed of handmatig in een browser getest. macOS, iOS en
Android zijn in deze ronde niet opnieuw getest. Alleen de voortgang is
bijgewerkt. Volgende stap: open de webbuild lokaal en controleer **Menu → Info**.

## iPhone-debugbuild op 9 december

De eerste run meldde een ontbrekende `TARGET_BUILD_DIR`. Bij herhaling gaf
Xcode de buildmap wel terug en lukten de Debug-build en installatie op de
fysieke iPhone. iOS weigerde de app te starten vanwege ondertekening,
entitlements of een niet-vertrouwd ontwikkelaarsprofiel. Volgende stap: open
de app op het toestel en vertrouw het ontwikkelaarsprofiel als iOS daarom
vraagt. Daarna `./run_dev -d <apparaat-id>` opnieuw uitvoeren.
Geen broncode- of signingwijzigingen. Web, macOS en Android zijn voor deze
diagnose niet opnieuw getest. Info staat in commit `b405748`.

## macOS-build op 9 december

De Debug-build strandde op het ontbrekende Mac-ontwikkelprofiel. Xcode heeft
met `-allowProvisioningUpdates` het profiel opgehaald. Daarna slaagde ook
`dart tool/flutter_dev.dart build macos --debug --no-pub`. De app is in deze
sessie niet handmatig gestart. Web, iOS en Android zijn niet opnieuw getest.
Er zijn geen broncode- of signinginstellingen gewijzigd. Zie
[macOS-ondertekening](authentication-setup.md#macos-ondertekening).
Volgende stap: start de herbouwde macOS-app en controleer **Menu → Info**.
De bestaande Info-wijziging staat nog ongecommit.

## Info in het hoofdmenu

Alle platforms lezen standaard buildnummer `3` uit `pubspec.yaml`.
De buildrunner weigert een afwijkend buildnummer. Verhoog het gedeelde nummer
daar vóór de volgende Play-upload. Reeds geïnstalleerde builds behouden
hun eigen nummer. Versiecode 3 is geverifieerd in de webbundel en de
Android-debug-APK. Analyse en alle 25 tests zijn geslaagd. De iOS-build
strandde op 2 december in Xcode. De macOS-debugbuild is op 9 december geslaagd.

De lokale bouwdatum gebruikt nu `DD-MM-YYYY HH:mm`. Op web geverifieerd
als `02-12-2026 22:50`. De gebruiker bevestigt ook de datumopmaak op macOS.
Analyse, 25 tests en de Android-debugbuild waren geslaagd.
De iOS-simulator- en macOS-builds stranden in Xcode. De eerdere tests op
de iPhone en op Android-build 3 gingen vooraf aan de datumwijziging.

**Info** staat direct onder **Instellingen** en toont de appnaam, versie,
buildnummer, Git-branch, korte Git-commit, lokale bouwdatum, platform en
opensourcelicenties. Home toont geen buildgegevens of e-mailadres meer.
De buildrunner geeft actuele metadata mee. README en buildinstructies zijn
bijgewerkt.

Analyse, 25 Flutter-tests en de webreleasebuild zijn geslaagd. In de lokale
webapp toont Info branch `main` en platform `web`. Home toont geen buildgegevens
of e-mailadres. Xcode blokkeerde macOS en iOS. Gradle blokkeerde Android.

De ondertekende Android-releasebundel **1.0.0 (build 3)** is lokaal gebouwd
met `GRADLE_OPTS="-Dorg.gradle.daemon=false -Dorg.gradle.vfs.watch=false"`
en `dart tool/flutter_dev.dart build appbundle --release --build-number=3 --no-pub`.
Op 2 december is build 3 gepubliceerd op **Interne tests**. Play Console toont
build 3 als actief en beschikbaar voor interne testers. De gebruiker bevestigt
dat **Info** en Home werken op de Galaxy A35. Google-inloggen en herstel op build 3
zijn niet afzonderlijk bevestigd. Op de fysieke iPhone 14 heeft de gebruiker
**Menu → Info** en Home bevestigd na installatie via USB (iOS-build 2).
Volgende stap: controleer het gedeelde buildnummer bij de volgende
installatie op elk platform.

Commitgrens: de menuwijziging is ongecommit. De bundel bevat deze wijzigingen
boven op de getoonde Git-commit.

## Android-test via Google Play

Play Console heeft pakketnaam `app.baseapp.f5a6e` geaccepteerd voor **Base App
Test**. De Android-configuratie verwijst naar de nieuwe Android-registratie
binnen hetzelfde Firebase-project. De uploadsleutel wordt lokaal buiten Git
bewaard. Zie [Android-testdistributie](android-test-distribution.md).

Op 2 december is **1.0.0 (build 2)** uit de Play-bundelbibliotheek
gepubliceerd op **Interne tests**. Build 3 volgde later die dag.

Build 2 is via Google Play geïnstalleerd op de Galaxy A35. De gebruiker
bevestigt dat Google-inloggen werkt nadat de SHA-1 van het certificaat van
de geïnstalleerde APK in Firebase is geregistreerd. De APK gebruikte een
vorige Play-ondertekeningssleutel. De klassieke huidige Play-SHA-1 is ook
geregistreerd. Het lokale `google-services.json` is nog niet ververst.

Wachtwoordherstel via Chrome en terugkeer via **Inloggen op app**
staan nog open op de Play-installatie. De distributieconfiguratie staat in
commit `55cf1ca`.
Web, macOS en iOS zijn deze ronde niet opnieuw getest.

## Fysieke Android-test

De debugbuild is via ADB geïnstalleerd op een fysieke Samsung Galaxy A35.
De gebruiker bevestigt dat wachtwoordherstel via Chrome en **Inloggen op app**
werken. Webherstel en terugkeer naar de app op macOS waren eerder bevestigd.
Koude en warme starts zijn niet afzonderlijk gerapporteerd.

## Fysieke iPhone-test

De Profile-build is geïnstalleerd op een fysieke iPhone. De gebruiker meldt op
26 november dat de iPhone-test naar verwachting werkt. De afgesproken test omvatte
wachtwoordherstel in Safari en terugkeer via **Inloggen op app** naar de native
iOS-app. De scenario's zijn niet afzonderlijk gerapporteerd.
Google-inloggen op de fysieke iPhone staat nog open.

Debug en Profile gebruiken geen
Apple Sign-In-entitlement. Release gebruikt dit entitlement. Google-inloggen
werkt op web. Op de iPhone werd Face ID geaccepteerd. Google wees het
ingevoerde wachtwoord af. De oorzaak daarvan is onbekend.

De signingwijziging en testdocumentatie staan in commit `3c71904`.

## Huidig doel

Na geslaagd wachtwoordherstel via **Open de app** terugkeren naar het native
inlogscherm op macOS, iOS en Android. Gebruiker heeft bevestigd dat de bestaande
knop alleen de webapp opende en wil de native terugkeer laten inbouwen.

## Commitgrens

Vorige testronde gecommit als `b35b5d2` (`Document password recovery acceptance
tests`). Bij aanvang stond alleen deze overdracht open. Alle huidige wijzigingen
horen bij native terugkeer na wachtwoordherstel. Niet automatisch committen of
losstaande functionaliteit starten. Implementatie en lokale checks zijn klaar
gecommit als `9efb984` (`Add native app return after password recovery`).
De eerste echte macOS-terugkeertest faalt volgens gebruiker; diagnose loopt.

## Implementatie

- Nieuwe native herstelmails geven een vaste HTTPS-platformmarkering via Firebase
  ActionCodeSettings mee. Webmails en oude mails krijgen na geslaagd herstel
  de web-inlogknop als eerste keuze en **Open de app** als tweede keuze.
- Na geslaagd herstel opent **Open de app** uitsluitend
  `baseapp-f5a6e://auth/login`, zonder accountgegevens of herstelcode.
- Schema geregistreerd naast Google Sign-In op macOS en iOS en via een apart
  Android-intentfilter. `app_links` ontvangt koude en warme links.
- Een lokale herstelmarkering van maximaal een uur staat lokaal uitloggen toe
  voor dezelfde sessie. Een andere inmiddels ingelogde gebruiker blijft ingelogd.
- De browserfallback blijft zichtbaar; browser/OS kan toestemming vragen en kan
  niet betrouwbaar vaststellen of de app geïnstalleerd is. Geen automatische sprong.
- NL/EN/FR bijgewerkt; geen Firebase-instellingen of productiedeployment gewijzigd.
- [Installatie, deployment en acceptatie](native-password-recovery-return.md).

## Validatie nieuwe functionaliteit

- `flutter analyze`: geslaagd.
- `flutter test`: alle 24 tests geslaagd, inclusief URL-validatie, lokale
  herstelmarkering en de terugkeerknop/browserfallback.
- Vertaalcontrole: 98 teksten in 3 talen geldig.
- Webrelease: geslaagd; de live JavaScript bevat nu het native schema en
  “Open de app” (na gebruikersdeployment gecontroleerd).
- macOS-debugbuild: geslaagd; retourregistratie in de gebouwde plist gecontroleerd.
- iOS-simulatorbuild: geslaagd; retourregistratie en pluginroutering in de
  gebouwde plist gecontroleerd. Geen fysieke build/apparaattest uitgevoerd.
- Android-debugbuild: geslaagd. Nieuwe build nog niet geïnstalleerd voor acceptatie.
- Echte herstelmail → native terugkeer, koud en warm gestart: op alle native
  platforms nog handmatig accepteren na nieuwe installatie en webdeployment.
- Wachtwoordhersteltest op fysieke iPhone: geslaagd volgens gebruiker.
- Fysieke Android-acceptatie: geslaagd volgens gebruiker.
- Google-inloggen op de fysieke iPhone staat nog open.

## Eerder bevestigde hersteltests (zonder nieuwe terugkeerfunctie)

- Web: gebruiker meldt werkende herstelmailflow.
- macOS: gebruiker bevestigt wachtwoordwijziging en opnieuw aanmelden geslaagd.
- Android Pixel 8-emulator: gebruiker bevestigt geslaagde hersteltest na
  grafische emulatorherstart. iPhone 17 Pro-simulatorbuild draaide, maar herstel
  en opnieuw aanmelden zijn daar nog niet expliciet bevestigd.
- Live Firebase Console toonde op 4 november voor verificatie en herstel de
  gewenste `https://base-app-f5a6e.web.app/auth/action`. Historisch Support-concept
  is geen actuele configuratiestatus; Authorized domains niet opnieuw bekeken.

## Geparkeerd en overige open punten

- Gmail-spam: SPF/DKIM PASS, DMARC FAIL volgens gebruiker, zowel bij een
  spamontvanger als bij een inboxontvanger. Oorzaak niet vastgesteld; onderzoek
  op verzoek geparkeerd. Geen afzender- of DNS-instellingen gewijzigd.
- Emulator Chrome gaf een wit scherm met WebGL-fouten. Starten met
  `-gpu host -feature -Vulkan -no-snapshot` loste dit in de vorige test op.
  Tijdelijke opslagfout verholpen via `adb shell pm trim-caches 1G`; Flutter
  verwijderde daarbij de oude testapp en installeerde deze daarna opnieuw.
- Productiebeheer/billing/deployment en echte Windows-test blijven afzonderlijk
  open; zie bestaande beheerhandleidingen. README-roadmap later beoordelen:
  taal/thema zijn aanwezig terwijl de vinkjes nog openstaan.

## Eerdere stappen

De gebruiker bevestigt dat de vaste retourlink vanuit Terminal en Chrome de
macOS-app opent. De herstelpagina toonde na succes alleen de web-inlogknop.
De handler biedt daarom **Open de app** ook bij ontbrekende of ongeldige
platformmarkering, met web als primaire keuze. De precieze reden dat de markering
bij deze mail niet tot de primaire appknop leidde, is nog niet vastgesteld.
Analyse, 24 tests en builds voor web, macOS, iOS-simulator en Android zijn
geslaagd. De correctie is klaar voor commit als
`Offer native app return without recovery marker`. Publiceer daarna de
aangepaste webbuild en test met een nieuwe herstelmail.

Correctie gecommit als `64f475b` en door gebruiker gedeployed. De publieke
`/auth/action`, bootstrap, JavaScript en serviceworker komen byte voor byte
overeen met de lokale webbuild. Hosting geeft `max-age=3600` terug. Chrome
toonde na de deploy nog alleen de oude web-inlogknop. Test met een nieuwe
herstelmail in een Chrome-incognitovenster om een oude cache uit te sluiten.
Daar toont de actuele build beide knoppen. Volgens de gebruiker doet klikken
op **Open de app** niets zichtbaars, terwijl het vaste adres in Chrome de
macOS-app wel opent. De webknop gebruikt nu een HTML-link via `Link`, zodat
Chrome de link direct bij de klik kan volgen. Hertest met een echte herstelmail
na deployment staat open.
Analyse, 24 tests en builds voor web, macOS, iOS-simulator en Android zijn
geslaagd. De gebruiker heeft de browsercorrectie gedeployed en meldt dat klikken
nog steeds niets zichtbaar doet. De live bootstrap en JavaScript komen overeen
met de lokale build. Commit uitgesteld tot de hertest slaagt. Volgende stap:
de Chrome-stacktrace wijst op een ontbrekende platformkanaalmethode in de
webbuild. Vervang de `Link`-widget door een rechtstreekse `location.assign`
binnen de klik. De foutgevende tussenstap is daarmee verwijderd. Controleer
de echte Chrome-overgang na publicatie van de nieuwe webbuild. Analyse, 24 tests
en builds voor web, macOS, iOS-simulator en Android zijn opnieuw geslaagd.
De gebruiker bevestigt dat de terugkeer vanuit het herstelscherm na publicatie
werkt op macOS. Klaar voor commit als `Fix browser launch after password recovery`.
Volgende acceptatietest is de volledige terugkeer op de Pixel 8-emulator via
Chrome en daarna op de iPhone-simulator via Safari. Mobiele builds zijn geslaagd,
maar de klik vanuit de browser en het native inlogscherm zijn daar nog niet
bevestigd. Test vervolgens ook op fysieke toestellen.
Gebruik alleen eigen testaccounts; deel geen herstelcode of wachtwoord.

De browsercorrectie is gecommit als `2199d57`. Op het successcherm voor
wachtwoordherstel heten de keuzes nu **Inloggen op web** en **Inloggen op app**.
NL, EN en FR zijn bijgewerkt. Publiceer de nieuwe webbuild om de teksten live
te zien. Vertaalcontrole, analyse, 24 tests en builds voor web, macOS,
iOS-simulator en Android zijn geslaagd. Klaar voor commit als
`Clarify password recovery sign-in buttons`. De mobiele acceptatietest van
terugkeren naar de app staat nog open.
