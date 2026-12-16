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
- Beheer de nummering voor beide ontwikkelaars volgens [het testlogboek](docs/testrevisies.md). Controleer eerst de laatste gedeelde revisie. Geef elke nieuwe testbare codewijziging één nieuw nummer in `lib/core/test_revision.dart` en werk het logboek in dezelfde wijziging bij. Deel geen verschillende code onder hetzelfde nummer.
- Meld versie, build, revisie, wijziging en testbaarheid per platform. Een testcommit voor René behoudt de revisie en mag vóór acceptatie. Commit en push alleen op verzoek.
- Verhoog na expliciet akkoord op alle vier platforms het buildnummer in `pubspec.yaml` en zet de revisie van de nieuwe build op 000. Verhoog de versie alleen in overleg bij een release aan eindgebruikers. Documentatie, opnieuw bouwen en committen veranderen op zichzelf geen nummer.
- Werk bij elke testrevisie ook `activeWork` in `lib/core/test_revision.dart` bij. Beschrijf de actuele bug of feature kort in het Nederlands zonder persoonsgegevens of vertrouwelijke details. Wis de tekst bij akkoord (.000). Controleer de melding op het inlogscherm en op Home. Houd gewone releases vrij van deze melding.
- Gebruik voor gezamenlijke webtests het Firebase Hosting-previewkanaal `test` volgens docs/testing/README.md. Publiceer alleen na toestemming. Voor tests door de ander op macOS, iOS en Android zijn een testcommit én push met dezelfde revisie nodig. Vraag daarvoor expliciet toestemming als die ontbreekt. Houd de revisie gelijk zolang de code gelijk blijft.
