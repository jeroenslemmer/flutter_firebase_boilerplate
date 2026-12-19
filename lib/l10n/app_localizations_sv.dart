// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get login => 'Logga in';

  @override
  String get email => 'E-post';

  @override
  String get password => 'Lösenord';

  @override
  String get newAccount => 'Nytt konto';

  @override
  String get createNewAccount => 'Skapa ett nytt konto';

  @override
  String get signInWithGoogle => 'Logga in med Google';

  @override
  String get googleSignInPreparing => 'Förbereder Google-inloggning…';

  @override
  String googleSignInUnavailable(String error) {
    return 'Google-inloggning är inte tillgänglig: $error';
  }

  @override
  String get register => 'Registrera dig';

  @override
  String get confirmPassword => 'Bekräfta lösenord';

  @override
  String get createAccount => 'Skapa konto';

  @override
  String get passwordsDoNotMatch => 'Lösenorden stämmer inte överens.';

  @override
  String errorWithDetails(String error) {
    return 'Något gick fel: $error';
  }

  @override
  String get home => 'Hem';

  @override
  String get welcome => 'Välkommen';

  @override
  String get noEmail => 'Ingen e-postadress';

  @override
  String get noName => 'Inget namn';

  @override
  String get noUid => 'Inget användar-ID';

  @override
  String get signOut => 'Logga ut';

  @override
  String get menu => 'Meny';

  @override
  String get profile => 'Profil';

  @override
  String get info => 'Om';

  @override
  String get settings => 'Inställningar';

  @override
  String get noProfileFound => 'Ingen profil hittades';

  @override
  String get appLanguage => 'Appens språk';

  @override
  String get dutch => 'Nederländska';

  @override
  String get english => 'Engelska';

  @override
  String get french => 'Franska';

  @override
  String get languageSaveFailed => 'Det gick inte att spara språket.';

  @override
  String themeValue(String value) {
    return 'Tema: $value';
  }

  @override
  String profileCompleteValue(String value) {
    return 'Profilen är komplett: $value';
  }

  @override
  String createdAtValue(String value) {
    return 'Skapad: $value';
  }

  @override
  String lastLoginValue(String value) {
    return 'Senaste inloggning: $value';
  }

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nej';

  @override
  String get notAvailable => 'Inte tillgängligt';

  @override
  String get theme => 'Tema';

  @override
  String get systemTheme => 'System';

  @override
  String get lightTheme => 'Ljust';

  @override
  String get darkTheme => 'Mörkt';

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
    return 'Byggnummer: $value';
  }

  @override
  String builtValue(String value) {
    return 'Byggd: $value';
  }

  @override
  String platformValue(String value) {
    return 'Plattform: $value';
  }

  @override
  String get forgotPassword => 'Glömt lösenordet?';

  @override
  String get resetPassword => 'Återställ lösenord';

  @override
  String get passwordResetInstructions =>
      'Ange din e-postadress. Om det finns ett konto får du en länk för att återställa lösenordet.';

  @override
  String get sendResetEmail => 'Skicka återställningslänk';

  @override
  String get passwordResetEmailSent =>
      'Om det finns ett konto med den här e-postadressen har en återställningslänk skickats.';

  @override
  String get backToLogin => 'Tillbaka till inloggningen';

  @override
  String get enterValidEmail => 'Ange en giltig e-postadress.';

  @override
  String get enterPassword => 'Ange ditt lösenord.';

  @override
  String get passwordMinimumLength => 'Använd minst 6 tecken.';

  @override
  String get enterPasswordConfirmation => 'Upprepa lösenordet.';

  @override
  String get verifyEmail => 'Verifiera din e-postadress';

  @override
  String verificationEmailInstructions(String email) {
    return 'Vi har skickat en verifieringslänk till $email. Öppna länken och gå sedan tillbaka till appen.';
  }

  @override
  String get iHaveVerifiedEmail => 'Jag har verifierat min e-postadress';

  @override
  String get resendVerificationEmail => 'Skicka verifieringsmejlet igen';

  @override
  String get verificationEmailResent => 'Verifieringsmejlet har skickats igen.';

  @override
  String get emailNotVerifiedYet =>
      'Din e-postadress har inte verifierats ännu.';

  @override
  String get signInWithApple => 'Logga in med Apple';

  @override
  String get account => 'Konto';

  @override
  String get deleteAccount => 'Ta bort konto';

  @override
  String get deleteAccountWarning =>
      'Ditt konto och din profil tas bort permanent. Det går inte att ångra.';

  @override
  String get currentPassword => 'Nuvarande lösenord';

  @override
  String get cancel => 'Avbryt';

  @override
  String get deletePermanently => 'Ta bort permanent';

  @override
  String get authErrorInvalidEmail => 'E-postadressen är ogiltig.';

  @override
  String get authErrorInvalidCredential =>
      'E-postadressen eller lösenordet är fel.';

  @override
  String get authErrorEmailAlreadyInUse =>
      'Det finns redan ett konto med den här e-postadressen.';

  @override
  String get authErrorWeakPassword => 'Välj ett starkare lösenord.';

  @override
  String get authErrorUserDisabled => 'Kontot har inaktiverats.';

  @override
  String get authErrorTooManyRequests =>
      'För många försök. Försök igen senare.';

  @override
  String get authErrorNetwork =>
      'Kontrollera internetanslutningen och försök igen.';

  @override
  String get authErrorOperationNotAllowed =>
      'Den här inloggningsmetoden är inte tillgänglig ännu.';

  @override
  String get authErrorRequiresRecentLogin =>
      'Logga in igen för att utföra den här känsliga åtgärden.';

  @override
  String get authErrorPasswordRequired => 'Ange ditt nuvarande lösenord.';

  @override
  String get authErrorUnsupportedProvider =>
      'Kontot använder en inloggningsmetod som inte stöds.';

  @override
  String get authErrorCancelled => 'Inloggningen avbröts.';

  @override
  String get authErrorUnknown => 'Autentiseringen misslyckades. Försök igen.';

  @override
  String get profileSyncFailed =>
      'Du är inloggad men profilen kunde inte läsas in. Försök igen.';

  @override
  String get profileSyncPermissionDenied =>
      'Du är inloggad men Firestore nekade åtkomst till din profil. Kontrollera de publicerade säkerhetsreglerna.';

  @override
  String get profileSyncUnavailable =>
      'Du är inloggad men profillagringen är tillfälligt otillgänglig.';

  @override
  String get authErrorKeychain =>
      'Firebase kan inte använda nyckelringen i macOS. Kontrollera nyckelringsdelning och Apples kodsignering.';

  @override
  String get changePassword => 'Ändra lösenord';

  @override
  String get newPassword => 'Nytt lösenord';

  @override
  String get confirmNewPassword => 'Upprepa nytt lösenord';

  @override
  String get savePassword => 'Spara lösenord';

  @override
  String get passwordChanged => 'Lösenordet har ändrats.';

  @override
  String get chooseNewPassword => 'Välj ett nytt lösenord';

  @override
  String get invalidPasswordResetLink =>
      'Länken är ogiltig eller har gått ut. Begär en ny på inloggningsskärmen.';

  @override
  String get showPassword => 'Visa lösenord';

  @override
  String get hidePassword => 'Dölj lösenord';

  @override
  String get emailAddressConfirmed =>
      'E-postadressen har bekräftats. Gå tillbaka till appen och kontrollera verifieringen eller logga in igen.';

  @override
  String get emailAddressRestored =>
      'Den ursprungliga e-postadressen har återställts. Om du inte begärde ändringen ska du logga in igen och ändra lösenordet.';

  @override
  String get invalidEmailActionLink =>
      'Länken är ogiltig eller har gått ut. Begär ett nytt mejl i appen.';

  @override
  String get openNativeApp => 'Logga in i appen';

  @override
  String get nativeAppReturnHint =>
      'Öppnar appen på enheten. Om den inte öppnas kan du öppna den manuellt eller logga in i webbläsaren nedan.';

  @override
  String get loginInBrowser => 'Logga in på webben';

  @override
  String get german => 'Tyska';

  @override
  String get spanish => 'Spanska';

  @override
  String get portuguese => 'Portugisiska';

  @override
  String get italian => 'Italienska';

  @override
  String get polish => 'Polska';

  @override
  String get swedish => 'Svenska';

  @override
  String get danish => 'Danska';

  @override
  String get norwegian => 'Norska';

  @override
  String get colorPalette => 'Färgschema';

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
  String get developmentBuild => 'Utveckling';

  @override
  String get acceptanceBuild => 'Acceptans';

  @override
  String get localChanges => 'Lokala ändringar';

  @override
  String get testPreparation => 'Förberedelser';

  @override
  String get testExpectedResult => 'Förväntat resultat';

  @override
  String get testStepsMissing => 'Inga teststeg tillgängliga.';
}
