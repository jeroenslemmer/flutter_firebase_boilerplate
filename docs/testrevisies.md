# Testrevisies

Open na het inloggen **Menu → Info**. Bij **Buildnummer 3.001** is 3 de
build en 001 de revisie. Vergelijk ook de versie en het platform. Controleer
het nummer op het apparaat zelf na een volledige herstart met de nieuwe
build. Een oudere installatie bevat de nieuwe wijziging nog niet.

## Logboek

| Versie | Build.revisie | Wijziging | Web | macOS | iOS | Android |
| --- | --- | --- | --- | --- | --- | --- |
| 1.0.0 | 3.029 | Elf profieltalen in beheer, alleen lokaal | Gebouwd | Gebouwd | Simulator gebouwd | APK gebouwd |
| 1.0.0 | 3.028 | Achtergrond van 3.026 hersteld | Testkanaal | Gestart | Simulators gestart, toestel geïnstalleerd | Gestart |
| 1.0.0 | 3.027 | Doorlopende schermachtergrond | Testkanaal | Gestart | Geïnstalleerd | Gestart |
| 1.0.0 | 3.026 | Alfabetische taallijst | Testkanaal | Gestart | Gestart | Gestart |
| 1.0.0 | 3.025 | Welkomstscherm behoudt de gekozen taal | Testkanaal | Gestart | Geïnstalleerd | Gestart |
| 1.0.0 | 3.024 | Vijf kleurenschema’s per apparaat | Testkanaal | Gestart | Geïnstalleerd | Gestart |
| 1.0.0 | 3.023 | Elf talen in compacte taallijst | Testbaar | Testbaar | Testbaar | Testbaar |
| 1.0.0 | 3.022 | App-taal onder Instellingen | Testbaar | Testbaar | Testbaar | Testbaar |
| 1.0.0 | 3.021 | Grotere naam en compacte knoppen onderaan Welkom | Testbaar | Testbaar | Testbaar | Testbaar |
| 1.0.0 | 3.020 | WatchApp boven kleiner logo op Welkom | Testbaar | Testbaar | Testbaar | Testbaar |
| 1.0.0 | 3.019 | Welkom met Inloggen en Nieuw account | Testbaar | Testbaar | Testbaar | Testbaar |
| 1.0.0 | 3.018 | Updatecontrole bij hervatten testwebsite | Testbaar | — | — | — |
| 1.0.0 | 3.017 | Effen uitklapmenu en gelijke schermachtergronden | Testbaar | Testbaar | Testbaar | Testbaar |
| 1.0.0 | 3.016 | Uitklapmenu en gelijke achtergronden | In code | In code | In code | In code |
| 1.0.0 | 3.015 | Thema onder Instellingen | Testbaar | Testbaar | Testbaar | Testbaar |
| 1.0.0 | 3.014 | Welkomstscherm zonder accountnummer | Testbaar | Testbaar | Testbaar | Testbaar |
| 1.0.0 | 3.013 | Adaptief Android-icoon zonder witte rand | — | — | — | Getest op Moto |
| 1.0.0 | 3.012 | Vaste revisietekst onderaan alle schermen | Testbaar | Testbaar | Testbaar | Testbaar |
| 1.0.0 | 3.011 | Inloggen onder het logo met compacte links en revisie | Testbaar | Testbaar | Testbaar | Testbaar |
| 1.0.0 | 3.010 | Inloggen met dezelfde achtergrond als Home | Testbaar | Testbaar | Testbaar | Testbaar |
| 1.0.0 | 3.009 | WatchApp-achtergrond op alle schermen | Testbaar | Testbaar | Testbaar (simulator) | Testbaar |
| 1.0.0 | 3.008 | WatchApp-achtergrond met oranje verloop | Testbaar | Testbaar | Testbaar (simulator) | Testbaar |
| 1.0.0 | 3.007 | WatchApp-appicoon en favicon | Testbaar | Testbaar | Testbaar (simulator) | Testbaar |
| 1.0.0 | 3.006 | Instelbare inlogmethoden | Testbaar (lokaal) | Testbaar | Testbaar (simulator) | Testbaar |
| 1.0.0 | 3.005 | Apple-knop ook op macOS | In code | Testbaar | In code | In code |
| 1.0.0 | 3.004 | Google-knop gelijk aan Inloggen, zonder logo | Akkoord | Testbaar | Testbaar | Testbaar |
| 1.0.0 | 3.003 | Lokale tussenstap met logo, niet gepubliceerd | In code | In code | In code | In code |
| 1.0.0 | 3.002 | Actuele taak op inlog- en startscherm | Testbaar in debug, verborgen in release | Testbaar | Testbaar | Testbaar |
| 1.0.0 | 3.001 | Info toont de gedeelde testrevisie | Testbaar | Testbaar | Testbaar | Testbaar |

**In code** betekent geïmplementeerd. **Testbaar** betekent dat de build
is gelukt en de handmatige test nog openstaat. **Akkoord** vereist een
geslaagde acceptatietest. Gebruik ook **Open**, **Geblokkeerd** of **N.v.t.**
waar passend. Elke rij beschrijft alleen de genoemde wijziging. Eerdere
wijzigingen blijven aanwezig op dezelfde ontwikkellijn tot een correctie
of terugdraaiing wordt vermeld.

## Werkwijze voor beide Macs

1. Synchroniseer de actieve branch. Controleer de laatste rij en
   `lib/core/test_revision.dart`. Stem bij parallel werk af wie het volgende
   nummer gebruikt. Controleer vóór delen opnieuw op dubbele nummers en
   bouw opnieuw als een nummer moest veranderen.
2. Geef elke testbare wijziging een volgende revisie (3.001 → 3.002).
   Voeg hierboven een rij toe, nieuwste eerst. Een correctie krijgt ook
   een eigen rij. Behoud de nummering bij een testcommit, documentatiewerk
   of opnieuw bouwen. Deel code, nummer en logboek samen via GitHub.
3. Bouw via [de testrunner](testing/README.md). Controleer op elk platform
   in **Info** het exacte nummer, de versie en het platform. Vergelijk bij
   een gedeelde test ook de Git-commit. Test de beschreven wijziging en
   werk de status bij. Noteer problemen in de overdracht.
4. Na akkoord op alle vier platforms wordt bijvoorbeeld 3.004 → 4.000.
   Verhoog hiervoor de waarde na + in `pubspec.yaml` en wijzig tegelijk
   de constante en het logboek. Vermeld welke revisie is goedgekeurd.
   De versie vóór + verandert alleen bij een afgesproken gebruikersrelease.
   Het buildnummer loopt door. De revisie is geen afzonderlijke storecode.
