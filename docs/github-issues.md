# Werken met GitHub Issues

Vastgesteld op 19 december 2026 voor beide Macs. Het [migratieplan](migratie-issues.md)
beschrijft de overgang. De [testhandleiding](testing/README.md) beschrijft de buildopties. Deze handleiding legt de afspraken vast.

## 1. Eén administratie

Gebruik [GitHub Issues](https://github.com/jeroenslemmer/flutter_firebase_boilerplate/issues)
voor wensen, bugs, criteria, voortgang, testresultaten en bevindingen. Codex
beheert deze gegevens binnen de gegeven opdracht. Lees eerst het actuele issue
en de reacties. Behoud bestaande tekst, bijlagen en historie. Meld bij ontbrekende
toegang welke registratie nog openstaat. Houd geen parallel lokaal testregister bij.
Git bewaart de codehistorie. Handleidingen beschrijven procedures en
[voortgang](voortgang.md) bevat alleen de korte overdracht.

## 2. Nummering en herkomst

Eén zelfstandig testbare wens of bug krijgt één issue. Vermeld het nummer in
elke bijbehorende commit. Houd wijzigingen bij voorkeur gescheiden. Verwijs bij
een gecombineerde commit naar alle betrokken issues. Correcties krijgen een
nieuwe commit onder hetzelfde issue. Gebruik geen eigen revisienummering.
Afgeleide apps gebruiken eigen issues met een link naar het oorspronkelijke issue.

Registreer de commit van de werkelijk geteste build. De huidige branch kan
inmiddels verder zijn. Vermeld bij ongecommitte code ook `+ lokaal`. Dat maakt
de lokale toestand herkenbaar als afwijkend, zonder aparte hash. Versie en
buildnummer in `pubspec.yaml` dienen voor distributie.

## 3. Status van een issue

Gebruik precies één statuslabel per open issue. Inhoudelijke labels zoals bug
blijven behouden. Voeg bij een blokkade het aparte label **Geblokkeerd** toe,
noteer oorzaak en vervolgstap en verwijder het label zodra de blokkade weg is.

| Status | Wanneer |
|---|---|
| Nieuw | Wens of probleem vastgelegd, nog te bespreken. |
| Goedgekeurd | Developer en Codex zijn het eens over oplossing, afbakening en toetsbare criteria. |
| In ontwikkeling | Implementatie, ontwikkelcontroles of correcties lopen. |
| Te accepteren | Vereiste ontwikkeltests geslaagd, code gedeeld en testversie beschikbaar op de betrokken platformen. |
| Afgerond | Sluit als voltooid na alle vereiste D- en A-akkoorden op gedeelde code, zonder open afkeuringen. |

Afgerond is een sluitstatus. Sluit een vervallen wens als niet gepland en
verwijs bij een duplicaat naar het oorspronkelijke issue. Rond een vraag af
met het vastgelegde antwoord. Publicatie staat los van sluiting.

## Een testbaar issue schrijven

Schrijf voor iemand die de ontwerpbespreking niet heeft bijgewoond. Gebruik
de schermnamen en knopteksten uit de app. Plaats de volgende onderdelen
boven **Teststand**. De tabel met teststappen staat los van de D/A-matrix.

```markdown
## Doel

Wie wil welk resultaat bereiken?

## Functionaliteit

Wat kan de gebruiker in deze versie doen? Wat valt buiten de test?

**Vooraf** — Platform, buildvariant, startscherm, sessie, testgegevens en
eventuele tweede installatie of benodigde rechten.

## Teststappen

| Stap | Handeling | Verwacht resultaat |
|---|---|---|
| 1 | Open Menu → Instellingen → Kleurenschema. | Er zijn vijf opties. De huidige keuze is gemarkeerd. |
| 2 | Kies Oceaan en sluit het menu. | De kleuren veranderen direct. |
| 3 | Herstart en open Kleurenschema opnieuw. | Oceaan is nog geselecteerd. |
```

De build leest de regel **Vooraf** en de eerste instructietabel vóór
`## Teststand`. Gebruik `## Teststappen`, `## Reproductiestappen` of
`## Onderzoeksstappen` en behoud de kolommen van het voorbeeld.
Gebruik één regel per stap, een geheel stapnummer en tekst in beide velden.
Schrijf een verticale streep in een cel als `\|`. De instructies verschijnen
als platte tekst in de oorspronkelijke taal, ook in een openbare testpreview.
Neem geen vertrouwelijke informatie op.

- Vervang de voorbeeldtekst en dek elk afgesproken acceptatiecriterium af.
  Beschrijf waar nodig terugnavigatie, annuleren, foutgedrag, herstart en
  herstel van de beginsituatie. Benoem voorwaardelijke stappen per platform.
- Scheid rechtstreeks uitvoerbare controles van technische controles door de
  ontwikkelaar. Beschrijf ontbrekende testvoorwaarden en gebruik testaccounts.
  Deel geen wachtwoorden, persoonsgegevens of volledige herstellinks.
- Geef bij een bug reproductiestappen met verwacht en gemeld gedrag. Gebruik
  bij onderzoek of een besluitvraag onderzoeksstappen met een controleerbare
  uitkomst. Markeer open keuzes. Verzin geen acceptatiecriteria.
- Controleer vóór aanbieding en na correcties de instructies tegen de
  aangeboden build. Een tester moet kunnen starten, vergelijken en rapporteren
  zonder de code te lezen. Bewaar oorspronkelijke meldingen en bijlagen.
- Vermeld bij afkeuring stapnummer, werkelijk gedrag en testomgeving naast
  de gebruikelijke testgegevens. Een overgeslagen vereiste stap blijft open.
  Wijzig de matrix uitsluitend op basis van werkelijke resultaten.

## 4. Testregistratie en correcties

Zet doel, scope, acceptatiecriteria, aangeboden commit en beschikbare platformen
in de beschrijving. Neem onderstaande matrix over. Codex actualiseert na iedere
ronde de betreffende cellen en het statuslabel en voegt één reactie toe met
de volledige resultaten van die ronde. Bewaar eerdere reacties.

| Platform | D · Ontwikkeling | A · Acceptatie |
|---|---|---|
| macOS | ⬜ | ⬜ |
| Web | ⬜ | ⬜ |
| iOS | ⬜ | ⬜ |
| Android | ⬜ | ⬜ |

Gebruik ⬜ nog te testen, ✅ akkoord, ❌ afgekeurd, 🔄 opnieuw testen of
➖ niet van toepassing. Vermeld de tester bij een resultaat en motiveer
uitzonderingen. Ontbrekende tests blijven open. Een geslaagde build is geen
handmatig akkoord.

Geef Codex bijvoorbeeld `#14 D J M A` of
`#14 A R W N Kleurkeuze verdwijnt na herstart`.

| Veld | Waarden in volgorde van invoer |
|---|---|
| Issue | GitHub-nummer met # |
| Soort | D ontwikkeling, A handmatige acceptatie |
| Tester | J Jeroen, R René. Beiden kunnen beide soorten tests uitvoeren. |
| Platform | M macOS, W web, I iOS, A Android |
| Uitkomst | A akkoord, N afgekeurd, gevolgd door de afwijking bij afkeuring |

Codex vult de werkelijke testdatum en commit aan uit betrouwbare gegevens.
Vraag ontbrekende gegevens gericht na. Noteer ook toestel of omgeving,
eventueel `+ lokaal`, bevindingen en relevante stapcodes uit de
[acceptatieprocedure](testing/acceptatie.md). Definitieve acceptatie vereist
een schone, gecommitte en gepushte versie.

Bij afkeuring gaat het issue terug naar **In ontwikkeling**. Bespreek de
correctie. Beoordeel daarna de gevolgen per platform, testsoort en geraakte
functionaliteit, ook in andere issues. Zet de betreffende resultaten op 🔄.
Behoud aantoonbaar onaangetaste akkoorden bij hun oorspronkelijke commit
en motiveer dit in een reactie. Test bij twijfel opnieuw. Een geïsoleerde
webcorrectie kan tot web beperkt blijven. Gedeelde Flutter- of Firebase-code
kan alle vier raken. Zuivere documentatie vereist geen functionele hertest.

## 5. Testvoorraad

Controleer vóór een nieuwe ontwikkeling de open aanbiedingen en eerdere
afkeuringen. Toon aantal, nummers, titels en resterende controles. Tel elk
aangeboden issue één keer, ook bij gedeeltelijk akkoord, blokkade of terugkeer
naar ontwikkeling na afkeuring. Nieuwe wensen en nog niet aangeboden werk
tellen niet mee. Een correctie telt niet extra.

- Bij 0–2 kan ontwikkeling doorgaan.
- Bij 3–4 waarschuwt Codex vóór een nieuwe wijziging.
- Vanaf 5 eerst de voorraad verkleinen. Correcties, blokkades oplossen,
  testen en documentatie bij bestaande issues blijven mogelijk. Start urgent
  nieuw werk alleen na expliciet overleg en akkoord.

## 6. Bouwen en distribueren

Controleer eerst welke commit en configuratie beschikbaar zijn. Bouw opnieuw
bij gewijzigde code, relevante configuratie of noodzakelijke installatie.
Publiceer een ongewijzigde testversie niet opnieuw. Distribueer na correcties
alleen voor de geraakte platformen.

| Soort | Werkwijze |
|---|---|
| Ontwikkeling | Lokale wijzigingen toegestaan. Gebruik doorgaans lokale macOS, Chrome op localhost, iOS-simulator en Android-emulator. Registreer testresultaten. Afzonderlijke lokale builds hoeven geen eigen registratie. |
| Acceptatie | Combineer desgewenst meerdere issues op één gedeelde commit. Registreer per issue de aangeboden build, commit en beschikbare platformen. |
| Publicatie | Vraag expliciet akkoord voor de publicatiebuild en toestemming voor publicatie. Controleer vooraf acceptatie van alle meegenomen functionaliteit, gedeelde schone code en afgesproken versie en buildnummer. Registreer publicatiegegevens pas na feitelijke publicatie. |

Gebruik voor acceptatie op macOS een lokale build van de gedeelde commit,
voor web [Firebase Hosting-previewkanaal test](testing/README.md), voor iOS
een fysieke iPhone via kabel en voor Android een fysiek toestel via kabel
of Google Play interne test. Verhoog het buildnummer alleen als distributie
dat vereist. Commit en push alleen op verzoek. Publiceer ook previews alleen
met toestemming.

## 7. Testinformatie in de app

De build neemt automatisch een offline
momentopname op van de open tests per platform met status en korte omschrijving.
Ontwikkeling toont de D-kolom bij In ontwikkeling en Te accepteren.
Acceptatie toont de A-kolom bij Te accepteren. Toon alleen ⬜, ❌ en 🔄
voor aanwezige functies volgens de [selectieregels](testing/README.md#testinformatie).
De grens van vijf bepaalt alleen wanneer nieuw werk kan beginnen.
Er is geen live GitHub-koppeling of toegangstoken in de app.

- Ontwikkeling en acceptatie krijgen op Welkom, Inloggen en Home op dezelfde
  positie de knop **Test** om de pop-up te openen en te sluiten. Toon daarin
  issues, versie, buildnummer, commit, eventueel `+ lokaal`, buildsoort,
  bouwdatum en tijd en platform. De vaste melding onderaan vervalt.
- Info toont daarnaast appnaam, branch en lokale wijzigingsstatus.
  GitHub-links zijn optioneel in testversies.
- Publicatie toont in Info appnaam, versie, buildnummer, bouwdatum en platform.
  Verberg Test, interne issuegegevens, Git-gegevens en GitHub-links.

## 8. Overgang

Volg het [goedgekeurde migratieplan](migratie-issues.md). Bewaar de historie
eenmalig. Gebruik de oude bestanden uitsluitend voor de bestaande technische
afhankelijkheden en als bron voor de import. Draai bij lokaal aanwezige revisietooling
`dart tool/releases.dart check` vóór werk en delen. Laat de gegenereerde
nummering intact. Vervang eerst de identificatie in app en webpreview,
controleer de vervanging en verwijder daarna de oude tooling.
