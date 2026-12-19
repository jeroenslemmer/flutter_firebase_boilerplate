// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get login => 'Iniciar sesión';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get newAccount => 'Nueva cuenta';

  @override
  String get createNewAccount => 'Crear una cuenta';

  @override
  String get signInWithGoogle => 'Iniciar sesión con Google';

  @override
  String get googleSignInPreparing => 'Preparando el acceso con Google…';

  @override
  String googleSignInUnavailable(String error) {
    return 'Acceso con Google no disponible: $error';
  }

  @override
  String get register => 'Registrarse';

  @override
  String get confirmPassword => 'Confirmar contraseña';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden.';

  @override
  String errorWithDetails(String error) {
    return 'Se ha producido un error: $error';
  }

  @override
  String get home => 'Inicio';

  @override
  String get welcome => 'Te damos la bienvenida';

  @override
  String get noEmail => 'Sin correo electrónico';

  @override
  String get noName => 'Sin nombre';

  @override
  String get noUid => 'Sin ID de usuario';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get menu => 'Menú';

  @override
  String get profile => 'Perfil';

  @override
  String get info => 'Información';

  @override
  String get settings => 'Ajustes';

  @override
  String get noProfileFound => 'No se encontró el perfil';

  @override
  String get appLanguage => 'Idioma de la app';

  @override
  String get dutch => 'Neerlandés';

  @override
  String get english => 'Inglés';

  @override
  String get french => 'Francés';

  @override
  String get languageSaveFailed => 'No se pudo guardar el idioma.';

  @override
  String themeValue(String value) {
    return 'Tema: $value';
  }

  @override
  String profileCompleteValue(String value) {
    return 'Perfil completo: $value';
  }

  @override
  String createdAtValue(String value) {
    return 'Creación: $value';
  }

  @override
  String lastLoginValue(String value) {
    return 'Último acceso: $value';
  }

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get notAvailable => 'No disponible';

  @override
  String get theme => 'Tema';

  @override
  String get systemTheme => 'Sistema';

  @override
  String get lightTheme => 'Claro';

  @override
  String get darkTheme => 'Oscuro';

  @override
  String versionValue(String value) {
    return 'Versión: $value';
  }

  @override
  String branchValue(String value) {
    return 'Rama: $value';
  }

  @override
  String commitValue(String value) {
    return 'Commit: $value';
  }

  @override
  String buildNumberValue(String value) {
    return 'Número de compilación: $value';
  }

  @override
  String builtValue(String value) {
    return 'Compilación: $value';
  }

  @override
  String platformValue(String value) {
    return 'Plataforma: $value';
  }

  @override
  String get forgotPassword => '¿Olvidaste la contraseña?';

  @override
  String get resetPassword => 'Restablecer contraseña';

  @override
  String get passwordResetInstructions =>
      'Introduce tu correo electrónico. Si existe una cuenta, recibirás un enlace para restablecer la contraseña.';

  @override
  String get sendResetEmail => 'Enviar enlace';

  @override
  String get passwordResetEmailSent =>
      'Si existe una cuenta con ese correo, se ha enviado un enlace para restablecer la contraseña.';

  @override
  String get backToLogin => 'Volver al inicio de sesión';

  @override
  String get enterValidEmail => 'Introduce un correo válido.';

  @override
  String get enterPassword => 'Introduce tu contraseña.';

  @override
  String get passwordMinimumLength => 'Usa al menos 6 caracteres.';

  @override
  String get enterPasswordConfirmation => 'Repite tu contraseña.';

  @override
  String get verifyEmail => 'Verifica tu correo';

  @override
  String verificationEmailInstructions(String email) {
    return 'Hemos enviado un enlace de verificación a $email. Ábrelo y vuelve a la app.';
  }

  @override
  String get iHaveVerifiedEmail => 'Ya he verificado mi correo';

  @override
  String get resendVerificationEmail => 'Reenviar correo de verificación';

  @override
  String get verificationEmailResent =>
      'Se ha reenviado el correo de verificación.';

  @override
  String get emailNotVerifiedYet => 'Tu correo aún no está verificado.';

  @override
  String get signInWithApple => 'Iniciar sesión con Apple';

  @override
  String get account => 'Cuenta';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get deleteAccountWarning =>
      'Tu cuenta y tu perfil se eliminarán permanentemente. Esta acción no se puede deshacer.';

  @override
  String get currentPassword => 'Contraseña actual';

  @override
  String get cancel => 'Cancelar';

  @override
  String get deletePermanently => 'Eliminar definitivamente';

  @override
  String get authErrorInvalidEmail => 'El correo no es válido.';

  @override
  String get authErrorInvalidCredential =>
      'El correo o la contraseña son incorrectos.';

  @override
  String get authErrorEmailAlreadyInUse =>
      'Ya existe una cuenta con ese correo.';

  @override
  String get authErrorWeakPassword => 'Elige una contraseña más segura.';

  @override
  String get authErrorUserDisabled => 'Esta cuenta está desactivada.';

  @override
  String get authErrorTooManyRequests =>
      'Demasiados intentos. Vuelve a intentarlo más tarde.';

  @override
  String get authErrorNetwork =>
      'Comprueba tu conexión a Internet e inténtalo de nuevo.';

  @override
  String get authErrorOperationNotAllowed =>
      'Este método de acceso aún no está disponible.';

  @override
  String get authErrorRequiresRecentLogin =>
      'Vuelve a iniciar sesión para realizar esta acción sensible.';

  @override
  String get authErrorPasswordRequired => 'Introduce tu contraseña actual.';

  @override
  String get authErrorUnsupportedProvider =>
      'Esta cuenta usa un método de acceso no compatible.';

  @override
  String get authErrorCancelled => 'Se canceló el inicio de sesión.';

  @override
  String get authErrorUnknown => 'Error de autenticación. Inténtalo de nuevo.';

  @override
  String get profileSyncFailed =>
      'Has iniciado sesión, pero no se pudo cargar tu perfil. Inténtalo de nuevo.';

  @override
  String get profileSyncPermissionDenied =>
      'Has iniciado sesión, pero Firestore ha denegado el acceso a tu perfil. Comprueba las reglas de seguridad publicadas.';

  @override
  String get profileSyncUnavailable =>
      'Has iniciado sesión, pero el almacenamiento de perfiles no está disponible temporalmente.';

  @override
  String get authErrorKeychain =>
      'Firebase no puede usar el llavero de macOS. Comprueba el uso compartido del llavero y la firma de código de Apple.';

  @override
  String get changePassword => 'Cambiar contraseña';

  @override
  String get newPassword => 'Nueva contraseña';

  @override
  String get confirmNewPassword => 'Repetir nueva contraseña';

  @override
  String get savePassword => 'Guardar contraseña';

  @override
  String get passwordChanged => 'Se ha cambiado tu contraseña.';

  @override
  String get chooseNewPassword => 'Elige una nueva contraseña';

  @override
  String get invalidPasswordResetLink =>
      'Este enlace no es válido o ha caducado. Solicita otro en la pantalla de inicio de sesión.';

  @override
  String get showPassword => 'Mostrar contraseña';

  @override
  String get hidePassword => 'Ocultar contraseña';

  @override
  String get emailAddressConfirmed =>
      'Correo confirmado. Vuelve a la app y comprueba la verificación o inicia sesión de nuevo.';

  @override
  String get emailAddressRestored =>
      'Se ha restaurado el correo original. Si no solicitaste el cambio, vuelve a iniciar sesión y cambia la contraseña.';

  @override
  String get invalidEmailActionLink =>
      'Este enlace no es válido o ha caducado. Solicita otro correo en la app.';

  @override
  String get openNativeApp => 'Iniciar sesión en la app';

  @override
  String get nativeAppReturnHint =>
      'Abre la app en este dispositivo. Si no se abre, ábrela manualmente o inicia sesión abajo en el navegador.';

  @override
  String get loginInBrowser => 'Iniciar sesión en la web';

  @override
  String get german => 'Alemán';

  @override
  String get spanish => 'Español';

  @override
  String get portuguese => 'Portugués';

  @override
  String get italian => 'Italiano';

  @override
  String get polish => 'Polaco';

  @override
  String get swedish => 'Sueco';

  @override
  String get danish => 'Danés';

  @override
  String get norwegian => 'Noruego';

  @override
  String get colorPalette => 'Colores';

  @override
  String get paletteClassic => 'Clásico';

  @override
  String get paletteOcean => 'Océano';

  @override
  String get paletteForest => 'Bosque';

  @override
  String get paletteLavender => 'Lavanda';

  @override
  String get paletteCoral => 'Coral';

  @override
  String get developmentBuild => 'Desarrollo';

  @override
  String get acceptanceBuild => 'Aceptación';

  @override
  String get localChanges => 'Cambios locales';

  @override
  String get testPreparation => 'Preparación';

  @override
  String get testExpectedResult => 'Resultado esperado';

  @override
  String get testStepsMissing => 'No hay pasos de prueba disponibles.';
}
