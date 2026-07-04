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
}
