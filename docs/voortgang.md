# Voortgang en hervatten

Laatst bijgewerkt: 4 november 2026. Zeg **“Pak de draad op”** om hiermee te hervatten.
Dit is een overdracht, geen bevestiging van de actuele productieomgeving.

## Huidig doel

De bestaande boilerplate betrouwbaar kunnen hervatten. Eerst het hervatprotocol
committen; daarna de resterende
acceptatie en externe configuratie oppakken. Er is nog geen volgende nieuwe
appfunctionaliteit afgesproken.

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

Deze sessie wijzigt uitsluitend documentatie. Geen appcode gewijzigd en geen
Flutter-builds, apparaattests of productiecontroles uitgevoerd.

| Platform/onderdeel | Bestaand bewijs en resterend werk |
| --- | --- |
| Web | Ontwerpdocument meldt lokale beheerbrowserflow, 11 backendtests, 14 regeltests en 19 Flutter-tests geslaagd; niet opnieuw uitgevoerd. Productiebeheer en echte e-mailflow nog verifiëren. |
| macOS | Windows-pakketorchestratie op macOS gecontroleerd volgens handleiding van 28 oktober; dit bewijst geen native Flutter-acceptatie. Native profiel-/authflow nog controleren. |
| iOS | Fysieke browser- en native acceptatie van beheerprofielwijzigingen nog open volgens ontwerpdocument. Geen nieuwe build/test uitgevoerd. |
| Android | Distributiehandleiding registreert een geslaagde release-APK van 28 oktober met debugcertificaat. Fysieke installatie, update en auth-/profielacceptatie nog open. |
| Windows-testpakket | Volgens handleiding lokaal op macOS gecontroleerd; `start.cmd` en automatisch browseropenen op echte Windows-pc nog open. |

Bronnen: [beheerontwerp](admin-web-app-design.md),
[Windows-testhandleiding](admin-windows-test.md),
[Android-distributie](android-test-distribution.md).

## Handmatige en externe acties

- Firebase Support: [conceptantwoord](firebase-support-action-url.md) vermeldt op
  27 oktober een bereikbare handler en nog niet verzonden antwoord. Niet bekend
  of Support inmiddels de Action URL heeft gewijzigd. Eerst status verifiëren;
  daarna echte verificatie-/herstelmails testen volgens
  [authenticatie-instructies](authentication-setup.md).
- Productiebeheer: actuele billing, backenddeployment, rollen en hosting zijn
  deze sessie niet gecontroleerd. Volg [beheerinstallatie](admin-web-app-setup.md)
  en [Strato-installatie](admin-strato-install.md); lokale tests bewijzen geen
  productieacceptatie. Vraag zo nodig alleen naar stappen die buiten Git zijn gedaan.

## Commitgrens en volgende stap

De twee documentatieonderwerpen blijven afzonderlijke commits:

1. Android-distributiedocumentatie: afgerond in commit `9e3333d`.
2. Hervatprotocol: `AGENTS.md`, `docs/voortgang.md` en uitsluitend de README-sectie
   “Werk hervatten”. Voorstel: `Document project resume workflow`.

**Volgende stap:** controleer bij hervatten of het hervatprotocol inmiddels is
gecommit. Zo niet, rond eerst deze commitgrens af.
Daarna is de eerstvolgende open acceptatiestap de actuele Firebase Action
URL-/Support-status vaststellen. Stel geen nieuwe functionaliteit als gegeven voor.
