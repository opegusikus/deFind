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
  String get resultFeedbackDisclosure =>
      'Sua foto e este resultado são enviados ao deFind para melhorar a precisão. Guardados por 3 meses.';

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

  @override
  String get countryAF => 'Afeganistão';

  @override
  String get countryAL => 'Albânia';

  @override
  String get countryDZ => 'Argélia';

  @override
  String get countryAR => 'Argentina';

  @override
  String get countryAM => 'Armênia';

  @override
  String get countryAU => 'Austrália';

  @override
  String get countryAT => 'Áustria';

  @override
  String get countryAZ => 'Azerbaijão';

  @override
  String get countryBY => 'Bielorrússia';

  @override
  String get countryBE => 'Bélgica';

  @override
  String get countryBO => 'Bolívia';

  @override
  String get countryBA => 'Bósnia e Herzegovina';

  @override
  String get countryBR => 'Brasil';

  @override
  String get countryBG => 'Bulgária';

  @override
  String get countryCA => 'Canadá';

  @override
  String get countryCL => 'Chile';

  @override
  String get countryCN => 'China';

  @override
  String get countryCO => 'Colômbia';

  @override
  String get countryHR => 'Croácia';

  @override
  String get countryCZ => 'República Tcheca';

  @override
  String get countryDK => 'Dinamarca';

  @override
  String get countryEC => 'Equador';

  @override
  String get countryEG => 'Egito';

  @override
  String get countryEE => 'Estônia';

  @override
  String get countryET => 'Etiópia';

  @override
  String get countryFI => 'Finlândia';

  @override
  String get countryFR => 'França';

  @override
  String get countryGE => 'Geórgia';

  @override
  String get countryDE => 'Alemanha';

  @override
  String get countryGH => 'Gana';

  @override
  String get countryGR => 'Grécia';

  @override
  String get countryHU => 'Hungria';

  @override
  String get countryIN => 'Índia';

  @override
  String get countryID => 'Indonésia';

  @override
  String get countryIR => 'Irã';

  @override
  String get countryIQ => 'Iraque';

  @override
  String get countryIE => 'Irlanda';

  @override
  String get countryIL => 'Israel';

  @override
  String get countryIT => 'Itália';

  @override
  String get countryJP => 'Japão';

  @override
  String get countryJO => 'Jordânia';

  @override
  String get countryKZ => 'Cazaquistão';

  @override
  String get countryKE => 'Quênia';

  @override
  String get countryLV => 'Letônia';

  @override
  String get countryLT => 'Lituânia';

  @override
  String get countryLU => 'Luxemburgo';

  @override
  String get countryMY => 'Malásia';

  @override
  String get countryMX => 'México';

  @override
  String get countryMD => 'Moldávia';

  @override
  String get countryMA => 'Marrocos';

  @override
  String get countryNL => 'Países Baixos';

  @override
  String get countryNZ => 'Nova Zelândia';

  @override
  String get countryNG => 'Nigéria';

  @override
  String get countryNO => 'Noruega';

  @override
  String get countryPK => 'Paquistão';

  @override
  String get countryPE => 'Peru';

  @override
  String get countryPH => 'Filipinas';

  @override
  String get countryPL => 'Polônia';

  @override
  String get countryPT => 'Portugal';

  @override
  String get countryRO => 'Romênia';

  @override
  String get countryRU => 'Rússia';

  @override
  String get countrySA => 'Arábia Saudita';

  @override
  String get countryRS => 'Sérvia';

  @override
  String get countrySG => 'Singapura';

  @override
  String get countrySK => 'Eslováquia';

  @override
  String get countrySI => 'Eslovênia';

  @override
  String get countryZA => 'África do Sul';

  @override
  String get countryKR => 'Coreia do Sul';

  @override
  String get countryES => 'Espanha';

  @override
  String get countrySE => 'Suécia';

  @override
  String get countryCH => 'Suíça';

  @override
  String get countryTW => 'Taiwan';

  @override
  String get countryTH => 'Tailândia';

  @override
  String get countryTR => 'Turquia';

  @override
  String get countryUA => 'Ucrânia';

  @override
  String get countryAE => 'Emirados Árabes Unidos';

  @override
  String get countryGB => 'Reino Unido';

  @override
  String get countryUS => 'Estados Unidos';

  @override
  String get countryUZ => 'Uzbequistão';

  @override
  String get countryVE => 'Venezuela';

  @override
  String get countryVN => 'Vietnã';
}
