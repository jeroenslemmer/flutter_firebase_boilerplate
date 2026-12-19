// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get login => 'Iniciar sessão';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Palavra-passe';

  @override
  String get newAccount => 'Nova conta';

  @override
  String get createNewAccount => 'Criar nova conta';

  @override
  String get signInWithGoogle => 'Iniciar sessão com o Google';

  @override
  String get googleSignInPreparing =>
      'A preparar o início de sessão com o Google…';

  @override
  String googleSignInUnavailable(String error) {
    return 'Início de sessão com o Google indisponível: $error';
  }

  @override
  String get register => 'Registar';

  @override
  String get confirmPassword => 'Confirmar palavra-passe';

  @override
  String get createAccount => 'Criar conta';

  @override
  String get passwordsDoNotMatch => 'As palavras-passe não coincidem.';

  @override
  String errorWithDetails(String error) {
    return 'Ocorreu um erro: $error';
  }

  @override
  String get home => 'Início';

  @override
  String get welcome => 'Boas-vindas';

  @override
  String get noEmail => 'Sem e-mail';

  @override
  String get noName => 'Sem nome';

  @override
  String get noUid => 'Sem ID de utilizador';

  @override
  String get signOut => 'Terminar sessão';

  @override
  String get menu => 'Menu';

  @override
  String get profile => 'Perfil';

  @override
  String get info => 'Sobre';

  @override
  String get settings => 'Definições';

  @override
  String get noProfileFound => 'Perfil não encontrado';

  @override
  String get appLanguage => 'Idioma da aplicação';

  @override
  String get dutch => 'Neerlandês';

  @override
  String get english => 'Inglês';

  @override
  String get french => 'Francês';

  @override
  String get languageSaveFailed => 'Não foi possível guardar o idioma.';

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
    return 'Criação: $value';
  }

  @override
  String lastLoginValue(String value) {
    return 'Último acesso: $value';
  }

  @override
  String get yes => 'Sim';

  @override
  String get no => 'Não';

  @override
  String get notAvailable => 'Indisponível';

  @override
  String get theme => 'Tema';

  @override
  String get systemTheme => 'Sistema';

  @override
  String get lightTheme => 'Claro';

  @override
  String get darkTheme => 'Escuro';

  @override
  String versionValue(String value) {
    return 'Versão: $value';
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
    return 'Número da compilação: $value';
  }

  @override
  String builtValue(String value) {
    return 'Compilação: $value';
  }

  @override
  String platformValue(String value) {
    return 'Plataforma: $value';
  }

  @override
  String get forgotPassword => 'Esqueceu-se da palavra-passe?';

  @override
  String get resetPassword => 'Repor palavra-passe';

  @override
  String get passwordResetInstructions =>
      'Introduza o seu e-mail. Se existir uma conta, receberá uma ligação para repor a palavra-passe.';

  @override
  String get sendResetEmail => 'Enviar ligação de reposição';

  @override
  String get passwordResetEmailSent =>
      'Se existir uma conta com este e-mail, foi enviada uma ligação de reposição.';

  @override
  String get backToLogin => 'Voltar ao início de sessão';

  @override
  String get enterValidEmail => 'Introduza um e-mail válido.';

  @override
  String get enterPassword => 'Introduza a palavra-passe.';

  @override
  String get passwordMinimumLength => 'Use pelo menos 6 carateres.';

  @override
  String get enterPasswordConfirmation => 'Repita a palavra-passe.';

  @override
  String get verifyEmail => 'Verifique o seu e-mail';

  @override
  String verificationEmailInstructions(String email) {
    return 'Enviámos uma ligação de verificação para $email. Abra a ligação e volte à aplicação.';
  }

  @override
  String get iHaveVerifiedEmail => 'Já verifiquei o meu e-mail';

  @override
  String get resendVerificationEmail => 'Reenviar e-mail de verificação';

  @override
  String get verificationEmailResent =>
      'O e-mail de verificação foi reenviado.';

  @override
  String get emailNotVerifiedYet => 'O seu e-mail ainda não foi verificado.';

  @override
  String get signInWithApple => 'Iniciar sessão com a Apple';

  @override
  String get account => 'Conta';

  @override
  String get deleteAccount => 'Eliminar conta';

  @override
  String get deleteAccountWarning =>
      'A sua conta e o seu perfil serão eliminados permanentemente. Esta ação é irreversível.';

  @override
  String get currentPassword => 'Palavra-passe atual';

  @override
  String get cancel => 'Cancelar';

  @override
  String get deletePermanently => 'Eliminar definitivamente';

  @override
  String get authErrorInvalidEmail => 'O e-mail é inválido.';

  @override
  String get authErrorInvalidCredential =>
      'O e-mail ou a palavra-passe estão incorretos.';

  @override
  String get authErrorEmailAlreadyInUse =>
      'Já existe uma conta com este e-mail.';

  @override
  String get authErrorWeakPassword => 'Escolha uma palavra-passe mais segura.';

  @override
  String get authErrorUserDisabled => 'Esta conta foi desativada.';

  @override
  String get authErrorTooManyRequests =>
      'Demasiadas tentativas. Tente mais tarde.';

  @override
  String get authErrorNetwork =>
      'Verifique a ligação à Internet e tente novamente.';

  @override
  String get authErrorOperationNotAllowed =>
      'Este método de início de sessão ainda não está disponível.';

  @override
  String get authErrorRequiresRecentLogin =>
      'Inicie sessão novamente para realizar esta ação sensível.';

  @override
  String get authErrorPasswordRequired => 'Introduza a palavra-passe atual.';

  @override
  String get authErrorUnsupportedProvider =>
      'Esta conta utiliza um método de início de sessão não suportado.';

  @override
  String get authErrorCancelled => 'O início de sessão foi cancelado.';

  @override
  String get authErrorUnknown => 'Falha na autenticação. Tente novamente.';

  @override
  String get profileSyncFailed =>
      'Iniciou sessão, mas não foi possível carregar o perfil. Tente novamente.';

  @override
  String get profileSyncPermissionDenied =>
      'Iniciou sessão, mas o Firestore recusou o acesso ao perfil. Verifique as regras de segurança publicadas.';

  @override
  String get profileSyncUnavailable =>
      'Iniciou sessão, mas o armazenamento de perfis está temporariamente indisponível.';

  @override
  String get authErrorKeychain =>
      'O Firebase não consegue usar o porta-chaves do macOS. Verifique a partilha do porta-chaves e a assinatura de código da Apple.';

  @override
  String get changePassword => 'Alterar palavra-passe';

  @override
  String get newPassword => 'Nova palavra-passe';

  @override
  String get confirmNewPassword => 'Repetir nova palavra-passe';

  @override
  String get savePassword => 'Guardar palavra-passe';

  @override
  String get passwordChanged => 'A palavra-passe foi alterada.';

  @override
  String get chooseNewPassword => 'Escolha uma nova palavra-passe';

  @override
  String get invalidPasswordResetLink =>
      'Esta ligação é inválida ou expirou. Peça uma nova no ecrã de início de sessão.';

  @override
  String get showPassword => 'Mostrar palavra-passe';

  @override
  String get hidePassword => 'Ocultar palavra-passe';

  @override
  String get emailAddressConfirmed =>
      'O e-mail foi confirmado. Volte à aplicação e confirme a verificação ou inicie sessão novamente.';

  @override
  String get emailAddressRestored =>
      'O e-mail original foi reposto. Se não pediu esta alteração, inicie sessão novamente e altere a palavra-passe.';

  @override
  String get invalidEmailActionLink =>
      'Esta ligação é inválida ou expirou. Peça um novo e-mail na aplicação.';

  @override
  String get openNativeApp => 'Iniciar sessão na aplicação';

  @override
  String get nativeAppReturnHint =>
      'Abre a aplicação neste dispositivo. Se não abrir, abra-a manualmente ou inicie sessão abaixo no navegador.';

  @override
  String get loginInBrowser => 'Iniciar sessão na Web';

  @override
  String get german => 'Alemão';

  @override
  String get spanish => 'Espanhol';

  @override
  String get portuguese => 'Português';

  @override
  String get italian => 'Italiano';

  @override
  String get polish => 'Polaco';

  @override
  String get swedish => 'Sueco';

  @override
  String get danish => 'Dinamarquês';

  @override
  String get norwegian => 'Norueguês';

  @override
  String get colorPalette => 'Cores';

  @override
  String get paletteClassic => 'Clássico';

  @override
  String get paletteOcean => 'Oceano';

  @override
  String get paletteForest => 'Floresta';

  @override
  String get paletteLavender => 'Lavanda';

  @override
  String get paletteCoral => 'Coral';

  @override
  String get developmentBuild => 'Desenvolvimento';

  @override
  String get acceptanceBuild => 'Aceitação';

  @override
  String get localChanges => 'Alterações locais';

  @override
  String get testPreparation => 'Preparação';

  @override
  String get testExpectedResult => 'Resultado esperado';

  @override
  String get testStepsMissing => 'Não há etapas de teste disponíveis.';
}
