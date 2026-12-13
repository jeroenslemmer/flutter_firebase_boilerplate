# Handmatige acceptatie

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
| `MAN-LOGIN` | Inloggen brengt je naar het beginscherm. |
| `MAN-INSTANCE` | Voer na het inloggen de [starttest per platform](#starttest-per-platform) uit. |
| `MAN-EMAIL` | Log uit en herstart de app. Controleer het vorige adres en het lege wachtwoordveld. Typ een ander testadres en open wachtwoordherstel. Controleer dat dit adres is overgenomen. Vraag herstel aan en controleer het gewijzigde adres bij terugkeer en na een herstart. |
| `MAN-PROFILE` | Het bestaande Firestore-profiel verschijnt. |
| `MAN-INFO` | Menu → Info toont de verwachte branch, commit en het platform. |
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
