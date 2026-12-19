// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get login => 'Zaloguj się';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Hasło';

  @override
  String get newAccount => 'Nowe konto';

  @override
  String get createNewAccount => 'Utwórz nowe konto';

  @override
  String get signInWithGoogle => 'Zaloguj się przez Google';

  @override
  String get googleSignInPreparing => 'Przygotowywanie logowania przez Google…';

  @override
  String googleSignInUnavailable(String error) {
    return 'Logowanie przez Google jest niedostępne: $error';
  }

  @override
  String get register => 'Zarejestruj się';

  @override
  String get confirmPassword => 'Potwierdź hasło';

  @override
  String get createAccount => 'Utwórz konto';

  @override
  String get passwordsDoNotMatch => 'Hasła nie są identyczne.';

  @override
  String errorWithDetails(String error) {
    return 'Wystąpił błąd: $error';
  }

  @override
  String get home => 'Start';

  @override
  String get welcome => 'Witaj';

  @override
  String get noEmail => 'Brak adresu e-mail';

  @override
  String get noName => 'Brak nazwy';

  @override
  String get noUid => 'Brak identyfikatora użytkownika';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get menu => 'Menu';

  @override
  String get profile => 'Profil';

  @override
  String get info => 'O aplikacji';

  @override
  String get settings => 'Ustawienia';

  @override
  String get noProfileFound => 'Nie znaleziono profilu';

  @override
  String get appLanguage => 'Język aplikacji';

  @override
  String get dutch => 'Niderlandzki';

  @override
  String get english => 'Angielski';

  @override
  String get french => 'Francuski';

  @override
  String get languageSaveFailed => 'Nie udało się zapisać języka.';

  @override
  String themeValue(String value) {
    return 'Motyw: $value';
  }

  @override
  String profileCompleteValue(String value) {
    return 'Profil kompletny: $value';
  }

  @override
  String createdAtValue(String value) {
    return 'Utworzono: $value';
  }

  @override
  String lastLoginValue(String value) {
    return 'Ostatnie logowanie: $value';
  }

  @override
  String get yes => 'Tak';

  @override
  String get no => 'Nie';

  @override
  String get notAvailable => 'Brak danych';

  @override
  String get theme => 'Motyw';

  @override
  String get systemTheme => 'Systemowy';

  @override
  String get lightTheme => 'Jasny';

  @override
  String get darkTheme => 'Ciemny';

  @override
  String versionValue(String value) {
    return 'Wersja: $value';
  }

  @override
  String branchValue(String value) {
    return 'Gałąź: $value';
  }

  @override
  String commitValue(String value) {
    return 'Commit: $value';
  }

  @override
  String buildNumberValue(String value) {
    return 'Numer kompilacji: $value';
  }

  @override
  String builtValue(String value) {
    return 'Data kompilacji: $value';
  }

  @override
  String platformValue(String value) {
    return 'Platforma: $value';
  }

  @override
  String get forgotPassword => 'Nie pamiętasz hasła?';

  @override
  String get resetPassword => 'Zresetuj hasło';

  @override
  String get passwordResetInstructions =>
      'Wpisz adres e-mail. Jeśli konto istnieje, otrzymasz link do resetowania hasła.';

  @override
  String get sendResetEmail => 'Wyślij link do resetowania';

  @override
  String get passwordResetEmailSent =>
      'Jeśli istnieje konto z tym adresem e-mail, wysłaliśmy link do resetowania hasła.';

  @override
  String get backToLogin => 'Wróć do logowania';

  @override
  String get enterValidEmail => 'Wpisz poprawny adres e-mail.';

  @override
  String get enterPassword => 'Wpisz hasło.';

  @override
  String get passwordMinimumLength => 'Użyj co najmniej 6 znaków.';

  @override
  String get enterPasswordConfirmation => 'Powtórz hasło.';

  @override
  String get verifyEmail => 'Zweryfikuj adres e-mail';

  @override
  String verificationEmailInstructions(String email) {
    return 'Link weryfikacyjny wysłaliśmy na adres $email. Otwórz link i wróć do aplikacji.';
  }

  @override
  String get iHaveVerifiedEmail => 'Adres e-mail potwierdzony';

  @override
  String get resendVerificationEmail => 'Wyślij ponownie e-mail weryfikacyjny';

  @override
  String get verificationEmailResent =>
      'Wiadomość weryfikacyjna została wysłana ponownie.';

  @override
  String get emailNotVerifiedYet =>
      'Adres e-mail nie został jeszcze zweryfikowany.';

  @override
  String get signInWithApple => 'Zaloguj się przez Apple';

  @override
  String get account => 'Konto';

  @override
  String get deleteAccount => 'Usuń konto';

  @override
  String get deleteAccountWarning =>
      'Twoje konto i profil zostaną trwale usunięte. Tej czynności nie można cofnąć.';

  @override
  String get currentPassword => 'Obecne hasło';

  @override
  String get cancel => 'Anuluj';

  @override
  String get deletePermanently => 'Usuń trwale';

  @override
  String get authErrorInvalidEmail => 'Nieprawidłowy adres e-mail.';

  @override
  String get authErrorInvalidCredential =>
      'Nieprawidłowy adres e-mail lub hasło.';

  @override
  String get authErrorEmailAlreadyInUse =>
      'Konto z tym adresem e-mail już istnieje.';

  @override
  String get authErrorWeakPassword => 'Wybierz silniejsze hasło.';

  @override
  String get authErrorUserDisabled => 'To konto zostało wyłączone.';

  @override
  String get authErrorTooManyRequests =>
      'Zbyt wiele prób. Spróbuj ponownie później.';

  @override
  String get authErrorNetwork =>
      'Sprawdź połączenie z internetem i spróbuj ponownie.';

  @override
  String get authErrorOperationNotAllowed =>
      'Ta metoda logowania nie jest jeszcze dostępna.';

  @override
  String get authErrorRequiresRecentLogin =>
      'Ze względów bezpieczeństwa zaloguj się ponownie, aby wykonać tę czynność.';

  @override
  String get authErrorPasswordRequired => 'Wpisz obecne hasło.';

  @override
  String get authErrorUnsupportedProvider =>
      'To konto używa nieobsługiwanej metody logowania.';

  @override
  String get authErrorCancelled => 'Logowanie anulowano.';

  @override
  String get authErrorUnknown =>
      'Uwierzytelnianie nie powiodło się. Spróbuj ponownie.';

  @override
  String get profileSyncFailed =>
      'Logowanie powiodło się, ale nie udało się wczytać profilu. Spróbuj ponownie.';

  @override
  String get profileSyncPermissionDenied =>
      'Logowanie powiodło się, ale Firestore odmówił dostępu do profilu. Sprawdź wdrożone reguły bezpieczeństwa.';

  @override
  String get profileSyncUnavailable =>
      'Logowanie powiodło się, ale baza profili jest tymczasowo niedostępna.';

  @override
  String get authErrorKeychain =>
      'Firebase nie może użyć pęku kluczy macOS. Sprawdź udostępnianie pęku kluczy i podpisywanie kodu Apple.';

  @override
  String get changePassword => 'Zmień hasło';

  @override
  String get newPassword => 'Nowe hasło';

  @override
  String get confirmNewPassword => 'Powtórz nowe hasło';

  @override
  String get savePassword => 'Zapisz hasło';

  @override
  String get passwordChanged => 'Hasło zostało zmienione.';

  @override
  String get chooseNewPassword => 'Wybierz nowe hasło';

  @override
  String get invalidPasswordResetLink =>
      'Link jest nieprawidłowy lub wygasł. Poproś o nowy na ekranie logowania.';

  @override
  String get showPassword => 'Pokaż hasło';

  @override
  String get hidePassword => 'Ukryj hasło';

  @override
  String get emailAddressConfirmed =>
      'Adres e-mail potwierdzono. Wróć do aplikacji i sprawdź stan weryfikacji lub zaloguj się ponownie.';

  @override
  String get emailAddressRestored =>
      'Przywrócono pierwotny adres e-mail. Jeśli ta zmiana nastąpiła bez Twojej zgody, zaloguj się ponownie i zmień hasło.';

  @override
  String get invalidEmailActionLink =>
      'Link jest nieprawidłowy lub wygasł. Poproś o nową wiadomość w aplikacji.';

  @override
  String get openNativeApp => 'Zaloguj się w aplikacji';

  @override
  String get nativeAppReturnHint =>
      'Otwiera aplikację na tym urządzeniu. Jeśli się nie otworzy, uruchom ją ręcznie lub zaloguj się poniżej w przeglądarce.';

  @override
  String get loginInBrowser => 'Zaloguj się w przeglądarce';

  @override
  String get german => 'Niemiecki';

  @override
  String get spanish => 'Hiszpański';

  @override
  String get portuguese => 'Portugalski';

  @override
  String get italian => 'Włoski';

  @override
  String get polish => 'Polski';

  @override
  String get swedish => 'Szwedzki';

  @override
  String get danish => 'Duński';

  @override
  String get norwegian => 'Norweski';

  @override
  String get colorPalette => 'Kolory';

  @override
  String get paletteClassic => 'Klasyczny';

  @override
  String get paletteOcean => 'Ocean';

  @override
  String get paletteForest => 'Las';

  @override
  String get paletteLavender => 'Lawenda';

  @override
  String get paletteCoral => 'Koral';

  @override
  String get developmentBuild => 'Rozwój';

  @override
  String get acceptanceBuild => 'Akceptacja';

  @override
  String get localChanges => 'Zmiany lokalne';

  @override
  String get testPreparation => 'Przygotowanie';

  @override
  String get testExpectedResult => 'Oczekiwany wynik';

  @override
  String get testStepsMissing => 'Brak kroków testowych.';
}
