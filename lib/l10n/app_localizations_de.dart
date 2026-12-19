// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get login => 'Anmelden';

  @override
  String get email => 'E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get newAccount => 'Neues Konto';

  @override
  String get createNewAccount => 'Neues Konto erstellen';

  @override
  String get signInWithGoogle => 'Mit Google anmelden';

  @override
  String get googleSignInPreparing => 'Google-Anmeldung wird vorbereitet…';

  @override
  String googleSignInUnavailable(String error) {
    return 'Google-Anmeldung nicht verfügbar: $error';
  }

  @override
  String get register => 'Registrieren';

  @override
  String get confirmPassword => 'Passwort bestätigen';

  @override
  String get createAccount => 'Konto erstellen';

  @override
  String get passwordsDoNotMatch => 'Die Passwörter stimmen nicht überein.';

  @override
  String errorWithDetails(String error) {
    return 'Fehler: $error';
  }

  @override
  String get home => 'Startseite';

  @override
  String get welcome => 'Willkommen';

  @override
  String get noEmail => 'Keine E-Mail-Adresse';

  @override
  String get noName => 'Kein Name';

  @override
  String get noUid => 'Keine Benutzer-ID';

  @override
  String get signOut => 'Abmelden';

  @override
  String get menu => 'Menü';

  @override
  String get profile => 'Profil';

  @override
  String get info => 'Info';

  @override
  String get settings => 'Einstellungen';

  @override
  String get noProfileFound => 'Kein Profil gefunden';

  @override
  String get appLanguage => 'App-Sprache';

  @override
  String get dutch => 'Niederländisch';

  @override
  String get english => 'Englisch';

  @override
  String get french => 'Französisch';

  @override
  String get languageSaveFailed =>
      'Die Sprache konnte nicht gespeichert werden.';

  @override
  String themeValue(String value) {
    return 'Design: $value';
  }

  @override
  String profileCompleteValue(String value) {
    return 'Profil vollständig: $value';
  }

  @override
  String createdAtValue(String value) {
    return 'Erstellt: $value';
  }

  @override
  String lastLoginValue(String value) {
    return 'Letzte Anmeldung: $value';
  }

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get notAvailable => 'Nicht verfügbar';

  @override
  String get theme => 'Design';

  @override
  String get systemTheme => 'System';

  @override
  String get lightTheme => 'Hell';

  @override
  String get darkTheme => 'Dunkel';

  @override
  String versionValue(String value) {
    return 'Version: $value';
  }

  @override
  String branchValue(String value) {
    return 'Branch: $value';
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
    return 'Erstellt am: $value';
  }

  @override
  String platformValue(String value) {
    return 'Plattform: $value';
  }

  @override
  String get forgotPassword => 'Passwort vergessen?';

  @override
  String get resetPassword => 'Passwort zurücksetzen';

  @override
  String get passwordResetInstructions =>
      'Gib deine E-Mail-Adresse ein. Falls ein Konto existiert, erhältst du einen Link zum Zurücksetzen des Passworts.';

  @override
  String get sendResetEmail => 'Link senden';

  @override
  String get passwordResetEmailSent =>
      'Falls ein Konto mit dieser Adresse existiert, wurde ein Link zum Zurücksetzen gesendet.';

  @override
  String get backToLogin => 'Zurück zur Anmeldung';

  @override
  String get enterValidEmail => 'Gib eine gültige E-Mail-Adresse ein.';

  @override
  String get enterPassword => 'Gib dein Passwort ein.';

  @override
  String get passwordMinimumLength => 'Verwende mindestens 6 Zeichen.';

  @override
  String get enterPasswordConfirmation => 'Wiederhole dein Passwort.';

  @override
  String get verifyEmail => 'E-Mail-Adresse bestätigen';

  @override
  String verificationEmailInstructions(String email) {
    return 'Wir haben einen Bestätigungslink an $email gesendet. Öffne den Link und kehre dann zur App zurück.';
  }

  @override
  String get iHaveVerifiedEmail => 'Ich habe meine E-Mail-Adresse bestätigt';

  @override
  String get resendVerificationEmail => 'Bestätigungsmail erneut senden';

  @override
  String get verificationEmailResent =>
      'Die Bestätigungsmail wurde erneut gesendet.';

  @override
  String get emailNotVerifiedYet =>
      'Deine E-Mail-Adresse ist noch nicht bestätigt.';

  @override
  String get signInWithApple => 'Mit Apple anmelden';

  @override
  String get account => 'Konto';

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String get deleteAccountWarning =>
      'Dein Konto und dein Profil werden dauerhaft gelöscht. Das kann nicht rückgängig gemacht werden.';

  @override
  String get currentPassword => 'Aktuelles Passwort';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get deletePermanently => 'Endgültig löschen';

  @override
  String get authErrorInvalidEmail => 'Die E-Mail-Adresse ist ungültig.';

  @override
  String get authErrorInvalidCredential =>
      'E-Mail-Adresse oder Passwort falsch.';

  @override
  String get authErrorEmailAlreadyInUse =>
      'Für diese E-Mail-Adresse gibt es bereits ein Konto.';

  @override
  String get authErrorWeakPassword => 'Wähle ein stärkeres Passwort.';

  @override
  String get authErrorUserDisabled => 'Dieses Konto wurde deaktiviert.';

  @override
  String get authErrorTooManyRequests =>
      'Zu viele Versuche. Versuche es später erneut.';

  @override
  String get authErrorNetwork =>
      'Prüfe deine Internetverbindung und versuche es erneut.';

  @override
  String get authErrorOperationNotAllowed =>
      'Diese Anmeldemethode ist noch nicht verfügbar.';

  @override
  String get authErrorRequiresRecentLogin =>
      'Melde dich für diese sensible Aktion erneut an.';

  @override
  String get authErrorPasswordRequired => 'Gib dein aktuelles Passwort ein.';

  @override
  String get authErrorUnsupportedProvider =>
      'Dieses Konto nutzt eine nicht unterstützte Anmeldemethode.';

  @override
  String get authErrorCancelled => 'Anmeldung abgebrochen.';

  @override
  String get authErrorUnknown =>
      'Authentifizierung fehlgeschlagen. Versuche es erneut.';

  @override
  String get profileSyncFailed =>
      'Du bist angemeldet, aber dein Profil konnte nicht geladen werden. Versuche es erneut.';

  @override
  String get profileSyncPermissionDenied =>
      'Du bist angemeldet, aber Firestore hat den Zugriff auf dein Profil verweigert. Prüfe die veröffentlichten Sicherheitsregeln.';

  @override
  String get profileSyncUnavailable =>
      'Du bist angemeldet, aber der Profilspeicher ist vorübergehend nicht verfügbar.';

  @override
  String get authErrorKeychain =>
      'Firebase kann den macOS-Schlüsselbund nicht nutzen. Prüfe die Schlüsselbundfreigabe und die Apple-Codesignatur.';

  @override
  String get changePassword => 'Passwort ändern';

  @override
  String get newPassword => 'Neues Passwort';

  @override
  String get confirmNewPassword => 'Neues Passwort wiederholen';

  @override
  String get savePassword => 'Passwort speichern';

  @override
  String get passwordChanged => 'Dein Passwort wurde geändert.';

  @override
  String get chooseNewPassword => 'Neues Passwort wählen';

  @override
  String get invalidPasswordResetLink =>
      'Dieser Link ist ungültig oder abgelaufen. Fordere auf der Anmeldeseite einen neuen Link an.';

  @override
  String get showPassword => 'Passwort anzeigen';

  @override
  String get hidePassword => 'Passwort ausblenden';

  @override
  String get emailAddressConfirmed =>
      'Die E-Mail-Adresse wurde bestätigt. Kehre zur App zurück und prüfe die Bestätigung oder melde dich erneut an.';

  @override
  String get emailAddressRestored =>
      'Die ursprüngliche E-Mail-Adresse wurde wiederhergestellt. Falls du die Änderung nicht angefordert hast, melde dich erneut an und ändere dein Passwort.';

  @override
  String get invalidEmailActionLink =>
      'Dieser Link ist ungültig oder abgelaufen. Fordere in der App eine neue E-Mail an.';

  @override
  String get openNativeApp => 'In der App anmelden';

  @override
  String get nativeAppReturnHint =>
      'Öffnet die App auf diesem Gerät. Falls sie sich nicht öffnet, starte sie selbst oder melde dich unten im Browser an.';

  @override
  String get loginInBrowser => 'Im Browser anmelden';

  @override
  String get german => 'Deutsch';

  @override
  String get spanish => 'Spanisch';

  @override
  String get portuguese => 'Portugiesisch';

  @override
  String get italian => 'Italienisch';

  @override
  String get polish => 'Polnisch';

  @override
  String get swedish => 'Schwedisch';

  @override
  String get danish => 'Dänisch';

  @override
  String get norwegian => 'Norwegisch';

  @override
  String get colorPalette => 'Farbschema';

  @override
  String get paletteClassic => 'Klassisch';

  @override
  String get paletteOcean => 'Ozean';

  @override
  String get paletteForest => 'Wald';

  @override
  String get paletteLavender => 'Lavendel';

  @override
  String get paletteCoral => 'Koralle';

  @override
  String get developmentBuild => 'Entwicklung';

  @override
  String get acceptanceBuild => 'Abnahme';

  @override
  String get localChanges => 'Lokale Änderungen';

  @override
  String get testPreparation => 'Vorbereitung';

  @override
  String get testExpectedResult => 'Erwartetes Ergebnis';

  @override
  String get testStepsMissing => 'Keine Testschritte verfügbar.';
}
