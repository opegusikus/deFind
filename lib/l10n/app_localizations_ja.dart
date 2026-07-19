// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String homeTagline(String homeCountry) {
    return '商品をスキャンし、$homeCountryで手に入る代替品を見つけよう。';
  }

  @override
  String get homeCameraButton => 'カメラを開く';

  @override
  String homeScansRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '本日残り$count回の無料スキャン',
    );
    return '$_temp0';
  }

  @override
  String get homeNoScansRemaining => '本日の無料スキャンはなくなりました';

  @override
  String get homeCurrentLabel => '現在地';

  @override
  String get homeHomeLabel => 'ホーム';

  @override
  String get homeChangeButton => '変更';

  @override
  String get homeResetScansButton => 'スキャン制限をリセット';

  @override
  String get homeHistoryButton => '履歴';

  @override
  String get historyEmpty => 'まだスキャンはありません';

  @override
  String get onboardingContinue => '続ける';

  @override
  String get onboardingNext => '次へ';

  @override
  String get onboardingCancel => 'キャンセル';

  @override
  String get onboardingTermsUpdatedTitle => '規約の更新';

  @override
  String get onboardingBeforeStartTitle => '始める前に';

  @override
  String get onboardingTermsUpdatedBody => 'ドキュメントが更新されました。内容を確認して同意してください。';

  @override
  String get onboardingTermsBody => 'ドキュメントを確認して同意してください。';

  @override
  String get onboardingIAccept => '同意する: ';

  @override
  String get onboardingTermsLink => '利用規約';

  @override
  String get onboardingPrivacyLink => 'プライバシーポリシー';

  @override
  String get onboardingWhereAreYou => '今どこにいますか？';

  @override
  String get onboardingLocationSubtitle => '現在地を教えてください - 自動で検出を試みます。';

  @override
  String get onboardingCurrentCountry => '現在の国';

  @override
  String get onboardingDetectingLocation => '位置情報を取得中…';

  @override
  String get onboardingLocationError => '検出できませんでした - 手動で入力してください';

  @override
  String get onboardingRetry => '再試行';

  @override
  String get onboardingStartTyping => '入力してください…';

  @override
  String get onboardingWhatsYourHome => '母国はどこですか？';

  @override
  String get onboardingHomeSubtitle => 'そこで手に入る代替品を見つけます。';

  @override
  String get onboardingHomeCountry => '母国';

  @override
  String get cameraPermissionRequired => 'カメラへのアクセスが必要です。';

  @override
  String get cameraNoCamerasFound => 'このデバイスにカメラが見つかりません。';

  @override
  String get cameraError => 'エラー';

  @override
  String cameraCouldNotAnalyze(String message) {
    return '画像を分析できませんでした。\n\n$message';
  }

  @override
  String get cameraCancel => 'キャンセル';

  @override
  String get cameraRetry => '再試行';

  @override
  String get cameraPickFromGallery => 'ギャラリーから選ぶ';

  @override
  String get cameraQualityBlurry => '画像がぼやけています。スマホを安定させて撮り直してください。';

  @override
  String get cameraQualityTooDark => '光が足りません。明るい場所に移動してください。';

  @override
  String get cameraQualityTooBright => '光が強すぎます。直射日光やフラッシュを避けてください。';

  @override
  String get cameraRetakePhoto => '撮り直す';

  @override
  String get cameraUseAnyway => 'そのまま使う';

  @override
  String get resultNotAProduct => 'これは商品ではないようです。ラベルや包装をスキャンしてみてください。';

  @override
  String get resultTitle => '結果';

  @override
  String get resultAnalyzing => '分析中...';

  @override
  String get resultCouldNotAnalyze => '画像を分析できませんでした';

  @override
  String get resultRetry => '再試行';

  @override
  String get resultFieldProduct => '商品';

  @override
  String get resultFieldTranslated => '翻訳';

  @override
  String get resultFieldDescription => '説明';

  @override
  String get resultFieldAnalog => '現地の代替品';

  @override
  String get resultFeedbackCorrect => '正しい';

  @override
  String get resultFeedbackDontKnow => 'わからない';

  @override
  String get resultFeedbackWrong => '間違い';

  @override
  String get resultFeedbackDisclosure =>
      '精度向上のため、写真とこの結果はdeFindに送信されます（3か月間保存）。';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsAccount => 'アカウント';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLogout => 'ログアウト';

  @override
  String get settingsDeleteAccount => 'アカウント削除';

  @override
  String get deleteAccountTitle => 'アカウント削除';

  @override
  String get deleteAccountBody => 'アカウントとすべてのスキャン履歴が完全に削除されます。この操作は取り消せません。';

  @override
  String get deleteAccountPasswordLabel => 'パスワード';

  @override
  String get deleteAccountConfirm => '削除';

  @override
  String get langEnglish => '英語';

  @override
  String get langUkrainian => 'ウクライナ語';

  @override
  String get langJapanese => '日本語';

  @override
  String get langPortuguese => 'ポルトガル語';

  @override
  String get paywallTitle => '本日の上限に達しました';

  @override
  String get paywallBody =>
      '本日の無料スキャン3回をすべて使い切りました。\n明日また3回使えます。または無制限プランにアップグレードしてください。';

  @override
  String get paywallUpgradeButton => 'アップグレード - 近日公開';

  @override
  String get paywallMaybeLater => '後で';

  @override
  String get signInEmailLabel => 'メールアドレス';

  @override
  String get signInPasswordLabel => 'パスワード';

  @override
  String get signInConfirmPasswordLabel => 'パスワードの確認';

  @override
  String get signInForgotPassword => 'パスワードを忘れましたか？';

  @override
  String get signInButton => 'ログイン';

  @override
  String get signUpButton => 'アカウントを作成';

  @override
  String get signInOr => 'または';

  @override
  String get signInWithGoogle => 'Googleで続ける';

  @override
  String get signInNoAccount => 'アカウントをお持ちでない方は登録';

  @override
  String get signInHaveAccount => 'すでにアカウントをお持ちの方はログイン';

  @override
  String get signInResetPrompt => 'メールアドレスを入力すると、リセットリンクをお送りします。';

  @override
  String get signInSendResetLink => 'リセットリンクを送る';

  @override
  String get signInBackToSignIn => 'ログインに戻る';

  @override
  String get signInFillAllFields => 'すべての項目を入力してください。';

  @override
  String get signInPasswordsDoNotMatch => 'パスワードが一致しません。';

  @override
  String get signInPasswordTooShort => 'パスワードは6文字以上で入力してください。';

  @override
  String get signInSomethingWentWrong => 'エラーが発生しました。もう一度お試しください。';

  @override
  String get signInEnterEmail => 'メールアドレスを入力してください。';

  @override
  String get signInResetSent => 'リセットリンクを送信しました - メールをご確認ください。';

  @override
  String get signInGoogleFailed => 'Googleログインに失敗しました。もう一度お試しください。';

  @override
  String get authErrorUserNotFound => 'このメールアドレスのアカウントが見つかりません。';

  @override
  String get authErrorWrongPassword => 'パスワードが正しくありません。';

  @override
  String get authErrorInvalidCredential => 'メールアドレスまたはパスワードが正しくありません。';

  @override
  String get authErrorEmailAlreadyInUse => 'このメールアドレスはすでに使用されています。';

  @override
  String get authErrorWeakPassword => 'パスワードは6文字以上で入力してください。';

  @override
  String get authErrorInvalidEmail => '有効なメールアドレスを入力してください。';

  @override
  String get authErrorTooManyRequests => '試行回数が多すぎます。後でもう一度お試しください。';

  @override
  String get authErrorNetworkFailed => 'インターネット接続を確認してください。';

  @override
  String get authErrorUnknown => 'エラーが発生しました。もう一度お試しください。';

  @override
  String get countryAF => 'アフガニスタン';

  @override
  String get countryAL => 'アルバニア';

  @override
  String get countryDZ => 'アルジェリア';

  @override
  String get countryAR => 'アルゼンチン';

  @override
  String get countryAM => 'アルメニア';

  @override
  String get countryAU => 'オーストラリア';

  @override
  String get countryAT => 'オーストリア';

  @override
  String get countryAZ => 'アゼルバイジャン';

  @override
  String get countryBY => 'ベラルーシ';

  @override
  String get countryBE => 'ベルギー';

  @override
  String get countryBO => 'ボリビア';

  @override
  String get countryBA => 'ボスニア・ヘルツェゴビナ';

  @override
  String get countryBR => 'ブラジル';

  @override
  String get countryBG => 'ブルガリア';

  @override
  String get countryCA => 'カナダ';

  @override
  String get countryCL => 'チリ';

  @override
  String get countryCN => '中国';

  @override
  String get countryCO => 'コロンビア';

  @override
  String get countryHR => 'クロアチア';

  @override
  String get countryCZ => 'チェコ';

  @override
  String get countryDK => 'デンマーク';

  @override
  String get countryEC => 'エクアドル';

  @override
  String get countryEG => 'エジプト';

  @override
  String get countryEE => 'エストニア';

  @override
  String get countryET => 'エチオピア';

  @override
  String get countryFI => 'フィンランド';

  @override
  String get countryFR => 'フランス';

  @override
  String get countryGE => 'ジョージア';

  @override
  String get countryDE => 'ドイツ';

  @override
  String get countryGH => 'ガーナ';

  @override
  String get countryGR => 'ギリシャ';

  @override
  String get countryHU => 'ハンガリー';

  @override
  String get countryIN => 'インド';

  @override
  String get countryID => 'インドネシア';

  @override
  String get countryIR => 'イラン';

  @override
  String get countryIQ => 'イラク';

  @override
  String get countryIE => 'アイルランド';

  @override
  String get countryIL => 'イスラエル';

  @override
  String get countryIT => 'イタリア';

  @override
  String get countryJP => '日本';

  @override
  String get countryJO => 'ヨルダン';

  @override
  String get countryKZ => 'カザフスタン';

  @override
  String get countryKE => 'ケニア';

  @override
  String get countryLV => 'ラトビア';

  @override
  String get countryLT => 'リトアニア';

  @override
  String get countryLU => 'ルクセンブルク';

  @override
  String get countryMY => 'マレーシア';

  @override
  String get countryMX => 'メキシコ';

  @override
  String get countryMD => 'モルドバ';

  @override
  String get countryMA => 'モロッコ';

  @override
  String get countryNL => 'オランダ';

  @override
  String get countryNZ => 'ニュージーランド';

  @override
  String get countryNG => 'ナイジェリア';

  @override
  String get countryNO => 'ノルウェー';

  @override
  String get countryPK => 'パキスタン';

  @override
  String get countryPE => 'ペルー';

  @override
  String get countryPH => 'フィリピン';

  @override
  String get countryPL => 'ポーランド';

  @override
  String get countryPT => 'ポルトガル';

  @override
  String get countryRO => 'ルーマニア';

  @override
  String get countryRU => 'ロシア';

  @override
  String get countrySA => 'サウジアラビア';

  @override
  String get countryRS => 'セルビア';

  @override
  String get countrySG => 'シンガポール';

  @override
  String get countrySK => 'スロバキア';

  @override
  String get countrySI => 'スロベニア';

  @override
  String get countryZA => '南アフリカ';

  @override
  String get countryKR => '韓国';

  @override
  String get countryES => 'スペイン';

  @override
  String get countrySE => 'スウェーデン';

  @override
  String get countryCH => 'スイス';

  @override
  String get countryTW => '台湾';

  @override
  String get countryTH => 'タイ';

  @override
  String get countryTR => 'トルコ';

  @override
  String get countryUA => 'ウクライナ';

  @override
  String get countryAE => 'アラブ首長国連邦';

  @override
  String get countryGB => 'イギリス';

  @override
  String get countryUS => 'アメリカ合衆国';

  @override
  String get countryUZ => 'ウズベキスタン';

  @override
  String get countryVE => 'ベネズエラ';

  @override
  String get countryVN => 'ベトナム';
}
