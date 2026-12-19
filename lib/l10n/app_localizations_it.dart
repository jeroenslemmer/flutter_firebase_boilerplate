// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get login => 'Accedi';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Password';

  @override
  String get newAccount => 'Nuovo account';

  @override
  String get createNewAccount => 'Crea un nuovo account';

  @override
  String get signInWithGoogle => 'Accedi con Google';

  @override
  String get googleSignInPreparing => 'Preparazione accesso con Google…';

  @override
  String googleSignInUnavailable(String error) {
    return 'Accesso con Google non disponibile: $error';
  }

  @override
  String get register => 'Registrati';

  @override
  String get confirmPassword => 'Conferma password';

  @override
  String get createAccount => 'Crea account';

  @override
  String get passwordsDoNotMatch => 'Le password non coincidono.';

  @override
  String errorWithDetails(String error) {
    return 'Si è verificato un errore: $error';
  }

  @override
  String get home => 'Home';

  @override
  String get welcome => 'Benvenuto';

  @override
  String get noEmail => 'Nessuna e-mail';

  @override
  String get noName => 'Nessun nome';

  @override
  String get noUid => 'Nessun ID utente';

  @override
  String get signOut => 'Esci';

  @override
  String get menu => 'Menu';

  @override
  String get profile => 'Profilo';

  @override
  String get info => 'Informazioni';

  @override
  String get settings => 'Impostazioni';

  @override
  String get noProfileFound => 'Profilo non trovato';

  @override
  String get appLanguage => 'Lingua dell’app';

  @override
  String get dutch => 'Olandese';

  @override
  String get english => 'Inglese';

  @override
  String get french => 'Francese';

  @override
  String get languageSaveFailed => 'Impossibile salvare la lingua.';

  @override
  String themeValue(String value) {
    return 'Tema: $value';
  }

  @override
  String profileCompleteValue(String value) {
    return 'Profilo completo: $value';
  }

  @override
  String createdAtValue(String value) {
    return 'Creazione: $value';
  }

  @override
  String lastLoginValue(String value) {
    return 'Ultimo accesso: $value';
  }

  @override
  String get yes => 'Sì';

  @override
  String get no => 'No';

  @override
  String get notAvailable => 'Non disponibile';

  @override
  String get theme => 'Tema';

  @override
  String get systemTheme => 'Sistema';

  @override
  String get lightTheme => 'Chiaro';

  @override
  String get darkTheme => 'Scuro';

  @override
  String versionValue(String value) {
    return 'Versione: $value';
  }

  @override
  String branchValue(String value) {
    return 'Ramo: $value';
  }

  @override
  String commitValue(String value) {
    return 'Commit: $value';
  }

  @override
  String buildNumberValue(String value) {
    return 'Numero build: $value';
  }

  @override
  String builtValue(String value) {
    return 'Build: $value';
  }

  @override
  String platformValue(String value) {
    return 'Piattaforma: $value';
  }

  @override
  String get forgotPassword => 'Password dimenticata?';

  @override
  String get resetPassword => 'Reimposta password';

  @override
  String get passwordResetInstructions =>
      'Inserisci il tuo indirizzo e-mail. Se esiste un account, riceverai un link per reimpostare la password.';

  @override
  String get sendResetEmail => 'Invia link di reimpostazione';

  @override
  String get passwordResetEmailSent =>
      'Se esiste un account con questa e-mail, è stato inviato un link per reimpostare la password.';

  @override
  String get backToLogin => 'Torna all’accesso';

  @override
  String get enterValidEmail => 'Inserisci un indirizzo e-mail valido.';

  @override
  String get enterPassword => 'Inserisci la password.';

  @override
  String get passwordMinimumLength => 'Usa almeno 6 caratteri.';

  @override
  String get enterPasswordConfirmation => 'Ripeti la password.';

  @override
  String get verifyEmail => 'Verifica la tua e-mail';

  @override
  String verificationEmailInstructions(String email) {
    return 'Abbiamo inviato un link di verifica a $email. Aprilo e torna nell’app.';
  }

  @override
  String get iHaveVerifiedEmail => 'Ho verificato la mia e-mail';

  @override
  String get resendVerificationEmail => 'Invia di nuovo l’e-mail di verifica';

  @override
  String get verificationEmailResent =>
      'L’e-mail di verifica è stata inviata di nuovo.';

  @override
  String get emailNotVerifiedYet => 'La tua e-mail non è ancora verificata.';

  @override
  String get signInWithApple => 'Accedi con Apple';

  @override
  String get account => 'Account';

  @override
  String get deleteAccount => 'Elimina account';

  @override
  String get deleteAccountWarning =>
      'Il tuo account e il tuo profilo verranno eliminati definitivamente. L’operazione è irreversibile.';

  @override
  String get currentPassword => 'Password attuale';

  @override
  String get cancel => 'Annulla';

  @override
  String get deletePermanently => 'Elimina definitivamente';

  @override
  String get authErrorInvalidEmail => 'L’indirizzo e-mail non è valido.';

  @override
  String get authErrorInvalidCredential => 'E-mail o password errata.';

  @override
  String get authErrorEmailAlreadyInUse =>
      'Esiste già un account con questa e-mail.';

  @override
  String get authErrorWeakPassword => 'Scegli una password più sicura.';

  @override
  String get authErrorUserDisabled => 'Questo account è stato disattivato.';

  @override
  String get authErrorTooManyRequests => 'Troppi tentativi. Riprova più tardi.';

  @override
  String get authErrorNetwork =>
      'Controlla la connessione a Internet e riprova.';

  @override
  String get authErrorOperationNotAllowed =>
      'Questo metodo di accesso non è ancora disponibile.';

  @override
  String get authErrorRequiresRecentLogin =>
      'Accedi di nuovo per eseguire questa operazione sensibile.';

  @override
  String get authErrorPasswordRequired => 'Inserisci la password attuale.';

  @override
  String get authErrorUnsupportedProvider =>
      'Questo account usa un metodo di accesso non supportato.';

  @override
  String get authErrorCancelled => 'Accesso annullato.';

  @override
  String get authErrorUnknown => 'Autenticazione non riuscita. Riprova.';

  @override
  String get profileSyncFailed =>
      'Hai effettuato l’accesso, ma non è stato possibile caricare il profilo. Riprova.';

  @override
  String get profileSyncPermissionDenied =>
      'Hai effettuato l’accesso, ma Firestore ha negato l’accesso al profilo. Controlla le regole di sicurezza pubblicate.';

  @override
  String get profileSyncUnavailable =>
      'Hai effettuato l’accesso, ma l’archivio dei profili è temporaneamente indisponibile.';

  @override
  String get authErrorKeychain =>
      'Firebase non può usare il portachiavi di macOS. Controlla la condivisione del portachiavi e la firma del codice Apple.';

  @override
  String get changePassword => 'Cambia password';

  @override
  String get newPassword => 'Nuova password';

  @override
  String get confirmNewPassword => 'Ripeti nuova password';

  @override
  String get savePassword => 'Salva password';

  @override
  String get passwordChanged => 'La password è stata modificata.';

  @override
  String get chooseNewPassword => 'Scegli una nuova password';

  @override
  String get invalidPasswordResetLink =>
      'Questo link non è valido o è scaduto. Richiedine un altro nella schermata di accesso.';

  @override
  String get showPassword => 'Mostra password';

  @override
  String get hidePassword => 'Nascondi password';

  @override
  String get emailAddressConfirmed =>
      'L’e-mail è stata confermata. Torna nell’app e controlla la verifica o accedi di nuovo.';

  @override
  String get emailAddressRestored =>
      'L’indirizzo e-mail originale è stato ripristinato. Se non hai richiesto la modifica, accedi di nuovo e cambia la password.';

  @override
  String get invalidEmailActionLink =>
      'Questo link non è valido o è scaduto. Richiedi una nuova e-mail nell’app.';

  @override
  String get openNativeApp => 'Accedi nell’app';

  @override
  String get nativeAppReturnHint =>
      'Apre l’app su questo dispositivo. Se non si apre, aprila manualmente o accedi qui sotto nel browser.';

  @override
  String get loginInBrowser => 'Accedi sul web';

  @override
  String get german => 'Tedesco';

  @override
  String get spanish => 'Spagnolo';

  @override
  String get portuguese => 'Portoghese';

  @override
  String get italian => 'Italiano';

  @override
  String get polish => 'Polacco';

  @override
  String get swedish => 'Svedese';

  @override
  String get danish => 'Danese';

  @override
  String get norwegian => 'Norvegese';

  @override
  String get colorPalette => 'Colori';

  @override
  String get paletteClassic => 'Classico';

  @override
  String get paletteOcean => 'Oceano';

  @override
  String get paletteForest => 'Foresta';

  @override
  String get paletteLavender => 'Lavanda';

  @override
  String get paletteCoral => 'Corallo';

  @override
  String get developmentBuild => 'Sviluppo';

  @override
  String get acceptanceBuild => 'Accettazione';

  @override
  String get localChanges => 'Modifiche locali';

  @override
  String get testPreparation => 'Preparazione';

  @override
  String get testExpectedResult => 'Risultato atteso';

  @override
  String get testStepsMissing => 'Nessun passaggio di prova disponibile.';
}
