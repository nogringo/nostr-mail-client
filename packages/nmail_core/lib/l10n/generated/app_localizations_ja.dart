// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get actionCancel => 'キャンセル';

  @override
  String get actionSave => '保存';

  @override
  String get actionDelete => '削除';

  @override
  String get actionAdd => '追加';

  @override
  String get actionClear => 'クリア';

  @override
  String get actionContinue => '続ける';

  @override
  String get actionCopy => 'コピー';

  @override
  String get actionOpen => '開く';

  @override
  String get actionReset => 'リセット';

  @override
  String get actionUndo => '元に戻す';

  @override
  String get actionRemove => '削除';

  @override
  String get actionRename => '名前を変更';

  @override
  String get actionDiscard => '破棄';

  @override
  String get actionKeepEditing => '編集を続ける';

  @override
  String get actionFinish => '完了';

  @override
  String get discardChangesTitle => '変更を破棄しますか?';

  @override
  String get discardChangesMessage => '保存されていない変更があります。今離れると破棄されます。';

  @override
  String get stateLoadingEllipsis => '読み込み中...';

  @override
  String get stateResetting => 'リセット中...';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsAppearance => '外観';

  @override
  String get settingsBackground => '背景';

  @override
  String get settingsDynamicTheme => 'ダイナミックテーマ';

  @override
  String get settingsDynamicThemeSubtitle => '背景画像から色を生成';

  @override
  String get settingsThemeColor => 'テーマカラー';

  @override
  String get settingsPaletteStyle => 'パレットのスタイル';

  @override
  String settingsPaletteStyleName(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'tonalSpot': 'トーナル',
      'fidelity': '忠実',
      'monochrome': 'モノクローム',
      'neutral': 'ニュートラル',
      'vibrant': 'ビビッド',
      'expressive': '表現豊か',
      'content': 'コンテンツ',
      'rainbow': 'レインボー',
      'fruitSalad': 'フルーツサラダ',
      'other': 'トーナル',
    });
    return '$_temp0';
  }

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLanguageSystem => 'システムの既定';

  @override
  String get settingsLanguageDialogTitle => '言語を選択';

  @override
  String get settingsNotifications => '通知';

  @override
  String get settingsMessages => 'メッセージ';

  @override
  String get settingsEnableNotifications => '通知を有効にする';

  @override
  String get settingsEnableNotificationsSubtitle => '新しいメールが届いたら通知します。';

  @override
  String get notificationChannelName => 'メール';

  @override
  String get notificationChannelDescription => '新着メールの通知';

  @override
  String get notificationNewEmail => '新着メール';

  @override
  String get settingsUnifiedPushDistributorMissingTitle => 'プッシュ通知を利用できません';

  @override
  String get settingsUnifiedPushDistributorMissingSubtitle =>
      'バックグラウンドで通知を受け取るには、Sunup などの UnifiedPush ディストリビューターをインストールしてください。';

  @override
  String get settingsUnifiedPushDistributorInstallSunup => 'Sunup をインストール';

  @override
  String get settingsAlwaysLoadImages => '常に画像を読み込む';

  @override
  String get settingsAlwaysLoadImagesSubtitle => 'プライバシー保護のため、画像は既定でブロックされます';

  @override
  String get settingsScreenSecurity => '画面のセキュリティ';

  @override
  String get settingsScreenSecuritySubtitle =>
      'スクリーンショットをブロックし、最近使ったアプリで内容を非表示にします';

  @override
  String get settingsPreferNostr => 'Nostr で受信';

  @override
  String get settingsPreferNostrSubtitle =>
      'オフにすると、NIP-05 アドレス宛てのメールは SMTP で届きます';

  @override
  String get settingsPreferNostrSaveFailed => '保存できませんでした。もう一度お試しください。';

  @override
  String get settingsIdentities => 'アイデンティティ';

  @override
  String get settingsEmailSignatureDefault => 'Nmail から送信';

  @override
  String get signaturesTitle => '署名';

  @override
  String get signaturesListHeader => 'あなたの署名';

  @override
  String signaturesEmptyDescription(String text) {
    return '署名を作成するまで、メールの末尾には「$text」が入ります。';
  }

  @override
  String get signaturesLegacyName => '署名';

  @override
  String get signaturesNew => '新しい署名';

  @override
  String get signaturesEdit => '署名を編集';

  @override
  String get signaturesDefaultHeader => 'デフォルト';

  @override
  String get signaturesDefaultDescription => '個別の選択がないアドレスに使われます。';

  @override
  String get signatureUseNew => '新規メール';

  @override
  String get signatureUseReply => '返信と転送';

  @override
  String get signatureNone => '署名なし';

  @override
  String signatureInheritDefault(String name) {
    return 'デフォルト($name)';
  }

  @override
  String get signatureName => '名前';

  @override
  String get signatureNameHint => '例: 仕事、個人';

  @override
  String get signatureNameTaken => '同じ名前の署名がすでにあります';

  @override
  String get signatureContent => '内容';

  @override
  String get signatureContentHint => '名前、役職、リンクなど';

  @override
  String get signatureAddImage => '画像を追加';

  @override
  String get signatureImageFailed => '画像を追加できませんでした。';

  @override
  String get signatureSaveFailed => '保存できませんでした。もう一度お試しください。';

  @override
  String signatureDeleteTitle(String name) {
    return '「$name」を削除しますか?';
  }

  @override
  String get signatureDeleteMessage => 'この署名を使うアドレスは署名なしで送信します。';

  @override
  String get composeSignatureImagesFailed => '署名の画像を読み込めませんでした。画像なしで送信されます。';

  @override
  String get settingsDohServer => 'DNS-over-HTTPS サーバー';

  @override
  String get settingsDohServerDescription => 'Nostr アドレスがメールも受信できるかを確認します。';

  @override
  String get settingsDohServerHelper => '空欄にするとデフォルトのサーバーを使用します。';

  @override
  String get settingsDohServerInvalid => 'https:// のアドレスを入力してください';

  @override
  String get settingsSchedulerDvms => '予約送信';

  @override
  String get settingsSchedulerDvmsDescription =>
      'これらのサービスが、指定の時刻にメールを送信します。1 つでもオンラインなら送信されます。';

  @override
  String get settingsSchedulerDvmAdd => 'サービスを追加';

  @override
  String get settingsSchedulerDvmDefault => 'デフォルトのサービス';

  @override
  String get settingsSchedulerDvmSilent => '応答がありません';

  @override
  String get settingsSchedulerDvmHelper =>
      'npub を入力するか、リレーも指定する場合は nprofile を入力してください。';

  @override
  String get settingsSchedulerDvmInvalid => 'npub または nprofile を入力してください';

  @override
  String get settingsSchedulerDvmSaveFailed => '保存できませんでした。もう一度お試しください。';

  @override
  String get settingsHosting => 'ホスティング';

  @override
  String get settingsDebugTools => 'デバッグツール';

  @override
  String get aboutDebugToolsUnlocked => 'デバッグツールが設定で使えるようになりました';

  @override
  String get settingsCopySyncCode => '同期コードをコピー';

  @override
  String get settingsSyncCodeCopied => '同期コードをコピーしました';

  @override
  String get settingsSyncCodeAuthReason =>
      '同期コードを知っている人は誰でもあなたのアカウントにアクセスできます。';

  @override
  String get settingsSyncCodeAuthMacosReason => '同期コードをコピー';

  @override
  String get deviceAuthTitle => '本人確認';

  @override
  String get settingsLogOut => 'ログアウト';

  @override
  String get actionLogOut => 'ログアウト';

  @override
  String get logoutDialogTitle => 'このアカウントからログアウトしますか？';

  @override
  String get logoutDialogMessage =>
      'このアカウントとそのローカルデータはこのデバイスから削除されます。メッセージはリレーに残り、再度ログインすると戻ってきます。';

  @override
  String get settingsResetApplication => 'アプリをリセット';

  @override
  String get settingsResetConfirmMessage =>
      '設定や背景画像を含むすべてのローカルデータが削除され、ログアウトされます。\n\nこの操作は元に戻せません。';

  @override
  String get settingsResetApplicationFailed => 'アプリをリセットできませんでした';

  @override
  String get settingsDeleteAccount => 'アカウントを削除';

  @override
  String get settingsDeleteAccountTitle => 'このアカウントを削除しますか？';

  @override
  String get settingsDeleteAccountMessage =>
      'リレーにメッセージとプロフィールの削除を依頼し、このアカウントを端末から削除します。';

  @override
  String get settingsDeleteAccountWarning => 'この操作は元に戻せません。削除されたものは復元できません。';

  @override
  String get settingsDeleteAccountConfirmWord => '削除';

  @override
  String settingsDeleteAccountConfirmLabel(String word) {
    return '確認のため $word と入力してください';
  }

  @override
  String get settingsDeleteAccountSignFailed => 'リクエストに署名されませんでした。何も削除されていません。';

  @override
  String get accountDeletedTitle => 'この端末からアカウントを削除しました';

  @override
  String accountDeletedRelayCount(int erased, int total) {
    return '$total 件中 $erased 件のリレーがデータを削除しました';
  }

  @override
  String get accountDeletedRelayErased => '削除済み';

  @override
  String get accountDeletedRelayNotErased => '未削除';

  @override
  String get accountDeletedRelayPending => '送信中';

  @override
  String get accountDeletedPendingNote => '残りのリレーには、次回アプリを開いたときに再送します。';

  @override
  String get settingsAbout => 'アプリ情報';

  @override
  String get settingsDeveloper => '開発者';

  @override
  String get settingsLicense => 'ライセンス';

  @override
  String get settingsSourceCode => 'ソースコード';

  @override
  String get settingsSourceCodeSubtitle => 'GitHubで見る';

  @override
  String get settingsPrivacyPolicy => 'プライバシーポリシー';

  @override
  String get settingsPrivacyPolicySubtitle => 'Apple App Store 向けのプライバシー詳細';

  @override
  String get settingsEarlyAccess => 'アーリーアクセス';

  @override
  String get settingsEarlyAccessMessage =>
      'Nmail とその基盤となるプロトコルはまだ非常に若いです。可能な限りうまく動くように作られていますが、バグが発生したり、一部の機能が遅く感じられたり、不足していることがあります。早期のユーザーとして使ってくださりありがとうございます。';

  @override
  String get settingsTheme => 'テーマ';

  @override
  String get settingsThemeAuto => '自動';

  @override
  String get settingsThemeLight => 'ライト';

  @override
  String get settingsThemeDark => 'ダーク';

  @override
  String get settingsCommunityThemes => 'コミュニティのテーマ';

  @override
  String get communityThemesFilterAll => 'すべて';

  @override
  String get communityThemesSearchHint => 'テーマを検索';

  @override
  String get communityThemesWithImage => '画像あり';

  @override
  String get communityThemesWithoutImage => '画像なし';

  @override
  String get communityThemesEmpty => 'テーマが見つかりません';

  @override
  String get communityThemesRetry => '再試行';

  @override
  String get communityThemesImageError => 'このテーマの背景画像をダウンロードできませんでした';

  @override
  String get communityThemesAllColors => 'すべての色';

  @override
  String get communityThemesNoMatch => '条件に一致するテーマはありません';

  @override
  String get communityThemesSensitive => 'センシティブな内容';

  @override
  String get communityThemesUnfollowedImage => 'フォローしていないユーザーの画像';

  @override
  String get communityThemesUnfollowedNotice => 'フォローしていないユーザーの画像は非表示になっています。';

  @override
  String get communityThemesShowAll => 'すべて表示';

  @override
  String get communityThemesShowImage => '画像を表示';

  @override
  String get communityThemesUnfollowedShownNotice =>
      'フォローしていないユーザーの画像を表示しています。';

  @override
  String get communityThemesHideAll => 'すべて非表示';

  @override
  String get communityThemesHideImage => '画像を非表示';

  @override
  String get communityThemesShow => '表示';

  @override
  String get communityThemesShare => '自分のテーマを共有';

  @override
  String get communityThemesShareName => 'テーマ名';

  @override
  String get communityThemesSharePublic => '誰でもこのテーマを表示して適用できるようになります。';

  @override
  String get communityThemesSharePublicWithImage =>
      '誰でもこのテーマを背景画像ごと表示して適用できるようになります。';

  @override
  String get communityThemesShareNsfw => 'NSFWコンテンツ';

  @override
  String get communityThemesShareAction => '共有';

  @override
  String get communityThemesShareError => 'テーマを共有できませんでした';

  @override
  String communityThemesShareCopy(String title) {
    return '現在の外観はすでに公開済みのテーマ「$title」です。新しいテーマを共有するには外観を変更してください。';
  }

  @override
  String get communityThemesShareCopyUnnamed =>
      '現在の外観はすでに公開済みのテーマです。新しいテーマを共有するには外観を変更してください。';

  @override
  String get communityThemeApply => '適用';

  @override
  String get communityThemeCurrent => '現在のテーマ';

  @override
  String get communityThemeCopyLink => 'リンクをコピー';

  @override
  String communityThemeByAuthor(String name) {
    return '作成者: $name';
  }

  @override
  String get communityThemeNotFound => 'テーマが見つかりません';

  @override
  String get communityThemeMuteAuthor => '作成者をミュート';

  @override
  String communityThemeMuteTitle(String name) {
    return '$name をミュートしますか？';
  }

  @override
  String get communityThemeMuteMessage => 'このユーザーのテーマは表示されなくなります。';

  @override
  String get communityThemeMuteAction => 'ミュート';

  @override
  String get communityThemeMuteError => 'この作成者をミュートできませんでした';

  @override
  String get communityThemeReport => 'テーマを報告';

  @override
  String get communityThemeReportTitle => 'このテーマを報告';

  @override
  String get communityThemeReportNudity => 'ヌードまたは性的なコンテンツ';

  @override
  String get communityThemeReportProfanity => '攻撃的または差別的なコンテンツ';

  @override
  String get communityThemeReportIllegal => '違法なコンテンツ';

  @override
  String get communityThemeReportSpam => 'スパム';

  @override
  String get communityThemeReportOther => 'その他';

  @override
  String get communityThemeReportAuthor => '作成者も報告する';

  @override
  String get communityThemeReportAuthorHint =>
      'テーマだけでなく、このユーザーのすべての投稿が対象になります。';

  @override
  String get communityThemeReportPublic => 'この報告は誰でも見ることができます。';

  @override
  String get communityThemeReportAction => '報告';

  @override
  String get communityThemeReportError => '報告を送信できませんでした';

  @override
  String get settingsBackgroundDefaultLabel => 'システムカラー';

  @override
  String get settingsBackgroundSelectLabel => '背景画像を選択';

  @override
  String get settingsBackgroundDeleteLabel => '背景画像を削除';

  @override
  String get settingsBackgroundAddLabel => '背景画像を追加';

  @override
  String get settingsBackgroundDeleteTitle => '背景を削除';

  @override
  String get settingsBackgroundDeleteMessage => '保存済みの背景からこの画像を削除しますか?';

  @override
  String get settingsBackgroundDeleteFailed => '画像の削除に失敗しました';

  @override
  String get settingsBackgroundDialogTitle => '背景';

  @override
  String get settingsBackgroundSelectFile => 'ファイルを選択';

  @override
  String get settingsBackgroundPasteUrl => 'URL を貼り付け';

  @override
  String get settingsBackgroundUrlTitle => '背景の URL';

  @override
  String get settingsBackgroundUrlHint => 'https://example.com/image.jpg';

  @override
  String get settingsBackgroundCopyFailed => '画像のコピーに失敗しました';

  @override
  String get settingsBackgroundUrlError => '画像にアクセスできません (CORS またはネットワークエラー)';

  @override
  String get settingsBackgroundDownloadFailed => '画像のダウンロードに失敗しました';

  @override
  String get hostingRecommended => 'おすすめ:';

  @override
  String hostingWillBeAddedAs(String url) {
    return '次のように追加されます: $url';
  }

  @override
  String get relayAddTitle => 'リレーを追加';

  @override
  String get relayUrlLabel => 'リレー URL';

  @override
  String get relayUrlHint => 'wss://relay.example.com';

  @override
  String get relayInvalidUrl => '無効なリレー URL';

  @override
  String get relayDirection => '方向';

  @override
  String get relayReadWrite => '読み書き';

  @override
  String get relayRead => '読み取り';

  @override
  String get relayWrite => '書き込み';

  @override
  String get relayReadWriteDescription => '両方を同時に';

  @override
  String get relayReadDescription => 'あなた宛てのものを受け取ります';

  @override
  String get relayWriteDescription => 'アカウントから公開します';

  @override
  String get relayMarkerReadWrite => '読み書き';

  @override
  String get relayMarkerRead => '読み取り';

  @override
  String get relayMarkerWrite => '書き込み';

  @override
  String get relayInboxOutboxTitle => '受信/送信リレー';

  @override
  String get relayInboxOutboxDescription => 'アカウントが公開と読み込みに使うリレーです。';

  @override
  String get relayAdd => 'リレーを追加';

  @override
  String get relayRemoveTooltip => 'リレーを削除';

  @override
  String get relayKeepOneTooltip => 'リレーリストには少なくとも1つのリレーが必要です';

  @override
  String get relayInboxOutboxEmpty => '受信/送信リレーが設定されていません';

  @override
  String get dmRelayAddTitle => 'DM リレーを追加';

  @override
  String get dmRelaySectionTitle => 'DM リレー';

  @override
  String get dmRelayDescription => '暗号化されたメッセージを受け取るリレーです。';

  @override
  String get dmRelayAdd => 'DM リレーを追加';

  @override
  String get dmRelayEmpty => 'DM リレーが設定されていません';

  @override
  String get privateRelayAddTitle => 'プライベートリレーを追加';

  @override
  String get privateRelaySectionTitle => 'プライベートリレー';

  @override
  String get privateRelayDescription => '下書きなどの個人データを保存するリレーです。';

  @override
  String get privateRelayAdd => 'プライベートリレーを追加';

  @override
  String get privateRelayEmpty => 'プライベートリレーが設定されていません';

  @override
  String get privateRelayLoadFailed =>
      'プライベートリレーを読み込めませんでした。このページを開き直して再試行してください。';

  @override
  String get bridgeAddTitle => 'ブリッジを追加';

  @override
  String get bridgeDomainLabel => 'ブリッジドメイン';

  @override
  String get bridgeDomainHint => 'bridge.example.com';

  @override
  String get bridgeInvalidDomain => '無効なドメイン';

  @override
  String get bridgeSectionTitle => 'ブリッジ';

  @override
  String get bridgeDescription => '通常のメールアドレスを提供するドメインです。';

  @override
  String get bridgeAdd => 'ブリッジを追加';

  @override
  String get bridgeEmpty => 'ブリッジが設定されていません';

  @override
  String get bridgeDefault => '既定のブリッジ';

  @override
  String get blossomAddTitle => 'Blossom サーバーを追加';

  @override
  String get blossomServerUrlLabel => 'サーバー URL';

  @override
  String get blossomServerUrlHint => 'https://blossom.example.com';

  @override
  String get blossomInvalidUrl => '無効なサーバー URL';

  @override
  String get blossomSectionTitle => 'ファイルホスティング';

  @override
  String get blossomDescription => '添付ファイルや画像を保存するサーバーです。';

  @override
  String get blossomAdd => 'サーバーを追加';

  @override
  String get blossomRemoveTooltip => 'サーバーを削除';

  @override
  String get blossomEmpty => 'Blossom サーバーが設定されていません';

  @override
  String get blossomInboxSectionTitle => '受信サーバー';

  @override
  String get blossomInboxDescription => 'あなた宛ての大きなメールを受け取るサーバーです。';

  @override
  String get blossomInboxEmpty => '受信サーバーがないため、送信者はあなたのファイルホスティングを使います';

  @override
  String get connectivitySectionTitle => 'リアルタイム接続';

  @override
  String connectivityConnectedCount(int connected, int total) {
    return '$total 件中 $connected 件のリレーに接続中';
  }

  @override
  String get connectivityConnected => '接続中';

  @override
  String get connectivityDisconnected => '未接続';

  @override
  String get connectivityDeviceOffline => 'ネットワークに接続されていません';

  @override
  String get syncStatusSectionTitle => '同期ステータス';

  @override
  String get syncStatusEmpty => '同期データがありません';

  @override
  String get syncStatusResync => '再同期';

  @override
  String get syncStatusResyncSubtitle =>
      '受信トレイが不完全に見える場合は、リレーからすべてを再ダウンロードします。';

  @override
  String get syncStatusBeginningOfTime => '時の始まり';

  @override
  String get identitiesTitle => 'アイデンティティ';

  @override
  String get identitiesEmptyTitle => 'アイデンティティがありません';

  @override
  String get identitiesEmptyMessage => 'カスタムアドレスからメールを送信するために 1 つ作成してください。';

  @override
  String get identitiesCreate => 'アイデンティティを作成';

  @override
  String get accountsTitle => 'アカウント';

  @override
  String get accountsRemove => 'アカウントを削除';

  @override
  String get accountsRemoveTitle => 'このアカウントを削除しますか？';

  @override
  String accountsRemoveMessage(String name) {
    return '$name をこのデバイスから削除し、メール、連絡先、設定などのローカルデータを消去します。リレー上のデータは削除されません。';
  }

  @override
  String get accountsRemoveKeyWarning =>
      '先にこのアカウントの同期コードを保存してください。同期コードがないと再びログインできません。';

  @override
  String get accountsRemoveLastWarning => '最後のアカウントのため、ログアウトされます。';

  @override
  String get accountsRemoveFailed => 'このアカウントを削除できませんでした';

  @override
  String get accountSignerPrivateKey => '同期コード';

  @override
  String get accountSignerExtension => 'ブラウザ拡張機能';

  @override
  String get accountSignerApp => '署名アプリ';

  @override
  String get accountSignerBunker => 'リモート署名';

  @override
  String get accountSignerExternal => '外部署名';

  @override
  String get debugToolsEmailTesting => 'メールテスト';

  @override
  String get debugToolsCreateOldTrashed => '古いゴミ箱メールを作成';

  @override
  String get debugToolsCreateOldTrashedDescription =>
      '31 日前のテストメールをゴミ箱に作成します。「古いメールを削除」機能のテストに使用します。';

  @override
  String get debugToolsTriggerNotification => 'テスト通知を表示';

  @override
  String get debugToolsTriggerNotificationDescription =>
      '新しいメールが届いたかのようにローカル通知を表示し、通知の表示とタップ処理をテストします。';

  @override
  String get debugToolsSync => '同期';

  @override
  String get debugToolsClearSyncCoverage => '同期カバレッジを消去';

  @override
  String get debugToolsClearSyncCoverageDescription =>
      '各リレーから取得済みの期間を忘れ、同期エンジンが履歴全体を再取得します。メッセージは削除されません。';

  @override
  String get debugToolsHide => 'デバッグツールを非表示';

  @override
  String get debugToolsHideDescription =>
      '設定からデバッグツールを削除します。再表示するには、「アプリ情報」の Nmail の項目を 7 回タップしてください。';

  @override
  String get debugNotificationPermissionDenied => '通知の許可が拒否されました。';

  @override
  String get folderInbox => '受信トレイ';

  @override
  String get folderSent => '送信済み';

  @override
  String get folderTrash => 'ゴミ箱';

  @override
  String get folderArchive => 'アーカイブ';

  @override
  String get folderRequests => 'リクエスト';

  @override
  String get folderSpam => '迷惑メール';

  @override
  String get folderScheduled => '予約済み';

  @override
  String get folderDrafts => '下書き';

  @override
  String get inboxEmptyInbox => 'メールはまだありません';

  @override
  String get inboxEmptySent => '送信済みメールはありません';

  @override
  String get inboxEmptyTrash => 'ゴミ箱は空です';

  @override
  String get inboxEmptyArchive => 'アーカイブは空です';

  @override
  String get inboxEmptyRequests => 'リクエストはありません';

  @override
  String get inboxEmptyRequestsHint =>
      '新しい送信者からのメールはここに届きます。送信者を承認すると、メールが受信トレイに届きます。';

  @override
  String get inboxEmptySpam => '迷惑メールはありません';

  @override
  String get inboxSyncFromRelays => '更新';

  @override
  String get inboxSearch => '検索';

  @override
  String get inboxSync => '更新';

  @override
  String get inboxMenu => 'メニュー';

  @override
  String get inboxClearSelection => '選択を解除';

  @override
  String inboxSelectedCount(int count) {
    return '$count 件選択中';
  }

  @override
  String get inboxCopyNpub => 'npub をコピー';

  @override
  String get inboxCopyEmail => 'メールアドレスをコピー';

  @override
  String get inboxAddAccount => 'アカウントを追加';

  @override
  String get inboxLogout => 'ログアウト';

  @override
  String get inboxAccount => 'アカウント';

  @override
  String get inboxCompose => '作成';

  @override
  String get inboxEditProfile => 'プロフィールを編集';

  @override
  String get inboxSettings => '設定';

  @override
  String get inboxDeleteOldEmailsTitle => '古いメールを削除';

  @override
  String inboxDeleteOldEmailsMessage(int count) {
    return '30 日以上前のメール $count 件を完全に削除します。\n\nこの操作は元に戻せません。';
  }

  @override
  String get inboxDeleteFailed => '削除に失敗しました';

  @override
  String inboxDeleteFailedDescription(String error) {
    return 'メールの削除に失敗しました: $error';
  }

  @override
  String inboxTrashCount(int count) {
    return 'ゴミ箱のメール $count 件';
  }

  @override
  String get inboxDeleteOlderThan30Days => '30 日以上前のメールを削除';

  @override
  String get inboxEmptyTrashAction => 'ゴミ箱を空にする';

  @override
  String get inboxEmptyTrashTitle => 'ゴミ箱を空にしますか?';

  @override
  String inboxEmptyTrashMessage(int count) {
    return 'ゴミ箱のメール $count 件をすべて完全に削除します。\n\nこの操作は元に戻せません。';
  }

  @override
  String inboxSpamCount(int count) {
    return '迷惑メール $count 件';
  }

  @override
  String get inboxEmptySpamAction => '迷惑メールを空にする';

  @override
  String get inboxEmptySpamTitle => '迷惑メールを空にしますか?';

  @override
  String inboxEmptySpamMessage(int count) {
    return '迷惑メール $count 件をすべて完全に削除します。\n\nこの操作は元に戻せません。';
  }

  @override
  String inboxDeleteSelectedMessage(int count) {
    return 'メール $count 件を完全に削除します。\n\nこの操作は元に戻せません。';
  }

  @override
  String get inboxSearchHint => 'すべてのメールを検索';

  @override
  String get inboxCloseSearch => '検索を閉じる';

  @override
  String get inboxShowReadingPane => '閲覧ウィンドウを表示';

  @override
  String get inboxHideReadingPane => '閲覧ウィンドウを非表示';

  @override
  String get inboxReadingPaneEmpty => 'メールを選択';

  @override
  String get inboxSelectAll => 'すべて選択';

  @override
  String get inboxMoreActions => 'その他の操作';

  @override
  String get emailReply => '返信';

  @override
  String get emailForward => '転送';

  @override
  String get emailArchive => 'アーカイブ';

  @override
  String get emailUnarchive => 'アーカイブ解除';

  @override
  String get emailMarkAsRead => '既読にする';

  @override
  String get emailMarkAsUnread => '未読にする';

  @override
  String get emailMoveToTrash => 'ゴミ箱へ移動';

  @override
  String get emailRestore => '復元';

  @override
  String get emailDeletePermanently => '完全に削除';

  @override
  String get emailNoSubject => '(件名なし)';

  @override
  String emailExtraRecipients(int count) {
    return '他に $count 人の受信者';
  }

  @override
  String get emailUnread => '未読';

  @override
  String emailAttachmentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '添付ファイル$count件',
    );
    return '$_temp0';
  }

  @override
  String get emailSelectRow => '選択';

  @override
  String get emailNotFound => 'メールが見つかりません';

  @override
  String get emailPrevious => '前のメール';

  @override
  String get emailNext => '次のメール';

  @override
  String emailSenderNpub(String npub) {
    return '送信者の npub: $npub';
  }

  @override
  String get emailDeletePermanentlyTitle => '完全に削除しますか?';

  @override
  String get emailDeletePermanentlyMessage => 'この操作は元に戻せません。';

  @override
  String get emailDefaultFilename => 'email';

  @override
  String get emailAttachmentDefaultFilename => '添付ファイル';

  @override
  String emailSaved(String path) {
    return 'メールを保存しました: $path';
  }

  @override
  String emailSaveFailed(String error) {
    return 'メールの保存に失敗しました: $error';
  }

  @override
  String get emailRawContentUnavailable => 'メールの内容を読み込めませんでした';

  @override
  String get emailRepostFailedEvent => 'リポスト用のイベントを取得できませんでした';

  @override
  String get emailRepostSuccess => 'メールをリポストしました';

  @override
  String emailRepostFailed(String error) {
    return 'メールのリポストに失敗しました: $error';
  }

  @override
  String get emailAttachmentLoadFailed => '添付ファイルの読み込みに失敗しました';

  @override
  String get emailFileSaved => '添付ファイルをダウンロードフォルダに保存しました';

  @override
  String emailFileSaveFailed(String error) {
    return 'ファイルの保存に失敗しました: $error';
  }

  @override
  String get emailShare => '共有';

  @override
  String emailFileShareFailed(String error) {
    return 'ファイルの共有に失敗しました: $error';
  }

  @override
  String emailDownloadedAllSuccess(int count) {
    return '$count 件のファイルをダウンロードしました';
  }

  @override
  String emailDownloadedAllFailed(int count) {
    return '$count 件のファイルのダウンロードに失敗しました';
  }

  @override
  String emailDownloadedMixed(int success, int failed) {
    return '$success 件成功、$failed 件失敗';
  }

  @override
  String get emailDownload => 'ダウンロード';

  @override
  String get emailImageLoadFailed => '画像の読み込みに失敗しました';

  @override
  String get emailCopyImage => '画像をコピー';

  @override
  String get emailCopyImageFailed => '画像をコピーできませんでした';

  @override
  String get emailPdfLoadFailed => 'PDF の読み込みに失敗しました';

  @override
  String get emailActionReply => '返信';

  @override
  String get emailActionReplyAll => '全員に返信';

  @override
  String get emailActionForward => '転送';

  @override
  String get emailActionArchive => 'アーカイブ';

  @override
  String get emailActionUnarchive => 'アーカイブ解除';

  @override
  String get emailActionMarkRead => '既読';

  @override
  String get emailActionMarkUnread => '未読';

  @override
  String get emailActionNip59 => 'NIP-59 イベント';

  @override
  String get emailActionRepost => 'リポスト';

  @override
  String get emailActionDownload => 'メールをダウンロード';

  @override
  String get emailActionViewSource => 'ソースを表示';

  @override
  String get emailMoreActions => 'その他の操作';

  @override
  String get emailMoreOptions => 'その他のオプション';

  @override
  String get emailShowRecipients => '宛先を表示';

  @override
  String get emailImagesHidden => 'プライバシー保護のため画像は非表示です';

  @override
  String get emailLoadImages => '画像を読み込む';

  @override
  String get emailRecipientTo => '宛先';

  @override
  String get emailRecipientCc => 'Cc';

  @override
  String get emailRecipientBcc => 'Bcc';

  @override
  String get emailAttachmentsTitle => '添付ファイル';

  @override
  String fileSizeBytes(String size) {
    return '$size B';
  }

  @override
  String fileSizeKilobytes(String size) {
    return '$size KB';
  }

  @override
  String fileSizeMegabytes(String size) {
    return '$size MB';
  }

  @override
  String fileSizeGigabytes(String size) {
    return '$size GB';
  }

  @override
  String fileSizeUnder(String size) {
    return '< $size';
  }

  @override
  String get emailDownloadAll => 'すべてダウンロード';

  @override
  String get emailDeliverySending => '送信中';

  @override
  String get emailDeliveryWaitingForNetwork => 'ネットワーク接続待ち';

  @override
  String emailDeliveryNotDeliveredTo(String names) {
    return '$names に届いていません';
  }

  @override
  String get emailDeliveryDetails => '詳細';

  @override
  String get emailDeliveryRetry => '再試行';

  @override
  String get emailDeliveryTitle => '配信状況';

  @override
  String get emailDeliveryDelivered => '配信済み';

  @override
  String get emailDeliveryNotDelivered => '未配信';

  @override
  String get emailDeliveryHandedToBridge => 'ブリッジに引き渡し済み';

  @override
  String get emailDeliveryAccepted => '受理済み';

  @override
  String get emailDeliveryWaiting => '待機中';

  @override
  String get emailDeliveryRefused => '拒否';

  @override
  String get emailDeliveryBlob => '暗号化されたコンテンツ';

  @override
  String get emailDeliverySelfCopy => 'ほかの端末用のコピー';

  @override
  String get emailDeliveryNoRelayList => 'メールを受信するリレーリストがありません';

  @override
  String get emailNip59Dismiss => '閉じる';

  @override
  String get emailNip59Title => 'NIP-59 イベント';

  @override
  String get emailNip59GiftWrap => 'Gift Wrap';

  @override
  String get emailNip59Seal => 'Seal';

  @override
  String get emailNip59Rumor => 'Rumor';

  @override
  String get emailNip59CopyJson => 'JSON をコピー';

  @override
  String emailNip59Kind(int kind) {
    return 'Kind $kind';
  }

  @override
  String get emailNip59NotAvailable => '利用できません';

  @override
  String get authHeaderTitle => 'Nmail にログイン';

  @override
  String get authSyncCodeLabel => '同期コード';

  @override
  String get authInvalidSyncCode => '無効な同期コード';

  @override
  String get authShowSyncCode => '同期コードを表示';

  @override
  String get authHideSyncCode => '同期コードを隠す';

  @override
  String get authLogIn => 'ログイン';

  @override
  String get authPasswordLabel => 'パスワード';

  @override
  String get authWrongPassword => 'パスワードが正しくありません';

  @override
  String get authBunkerConnectionFailed => 'bunker に接続できませんでした';

  @override
  String get authBunkerApprovalRequired => 'bunker でこのログインを承認してください';

  @override
  String get authBunkerOpenApproval => '開く';

  @override
  String get authCreateAccount => 'アカウントを作成';

  @override
  String get authMoreOptions => 'その他のオプション';

  @override
  String get authLogInWithExtension => 'ブラウザ拡張機能でログイン';

  @override
  String get authInstallExtension => 'ブラウザ拡張機能をインストール';

  @override
  String get authLogInWithSignerApp => '署名アプリでログイン';

  @override
  String get authLogInWithNostrConnect => 'Nostr Connect でログイン';

  @override
  String get authNostrConnectTitle => '署名アプリでスキャン';

  @override
  String get authNostrConnectHint =>
      'このコードを Nostr 署名アプリでスキャンするか、リンクをコピーして署名アプリに貼り付けてください。';

  @override
  String get authNostrConnectFailed =>
      '署名アプリに接続できませんでした。このウィンドウを閉じて、もう一度お試しください。';

  @override
  String get authCopyLink => 'リンクをコピー';

  @override
  String get authRegisterPrompt => '他の人に表示する名前は?';

  @override
  String get authDisplayNameLabel => '表示名';

  @override
  String get authDisplayNameHint => '例: アリス';

  @override
  String get authDisplayNamePublicHelper => 'この名前は、メールの相手だけでなく誰でも見ることができます。';

  @override
  String get authShareLanguage => '使用言語を公開する';

  @override
  String authShareLanguageBenefit(String language) {
    return '$language。メールを書く人に、あなたの言語が伝わります。';
  }

  @override
  String get authBackToLogin => 'ログイン画面に戻る';

  @override
  String get authUnableRetrieveCode => '同期コードを取得できませんでした';

  @override
  String get authYourSyncCode => 'あなたの同期コード';

  @override
  String get authSyncCodeIntro => 'このコードはアカウントの鍵です。完全なコントロールを得られ、次のことができます:';

  @override
  String get authSyncCodeFeatureRestore => '任意のデバイスでアカウントを復元';

  @override
  String get authSyncCodeFeatureLogin => '他の Nostr アプリにログイン';

  @override
  String get authSyncCodeWarning =>
      'このコードを誰とも共有しないでください。安全な場所に保管してください。後から「設定」でいつでも確認できます。';

  @override
  String get authCopied => 'コピーしました!';

  @override
  String get authCopySyncCode => '同期コードをコピー';

  @override
  String get authContinueToInbox => '受信トレイへ';

  @override
  String get composeTitle => '新規メッセージ';

  @override
  String get composeTo => '宛先';

  @override
  String get composeAddMore => 'さらに追加';

  @override
  String get composeHideExpanded => 'Cc/Bcc/送信元を隠す';

  @override
  String get composeShowExpanded => 'Cc/Bcc/送信元を表示';

  @override
  String get composeExpandedFieldsButtonLabel => 'Cc、送信元';

  @override
  String get composeCc => 'Cc';

  @override
  String get composeBcc => 'Bcc';

  @override
  String composeRecipientSendViaSmtp(String address) {
    return 'SMTP で $address に送信';
  }

  @override
  String get composeRecipientSendViaNostr => 'Nostr で送信';

  @override
  String composeRecipientMoveTo(String field) {
    return '$field に移動';
  }

  @override
  String get composeRecipientEdit => '編集';

  @override
  String composeRecipientNostrNotFound(String address) {
    return '$address の Nostr キーが見つかりません';
  }

  @override
  String composeRecipientNostrUnreachable(String domain) {
    return '$domain から応答がありません';
  }

  @override
  String get composeSubject => '件名';

  @override
  String get composeAttachFile => 'ファイルを添付';

  @override
  String get composePlaceholder => 'メールを作成';

  @override
  String get composeFrom => '送信元';

  @override
  String get composeSendAs => '送信元として';

  @override
  String get composeFromNostrOnly => 'Nostrのみ';

  @override
  String get composeCreateNewIdentity => '新しいアイデンティティを作成';

  @override
  String get composeRemoveAttachment => '添付を削除';

  @override
  String get composeRenameAttachment => '添付の名前を変更';

  @override
  String get composeAttachmentFilename => 'ファイル名';

  @override
  String get composeSend => '送信';

  @override
  String get composeMoreSendOptions => 'その他の送信オプション';

  @override
  String get composeSendAsDeniable => 'プライベート(否認可能)で送信';

  @override
  String get composeSendAsSigned => 'プライベート(署名付き)で送信';

  @override
  String get composeSendAsPublic => '公開で送信';

  @override
  String get composeScheduleAsDeniable => 'プライベート(否認可能)で予約送信';

  @override
  String get composeScheduleAsSigned => 'プライベート(署名付き)で予約送信';

  @override
  String get composeScheduleAsPublic => '公開で予約送信';

  @override
  String get composeModePrivateDeniableDescription =>
      '暗号化メール。署名なしのため、必要に応じて否認可能。';

  @override
  String get composeModePrivateSignedDescription => '暗号化メール。署名により作者であることを証明。';

  @override
  String get composeModePublicDescription => '誰でも読める公開イベント。暗号化なし。';

  @override
  String get composePublicSendTitle => 'このメッセージを公開しますか？';

  @override
  String get composePublicSendMessage => '暗号化されません。受信者だけでなく、誰でも読むことができます。';

  @override
  String get composeResolvingNip05 => 'NIP-05 を解決中...';

  @override
  String get contactSourceAddressBook => 'アドレス帳';

  @override
  String get contactSourceEmailHistory => 'メール履歴';

  @override
  String get contactSourceFollowing => 'フォロー中';

  @override
  String get contactSourceCachedProfile => 'キャッシュされたプロフィール';

  @override
  String get contactSourceNip05Verified => 'NIP-05 認証済み';

  @override
  String get contactsTitle => '連絡先';

  @override
  String get contactsAdd => '連絡先を追加';

  @override
  String get contactsAddButton => '追加';

  @override
  String get contactsAddToContacts => '連絡先に追加';

  @override
  String get personCardCompose => 'メールを書く';

  @override
  String get personCardViewContact => '連絡先を表示';

  @override
  String get personCardCopyEmail => 'メールアドレスをコピー';

  @override
  String personCardViaBridge(String bridge) {
    return '$bridge 経由';
  }

  @override
  String get contactsSync => '連絡先を同期';

  @override
  String get contactsRetry => '保留中の連絡先更新を再試行';

  @override
  String get contactsSearchHint => '連絡先を検索';

  @override
  String get contactsEmpty => '連絡先はまだありません';

  @override
  String get contactsSearchEmpty => '一致する連絡先はありません';

  @override
  String get contactsSelectPrompt => '連絡先を選択';

  @override
  String get contactsCreateTitle => '新しい連絡先';

  @override
  String get contactsEditTitle => '連絡先を編集';

  @override
  String get contactsNameLabel => '名前';

  @override
  String get contactsEmailsLabel => 'メールアドレス';

  @override
  String get contactsAddEmailHint => 'メールアドレスを追加';

  @override
  String get contactsPhonesLabel => '電話番号';

  @override
  String get contactsAddPhoneHint => '電話番号を追加';

  @override
  String get contactsMoreFields => 'その他の項目';

  @override
  String get contactsOrganizationLabel => '会社';

  @override
  String get contactsJobTitleLabel => '役職';

  @override
  String get contactsBirthdayLabel => '誕生日';

  @override
  String get contactsBirthdayAdd => '誕生日を追加';

  @override
  String get contactsBirthdayDayLabel => '日';

  @override
  String get contactsBirthdayMonthLabel => '月';

  @override
  String get contactsBirthdayYearLabel => '年';

  @override
  String get contactsNostrLabel => 'Nostr アイデンティティ';

  @override
  String get contactsAddNostrHint => 'npub、nprofile、hex 公開鍵、または NIP-05 を追加';

  @override
  String get contactsNoteLabel => 'メモ';

  @override
  String get contactsCancel => 'キャンセル';

  @override
  String get contactsSave => '保存';

  @override
  String get contactsNameRequired => '名前は必須です';

  @override
  String contactsInvalidEmail(String value) {
    return '無効なメールアドレス: $value';
  }

  @override
  String contactsInvalidPhone(String value) {
    return '無効な電話番号: $value';
  }

  @override
  String contactsInvalidNostrIdentifier(String value) {
    return '無効な Nostr アイデンティティ: $value';
  }

  @override
  String get contactsEdit => '連絡先を編集';

  @override
  String get contactsCopyVCard => 'vCard をコピー';

  @override
  String get contactsVCardCopied => 'vCard をコピーしました';

  @override
  String get contactsDelete => '削除';

  @override
  String get contactsDeleteTitle => '連絡先を削除しますか？';

  @override
  String get contactsDeleteBody => 'この連絡先をあなたの非公開アドレス帳から削除します。';

  @override
  String get contactsEmailsTitle => 'メール';

  @override
  String get contactsPhonesTitle => '電話';

  @override
  String get contactsBirthdayTitle => '誕生日';

  @override
  String get contactsNostrTitle => 'Nostr';

  @override
  String get contactsNoteTitle => 'メモ';

  @override
  String get contactsCall => '発信';

  @override
  String get contactsSendSms => 'SMSを送信';

  @override
  String get contactsImport => '連絡先をインポート';

  @override
  String get contactsExport => '連絡先をエクスポート';

  @override
  String get contactsExportEmpty => 'エクスポートする連絡先がありません';

  @override
  String contactsExportSaved(String path) {
    return '連絡先をエクスポートしました: $path';
  }

  @override
  String contactsExportFailed(String error) {
    return '連絡先のエクスポートに失敗しました: $error';
  }

  @override
  String get contactsExportFilename => '連絡先';

  @override
  String get contactsImportEmpty => 'ファイルに連絡先が見つかりません';

  @override
  String contactsImportFailed(String error) {
    return '連絡先のインポートに失敗しました: $error';
  }

  @override
  String contactsImportSummary(int imported, int skipped) {
    return '$imported 件インポート、$skipped 件スキップ';
  }

  @override
  String get contactsImportConflictTitle => '既に存在する連絡先';

  @override
  String contactsImportConflictBody(int count) {
    return 'インポートした連絡先のうち $count 件は既に存在します。どう処理しますか？';
  }

  @override
  String get contactsImportMergeAll => 'すべて結合';

  @override
  String get contactsImportReplaceAll => 'すべて置き換え';

  @override
  String get contactsImportSkip => '重複をスキップ';

  @override
  String get profileEditTitle => 'プロフィールを編集';

  @override
  String get profileShareTitle => 'プロフィール';

  @override
  String get profileDisplayNameLabel => '表示名';

  @override
  String get profileDisplayNameHint => 'フルネームまたはエイリアス';

  @override
  String get profileUsernameLabel => 'ユーザー名';

  @override
  String get profileUsernameHint => 'ハンドル';

  @override
  String get profileAboutLabel => '自己紹介';

  @override
  String get profileAboutHint => 'あなたについての短いプロフィール';

  @override
  String get profileAdvanced => '詳細';

  @override
  String get profilePictureUrlLabel => '画像 URL';

  @override
  String get profilePictureUrlHint => 'https://example.com/avatar.png';

  @override
  String get profileChangePicture => 'プロフィール画像を変更';

  @override
  String get profileLanguagesTitle => '言語';

  @override
  String get profileLanguagesDescription => '優先順に並べます。最初の言語がメインの言語です。';

  @override
  String get profileLanguagesEmpty => '言語が設定されていません';

  @override
  String get profileLanguageAdd => '言語を追加';

  @override
  String get profileLanguageAddTitle => '言語を追加';

  @override
  String get profileLanguageSearchHint => '名前またはコード (例: es-AR)';

  @override
  String get profileLanguageNoMatch => '言語が見つかりません';

  @override
  String get profileLanguageRemoveTooltip => '言語を削除';

  @override
  String get profileLanguagesSuggested => '候補:';

  @override
  String get onboardingPage1Title => 'Nmail へようこそ';

  @override
  String get onboardingPage1Body =>
      'あなたが主導権を握る分散型メール体験を発見しましょう。あなたを中心にした、新しいコミュニケーションの形です。';

  @override
  String get onboardingPage2Title => '誰のものでもないネットワーク';

  @override
  String get onboardingPage2Body =>
      'メッセージは、独立したサーバーによるグローバルネットワーク「Nostr」を通じて流れます。あなたの受信トレイを所有する企業はありません。';

  @override
  String get onboardingPage3Title => '選択の自由';

  @override
  String get onboardingPage3Body =>
      '単一のプロバイダーに縛られることはありません。アイデンティティや連絡先を失うことなく、いつでもブリッジやリレーを切り替えられます。';

  @override
  String get onboardingPage4Title => 'すべてに 1 つのアイデンティティ';

  @override
  String get onboardingPage4Body =>
      'メール送信、プロフィールのフォロー、他のアプリの利用にあなたのアカウントを使用。多くのアプリで動作する、永続的なアイデンティティです。';

  @override
  String get onboardingAppUsageEmail => 'メール';

  @override
  String get onboardingAppUsageSocial => 'SNS';

  @override
  String get onboardingAppUsageArticles => '記事';

  @override
  String get onboardingAppUsageShortVideos => 'ショート動画';

  @override
  String get onboardingAppUsageMusic => '音楽';

  @override
  String get onboardingAppUsageMessaging => 'メッセージ';

  @override
  String get onboardingAppUsageVideoCalls => 'ビデオ通話';

  @override
  String get onboardingAppUsageAppStore => 'アプリストア';

  @override
  String get onboardingAppUsageLiveStreaming => 'ライブ配信';

  @override
  String get onboardingAppUsageCommunities => 'コミュニティ';

  @override
  String get onboardingAppUsagePayments => '決済';

  @override
  String get onboardingPage5Title => '未来のために設計';

  @override
  String get onboardingPage5Body =>
      'プライバシーのために設計されたモダンなアーキテクチャの恩恵を受けましょう。Nmail は、より安全で回復力のあるコミュニケーションへの円滑な移行を支援します。';

  @override
  String get onboardingPage6Title => 'アーリーアクセス';

  @override
  String get onboardingPage6Body =>
      'Nmail とその基盤となるプロトコルはまだ非常に若いです。可能な限りうまく動くように作られていますが、バグが発生したり、一部の機能が遅く感じられたり、不足していることがあります。早期のユーザーとして使ってくださりありがとうございます。あなたの忍耐がこの先を形づくります。';

  @override
  String get onboardingSkip => 'スキップ';

  @override
  String get onboardingNext => '次へ';

  @override
  String get onboardingDone => '完了';

  @override
  String get createIdentityTitle => 'アイデンティティを作成';

  @override
  String get createIdentityAddress => 'アドレス';

  @override
  String get createIdentityCustomUsername => 'カスタムユーザー名';

  @override
  String get createIdentityBridge => 'ブリッジ';

  @override
  String get createIdentityNoBridges => '利用可能なブリッジがありません';

  @override
  String get createIdentityBridgeHint => 'bridge.com';

  @override
  String get createIdentityPreview => 'プレビュー';

  @override
  String get createIdentityPreviewEmpty => 'プレビューを表示するにはアドレスを入力しブリッジを選択してください';

  @override
  String get createIdentityAlreadyExists => 'このアイデンティティは既に存在します';

  @override
  String get leftRailSettings => '設定';

  @override
  String get linkOpenTitle => 'リンクを開きますか?';

  @override
  String get linkCopied => 'リンクをコピーしました';

  @override
  String get debugNotAuthenticated => '未認証';

  @override
  String get debugTestEmailCreated => 'テストメールを作成しゴミ箱に移動しました (31 日前)';

  @override
  String get debugTestEmailPartial => 'メールを作成しゴミ箱に移動しましたが、タイムスタンプを更新できませんでした';

  @override
  String get debugSyncCoverageCleared => '同期カバレッジを消去しました';

  @override
  String debugError(String error) {
    return 'エラー: $error';
  }

  @override
  String get composeSelectAttachments => '添付ファイルを選択';

  @override
  String composePickFilesFailed(String error) {
    return 'ファイルの選択に失敗しました: $error';
  }

  @override
  String get composeFilePickerMissingTitle => 'ファイル選択を利用できません';

  @override
  String get composeFilePickerMissingDescription =>
      'システムの「ファイル」アプリを有効にするか、ファイルマネージャーをインストールしてください。';

  @override
  String composeAttachmentsTooLarge(String files, String limit) {
    return '$files を添付できませんでした: 添付ファイルはメール1通あたり $limit までです';
  }

  @override
  String get composePasteAsPlainText => '書式なしで貼り付け';

  @override
  String get composePasteFailed => 'クリップボードを読み取れませんでした';

  @override
  String get composeForwardPartsFailed => '一部の画像または添付ファイルを読み込めませんでした';

  @override
  String get composeOriginalMessage => '元のメッセージ';

  @override
  String get composeRemoveQuote => '削除';

  @override
  String composeQuoteAttribution(String date, String time, String sender) {
    return '$date $time $sender:';
  }

  @override
  String get composeForwardedMessage => '---------- 転送されたメッセージ ----------';

  @override
  String composeForwardFrom(String sender) {
    return '差出人: $sender';
  }

  @override
  String composeForwardDate(String date, String time) {
    return '日付: $date $time';
  }

  @override
  String composeForwardSubject(String subject) {
    return '件名: $subject';
  }

  @override
  String composeForwardTo(String recipients) {
    return '宛先: $recipients';
  }

  @override
  String composeForwardCc(String recipients) {
    return 'Cc: $recipients';
  }

  @override
  String get composeInvalidRecipient => '宛先の形式が無効です';

  @override
  String get composeAddRecipient => '宛先を 1 つ以上追加してください';

  @override
  String get composeSendFailed => 'メールの送信に失敗しました';

  @override
  String composeRecipientLanguages(String name, String languages) {
    return '$name の使用言語：$languages';
  }

  @override
  String composeRecipientsUnreachable(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names にはリレーリストがないため、メールを受信できません',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUnchecked(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names がメールを受信できるか確認できませんでした。接続を確認してください。',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUncheckedQueued(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names がメールを受信できるかまだ確認できていません。オンラインに戻るとメールが送信されます。',
    );
    return '$_temp0';
  }

  @override
  String get composeSenderUnreachable =>
      'アカウントにリレーリストがありません。メールを送信するには設定で追加してください。';

  @override
  String get composeScheduleSend => '送信を予約';

  @override
  String get composeScheduleClear => '予約を解除';

  @override
  String get composeScheduleTimePast => '未来の時刻を選択してください';

  @override
  String get composeScheduleFailed => 'メールの送信予約に失敗しました';

  @override
  String get scheduledEmpty => '予約済みのメールはありません';

  @override
  String scheduledSendsAt(String time) {
    return '$time に送信';
  }

  @override
  String get scheduledCancel => '送信をキャンセル';

  @override
  String get scheduledCancelFailed => '予約済みメールのキャンセルに失敗しました';

  @override
  String get scheduledStatusPending => '確認待ち';

  @override
  String get scheduledStatusScheduled => '予約済み';

  @override
  String get scheduledStatusSending => '送信中';

  @override
  String get scheduledStatusOverdue => '遅延';

  @override
  String get scheduledStatusFailed => '失敗';

  @override
  String get scheduledStatusError => '拒否';

  @override
  String get draftsEmpty => '下書きはありません';

  @override
  String get draftsNoRecipients => '宛先なし';

  @override
  String get draftsDeleteFailed => '下書きを削除できませんでした';

  @override
  String get draftOpenFailed => '下書きを開けませんでした';

  @override
  String get draftSaveFailed => '下書きを保存できませんでした';

  @override
  String get composeDiscardDraft => '下書きを破棄';

  @override
  String get composeDiscardDraftTitle => 'この下書きを破棄しますか?';

  @override
  String get composeDiscardDraftMessage => 'すべてのデバイスから削除されます。';

  @override
  String get profileLoadFailed => 'プロフィールデータの読み込みに失敗しました';

  @override
  String get profileSelectPicture => 'プロフィール画像を選択';

  @override
  String get profileUploadError => 'アップロード中にエラーが発生しました';

  @override
  String get profileUpdateFailed => 'プロフィールの更新に失敗しました';

  @override
  String get authEnterUsername => 'ユーザー名を入力してください';

  @override
  String createIdentityFailed(String error) {
    return 'アイデンティティの作成に失敗しました: $error';
  }

  @override
  String get dateYesterday => '昨日';

  @override
  String get notFoundTitle => 'ページが見つかりません';

  @override
  String get notFoundBackToInbox => '受信トレイに戻る';

  @override
  String get startupErrorTitle => 'Nmail を起動できませんでした';

  @override
  String get startupErrorBody =>
      'ローカルデータの読み込みに失敗しました。下の詳細をコピーして GitHub で報告してください。問題の修正に役立ちます。';

  @override
  String get startupErrorWebHint =>
      'サイトのストレージのブロック、プライベートウィンドウ、ブラウザ拡張機能が主な原因です。ページを再読み込みするか、このサイトにデータの保存を許可してください。';

  @override
  String get startupErrorDetails => 'エラーの詳細';

  @override
  String get startupErrorCopyDetails => '詳細をコピー';

  @override
  String get startupErrorReport => 'GitHub で報告';

  @override
  String get backgroundPresetAnimatedWaves => '動く波';

  @override
  String get backgroundPresetSoftGradient => '柔らかなグラデーション';

  @override
  String get backgroundPresetBloomImage => '花のイメージ';

  @override
  String get relaySetupSearching => 'リレーリストを検索しています...';

  @override
  String get relaySetupUnreachableTitle => 'どのリレーにも接続できません';

  @override
  String get relaySetupUnreachableDescription =>
      'どのリレーからも応答がない間は、リレーリストが存在するかどうか判断できません。接続を確認してもう一度お試しください。';

  @override
  String get relaySetupRetry => '再試行';

  @override
  String get relaySetupMissingTitle => 'リレーリストが見つかりませんでした';

  @override
  String get relaySetupMissingDescription =>
      'リレーリストは、あなたのアカウントがどこにあるかをアプリに伝えます。すでにお持ちなら探す場所を教えてください。お持ちでなければ今すぐ作成できます。';

  @override
  String get relaySetupHintLabel => 'どこを探しますか？';

  @override
  String get relaySetupHintHelper =>
      'リレー、Nostr アドレス、または nprofile。他人のものでも構いません。';

  @override
  String get relaySetupHintHint => 'wss://relay.example.com';

  @override
  String get relaySetupHintErrorEmpty =>
      'リレー、Nostr アドレス、または nprofile を入力してください';

  @override
  String get relaySetupHintErrorNpub =>
      'npub にはリレーが含まれていません。nprofile、Nostr アドレス、またはリレー URL を使ってください。';

  @override
  String get relaySetupHintErrorMalformed =>
      'リレー、Nostr アドレス、nprofile のいずれでもありません';

  @override
  String get relaySetupSearch => '検索';

  @override
  String get relaySetupHintNotFound => 'そこにはあなたのアカウントのリレーリストがありません';

  @override
  String get relaySetupHintUnreachable => 'そのリレーに接続できませんでした';

  @override
  String get relaySetupHintNip05NotFound => 'その Nostr アドレスはリレーを示していません';

  @override
  String get relaySetupHintNip05Unreachable => 'その Nostr アドレスを解決できませんでした';

  @override
  String get relaySetupFoundTitle => 'リレーリストが見つかりました';

  @override
  String relaySetupFoundCount(int count) {
    return 'リレー $count 件';
  }

  @override
  String get relaySetupUseFoundList => 'このリストを使う';

  @override
  String get relaySetupSearchAgain => '別の場所を探す';

  @override
  String get relaySetupOr => 'または';

  @override
  String get relaySetupCreate => '新しいリレーリストを作成';

  @override
  String get relaySetupCreateDescription => '設定からいつでも変更できます。';

  @override
  String get mailboxFolders => 'フォルダ';

  @override
  String get mailboxTags => 'タグ';

  @override
  String get mailboxNewFolder => '新しいフォルダ';

  @override
  String get mailboxNewTag => '新しいタグ';

  @override
  String get mailboxEditFolder => 'フォルダを編集';

  @override
  String get mailboxEditTag => 'タグを編集';

  @override
  String get mailboxEdit => '編集';

  @override
  String get mailboxName => '名前';

  @override
  String get mailboxNameTaken => 'この名前はすでに使われています';

  @override
  String get mailboxColor => '色';

  @override
  String get mailboxColorAuto => '自動の色';

  @override
  String colorName(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'red': '赤',
      'pink': 'ピンク',
      'orange': 'オレンジ',
      'yellow': '黄',
      'green': '緑',
      'darkGreen': '深緑',
      'lightBlue': '水色',
      'cyan': 'シアン',
      'blue': '青',
      'lavender': 'ラベンダー',
      'purple': '紫',
      'gray': 'グレー',
      'brown': '茶',
      'other': '色',
    });
    return '$_temp0';
  }

  @override
  String get mailboxColorCustom => 'カスタムカラー';

  @override
  String get mailboxColorHue => '色相';

  @override
  String get mailboxColorHex => '16進コード';

  @override
  String get mailboxRules => 'ルール';

  @override
  String get mailboxRulesFolderHelp => '入力したすべての条件を満たすメールがこのフォルダに入ります。';

  @override
  String get mailboxRulesTagHelp => '入力したすべての条件を満たすメールにこのタグが付きます。';

  @override
  String get mailboxRuleFrom => '差出人';

  @override
  String get mailboxRuleFromHint => 'github.com, alice@example.com';

  @override
  String get mailboxRuleListHelper => '複数の値はカンマで区切ります';

  @override
  String get mailboxRuleSubject => '件名に含む';

  @override
  String get mailboxRuleAttachment => '添付ファイル';

  @override
  String get mailboxRuleAnyAttachment => '指定なし';

  @override
  String get mailboxRuleWithAttachment => 'あり';

  @override
  String get mailboxRuleWithoutAttachment => 'なし';

  @override
  String mailboxRuleSummaryFrom(String values) {
    return '差出人: $values';
  }

  @override
  String mailboxRuleSummarySubject(String values) {
    return '件名に含む: $values';
  }

  @override
  String get mailboxRuleSummaryWithAttachment => '添付ファイルあり';

  @override
  String get mailboxRuleSummaryWithoutAttachment => '添付ファイルなし';

  @override
  String get mailboxSaveFailed => '保存できませんでした。もう一度お試しください。';

  @override
  String mailboxDeleteTitle(String name) {
    return '「$name」を削除しますか?';
  }

  @override
  String mailboxDeleteFolderMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のメールは受信トレイか送信済みに戻ります。',
      zero: 'このフォルダは空です。',
    );
    return '$_temp0';
  }

  @override
  String mailboxDeleteTagMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のメールからタグが外れます。',
      zero: 'このタグが付いたメールはありません。',
    );
    return '$_temp0';
  }

  @override
  String get mailboxMoveTo => '移動先';

  @override
  String get mailboxApply => '適用';

  @override
  String get mailboxAppliedByRule => 'ルールで付与';

  @override
  String get mailboxNoFolders => 'フォルダを作ると、メールを手動またはルールで整理できます。';

  @override
  String get mailboxNoTags => 'タグを作ると、メールを手動またはルールで分類できます。';

  @override
  String mailboxRemoveTag(String name) {
    return '$name を外す';
  }

  @override
  String get mailboxEmptyFolder => 'このフォルダは空です';

  @override
  String get mailboxEmptyTag => 'このタグが付いたメールはありません';

  @override
  String get mailboxSettingsTitle => 'フォルダとタグ';

  @override
  String mailboxUnreadCount(int count) {
    return '未読 $count 件';
  }

  @override
  String mailboxPendingSenders(int count) {
    return '承認待ちの送信者 $count 人';
  }

  @override
  String get senderAccept => '送信者を承認';

  @override
  String get senderBlock => '送信者をブロック';

  @override
  String get senderUnblock => '送信者のブロックを解除';

  @override
  String get senderVerdictFailed => '送信者を更新できませんでした';

  @override
  String get requestsAccept => '承認';

  @override
  String get requestsBlock => 'ブロック';

  @override
  String requestsEmailCount(int count) {
    return 'メール $count 件';
  }

  @override
  String get requestsAcceptAll => 'すべて承認';

  @override
  String get requestsAcceptAllTitle => 'すべての送信者を承認しますか?';

  @override
  String requestsAcceptAllMessage(int count) {
    return 'リクエストの送信者 $count 人を承認し、そのメールを受信トレイに移動します。';
  }

  @override
  String get emailRequestBanner => 'この送信者を承認すると、メールが受信トレイに届きます。';

  @override
  String get emailBlockedBanner => 'この送信者はブロック済みです。';

  @override
  String pendingSendersBannerMessage(int count) {
    return 'リクエストで $count 人の新しい送信者が承認を待っています';
  }

  @override
  String get pendingSendersBannerReview => '確認';

  @override
  String settingsUpdateAvailable(String version) {
    return 'バージョン $version が利用可能';
  }

  @override
  String get settingsUpdateInstall => 'アップデート';

  @override
  String get settingsUpdateReload => '再読み込み';

  @override
  String get leftRailSettingsUpdateAvailable => '設定、アップデートあり';

  @override
  String get inboxMenuUpdateAvailable => 'メニュー、アップデートあり';

  @override
  String get settingsBackup => 'バックアップ';

  @override
  String get backupIntro =>
      'バックアップは、メール、フォルダ、下書き、設定、連絡先を含むファイルです。メールは暗号化されたまま保存され、開けるのはあなたの鍵だけです。サーバーがメールを失ったときに取り戻せるよう、安全な場所に保管してください。';

  @override
  String get backupExport => 'バックアップをエクスポート';

  @override
  String get backupExportSubtitle => 'メールボックス全体をファイルに保存します';

  @override
  String get backupRestore => 'バックアップを復元';

  @override
  String get backupRestoreSubtitle => 'このアカウントのバックアップからメールを取り戻します';

  @override
  String backupExportSaved(String path) {
    return 'バックアップを保存しました: $path';
  }

  @override
  String backupExportMissingBlobs(int count) {
    return '大きなメール $count 件を含められませんでした: 内容を取得できません';
  }

  @override
  String backupExportFailed(String error) {
    return 'バックアップのエクスポートに失敗しました: $error';
  }

  @override
  String get backupRestored => 'バックアップを復元しました';

  @override
  String backupRestoreRejected(int count) {
    return '無効な項目 $count 件をスキップしました';
  }

  @override
  String get backupRestoreWrongAccount =>
      'このバックアップは別のアカウントのものです。そのアカウントに切り替えてから復元してください。';

  @override
  String get backupRestoreInvalidFile => 'このファイルは Nmail のバックアップではありません';

  @override
  String backupRestoreFailed(String error) {
    return 'バックアップの復元に失敗しました: $error';
  }

  @override
  String get backupMailTitle => 'ほかのメールアプリ';

  @override
  String get backupMailDescription =>
      'フォルダごとに 1 つの mbox ファイルです。Thunderbird、Apple Mail など多くのメールアプリで読み込めます。メールは暗号化されていません。';

  @override
  String get backupExportMail => 'メールをエクスポート';

  @override
  String backupExportMailSaved(String path) {
    return 'メールをエクスポートしました: $path';
  }

  @override
  String backupExportMailMissing(int count) {
    return 'メール $count 件を含められませんでした: 内容を取得できません';
  }

  @override
  String backupExportMailFailed(String error) {
    return 'メールのエクスポートに失敗しました: $error';
  }

  @override
  String get settingsStorage => 'ストレージ';

  @override
  String get storageIntro =>
      'Nmail はメールと、それを運んできた Nostr イベントをこのデバイスに保存します。そのためオフラインでも動作し、ネットワークなしでメールボックスを再構築できます。';

  @override
  String get storageOnDevice => 'このデバイス';

  @override
  String get storageMail => 'メール';

  @override
  String get storageMailSubtitle => 'すぐに読める、復号済みのメール';

  @override
  String get storageNostrEvents => 'Nostr イベント';

  @override
  String get storageNostrEventsSubtitle => 'リレーから受け取ったままのイベント';

  @override
  String get storageLargeEmails => '大きなメール';

  @override
  String get storageLargeEmailsSubtitle => 'Nostr イベントに収まらず、暗号化したまま保存';

  @override
  String get storageAttachments => '添付ファイル';

  @override
  String get storageAttachmentsSubtitle => 'メールから取り出したコピー。必要なときに再作成されます';

  @override
  String get storageCleanUp => 'クリーンアップ';

  @override
  String get storageCleanUpDescription =>
      '添付ファイルのコピーを削除します。開くとメールから再作成されます。データベースも圧縮します。メールはこのデバイスに残ります。';

  @override
  String get storageFreeSpace => '空き容量を増やす';

  @override
  String storageFreeSpaceSubtitle(String size) {
    return '何も失わずに $size を解放できます';
  }

  @override
  String get storageNothingToFree => '今のところ解放できる容量はありません';

  @override
  String storageFreeSpaceFailed(String error) {
    return '容量を解放できませんでした: $error';
  }

  @override
  String get emailNotDownloaded => '未ダウンロードのメール';

  @override
  String emailNotDownloadedSized(String size) {
    return '未ダウンロードのメール ($size)';
  }

  @override
  String get emailNotDownloadedDescription =>
      'このメールは、差出人に設定された自動ダウンロードの上限を超えています。';

  @override
  String emailDownloadSized(String size) {
    return 'ダウンロード ($size)';
  }

  @override
  String get emailDownloadFailed => 'このメールをダウンロードできませんでした';

  @override
  String get settingsAutoDownload => '自動ダウンロード';

  @override
  String get settingsAutoDownloadDescription =>
      '選択したサイズを超えるメールは、ダウンロードするまで待機します。ブロックした差出人のメールは、小さいものだけがダウンロードされます。';

  @override
  String get settingsAutoDownloadAccepted => '承認済みの差出人';

  @override
  String get settingsAutoDownloadOthers => 'リクエストの差出人';

  @override
  String get settingsAutoDownloadSmallOnly => '小さいメールのみ';

  @override
  String get settingsAutoDownloadAlways => '常に';

  @override
  String settingsAutoDownloadUpTo(String size) {
    return '$size まで';
  }

  @override
  String signerRequestsWaiting(int count) {
    return '署名の承認待ちのリクエスト $count 件';
  }

  @override
  String get signerRequestsTitle => '署名の承認待ち';

  @override
  String signerRequestsHint(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'browserExtension': 'ブラウザ拡張機能で承認してください。',
      'signerApp': '署名アプリで承認してください。',
      'bunker': 'リモート署名で承認してください。',
      'other': '署名ツールで承認してください。',
    });
    return '$_temp0';
  }

  @override
  String signerRequestsSign(int count) {
    return '署名 $count 件';
  }

  @override
  String signerRequestsEncrypt(int count) {
    return '暗号化 $count 件';
  }

  @override
  String signerRequestsDecrypt(int count) {
    return '復号 $count 件';
  }

  @override
  String signerRequestsConnect(int count) {
    return '接続リクエスト $count 件';
  }

  @override
  String get getTheApp => 'アプリをダウンロード';

  @override
  String getAppDownloadFor(String platform) {
    return '$platform 版をダウンロード';
  }

  @override
  String get getAppTitle => 'すべてのデバイスで Nmail を';

  @override
  String get getAppBody => '同じアカウントでログインすれば、すべてのメールが見つかります。';

  @override
  String get getAppInstallZapstore => 'Zapstore でインストール';

  @override
  String get getAppDownloadApk => 'APK をダウンロード';

  @override
  String get getAppAllDownloads => 'GitHub のすべてのダウンロード';

  @override
  String get menuAbout => 'Nmailについて';

  @override
  String get menuHide => 'Nmailを非表示';

  @override
  String get menuHideOthers => 'ほかを非表示';

  @override
  String get menuShowAll => 'すべてを表示';

  @override
  String get menuQuit => 'Nmailを終了';

  @override
  String get menuEdit => '編集';

  @override
  String get menuRedo => 'やり直す';

  @override
  String get menuView => '表示';

  @override
  String get menuWindow => 'ウインドウ';

  @override
  String get menuMinimize => 'しまう';

  @override
  String get menuZoom => '拡大/縮小';

  @override
  String get menuBringAllToFront => 'すべてを手前に移動';

  @override
  String get menuHelp => 'ヘルプ';
}
