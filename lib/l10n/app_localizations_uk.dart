// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String homeTagline(String homeCountry) {
    return 'Сфотографуй будь-який товар і знайди аналог, доступний у $homeCountry.';
  }

  @override
  String get homeCameraButton => 'Відкрити камеру';

  @override
  String homeScansRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилось $count безкоштовних сканувань на сьогодні',
      few: 'Залишилось $count безкоштовних сканування на сьогодні',
      one: 'Залишилось $count безкоштовне сканування на сьогодні',
    );
    return '$_temp0';
  }

  @override
  String get homeNoScansRemaining => 'Безкоштовні скани на сьогодні вичерпано';

  @override
  String get homeCurrentLabel => 'Зараз';

  @override
  String get homeHomeLabel => 'Дім';

  @override
  String get homeChangeButton => 'Змінити';

  @override
  String get homeResetScansButton => 'Reset scan limit';

  @override
  String get homeHistoryButton => 'Історія';

  @override
  String get historyEmpty => 'Поки немає сканувань';

  @override
  String get onboardingContinue => 'Продовжити';

  @override
  String get onboardingNext => 'Далі';

  @override
  String get onboardingCancel => 'Скасувати';

  @override
  String get onboardingTermsUpdatedTitle => 'Оновлення умов';

  @override
  String get onboardingBeforeStartTitle => 'Перед початком';

  @override
  String get onboardingTermsUpdatedBody =>
      'Наші документи були оновлені. Будь ласка, ознайомся та прийми їх.';

  @override
  String get onboardingTermsBody =>
      'Будь ласка, ознайомся з документами та прийми їх.';

  @override
  String get onboardingIAccept => 'Я приймаю ';

  @override
  String get onboardingTermsLink => 'Умови використання';

  @override
  String get onboardingPrivacyLink => 'Політику конфіденційності';

  @override
  String get onboardingWhereAreYou => 'Де ти зараз?';

  @override
  String get onboardingLocationSubtitle =>
      'Підкажи свою поточну локацію - ми спробуємо визначити її автоматично.';

  @override
  String get onboardingCurrentCountry => 'Поточна країна';

  @override
  String get onboardingDetectingLocation => 'Визначаємо місцезнаходження…';

  @override
  String get onboardingLocationError => 'Не вдалось визначити - введіть вручну';

  @override
  String get onboardingRetry => 'Повторити';

  @override
  String get onboardingStartTyping => 'Починайте вводити…';

  @override
  String get onboardingWhatsYourHome => 'Твоя рідна країна?';

  @override
  String get onboardingHomeSubtitle =>
      'Ми знайдемо аналоги товарів, доступні саме там.';

  @override
  String get onboardingHomeCountry => 'Дім';

  @override
  String get cameraPermissionRequired =>
      'Необхідно дозволити доступ до камери.';

  @override
  String get cameraNoCamerasFound => 'На цьому пристрої не знайдено камер.';

  @override
  String get cameraError => 'Помилка';

  @override
  String cameraCouldNotAnalyze(String message) {
    return 'Не вдалося проаналізувати зображення.\n\n$message';
  }

  @override
  String get cameraCancel => 'Скасувати';

  @override
  String get cameraRetry => 'Повторити';

  @override
  String get cameraPickFromGallery => 'Вибрати з галереї';

  @override
  String get cameraQualityBlurry =>
      'Фото розмите. Тримайте телефон нерухомо та повторіть знімок.';

  @override
  String get cameraQualityTooDark =>
      'Недостатнє освітлення. Перейдіть у яскравіше місце.';

  @override
  String get cameraQualityTooBright =>
      'Занадто яскраве світло. Уникайте прямого сонця або спалаху.';

  @override
  String get cameraRetakePhoto => 'Переняти знімок';

  @override
  String get cameraUseAnyway => 'Все одно';

  @override
  String get resultNotAProduct =>
      'Схоже, це не товар. Спробуйте сфотографувати етикетку або упаковку.';

  @override
  String get resultTitle => 'Результат';

  @override
  String get resultAnalyzing => 'Аналізуємо...';

  @override
  String get resultCouldNotAnalyze => 'Не вдалося проаналізувати зображення';

  @override
  String get resultRetry => 'Повторити';

  @override
  String get resultFieldProduct => 'Товар';

  @override
  String get resultFieldTranslated => 'Переклад';

  @override
  String get resultFieldDescription => 'Опис';

  @override
  String get resultFieldAnalog => 'Місцевий аналог';

  @override
  String get resultFeedbackCorrect => 'Правильно';

  @override
  String get resultFeedbackDontKnow => 'Не знаю';

  @override
  String get resultFeedbackWrong => 'Неправильно';

  @override
  String get resultFeedbackDisclosure =>
      'Щоб покращити точність, фото та цей результат надсилаються deFind. Зберігаються 3 місяці.';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get settingsAccount => 'Акаунт';

  @override
  String get settingsLanguage => 'Мова';

  @override
  String get settingsLogout => 'Вийти';

  @override
  String get settingsDeleteAccount => 'Видалити акаунт';

  @override
  String get deleteAccountTitle => 'Видалити акаунт';

  @override
  String get deleteAccountBody =>
      'Ваш акаунт і всю історію сканувань буде видалено назавжди. Цю дію неможливо скасувати.';

  @override
  String get deleteAccountPasswordLabel => 'Пароль';

  @override
  String get deleteAccountConfirm => 'Видалити';

  @override
  String get langEnglish => 'Англійська';

  @override
  String get langUkrainian => 'Українська';

  @override
  String get langJapanese => 'Японська';

  @override
  String get langPortuguese => 'Португальська';

  @override
  String get paywallTitle => 'Денний ліміт вичерпано';

  @override
  String get paywallBody =>
      'Ви використали всі 3 безкоштовні сканування на сьогодні.\nПовертайтесь завтра для ще 3, або оновіть план для безлімітних сканувань.';

  @override
  String get paywallUpgradeButton => 'Оновити - незабаром';

  @override
  String get paywallMaybeLater => 'Може пізніше';

  @override
  String get signInEmailLabel => 'Email';

  @override
  String get signInPasswordLabel => 'Пароль';

  @override
  String get signInConfirmPasswordLabel => 'Підтвердіть пароль';

  @override
  String get signInForgotPassword => 'Забули пароль?';

  @override
  String get signInButton => 'Увійти';

  @override
  String get signUpButton => 'Створити акаунт';

  @override
  String get signInOr => 'або';

  @override
  String get signInWithGoogle => 'Увійти через Google';

  @override
  String get signInNoAccount => 'Немає акаунту? Зареєструватись';

  @override
  String get signInHaveAccount => 'Вже є акаунт? Увійти';

  @override
  String get signInResetPrompt =>
      'Введіть email і ми надішлемо посилання для скидання паролю.';

  @override
  String get signInSendResetLink => 'Надіслати посилання';

  @override
  String get signInBackToSignIn => 'Назад до входу';

  @override
  String get signInFillAllFields => 'Будь ласка, заповніть всі поля.';

  @override
  String get signInPasswordsDoNotMatch => 'Паролі не співпадають.';

  @override
  String get signInPasswordTooShort =>
      'Пароль має містити щонайменше 6 символів.';

  @override
  String get signInSomethingWentWrong => 'Щось пішло не так. Спробуйте ще раз.';

  @override
  String get signInEnterEmail => 'Введіть свою email адресу.';

  @override
  String get signInResetSent => 'Посилання надіслано - перевірте пошту.';

  @override
  String get signInGoogleFailed =>
      'Помилка входу через Google. Спробуйте ще раз.';

  @override
  String get authErrorUserNotFound => 'Акаунт з таким email не знайдено.';

  @override
  String get authErrorWrongPassword => 'Невірний пароль.';

  @override
  String get authErrorInvalidCredential => 'Невірний email або пароль.';

  @override
  String get authErrorEmailAlreadyInUse => 'Акаунт з таким email вже існує.';

  @override
  String get authErrorWeakPassword =>
      'Пароль має містити щонайменше 6 символів.';

  @override
  String get authErrorInvalidEmail => 'Введіть коректний email.';

  @override
  String get authErrorTooManyRequests => 'Забагато спроб. Спробуйте пізніше.';

  @override
  String get authErrorNetworkFailed => 'Перевірте підключення до інтернету.';

  @override
  String get authErrorUnknown => 'Щось пішло не так. Спробуйте ще раз.';

  @override
  String get countryAF => 'Афганістан';

  @override
  String get countryAL => 'Албанія';

  @override
  String get countryDZ => 'Алжир';

  @override
  String get countryAR => 'Аргентина';

  @override
  String get countryAM => 'Вірменія';

  @override
  String get countryAU => 'Австралія';

  @override
  String get countryAT => 'Австрія';

  @override
  String get countryAZ => 'Азербайджан';

  @override
  String get countryBY => 'Білорусь';

  @override
  String get countryBE => 'Бельгія';

  @override
  String get countryBO => 'Болівія';

  @override
  String get countryBA => 'Боснія і Герцеговина';

  @override
  String get countryBR => 'Бразилія';

  @override
  String get countryBG => 'Болгарія';

  @override
  String get countryCA => 'Канада';

  @override
  String get countryCL => 'Чилі';

  @override
  String get countryCN => 'Китай';

  @override
  String get countryCO => 'Колумбія';

  @override
  String get countryHR => 'Хорватія';

  @override
  String get countryCZ => 'Чехія';

  @override
  String get countryDK => 'Данія';

  @override
  String get countryEC => 'Еквадор';

  @override
  String get countryEG => 'Єгипет';

  @override
  String get countryEE => 'Естонія';

  @override
  String get countryET => 'Ефіопія';

  @override
  String get countryFI => 'Фінляндія';

  @override
  String get countryFR => 'Франція';

  @override
  String get countryGE => 'Грузія';

  @override
  String get countryDE => 'Німеччина';

  @override
  String get countryGH => 'Гана';

  @override
  String get countryGR => 'Греція';

  @override
  String get countryHU => 'Угорщина';

  @override
  String get countryIN => 'Індія';

  @override
  String get countryID => 'Індонезія';

  @override
  String get countryIR => 'Іран';

  @override
  String get countryIQ => 'Ірак';

  @override
  String get countryIE => 'Ірландія';

  @override
  String get countryIL => 'Ізраїль';

  @override
  String get countryIT => 'Італія';

  @override
  String get countryJP => 'Японія';

  @override
  String get countryJO => 'Йорданія';

  @override
  String get countryKZ => 'Казахстан';

  @override
  String get countryKE => 'Кенія';

  @override
  String get countryLV => 'Латвія';

  @override
  String get countryLT => 'Литва';

  @override
  String get countryLU => 'Люксембург';

  @override
  String get countryMY => 'Малайзія';

  @override
  String get countryMX => 'Мексика';

  @override
  String get countryMD => 'Молдова';

  @override
  String get countryMA => 'Марокко';

  @override
  String get countryNL => 'Нідерланди';

  @override
  String get countryNZ => 'Нова Зеландія';

  @override
  String get countryNG => 'Нігерія';

  @override
  String get countryNO => 'Норвегія';

  @override
  String get countryPK => 'Пакистан';

  @override
  String get countryPE => 'Перу';

  @override
  String get countryPH => 'Філіппіни';

  @override
  String get countryPL => 'Польща';

  @override
  String get countryPT => 'Португалія';

  @override
  String get countryRO => 'Румунія';

  @override
  String get countryRU => 'Росія';

  @override
  String get countrySA => 'Саудівська Аравія';

  @override
  String get countryRS => 'Сербія';

  @override
  String get countrySG => 'Сінгапур';

  @override
  String get countrySK => 'Словаччина';

  @override
  String get countrySI => 'Словенія';

  @override
  String get countryZA => 'Південна Африка';

  @override
  String get countryKR => 'Південна Корея';

  @override
  String get countryES => 'Іспанія';

  @override
  String get countrySE => 'Швеція';

  @override
  String get countryCH => 'Швейцарія';

  @override
  String get countryTW => 'Тайвань';

  @override
  String get countryTH => 'Таїланд';

  @override
  String get countryTR => 'Туреччина';

  @override
  String get countryUA => 'Україна';

  @override
  String get countryAE => 'Об\'єднані Арабські Емірати';

  @override
  String get countryGB => 'Велика Британія';

  @override
  String get countryUS => 'США';

  @override
  String get countryUZ => 'Узбекистан';

  @override
  String get countryVE => 'Венесуела';

  @override
  String get countryVN => 'В\'єтнам';
}
