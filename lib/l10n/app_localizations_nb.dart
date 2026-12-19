// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get login => 'Logg inn';

  @override
  String get email => 'E-post';

  @override
  String get password => 'Passord';

  @override
  String get newAccount => 'Ny konto';

  @override
  String get createNewAccount => 'Opprett en ny konto';

  @override
  String get signInWithGoogle => 'Logg inn med Google';

  @override
  String get googleSignInPreparing => 'Forbereder Google-pålogging…';

  @override
  String googleSignInUnavailable(String error) {
    return 'Google-pålogging er utilgjengelig: $error';
  }

  @override
  String get register => 'Registrer deg';

  @override
  String get confirmPassword => 'Bekreft passord';

  @override
  String get createAccount => 'Opprett konto';

  @override
  String get passwordsDoNotMatch => 'Passordene er ikke like.';

  @override
  String errorWithDetails(String error) {
    return 'Noe gikk galt: $error';
  }

  @override
  String get home => 'Hjem';

  @override
  String get welcome => 'Velkommen';

  @override
  String get noEmail => 'Ingen e-postadresse';

  @override
  String get noName => 'Ikke noe navn';

  @override
  String get noUid => 'Ingen bruker-ID';

  @override
  String get signOut => 'Logg ut';

  @override
  String get menu => 'Meny';

  @override
  String get profile => 'Profil';

  @override
  String get info => 'Om';

  @override
  String get settings => 'Innstillinger';

  @override
  String get noProfileFound => 'Fant ingen profil';

  @override
  String get appLanguage => 'Appspråk';

  @override
  String get dutch => 'Nederlandsk';

  @override
  String get english => 'Engelsk';

  @override
  String get french => 'Fransk';

  @override
  String get languageSaveFailed => 'Kunne ikke lagre språket.';

  @override
  String themeValue(String value) {
    return 'Tema: $value';
  }

  @override
  String profileCompleteValue(String value) {
    return 'Profil fullført: $value';
  }

  @override
  String createdAtValue(String value) {
    return 'Opprettet: $value';
  }

  @override
  String lastLoginValue(String value) {
    return 'Siste innlogging: $value';
  }

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nei';

  @override
  String get notAvailable => 'Ikke tilgjengelig';

  @override
  String get theme => 'Tema';

  @override
  String get systemTheme => 'System';

  @override
  String get lightTheme => 'Lyst';

  @override
  String get darkTheme => 'Mørkt';

  @override
  String versionValue(String value) {
    return 'Versjon: $value';
  }

  @override
  String branchValue(String value) {
    return 'Gren: $value';
  }

  @override
  String commitValue(String value) {
    return 'Commit: $value';
  }

  @override
  String buildNumberValue(String value) {
    return 'Byggnummer: $value';
  }

  @override
  String builtValue(String value) {
    return 'Bygget: $value';
  }

  @override
  String platformValue(String value) {
    return 'Plattform: $value';
  }

  @override
  String get forgotPassword => 'Glemt passordet?';

  @override
  String get resetPassword => 'Tilbakestill passord';

  @override
  String get passwordResetInstructions =>
      'Skriv inn e-postadressen din. Hvis det finnes en konto, får du en lenke for å tilbakestille passordet.';

  @override
  String get sendResetEmail => 'Send lenke for tilbakestilling';

  @override
  String get passwordResetEmailSent =>
      'Hvis det finnes en konto med denne e-postadressen, er det sendt en lenke for tilbakestilling.';

  @override
  String get backToLogin => 'Tilbake til innlogging';

  @override
  String get enterValidEmail => 'Skriv inn en gyldig e-postadresse.';

  @override
  String get enterPassword => 'Skriv inn passordet ditt.';

  @override
  String get passwordMinimumLength => 'Bruk minst 6 tegn.';

  @override
  String get enterPasswordConfirmation => 'Gjenta passordet.';

  @override
  String get verifyEmail => 'Bekreft e-postadressen din';

  @override
  String verificationEmailInstructions(String email) {
    return 'Vi har sendt en bekreftelseslenke til $email. Åpne lenken og gå tilbake til appen.';
  }

  @override
  String get iHaveVerifiedEmail => 'Jeg har bekreftet e-postadressen min';

  @override
  String get resendVerificationEmail => 'Send bekreftelsesmeldingen på nytt';

  @override
  String get verificationEmailResent =>
      'Bekreftelsesmeldingen er sendt på nytt.';

  @override
  String get emailNotVerifiedYet =>
      'E-postadressen din er ikke bekreftet ennå.';

  @override
  String get signInWithApple => 'Logg inn med Apple';

  @override
  String get account => 'Konto';

  @override
  String get deleteAccount => 'Slett konto';

  @override
  String get deleteAccountWarning =>
      'Kontoen og profilen din slettes permanent. Dette kan ikke angres.';

  @override
  String get currentPassword => 'Gjeldende passord';

  @override
  String get cancel => 'Avbryt';

  @override
  String get deletePermanently => 'Slett permanent';

  @override
  String get authErrorInvalidEmail => 'E-postadressen er ugyldig.';

  @override
  String get authErrorInvalidCredential =>
      'E-postadressen eller passordet er feil.';

  @override
  String get authErrorEmailAlreadyInUse =>
      'Det finnes allerede en konto med denne e-postadressen.';

  @override
  String get authErrorWeakPassword => 'Velg et sterkere passord.';

  @override
  String get authErrorUserDisabled => 'Kontoen er deaktivert.';

  @override
  String get authErrorTooManyRequests => 'For mange forsøk. Prøv igjen senere.';

  @override
  String get authErrorNetwork => 'Sjekk internettforbindelsen og prøv igjen.';

  @override
  String get authErrorOperationNotAllowed =>
      'Denne innloggingsmetoden er ikke tilgjengelig ennå.';

  @override
  String get authErrorRequiresRecentLogin =>
      'Logg inn på nytt for å utføre denne sensitive handlingen.';

  @override
  String get authErrorPasswordRequired => 'Skriv inn gjeldende passord.';

  @override
  String get authErrorUnsupportedProvider =>
      'Kontoen bruker en innloggingsmetode som ikke støttes.';

  @override
  String get authErrorCancelled => 'Innloggingen ble avbrutt.';

  @override
  String get authErrorUnknown => 'Autentiseringen mislyktes. Prøv igjen.';

  @override
  String get profileSyncFailed =>
      'Du er logget inn, men profilen kunne ikke lastes inn. Prøv igjen.';

  @override
  String get profileSyncPermissionDenied =>
      'Du er logget inn, men Firestore nektet tilgang til profilen din. Sjekk de publiserte sikkerhetsreglene.';

  @override
  String get profileSyncUnavailable =>
      'Du er logget inn, men profillageret er midlertidig utilgjengelig.';

  @override
  String get authErrorKeychain =>
      'Firebase kan ikke bruke nøkkelringen i macOS. Sjekk nøkkelringdeling og Apples kodesignering.';

  @override
  String get changePassword => 'Endre passord';

  @override
  String get newPassword => 'Nytt passord';

  @override
  String get confirmNewPassword => 'Gjenta nytt passord';

  @override
  String get savePassword => 'Lagre passord';

  @override
  String get passwordChanged => 'Passordet er endret.';

  @override
  String get chooseNewPassword => 'Velg et nytt passord';

  @override
  String get invalidPasswordResetLink =>
      'Lenken er ugyldig eller utløpt. Be om en ny på innloggingsskjermen.';

  @override
  String get showPassword => 'Vis passord';

  @override
  String get hidePassword => 'Skjul passord';

  @override
  String get emailAddressConfirmed =>
      'E-postadressen er bekreftet. Gå tilbake til appen og sjekk bekreftelsen, eller logg inn på nytt.';

  @override
  String get emailAddressRestored =>
      'Den opprinnelige e-postadressen er gjenopprettet. Hvis du ikke ba om endringen, må du logge inn på nytt og endre passordet.';

  @override
  String get invalidEmailActionLink =>
      'Lenken er ugyldig eller utløpt. Be om en ny e-post i appen.';

  @override
  String get openNativeApp => 'Logg inn i appen';

  @override
  String get nativeAppReturnHint =>
      'Åpner appen på denne enheten. Hvis den ikke åpnes, kan du åpne den manuelt eller logge inn i nettleseren nedenfor.';

  @override
  String get loginInBrowser => 'Logg inn på nettet';

  @override
  String get german => 'Tysk';

  @override
  String get spanish => 'Spansk';

  @override
  String get portuguese => 'Portugisisk';

  @override
  String get italian => 'Italiensk';

  @override
  String get polish => 'Polsk';

  @override
  String get swedish => 'Svensk';

  @override
  String get danish => 'Dansk';

  @override
  String get norwegian => 'Norsk';

  @override
  String get colorPalette => 'Fargeskjema';

  @override
  String get paletteClassic => 'Klassisk';

  @override
  String get paletteOcean => 'Hav';

  @override
  String get paletteForest => 'Skog';

  @override
  String get paletteLavender => 'Lavendel';

  @override
  String get paletteCoral => 'Korall';

  @override
  String get developmentBuild => 'Utvikling';

  @override
  String get acceptanceBuild => 'Godkjenning';

  @override
  String get localChanges => 'Lokale endringer';

  @override
  String get testPreparation => 'Forberedelser';

  @override
  String get testExpectedResult => 'Forventet resultat';

  @override
  String get testStepsMissing => 'Ingen testtrinn tilgjengelig.';
}
