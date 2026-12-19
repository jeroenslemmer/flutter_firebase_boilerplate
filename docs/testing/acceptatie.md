# Handmatige acceptatie

Begin met **Vooraf** en de genummerde stappen in het [GitHub Issue](../github-issues.md#een-testbaar-issue-schrijven). Vergelijk per stap het verwachte resultaat en noteer bij afwijkingen het stapnummer en wat er gebeurde. Gebruik onderstaande controles als aanvulling.

Noteer per ronde de commit, het platform of toestel, en per stapcode wat
geslaagd is. Gebruik een bestaand testaccount. De bijbehorende automatische
buildcodes staan in de [lokale testprocedure](README.md).

| Code | Handmatige stap |
| --- | --- |
| `MAN-WEB` | Start met `dart tool/flutter_dev.dart -d chrome --web-hostname localhost --web-port 7357`. Controleer de URL na terugkeer uit de herstelmail, omdat de mail een gehoste pagina kan openen. |
| `MAN-MACOS` | Open de app uit `AUTO-MACOS` en controleer de handtekening met `codesign --verify --deep --strict <app-pad>`. |
| `MAN-IOS` | Start op de gewenste iOS-simulator met `dart tool/flutter_dev.dart -d <apparaat-id>`. |
| `MAN-ANDROID` | Start op de gewenste Android-emulator met `dart tool/flutter_dev.dart -d <apparaat-id>`. |

Gebruik per gestart platform deze stappen en meld bijvoorbeeld
`MAN-IOS / MAN-INFO` als Info op de iOS-simulator niet klopt.

| Code | Verwacht resultaat |
| --- | --- |
| `MAN-START` | Open zonder sessie. Controleer dat WatchApp boven het kleinere logo staat. Controleer dat Inloggen en Nieuw account onderaan staan en ook op lage schermen door scrollen bereikbaar zijn. Controleer beide formulieren en keer met de terugknop terug naar Welkom. |
| `MAN-TAAL` | Kies via Menu → Instellingen → App-taal een andere taal. Controleer de menuteksten en de keuze na herstart. Controleer dat Profiel geen taalkiezer meer bevat. |
| `MAN-LOGIN` | Log in en herstart de app. Je komt direct op de persoonlijke Home. Na uitloggen verschijnt Welkom met beide knoppen. |
| `MAN-INSTANCE` | Voer na het inloggen de [starttest per platform](#starttest-per-platform) uit. |
| `MAN-EMAIL` | Log uit en herstart de app. Controleer het vorige adres en het lege wachtwoordveld. Typ een ander testadres en open wachtwoordherstel. Controleer dat dit adres is overgenomen. Vraag herstel aan en controleer het gewijzigde adres bij terugkeer en na een herstart. |
| `MAN-PROFILE` | Het bestaande Firestore-profiel verschijnt. |
| `MAN-TEST` | Open en sluit Test rechtsboven op Welkom, Inloggen en Home. Vergelijk alle open, afgekeurde en opnieuw te testen regels met de juiste platformrij en D/A-kolom, ook bij meer dan vijf. Controleer titels, nummers, commit, versie, buildnummer, soort, platform, tijd en eventueel + lokaal. Controleer kleine schermen en scrollen. De vaste onderbalk is weg. Bij publicatie ontbreekt Test. |
| `MAN-STAPPEN` | Open Test op een smal scherm. Klap twee issues uit. Vergelijk voorbereiding, stapnummers, handelingen en verwachte resultaten met GitHub op het bouwmoment. Scrol tot de laatste stap, klap één issue dicht en controleer dat het andere openblijft. Sluit met het kruisje. Herhaal offline na laden. De matrix verandert niet. |
| `MAN-INFO` | Menu → Info toont versie, buildnummer, bouwdatum en platform. Controleer branch en commit alleen in testbuilds. In publicatie ontbreken interne gegevens. |
| `MAN-RECOVERY` | Vraag een nieuwe herstelmail aan. Stel in de browser een nieuw wachtwoord in en log daarmee weer in. |
| `MAN-RETURN-WARM` | Alleen native. Gebruik **Inloggen op app** na herstel terwijl de app op de achtergrond staat. Het inlogscherm van de app verschijnt. |
| `MAN-RETURN-COLD` | Alleen native. Vraag een nieuwe herstelmail aan, rond het herstel af en sluit de app volledig voordat je op **Inloggen op app** tikt. De app start op het inlogscherm. |

## Starttest per platform

Voer `MAN-INSTANCE` ook op fysieke toestellen uit. Noteer de uitkomst per
platform, bijvoorbeeld `MAN-ANDROID / MAN-INSTANCE`. Controleer steeds
dat de app reageert en het Firestore-profiel bereikbaar blijft.

| Platform | Handeling en verwacht resultaat |
| --- | --- |
| Web | Open dezelfde app-URL in een tweede tabblad van hetzelfde browserprofiel. Beide tabbladen mogen actief zijn. Sluit het tweede en controleer of het eerste bruikbaar blijft. |
| macOS | Sluit oude macOS-versies. Open de nieuwe app en probeer met `open -n build/macos/Build/Products/Debug/flutter_firebase_boilerplate.app` een tweede exemplaar te starten. Controleer dat de eerste sessie behouden blijft, er één proces draait en opnieuw starten na ⌘Q lukt. |
| iOS | Ga naar het beginscherm en tik opnieuw op het appicoon. Herhaal via de appkiezer. De bestaande sessie verschijnt zonder tweede venster. |
| Android | Ga naar het startscherm en tik opnieuw op het appicoon. Herhaal via Recente apps. Controleer dat de sessie behouden blijft en er één appkaart staat. |

Controleer op iOS en Android ook tijdens `MAN-RETURN-WARM` en
`MAN-RETURN-COLD` dat de herstellink één inlogscherm opent. Controleer
op Android met Terug dat er geen tweede inlogscherm onder ligt.

Bij toekomstige ondersteuning van Windows of Linux start je de app
tweemaal en controleer je op dubbele sessies en databaseconflicten.
Noteer deze platforms tot die tijd als niet van toepassing.

## Vóór publicatie

- `MAN-IPHONE` volgt de [fysieke iPhone-procedure](../authentication-setup.md#ios-test-op-een-fysieke-iphone) met een getekende build.
- `MAN-ANDROID-DEVICE` herhaalt de functionele checks op een fysiek toestel. De
  [Android-distributiehandleiding](../android-test-distribution.md) beschrijft de
  aparte Play-route en verschillen in signing.

Leg relevante resultaten vast in [voortgang.md](../voortgang.md).

## 3.024 · Kleuren

Controleer op web, macOS, iOS en Android via Instellingen → Kleurenschema de vijf opties in licht en donker. Vergelijk stalen, knoppen, bovenbalk en verloop op Home, profiel en na uitloggen. Controleer het effen zijmenu, leesbaarheid en behoud van beide voorkeuren na herstart. Klassiek moet de oorspronkelijke kleuren herstellen.

## 3.025 · Taal van het welkomstscherm

Kies via Instellingen → App-taal een andere taal. Controleer de persoonlijke begroeting. Log uit en controleer de begroeting en de knoppen voor inloggen en registratie. Herstart de app of herlaad de pagina en controleer dezelfde teksten. Log in met een ander testaccount en controleer of de taal van dat account voorrang krijgt.

## 3.026 · Alfabetische taalkeuze

Controleer bij App-taal dat de Nederlandse lijst van Deens tot Zweeds loopt. Kies Duits en controleer dat Dänisch vóór Deutsch staat en Deutsch geselecteerd blijft. Kies Frans en controleer dat Néerlandais vóór Norvégien staat.

## 3.028 · Herstelde achtergrond en overdracht

Controleer eerst via Test de commit. Vergelijk Home, Profiel en Inloggen met 3.026. Controleer de achtergrond van de navigatiebalk. Probeer licht en donker, scrol en draai het scherm. Controleer het icoon na herstart en op web ook de snelkoppeling vanaf het beginscherm.

Test op web, macOS, iOS en Android de stappen MAN-START, MAN-LOGIN, MAN-PROFILE, MAN-TAAL, MAN-EMAIL en MAN-INSTANCE. Controleer met een testaccount ook registratie en verificatie, Google-aanmelding en annuleren, en de herstelstappen hierboven. Apple is alleen zichtbaar in een daarvoor ingerichte build. Gebruik de procedure in [de inloghandleiding](../authentication-setup.md). Noteer per platform de geteste commit, stapcode en concrete afwijking. Een geslaagde build is geen handmatige acceptatie.
