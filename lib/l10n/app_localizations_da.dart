// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get login => 'Log ind';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Adgangskode';

  @override
  String get newAccount => 'Ny konto';

  @override
  String get createNewAccount => 'Opret en ny konto';

  @override
  String get signInWithGoogle => 'Log ind med Google';

  @override
  String get googleSignInPreparing => 'Forbereder Google-login…';

  @override
  String googleSignInUnavailable(String error) {
    return 'Google-login er ikke tilgængeligt: $error';
  }

  @override
  String get register => 'Registrer dig';

  @override
  String get confirmPassword => 'Bekræft adgangskode';

  @override
  String get createAccount => 'Opret konto';

  @override
  String get passwordsDoNotMatch => 'Adgangskoderne er ikke ens.';

  @override
  String errorWithDetails(String error) {
    return 'Noget gik galt: $error';
  }

  @override
  String get home => 'Hjem';

  @override
  String get welcome => 'Velkommen';

  @override
  String get noEmail => 'Ingen e-mailadresse';

  @override
  String get noName => 'Intet navn';

  @override
  String get noUid => 'Intet bruger-id';

  @override
  String get signOut => 'Log ud';

  @override
  String get menu => 'Menu';

  @override
  String get profile => 'Profil';

  @override
  String get info => 'Om';

  @override
  String get settings => 'Indstillinger';

  @override
  String get noProfileFound => 'Ingen profil fundet';

  @override
  String get appLanguage => 'Appsprog';

  @override
  String get dutch => 'Nederlandsk';

  @override
  String get english => 'Engelsk';

  @override
  String get french => 'Fransk';

  @override
  String get languageSaveFailed => 'Sproget kunne ikke gemmes.';

  @override
  String themeValue(String value) {
    return 'Tema: $value';
  }

  @override
  String profileCompleteValue(String value) {
    return 'Profil udfyldt: $value';
  }

  @override
  String createdAtValue(String value) {
    return 'Oprettet: $value';
  }

  @override
  String lastLoginValue(String value) {
    return 'Sidste login: $value';
  }

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nej';

  @override
  String get notAvailable => 'Ikke tilgængelig';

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
    return 'Version: $value';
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
    return 'Buildnummer: $value';
  }

  @override
  String builtValue(String value) {
    return 'Bygget: $value';
  }

  @override
  String platformValue(String value) {
    return 'Platform: $value';
  }

  @override
  String get forgotPassword => 'Glemt adgangskoden?';

  @override
  String get resetPassword => 'Nulstil adgangskode';

  @override
  String get passwordResetInstructions =>
      'Indtast din e-mailadresse. Hvis der findes en konto, får du et link til at nulstille adgangskoden.';

  @override
  String get sendResetEmail => 'Send link til nulstilling';

  @override
  String get passwordResetEmailSent =>
      'Hvis der findes en konto med denne e-mailadresse, er der sendt et link til nulstilling.';

  @override
  String get backToLogin => 'Tilbage til login';

  @override
  String get enterValidEmail => 'Indtast en gyldig e-mailadresse.';

  @override
  String get enterPassword => 'Indtast din adgangskode.';

  @override
  String get passwordMinimumLength => 'Brug mindst 6 tegn.';

  @override
  String get enterPasswordConfirmation => 'Gentag din adgangskode.';

  @override
  String get verifyEmail => 'Bekræft din e-mailadresse';

  @override
  String verificationEmailInstructions(String email) {
    return 'Vi har sendt et bekræftelseslink til $email. Åbn linket, og vend tilbage til appen.';
  }

  @override
  String get iHaveVerifiedEmail => 'Jeg har bekræftet min e-mailadresse';

  @override
  String get resendVerificationEmail => 'Send bekræftelsesmail igen';

  @override
  String get verificationEmailResent => 'Bekræftelsesmailen er sendt igen.';

  @override
  String get emailNotVerifiedYet =>
      'Din e-mailadresse er endnu ikke bekræftet.';

  @override
  String get signInWithApple => 'Log ind med Apple';

  @override
  String get account => 'Konto';

  @override
  String get deleteAccount => 'Slet konto';

  @override
  String get deleteAccountWarning =>
      'Din konto og profil slettes permanent. Handlingen kan ikke fortrydes.';

  @override
  String get currentPassword => 'Nuværende adgangskode';

  @override
  String get cancel => 'Annuller';

  @override
  String get deletePermanently => 'Slet permanent';

  @override
  String get authErrorInvalidEmail => 'E-mailadressen er ugyldig.';

  @override
  String get authErrorInvalidCredential =>
      'E-mailadressen eller adgangskoden er forkert.';

  @override
  String get authErrorEmailAlreadyInUse =>
      'Der findes allerede en konto med denne e-mailadresse.';

  @override
  String get authErrorWeakPassword => 'Vælg en stærkere adgangskode.';

  @override
  String get authErrorUserDisabled => 'Denne konto er deaktiveret.';

  @override
  String get authErrorTooManyRequests => 'For mange forsøg. Prøv igen senere.';

  @override
  String get authErrorNetwork =>
      'Kontrollér din internetforbindelse, og prøv igen.';

  @override
  String get authErrorOperationNotAllowed =>
      'Denne loginmetode er endnu ikke tilgængelig.';

  @override
  String get authErrorRequiresRecentLogin =>
      'Log ind igen for at udføre denne følsomme handling.';

  @override
  String get authErrorPasswordRequired => 'Indtast din nuværende adgangskode.';

  @override
  String get authErrorUnsupportedProvider =>
      'Kontoen bruger en loginmetode, der ikke understøttes.';

  @override
  String get authErrorCancelled => 'Login blev annulleret.';

  @override
  String get authErrorUnknown => 'Godkendelsen mislykkedes. Prøv igen.';

  @override
  String get profileSyncFailed =>
      'Du er logget ind, men din profil kunne ikke indlæses. Prøv igen.';

  @override
  String get profileSyncPermissionDenied =>
      'Du er logget ind, men Firestore nægtede adgang til din profil. Kontrollér de offentliggjorte sikkerhedsregler.';

  @override
  String get profileSyncUnavailable =>
      'Du er logget ind, men profillageret er midlertidigt utilgængeligt.';

  @override
  String get authErrorKeychain =>
      'Firebase kan ikke bruge macOS-nøgleringen. Kontrollér deling af nøgleringen og Apples kodesignering.';

  @override
  String get changePassword => 'Skift adgangskode';

  @override
  String get newPassword => 'Ny adgangskode';

  @override
  String get confirmNewPassword => 'Gentag ny adgangskode';

  @override
  String get savePassword => 'Gem adgangskode';

  @override
  String get passwordChanged => 'Din adgangskode er ændret.';

  @override
  String get chooseNewPassword => 'Vælg en ny adgangskode';

  @override
  String get invalidPasswordResetLink =>
      'Linket er ugyldigt eller udløbet. Bed om et nyt på loginskærmen.';

  @override
  String get showPassword => 'Vis adgangskode';

  @override
  String get hidePassword => 'Skjul adgangskode';

  @override
  String get emailAddressConfirmed =>
      'E-mailadressen er bekræftet. Vend tilbage til appen, og kontrollér bekræftelsen, eller log ind igen.';

  @override
  String get emailAddressRestored =>
      'Den oprindelige e-mailadresse er gendannet. Hvis du ikke bad om ændringen, skal du logge ind igen og skifte adgangskode.';

  @override
  String get invalidEmailActionLink =>
      'Linket er ugyldigt eller udløbet. Bed om en ny e-mail i appen.';

  @override
  String get openNativeApp => 'Log ind i appen';

  @override
  String get nativeAppReturnHint =>
      'Åbner appen på denne enhed. Hvis den ikke åbner, kan du åbne den manuelt eller logge ind i browseren nedenfor.';

  @override
  String get loginInBrowser => 'Log ind på nettet';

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
  String get colorPalette => 'Farveskema';

  @override
  String get paletteClassic => 'Klassisk';

  @override
  String get paletteOcean => 'Hav';

  @override
  String get paletteForest => 'Skov';

  @override
  String get paletteLavender => 'Lavendel';

  @override
  String get paletteCoral => 'Koral';

  @override
  String get developmentBuild => 'Udvikling';

  @override
  String get acceptanceBuild => 'Accept';

  @override
  String get localChanges => 'Lokale ændringer';

  @override
  String get testPreparation => 'Forberedelse';

  @override
  String get testExpectedResult => 'Forventet resultat';

  @override
  String get testStepsMissing => 'Ingen testtrin tilgængelige.';
}
