# Werkafspraken

- Werk altijd in de vaste projectmap van de ontwikkelaar. Op de Mac van René is dat `~/projecten/flutter_firebase_boilerplate`. Controleer vóór elke wijziging met `pwd -P` en `git rev-parse --show-toplevel` of je daar werkt. Gebruik die map ook voor tests, builds en publicaties. Maak of gebruik geen aparte Codex-werkkopie.

- Geef compacte antwoorden; uitgebreide uitleg alleen op verzoek.
- Controleer vóór wijzigingen de Git-status en benoem bestaande open wijzigingen. Behoud werk van de gebruiker.
- Houd functionele wijzigingen gescheiden. Meld expliciet wanneer werk klaar is voor een commit voordat je aan losstaand werk begint. Geef een korte Engelse commitomschrijving. Waarschuw bij een nieuw verzoek als eerdere functionaliteit nog niet is afgerond.
- Ontwikkel, test en rapporteer nieuwe of aangepaste functionaliteit voor web, macOS, iOS en Android. Benoem per platform wat daadwerkelijk is gecontroleerd, wat nog openstaat en wat niet mogelijk is. Een build is geen handmatige acceptatietest.
- Houd README.md en relevante handleidingen in lijn met wijzigingen, inclusief handmatige tests, installatie, deployment en Firebase-/store-instellingen. Vraag bij twijfel of aanvullende documentatie nodig is.

## Hervatten en overdragen

- Lees bij hervatten eerst `docs/voortgang.md`, ook in een nieuwe chat. “Pak de draad op” betekent: reconstrueer de actuele stand en hervat de daarin afgesproken volgende stap binnen de bestaande opdracht.
- Controleer het voortgangsbestand tegen Git-status, recente commits en relevante code/documentatie. Behandel oudere testresultaten en externe instellingen niet als actueel bevestigd.
- Geef eerst een korte terugblik: doel, afgerond werk, open werk en de concrete volgende stap. Vraag niet opnieuw om de hele opdracht. Stel alleen een gerichte vraag wanneer een noodzakelijke keuze of toestemming ontbreekt.
- Rond open werk binnen dezelfde wijziging af. Als eerder werk klaarstaat voor een commit, meld die grens en begin nog niet aan losstaande functionaliteit. Commit niet automatisch.
- Werk `docs/voortgang.md` bij na iedere inhoudelijke werksessie, ook wanneer werk onvolledig of geblokkeerd is. Noteer datum, doel, afgerond/open werk, validatie per platform, handmatige/externe acties, commitgrens en één concrete volgende stap.
- Houd het bestand kort en actueel; vervang achterhaalde status. Verwijs naar bestaande handleidingen voor details. Bewaar geen credentials of persoonsgegevens in de overdracht.

## GitHub, nummering en testoverdracht

- Controleer vóór elke wijziging in deze repo de actieve branch en synchroniseer met de bijbehorende GitHub-branch via `git pull --ff-only`. Stop bij conflicten of een onduidelijke upstream. Behoud lokaal werk.
- Volg op beide Macs [de acht werkafspraken](docs/github-issues.md). GitHub Issues is de enige wijzigings- en testadministratie. Eén issue per testbare wens of bug. Verwijs ernaar in commits en behoud het nummer bij correcties.
- Toon vóór nieuwe ontwikkeling de testvoorraad inclusief eerder aangeboden, afgekeurde issues. Waarschuw vanaf drie. Start vanaf vijf alleen correcties, blokkadeherstel, tests of bijbehorende documentatie. Urgente uitzonderingen vereisen expliciet akkoord.
- Schrijf elk functioneel issue volgens het [testformat](docs/github-issues.md#een-testbaar-issue-schrijven). Zet doel, functionaliteit, voorbereiding en genummerde handelingen met per stap een waarneembaar verwacht resultaat boven de matrix. Beschrijf platformverschillen en wat nog niet testbaar is. Werk dit bij na correcties en controleer vóór aanbieding dat een tweede tester zonder mondelinge uitleg kan beginnen. Bewaar afbakening, meldingen, screenshots, matrix en historie.
- Gebruik één open statuslabel (Nieuw, Goedgekeurd, In ontwikkeling of Te accepteren) en zo nodig Geblokkeerd. Werk per ronde de D/A-matrix in de beschrijving bij, voeg een historiereactie toe en actualiseer de status. Registreer de werkelijk geteste commit, testdatum, tester, platform, uitkomst en bevindingen. Meld lokale wijzigingen met `+ lokaal`.
- Bij afkeuring terug naar In ontwikkeling. Bespreek de correctie en motiveer per platform welke akkoorden geldig blijven. Hertest bij twijfel. Sluit functionele issues pas na alle vereiste ontwikkeltests en handmatige acceptaties zonder open afkeuringen. Acceptatie vereist schone, gecommitte en gepushte code.
- Meld versie, build, issues, commit en testbaarheid per platform. Houd ontwikkeling, acceptatie en publicatie gescheiden. Verhoog het buildnummer alleen als distributie dat vereist. Commit en push alleen op verzoek. Publiceer uitsluitend met toestemming, ook op Firebase-previewkanaal `test`.
- Volg tijdens de overgang het [migratieplan](docs/migratie-issues.md). Als de oude revisietooling lokaal aanwezig is, controleer die vóór werk en delen met `dart tool/releases.dart check`. Houd de bestaande nummering intact. Geen dubbele registratie in YAML.
