# Voortgang en hervatten

Laatst bijgewerkt op 5 november 2026. Zeg **“Pak de draad op”** om hiermee te hervatten.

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
- Fysieke iPhone-/Android-acceptatie en Google-loginregressie: nog open.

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

## Volgende stap

De gebruiker bevestigt dat de vaste retourlink vanuit Terminal en Chrome de
macOS-app opent. De herstelpagina toonde na succes alleen de web-inlogknop.
De handler biedt daarom **Open de app** ook bij ontbrekende of ongeldige
platformmarkering, met web als primaire keuze. De precieze reden dat de markering
bij deze mail niet tot de primaire appknop leidde, is nog niet vastgesteld.
Analyse, 24 tests en builds voor web, macOS, iOS-simulator en Android zijn
geslaagd. De correctie is klaar voor commit als
`Offer native app return without recovery marker`. Publiceer daarna de
aangepaste webbuild en test met een nieuwe herstelmail.
Gebruik alleen eigen testaccounts; deel geen herstelcode of wachtwoord.
