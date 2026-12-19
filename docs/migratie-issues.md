# Goedgekeurd migratieplan voor GitHub Issues

Inventarisatie van 19 december 2026 · main 238ecb5 · 1.0.0+3 · 3.029.
Dit is het eenmalige plan voor stap 3. Controleer vóór uitvoering de actuele issues en testvoorraad. De letters zijn alleen verwijzingen binnen dit document. GitHub kent later de nummers toe.

## Bestaande issues

[GitHub Issues](https://github.com/jeroenslemmer/flutter_firebase_boilerplate/issues) bevat 10 open en 3 gesloten issues. Acht open issues hebben geen beschrijving. Geen van de tien heeft een volledige testmatrix. Behoud alle nummers, oorspronkelijke meldingen, afbeeldingen en reacties.

| Issue | Advies | Afbakening en eerstvolgende controle |
|---|---|---|
| #1 Beheerapp | In ontwikkeling · acceptatie open | De bestaande beheerwebsite en backend vallen volledig onder #1, inclusief 3.029. Zet op Te accepteren zodra de ontwikkelcontroles geslaagd zijn en de gedeelde testversie beschikbaar is. |
| #3 Profielnaam | Nieuw | Home toont displayName. Bepaal welke naamvelden en weergavekeuze nodig zijn en op welke schermen. 3.014 gaat over het accountnummer. |
| #4 Direct naar e-mailverificatie | Nieuw, onderzoeken | Vergelijk dezelfde URL in Android Chrome met een schone sessie, een onbevestigd wachtwoordaccount en een bevestigd account. De router kent een verificatieroute. Oorzaak nog onbekend. Behoud screenshot. |
| #5 Zoekresultaten in Chrome | Nieuw, onderzoeken | Leg invoer, browser, exacte URL en uiteindelijke bestemming vast. Vergelijk typen, plakken en een directe link. Houd apart van #4 en behoud screenshot en verwijzing naar #11. |
| #6 Apple-login | In ontwikkeling, 3.005 | Apple-knop en aanroep bestaan. Controleer provider en ondertekening per doelplatform. Markeer alleen geblokkeerd bij een bevestigde blokkade. Test echte login, annuleren en sessieherstel. |
| #7 Versiecontrole bij openen | In ontwikkeling · gedeeltelijk gerealiseerd | Controleer bij openen of een app-update beschikbaar is. 3.018 dekt alleen de webpreview. Werk de criteria voor de reguliere webapp, macOS, iOS en Android verder uit. |
| #8 E-mailadres onthouden | In ontwikkeling | Bestaat al in login en herstel, met tests in test/last_email_test.dart. Geen eigen revisie in de 29. Controleer leeg eerste gebruik, laatst gebruikte adres na uitloggen en herstart, en behoud bij mislukte reset. |
| #9 Wachtwoordvoorwaarden | Nieuw | Er zijn controles op minimaal zes tekens. Bepaal eisen en feedback bij registratie, wijzigen en herstel. |
| #10 Encryptie | Nieuw, onderzoek | Bepaal eerst welke gegevens, dreigingen en toegang bedoeld zijn. Formuleer daarna toetsbare eisen. |
| #12 Blaze | Nieuw, vraag | Leg vast voor welke diensten, omgeving en kosten een besluit nodig is. Sluit na vastgelegd antwoord. |
| #2, #11, #13 | Gesloten behouden | #2 niet gepland, #11 duplicaat van #5, #13 regressietestomgeving afgerond. Geen nieuwe acceptatie afleiden uit deze sluitingen. |

## Acceptatie van bestaande issues

**#1 · Beheerapp** — Test de volledige beheerroute met testaccounts via de browser op web, macOS, iOS en Android. Leg per platform de geteste versie van de beheerwebsite en backend vast.

- Controleer dat gewone gebruikers geen toegang hebben en dat beheerders en gebruikersbeheerders alleen toegestane accounts kunnen zien en wijzigen.
- Test rollen toekennen, blokkeren en deblokkeren, inclusief bescherming van het eigen account en de laatste beheerder.
- Controleer voor 3.029 alle elf profieltalen, opslaan en herladen, weergave in de gebruikersapp en afwijzing van onbekende taalcodes. Volg de [beheerhandleiding](admin-web-app-setup.md).
- Houd #1 open tot de volledige beheerapp handmatig is geaccepteerd. Tel het issue bij aanbieding één keer mee in de testvoorraad.

**#7 · App-updates** — Bewaar de webpreviewcontrole van 3.018 als deelresultaat. Test openen en hervatten bij een nieuwe en ongewijzigde build, uitstellen en offline gebruik. Laat herstelroutes ongemoeid. Acceptatie van de preview alleen sluit #7 niet af.

## Acht nieuwe issues

De acht groepen dekken samen met #1, #6 en #7 alle 29 revisies. Gebruik voor alle groepen web, macOS, iOS en Android tenzij de scope hieronder afwijkt. Test de actuele eindtoestand. Bewaar tussenstappen en terugdraaiingen in de historie.

| Groep | Revisies binnen build 3 | Acceptatiecriteria |
|---|---|---|
| A · Testinformatie en buildidentiteit | 001, 002, 012 | Vervang oude melding door Test op Welkom, Inloggen en Home. Controleer openen en sluiten, juiste issues, commit, eventuele lokale aanduiding en Info. Publicatie toont geen interne testgegevens. |
| B · Inlogmethoden | 003–004, 006 | Controleer schakelaars, Google-login en annuleren, e-mail en registratie bij verborgen e-maillogin. 003 is een tussenstap. Echte Apple-login blijft bij #6. |
| C · Appiconen | 007, 013 | Controleer favicon en geïnstalleerde iconen. Controleer de adaptieve rand alleen op Android. |
| D · Huisstijl en schermindeling | 008–011, 027–028 | Controleer achtergrond, logo, leesbaarheid, toetsenbord en kleine schermen. 028 herstelt de achtergrond van 026. Toets 027 niet apart. |
| E · Welkom en navigatie | 014, 019–021 | Controleer Home zonder accountnummer, knoppen op Welkom, terugnavigatie, bestaande sessies en verificatie. |
| H · Instellingen en thema | 015–017 | Controleer uitklappen, leesbaarheid, achtergronden, systeemmodus, licht en donker na herstart. 016 is vervangen door 017. |
| I · Kleurenschema per apparaat | 024 | Controleer de vijf paletten, behoud na herstart en onafhankelijkheid van lichtmodus en ander apparaat. |
| J · Taalkeuze in de app | 022–023, 025–026 | Controleer elf talen, alfabetische volgorde, accountwissel en laatst gekozen taal op Welkom na uitloggen en herstart. |

## Overdracht en volgorde

1. Bewaar het logboek, de YAML met notities en het overdrachtsarchief eenmalig als historische bron voordat de actieve tooling vervalt. De lokale YAML staat nog niet in Git. Verwijs vanuit de issues naar de vastgelegde bron. Bewaar onbekende gegevens als onbekend.
2. De 116 platformvelden bevatten 99 built en 17 pending. Er zijn geen formele passed-resultaten. Bewaar het gemelde Safari-akkoord voor 3.004 als historische bevinding bij B. Controleer tester, datum en geteste commit voordat het als acceptatie kan gelden. De zeven gedeelde commits zijn geen reeks van 29 individueel geteste commits.
3. Gebruik bij migratie Nieuw voor onduidelijke scope, Goedgekeurd voor afgesproken werk dat nog moet beginnen en In ontwikkeling voor bestaande implementaties met open ontwikkelcontrole. Controleer eerst al aangeboden werk en tel resterende acceptaties mee, ook na afkeuring. Laat een onbekend aantal open acceptaties expliciet zien. Geen automatische nieuwe aanbieding of sluiting.
4. Houd de oude tooling bruikbaar tot A en de webpreview van #7 een vervangende buildidentiteit hebben. tool/testing/preview_update.js verwacht nu een numerieke revisie. Controleer ook tool/testing/prepare_preview.py, de previewtests en test/revision_test.dart. Voer de omschakeling en verwijdering pas uit zodra de vervanging werkt.
5. Als de voorraad ruimte biedt, begin met #8 en C als kleine, afgebakende controles. Behandel A en de webpreview van #7 samen bij de technische omschakeling. Waarschuw vanaf drie en start bij vijf geen extra werk buiten de afgesproken uitzonderingen. Voor het oude testkanaal en de apparaten is 3.028 gemeld. Controleer de werkelijk geïnstalleerde versie vóór resultaatregistratie.
