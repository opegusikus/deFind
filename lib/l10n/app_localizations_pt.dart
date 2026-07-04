// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String homeTagline(String homeCountry) {
    return 'Escaneie qualquer produto - encontre o equivalente disponível em $homeCountry.';
  }

  @override
  String get homeCameraButton => 'Abrir câmera';

  @override
  String homeScansRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count escaneamentos gratuitos restantes hoje',
      one: '1 escaneamento gratuito restante hoje',
    );
    return '$_temp0';
  }

  @override
  String get homeNoScansRemaining =>
      'Nenhum escaneamento gratuito restante hoje';

  @override
  String get homeCurrentLabel => 'Agora';

  @override
  String get homeHomeLabel => 'Casa';

  @override
  String get homeChangeButton => 'Alterar';

  @override
  String get homeResetScansButton => 'Redefinir limite de escaneamentos';

  @override
  String get homeHistoryButton => 'Histórico';

  @override
  String get historyEmpty => 'Nenhuma verificação ainda';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get onboardingNext => 'Próximo';

  @override
  String get onboardingCancel => 'Cancelar';

  @override
  String get onboardingTermsUpdatedTitle => 'Termos Atualizados';

  @override
  String get onboardingBeforeStartTitle => 'Antes de começar';

  @override
  String get onboardingTermsUpdatedBody =>
      'Nossos documentos foram atualizados. Por favor, revise e aceite-os.';

  @override
  String get onboardingTermsBody =>
      'Por favor, revise os documentos e aceite-os.';

  @override
  String get onboardingIAccept => 'Eu aceito os ';

  @override
  String get onboardingTermsLink => 'Termos de Uso';

  @override
  String get onboardingPrivacyLink => 'Política de Privacidade';

  @override
  String get onboardingWhereAreYou => 'Onde você está agora?';

  @override
  String get onboardingLocationSubtitle =>
      'Informe sua localização atual - tentaremos detectar automaticamente.';

  @override
  String get onboardingCurrentCountry => 'País atual';

  @override
  String get onboardingDetectingLocation => 'Detectando localização…';

  @override
  String get onboardingLocationError =>
      'Não foi possível detectar - insira manualmente';

  @override
  String get onboardingRetry => 'Tentar novamente';

  @override
  String get onboardingStartTyping => 'Comece a digitar…';

  @override
  String get onboardingWhatsYourHome => 'Seu país de origem?';

  @override
  String get onboardingHomeSubtitle =>
      'Encontraremos análogos de produtos disponíveis lá.';

  @override
  String get onboardingHomeCountry => 'Casa';

  @override
  String get cameraPermissionRequired => 'É necessária permissão de câmera.';

  @override
  String get cameraNoCamerasFound =>
      'Nenhuma câmera encontrada neste dispositivo.';

  @override
  String get cameraError => 'Erro';

  @override
  String cameraCouldNotAnalyze(String message) {
    return 'Não foi possível analisar a imagem.\n\n$message';
  }

  @override
  String get cameraCancel => 'Cancelar';

  @override
  String get cameraRetry => 'Tentar novamente';

  @override
  String get cameraPickFromGallery => 'Escolher da galeria';

  @override
  String get cameraQualityBlurry =>
      'Imagem borrada. Segure o telefone firme e tente novamente.';

  @override
  String get cameraQualityTooDark => 'Pouca luz. Vá para um lugar mais claro.';

  @override
  String get cameraQualityTooBright =>
      'Luz excessiva. Evite luz solar direta ou flash.';

  @override
  String get cameraRetakePhoto => 'Tirar nova foto';

  @override
  String get cameraUseAnyway => 'Usar mesmo assim';

  @override
  String get resultNotAProduct =>
      'Isso não parece ser um produto. Tente escanear uma etiqueta ou embalagem.';

  @override
  String get resultTitle => 'Resultado';

  @override
  String get resultAnalyzing => 'Analisando...';

  @override
  String get resultCouldNotAnalyze => 'Não foi possível analisar a imagem';

  @override
  String get resultRetry => 'Tentar novamente';

  @override
  String get resultFieldProduct => 'Produto';

  @override
  String get resultFieldTranslated => 'Tradução';

  @override
  String get resultFieldDescription => 'Descrição';

  @override
  String get resultFieldAnalog => 'Análogo local';

  @override
  String get resultFeedbackCorrect => 'Correto';

  @override
  String get resultFeedbackDontKnow => 'Não sei';

  @override
  String get resultFeedbackWrong => 'Errado';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsAccount => 'Conta';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLogout => 'Sair';

  @override
  String get settingsDeleteAccount => 'Excluir conta';

  @override
  String get deleteAccountTitle => 'Excluir conta';

  @override
  String get deleteAccountBody =>
      'Isso excluirá permanentemente sua conta e todo o histórico de digitalização. Esta ação não pode ser desfeita.';

  @override
  String get deleteAccountPasswordLabel => 'Senha';

  @override
  String get deleteAccountConfirm => 'Excluir';

  @override
  String get langEnglish => 'Inglês';

  @override
  String get langUkrainian => 'Ucraniano';

  @override
  String get langJapanese => 'Japonês';

  @override
  String get langPortuguese => 'Português';

  @override
  String get paywallTitle => 'Limite diário atingido';

  @override
  String get paywallBody =>
      'Você usou todos os 3 escaneamentos gratuitos de hoje.\nVolte amanhã para mais 3, ou atualize para escaneamentos ilimitados.';

  @override
  String get paywallUpgradeButton => 'Atualizar - em breve';

  @override
  String get paywallMaybeLater => 'Talvez depois';

  @override
  String get signInEmailLabel => 'E-mail';

  @override
  String get signInPasswordLabel => 'Senha';

  @override
  String get signInConfirmPasswordLabel => 'Confirmar senha';

  @override
  String get signInForgotPassword => 'Esqueceu a senha?';

  @override
  String get signInButton => 'Entrar';

  @override
  String get signUpButton => 'Criar conta';

  @override
  String get signInOr => 'ou';

  @override
  String get signInWithGoogle => 'Continuar com o Google';

  @override
  String get signInNoAccount => 'Não tem uma conta? Cadastre-se';

  @override
  String get signInHaveAccount => 'Já tem uma conta? Entre';

  @override
  String get signInResetPrompt =>
      'Insira seu e-mail e enviaremos um link de redefinição.';

  @override
  String get signInSendResetLink => 'Enviar link de redefinição';

  @override
  String get signInBackToSignIn => 'Voltar ao login';

  @override
  String get signInFillAllFields => 'Por favor, preencha todos os campos.';

  @override
  String get signInPasswordsDoNotMatch => 'As senhas não coincidem.';

  @override
  String get signInPasswordTooShort =>
      'A senha deve ter pelo menos 6 caracteres.';

  @override
  String get signInSomethingWentWrong =>
      'Algo deu errado. Por favor, tente novamente.';

  @override
  String get signInEnterEmail => 'Insira seu endereço de e-mail.';

  @override
  String get signInResetSent =>
      'Link de redefinição enviado - verifique sua caixa de entrada.';

  @override
  String get signInGoogleFailed =>
      'Falha no login com Google. Por favor, tente novamente.';

  @override
  String get authErrorUserNotFound =>
      'Nenhuma conta encontrada para este e-mail.';

  @override
  String get authErrorWrongPassword => 'Senha incorreta.';

  @override
  String get authErrorInvalidCredential => 'E-mail ou senha incorretos.';

  @override
  String get authErrorEmailAlreadyInUse =>
      'Já existe uma conta para este e-mail.';

  @override
  String get authErrorWeakPassword =>
      'A senha deve ter pelo menos 6 caracteres.';

  @override
  String get authErrorInvalidEmail =>
      'Por favor, insira um endereço de e-mail válido.';

  @override
  String get authErrorTooManyRequests =>
      'Muitas tentativas. Tente novamente mais tarde.';

  @override
  String get authErrorNetworkFailed => 'Verifique sua conexão com a internet.';

  @override
  String get authErrorUnknown => 'Algo deu errado. Por favor, tente novamente.';
}
