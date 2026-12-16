# Testrevisies

Open na het inloggen **Menu → Info**. Bij **Buildnummer 3.001** is 3 de
build en 001 de revisie. Vergelijk ook de versie en het platform. Controleer
het nummer op het apparaat zelf na een volledige herstart met de nieuwe
build. Een oudere installatie bevat de nieuwe wijziging nog niet.

## Logboek

| Versie | Build.revisie | Wijziging | Web | macOS | iOS | Android |
| --- | --- | --- | --- | --- | --- | --- |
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
