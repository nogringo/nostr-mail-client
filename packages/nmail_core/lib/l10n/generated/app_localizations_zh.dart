// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get actionCancel => '取消';

  @override
  String get actionSave => '保存';

  @override
  String get actionDelete => '删除';

  @override
  String get actionAdd => '添加';

  @override
  String get actionClear => '清除';

  @override
  String get actionContinue => '继续';

  @override
  String get actionCopy => '复制';

  @override
  String get actionOpen => '打开';

  @override
  String get actionReset => '重置';

  @override
  String get actionUndo => '撤销';

  @override
  String get actionRemove => '移除';

  @override
  String get actionRename => '重命名';

  @override
  String get actionDiscard => '放弃';

  @override
  String get actionKeepEditing => '继续编辑';

  @override
  String get actionFinish => '完成';

  @override
  String get discardChangesTitle => '放弃更改?';

  @override
  String get discardChangesMessage => '您有未保存的更改。现在离开将被放弃。';

  @override
  String get stateLoadingEllipsis => '加载中...';

  @override
  String get stateResetting => '重置中...';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsAppearance => '外观';

  @override
  String get settingsBackground => '背景';

  @override
  String get settingsDynamicTheme => '动态主题';

  @override
  String get settingsDynamicThemeSubtitle => '根据背景图片生成颜色';

  @override
  String get settingsThemeColor => '主题颜色';

  @override
  String get settingsPaletteStyle => '调色板样式';

  @override
  String settingsPaletteStyleName(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'tonalSpot': '色调',
      'fidelity': '保真',
      'monochrome': '单色',
      'neutral': '中性',
      'vibrant': '鲜艳',
      'expressive': '富有表现力',
      'content': '内容',
      'rainbow': '彩虹',
      'fruitSalad': '水果沙拉',
      'other': '色调',
    });
    return '$_temp0';
  }

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsLanguageSystem => '系统默认';

  @override
  String get settingsLanguageDialogTitle => '选择语言';

  @override
  String get settingsNotifications => '通知';

  @override
  String get settingsMessages => '消息';

  @override
  String get settingsEnableNotifications => '启用通知';

  @override
  String get settingsEnableNotificationsSubtitle => '收到新邮件时通知您。';

  @override
  String get notificationChannelName => '邮件';

  @override
  String get notificationChannelDescription => '新邮件通知';

  @override
  String get notificationNewEmail => '新邮件';

  @override
  String get settingsUnifiedPushDistributorMissingTitle => '推送通知不可用';

  @override
  String get settingsUnifiedPushDistributorMissingSubtitle =>
      '安装 Sunup 等 UnifiedPush 分发器，以便在后台接收通知。';

  @override
  String get settingsUnifiedPushDistributorInstallSunup => '安装 Sunup';

  @override
  String get settingsAlwaysLoadImages => '始终加载图片';

  @override
  String get settingsAlwaysLoadImagesSubtitle => '为保护隐私,图片默认被屏蔽';

  @override
  String get settingsScreenSecurity => '屏幕安全';

  @override
  String get settingsScreenSecuritySubtitle => '阻止截屏,并在最近任务中隐藏内容';

  @override
  String get settingsPreferNostr => '通过 Nostr 接收';

  @override
  String get settingsPreferNostrSubtitle => '关闭时，发往您 NIP-05 地址的邮件将通过 SMTP 送达';

  @override
  String get settingsPreferNostrSaveFailed => '无法保存,请重试。';

  @override
  String get settingsIdentities => '身份';

  @override
  String get settingsEmailSignatureDefault => '通过 Nmail 发送';

  @override
  String get signaturesTitle => '签名';

  @override
  String get signaturesListHeader => '你的签名';

  @override
  String signaturesEmptyDescription(String text) {
    return '在你创建签名之前,邮件末尾会附上“$text”。';
  }

  @override
  String get signaturesLegacyName => '签名';

  @override
  String get signaturesNew => '新建签名';

  @override
  String get signaturesEdit => '编辑签名';

  @override
  String get signaturesDefaultHeader => '默认';

  @override
  String get signaturesDefaultDescription => '用于没有单独选择的地址。';

  @override
  String get signatureUseNew => '新邮件';

  @override
  String get signatureUseReply => '回复和转发';

  @override
  String get signatureNone => '无签名';

  @override
  String signatureInheritDefault(String name) {
    return '默认($name)';
  }

  @override
  String get signatureName => '名称';

  @override
  String get signatureNameHint => '例如:工作、个人';

  @override
  String get signatureNameTaken => '已有签名使用此名称';

  @override
  String get signatureContent => '内容';

  @override
  String get signatureContentHint => '你的姓名、职位、链接等';

  @override
  String get signatureAddImage => '添加图片';

  @override
  String get signatureImageFailed => '无法添加图片。';

  @override
  String get signatureSaveFailed => '无法保存,请重试。';

  @override
  String signatureDeleteTitle(String name) {
    return '删除“$name”?';
  }

  @override
  String get signatureDeleteMessage => '使用此签名的地址将不带签名发送。';

  @override
  String get composeSignatureImagesFailed => '无法加载签名图片,邮件将不含图片发送。';

  @override
  String get settingsDohServer => 'DNS-over-HTTPS 服务器';

  @override
  String get settingsDohServerDescription => '检查 Nostr 地址是否也能接收电子邮件。';

  @override
  String get settingsDohServerHelper => '留空则使用默认服务器。';

  @override
  String get settingsDohServerInvalid => '请输入 https:// 地址';

  @override
  String get settingsSchedulerDvms => '定时发送';

  @override
  String get settingsSchedulerDvmsDescription => '这些服务会在所选时间发送您的邮件。只需其中一个在线即可。';

  @override
  String get settingsSchedulerDvmAdd => '添加服务';

  @override
  String get settingsSchedulerDvmDefault => '默认服务';

  @override
  String get settingsSchedulerDvmSilent => '没有响应';

  @override
  String get settingsSchedulerDvmHelper => '输入 npub，或输入 nprofile 以同时指定其中继。';

  @override
  String get settingsSchedulerDvmInvalid => '请输入 npub 或 nprofile';

  @override
  String get settingsSchedulerDvmSaveFailed => '无法保存,请重试。';

  @override
  String get settingsHosting => '托管';

  @override
  String get settingsDebugTools => '调试工具';

  @override
  String get aboutDebugToolsUnlocked => '调试工具现已在设置中可用';

  @override
  String get settingsCopySyncCode => '复制同步码';

  @override
  String get settingsSyncCodeCopied => '已复制同步码';

  @override
  String get settingsSyncCodeAuthReason => '任何拥有您同步码的人都可以访问您的账户。';

  @override
  String get settingsSyncCodeAuthMacosReason => '复制您的同步码';

  @override
  String get deviceAuthTitle => '确认是您本人';

  @override
  String get settingsLogOut => '退出登录';

  @override
  String get actionLogOut => '退出登录';

  @override
  String get logoutDialogTitle => '要退出此账户吗？';

  @override
  String get logoutDialogMessage =>
      '此账户及其本地数据将从本设备中移除。您的消息仍保留在您的中继上，再次登录后会重新同步。';

  @override
  String get settingsResetApplication => '重置应用';

  @override
  String get settingsResetConfirmMessage =>
      '这将删除所有本地数据,包括设置和背景图片,并将您注销。\n\n此操作无法撤销。';

  @override
  String get settingsResetApplicationFailed => '无法重置应用';

  @override
  String get settingsDeleteAccount => '删除账户';

  @override
  String get settingsDeleteAccountTitle => '删除此账户？';

  @override
  String get settingsDeleteAccountMessage => '将请求各中继删除您的消息和个人资料,并从此设备移除该账户。';

  @override
  String get settingsDeleteAccountWarning => '此操作无法撤销。已删除的内容无法恢复。';

  @override
  String get settingsDeleteAccountConfirmWord => '删除';

  @override
  String settingsDeleteAccountConfirmLabel(String word) {
    return '输入 $word 以确认';
  }

  @override
  String get settingsDeleteAccountSignFailed => '请求未被签名。没有删除任何内容。';

  @override
  String get accountDeletedTitle => '已从此设备删除账户';

  @override
  String accountDeletedRelayCount(int erased, int total) {
    return '$total 个中继中有 $erased 个已删除您的数据';
  }

  @override
  String get accountDeletedRelayErased => '已删除';

  @override
  String get accountDeletedRelayNotErased => '未删除';

  @override
  String get accountDeletedRelayPending => '发送中';

  @override
  String get accountDeletedPendingNote => '其余中继将在您下次打开应用时再次联系。';

  @override
  String get settingsAbout => '关于';

  @override
  String get settingsDeveloper => '开发者';

  @override
  String get settingsLicense => '许可证';

  @override
  String get settingsSourceCode => '源代码';

  @override
  String get settingsSourceCodeSubtitle => '在 GitHub 上查看';

  @override
  String get settingsPrivacyPolicy => '隐私政策';

  @override
  String get settingsPrivacyPolicySubtitle => 'Apple App Store 隐私详情';

  @override
  String get settingsEarlyAccess => '抢先体验';

  @override
  String get settingsEarlyAccessMessage =>
      'Nmail 及其背后的协议都还很年轻。一切都尽力做到最好，但仍可能出现 bug，有些功能可能显得缓慢或缺失。感谢你成为早期用户。';

  @override
  String get settingsTheme => '主题';

  @override
  String get settingsThemeAuto => '自动';

  @override
  String get settingsThemeLight => '浅色';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsCommunityThemes => '社区主题';

  @override
  String get communityThemesFilterAll => '全部';

  @override
  String get communityThemesSearchHint => '搜索主题';

  @override
  String get communityThemesWithImage => '有图片';

  @override
  String get communityThemesWithoutImage => '无图片';

  @override
  String get communityThemesEmpty => '未找到主题';

  @override
  String get communityThemesRetry => '重试';

  @override
  String get communityThemesImageError => '无法下载此主题的背景图片';

  @override
  String get communityThemesAllColors => '所有颜色';

  @override
  String get communityThemesNoMatch => '没有符合这些筛选条件的主题';

  @override
  String get communityThemesSensitive => '敏感内容';

  @override
  String get communityThemesUnfollowedImage => '来自你未关注的人的图片';

  @override
  String get communityThemesUnfollowedNotice => '你未关注的人的图片已隐藏。';

  @override
  String get communityThemesShowAll => '全部显示';

  @override
  String get communityThemesShowImage => '显示图片';

  @override
  String get communityThemesUnfollowedShownNotice => '正在显示你未关注的人的图片。';

  @override
  String get communityThemesHideAll => '全部隐藏';

  @override
  String get communityThemesHideImage => '隐藏图片';

  @override
  String get communityThemesShow => '显示';

  @override
  String get communityThemesShare => '分享我的主题';

  @override
  String get communityThemesShareName => '主题名称';

  @override
  String get communityThemesSharePublic => '所有人都可以查看并应用此主题。';

  @override
  String get communityThemesSharePublicWithImage => '所有人都可以查看并应用此主题，包括背景图片。';

  @override
  String get communityThemesShareNsfw => 'NSFW 内容';

  @override
  String get communityThemesShareAction => '分享';

  @override
  String get communityThemesShareError => '无法分享你的主题';

  @override
  String communityThemesShareCopy(String title) {
    return '你的外观已是已发布的主题「$title」。请修改外观以分享新主题。';
  }

  @override
  String get communityThemesShareCopyUnnamed => '你的外观已是已发布的主题。请修改外观以分享新主题。';

  @override
  String get communityThemeApply => '应用';

  @override
  String get communityThemeCurrent => '当前主题';

  @override
  String get communityThemeCopyLink => '复制链接';

  @override
  String communityThemeByAuthor(String name) {
    return '作者: $name';
  }

  @override
  String get communityThemeNotFound => '未找到主题';

  @override
  String get communityThemeMuteAuthor => '屏蔽作者';

  @override
  String communityThemeMuteTitle(String name) {
    return '要屏蔽 $name 吗？';
  }

  @override
  String get communityThemeMuteMessage => '你将不再看到此人的主题。';

  @override
  String get communityThemeMuteAction => '屏蔽';

  @override
  String get communityThemeMuteError => '无法屏蔽此作者';

  @override
  String get communityThemeReport => '举报主题';

  @override
  String get communityThemeReportTitle => '举报此主题';

  @override
  String get communityThemeReportNudity => '裸露或色情内容';

  @override
  String get communityThemeReportProfanity => '冒犯性或仇恨内容';

  @override
  String get communityThemeReportIllegal => '违法内容';

  @override
  String get communityThemeReportSpam => '垃圾信息';

  @override
  String get communityThemeReportOther => '其他';

  @override
  String get communityThemeReportAuthor => '同时举报作者';

  @override
  String get communityThemeReportAuthorHint => '针对此人发布的所有内容，而不仅是主题。';

  @override
  String get communityThemeReportPublic => '所有人都能看到你的举报。';

  @override
  String get communityThemeReportAction => '举报';

  @override
  String get communityThemeReportError => '无法发送举报';

  @override
  String get settingsBackgroundDefaultLabel => '系统颜色';

  @override
  String get settingsBackgroundSelectLabel => '选择背景图片';

  @override
  String get settingsBackgroundDeleteLabel => '删除背景图片';

  @override
  String get settingsBackgroundAddLabel => '添加背景图片';

  @override
  String get settingsBackgroundDeleteTitle => '删除背景';

  @override
  String get settingsBackgroundDeleteMessage => '从已保存的背景中移除此图片?';

  @override
  String get settingsBackgroundDeleteFailed => '删除图片失败';

  @override
  String get settingsBackgroundDialogTitle => '背景';

  @override
  String get settingsBackgroundSelectFile => '选择文件';

  @override
  String get settingsBackgroundPasteUrl => '粘贴 URL';

  @override
  String get settingsBackgroundUrlTitle => '背景 URL';

  @override
  String get settingsBackgroundUrlHint => 'https://example.com/image.jpg';

  @override
  String get settingsBackgroundCopyFailed => '复制图片失败';

  @override
  String get settingsBackgroundUrlError => '图片无法访问(CORS 或网络错误)';

  @override
  String get settingsBackgroundDownloadFailed => '下载图片失败';

  @override
  String get hostingRecommended => '推荐:';

  @override
  String hostingWillBeAddedAs(String url) {
    return '将以以下方式添加: $url';
  }

  @override
  String get relayAddTitle => '添加中继';

  @override
  String get relayUrlLabel => '中继 URL';

  @override
  String get relayUrlHint => 'wss://relay.example.com';

  @override
  String get relayInvalidUrl => '无效的中继 URL';

  @override
  String get relayDirection => '方向';

  @override
  String get relayReadWrite => '读和写';

  @override
  String get relayRead => '读';

  @override
  String get relayWrite => '写';

  @override
  String get relayReadWriteDescription => '两者兼顾';

  @override
  String get relayReadDescription => '接收发给您的内容';

  @override
  String get relayWriteDescription => '从您的账号发布';

  @override
  String get relayMarkerReadWrite => '读/写';

  @override
  String get relayMarkerRead => '读';

  @override
  String get relayMarkerWrite => '写';

  @override
  String get relayInboxOutboxTitle => '收件箱/发件箱中继';

  @override
  String get relayInboxOutboxDescription => '您的账号用于发布和读取的中继。';

  @override
  String get relayAdd => '添加中继';

  @override
  String get relayRemoveTooltip => '移除中继';

  @override
  String get relayKeepOneTooltip => '中继列表至少需要一个中继';

  @override
  String get relayInboxOutboxEmpty => '未配置收件箱/发件箱中继';

  @override
  String get dmRelayAddTitle => '添加 DM 中继';

  @override
  String get dmRelaySectionTitle => 'DM 中继';

  @override
  String get dmRelayDescription => '接收加密消息的中继。';

  @override
  String get dmRelayAdd => '添加 DM 中继';

  @override
  String get dmRelayEmpty => '未配置 DM 中继';

  @override
  String get privateRelayAddTitle => '添加私有中继';

  @override
  String get privateRelaySectionTitle => '私有中继';

  @override
  String get privateRelayDescription => '存储草稿等私人数据的中继。';

  @override
  String get privateRelayAdd => '添加私有中继';

  @override
  String get privateRelayEmpty => '未配置私有中继';

  @override
  String get privateRelayLoadFailed => '无法读取你的私有中继。请重新打开此页面重试。';

  @override
  String get bridgeAddTitle => '添加桥接';

  @override
  String get bridgeDomainLabel => '桥接域名';

  @override
  String get bridgeDomainHint => 'bridge.example.com';

  @override
  String get bridgeInvalidDomain => '无效的域名';

  @override
  String get bridgeSectionTitle => '桥接';

  @override
  String get bridgeDescription => '为您提供标准邮箱地址的域名。';

  @override
  String get bridgeAdd => '添加桥接';

  @override
  String get bridgeEmpty => '未配置桥接';

  @override
  String get bridgeDefault => '默认桥接';

  @override
  String get blossomAddTitle => '添加 Blossom 服务器';

  @override
  String get blossomServerUrlLabel => '服务器 URL';

  @override
  String get blossomServerUrlHint => 'https://blossom.example.com';

  @override
  String get blossomInvalidUrl => '无效的服务器 URL';

  @override
  String get blossomSectionTitle => '文件托管';

  @override
  String get blossomDescription => '存储附件和图片的服务器。';

  @override
  String get blossomAdd => '添加服务器';

  @override
  String get blossomRemoveTooltip => '移除服务器';

  @override
  String get blossomEmpty => '未配置 Blossom 服务器';

  @override
  String get blossomInboxSectionTitle => '收件服务器';

  @override
  String get blossomInboxDescription => '接收发给你的大邮件的服务器。';

  @override
  String get blossomInboxEmpty => '没有收件服务器，发件人会使用你的文件托管';

  @override
  String get connectivitySectionTitle => '实时连接';

  @override
  String connectivityConnectedCount(int connected, int total) {
    return '已连接 $total 个中继中的 $connected 个';
  }

  @override
  String get connectivityConnected => '已连接';

  @override
  String get connectivityDisconnected => '未连接';

  @override
  String get connectivityDeviceOffline => '无网络连接';

  @override
  String get syncStatusSectionTitle => '同步状态';

  @override
  String get syncStatusEmpty => '暂无同步数据';

  @override
  String get syncStatusResync => '重新同步';

  @override
  String get syncStatusResyncSubtitle => '如果收件箱看起来不完整，请从中继重新下载全部内容。';

  @override
  String get syncStatusBeginningOfTime => '时间的起点';

  @override
  String get identitiesTitle => '身份';

  @override
  String get identitiesEmptyTitle => '暂无身份';

  @override
  String get identitiesEmptyMessage => '创建一个以从自定义地址发送邮件。';

  @override
  String get identitiesCreate => '创建身份';

  @override
  String get accountsTitle => '账户';

  @override
  String get accountsRemove => '移除账户';

  @override
  String get accountsRemoveTitle => '移除此账户？';

  @override
  String accountsRemoveMessage(String name) {
    return '$name 将从此设备移除，其本地数据也会被清除：邮件、联系人和设置。中继上的数据不会被删除。';
  }

  @override
  String get accountsRemoveKeyWarning => '请先保存此账户的同步码。没有它将无法再次登录。';

  @override
  String get accountsRemoveLastWarning => '这是您最后一个账户，因此您将被登出。';

  @override
  String get accountsRemoveFailed => '无法移除此账户';

  @override
  String get accountSignerPrivateKey => '同步码';

  @override
  String get accountSignerExtension => '浏览器扩展';

  @override
  String get accountSignerApp => '签名应用';

  @override
  String get accountSignerBunker => '远程签名器';

  @override
  String get accountSignerExternal => '外部签名器';

  @override
  String get debugToolsEmailTesting => '邮件测试';

  @override
  String get debugToolsCreateOldTrashed => '创建旧的已删除邮件';

  @override
  String get debugToolsCreateOldTrashedDescription =>
      '在回收站创建一封 31 天前的测试邮件。用于测试「删除旧邮件」功能。';

  @override
  String get debugToolsTriggerNotification => '触发测试通知';

  @override
  String get debugToolsTriggerNotificationDescription =>
      '像收到新邮件一样显示本地通知，用于测试通知显示和点击处理。';

  @override
  String get debugToolsSync => '同步';

  @override
  String get debugToolsClearSyncCoverage => '清除同步覆盖范围';

  @override
  String get debugToolsClearSyncCoverageDescription =>
      '忘记已从各中继获取的时间段，让同步引擎重新获取全部历史记录。不会删除任何消息。';

  @override
  String get debugToolsHide => '隐藏调试工具';

  @override
  String get debugToolsHideDescription =>
      '从设置中移除调试工具。如需重新显示，请在「关于」中点按 Nmail 卡片 7 次。';

  @override
  String get debugNotificationPermissionDenied => '通知权限被拒绝。';

  @override
  String get folderInbox => '收件箱';

  @override
  String get folderSent => '已发送';

  @override
  String get folderTrash => '回收站';

  @override
  String get folderArchive => '归档';

  @override
  String get folderRequests => '请求';

  @override
  String get folderSpam => '垃圾邮件';

  @override
  String get folderScheduled => '定时邮件';

  @override
  String get folderDrafts => '草稿';

  @override
  String get inboxEmptyInbox => '暂无邮件';

  @override
  String get inboxEmptySent => '没有已发送邮件';

  @override
  String get inboxEmptyTrash => '回收站为空';

  @override
  String get inboxEmptyArchive => '归档为空';

  @override
  String get inboxEmptyRequests => '没有请求';

  @override
  String get inboxEmptyRequestsHint => '新发件人的邮件会出现在这里。接受发件人后，其邮件将进入收件箱。';

  @override
  String get inboxEmptySpam => '没有垃圾邮件';

  @override
  String get inboxSyncFromRelays => '刷新';

  @override
  String get inboxSearch => '搜索';

  @override
  String get inboxSync => '刷新';

  @override
  String get inboxMenu => '菜单';

  @override
  String get inboxClearSelection => '清除选择';

  @override
  String inboxSelectedCount(int count) {
    return '已选择 $count 项';
  }

  @override
  String get inboxCopyNpub => '复制 npub';

  @override
  String get inboxCopyEmail => '复制邮箱地址';

  @override
  String get inboxAddAccount => '添加账户';

  @override
  String get inboxLogout => '退出登录';

  @override
  String get inboxAccount => '账户';

  @override
  String get inboxCompose => '撰写';

  @override
  String get inboxEditProfile => '编辑个人资料';

  @override
  String get inboxSettings => '设置';

  @override
  String get inboxDeleteOldEmailsTitle => '删除旧邮件';

  @override
  String inboxDeleteOldEmailsMessage(int count) {
    return '这将永久删除 $count 封超过 30 天的邮件。\n\n此操作无法撤销。';
  }

  @override
  String get inboxDeleteFailed => '删除失败';

  @override
  String inboxDeleteFailedDescription(String error) {
    return '无法删除邮件: $error';
  }

  @override
  String inboxTrashCount(int count) {
    return '回收站中有 $count 封邮件';
  }

  @override
  String get inboxDeleteOlderThan30Days => '删除超过 30 天的邮件';

  @override
  String get inboxEmptyTrashAction => '清空回收站';

  @override
  String get inboxEmptyTrashTitle => '清空回收站?';

  @override
  String inboxEmptyTrashMessage(int count) {
    return '这将永久删除回收站中的全部 $count 封邮件。\n\n此操作无法撤销。';
  }

  @override
  String inboxSpamCount(int count) {
    return '垃圾邮件中有 $count 封邮件';
  }

  @override
  String get inboxEmptySpamAction => '清空垃圾邮件';

  @override
  String get inboxEmptySpamTitle => '清空垃圾邮件?';

  @override
  String inboxEmptySpamMessage(int count) {
    return '这将永久删除垃圾邮件中的全部 $count 封邮件。\n\n此操作无法撤销。';
  }

  @override
  String inboxDeleteSelectedMessage(int count) {
    return '这将永久删除 $count 封邮件。\n\n此操作无法撤销。';
  }

  @override
  String get inboxSearchHint => '搜索所有邮件';

  @override
  String get inboxCloseSearch => '关闭搜索';

  @override
  String get inboxShowReadingPane => '显示阅读窗格';

  @override
  String get inboxHideReadingPane => '隐藏阅读窗格';

  @override
  String get inboxReadingPaneEmpty => '选择一封邮件';

  @override
  String get inboxSelectAll => '全选';

  @override
  String get inboxMoreActions => '更多操作';

  @override
  String get emailReply => '回复';

  @override
  String get emailForward => '转发';

  @override
  String get emailArchive => '归档';

  @override
  String get emailUnarchive => '取消归档';

  @override
  String get emailMarkAsRead => '标记为已读';

  @override
  String get emailMarkAsUnread => '标记为未读';

  @override
  String get emailMoveToTrash => '移至回收站';

  @override
  String get emailRestore => '恢复';

  @override
  String get emailDeletePermanently => '永久删除';

  @override
  String get emailNoSubject => '(无主题)';

  @override
  String emailExtraRecipients(int count) {
    return '另外 $count 位收件人';
  }

  @override
  String get emailUnread => '未读';

  @override
  String emailAttachmentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个附件',
    );
    return '$_temp0';
  }

  @override
  String get emailSelectRow => '选择';

  @override
  String get emailNotFound => '未找到邮件';

  @override
  String get emailPrevious => '上一封邮件';

  @override
  String get emailNext => '下一封邮件';

  @override
  String emailSenderNpub(String npub) {
    return '发件人 npub: $npub';
  }

  @override
  String get emailDeletePermanentlyTitle => '永久删除?';

  @override
  String get emailDeletePermanentlyMessage => '此操作无法撤销。';

  @override
  String get emailDefaultFilename => 'email';

  @override
  String get emailAttachmentDefaultFilename => '附件';

  @override
  String emailSaved(String path) {
    return '邮件已保存: $path';
  }

  @override
  String emailSaveFailed(String error) {
    return '保存邮件失败: $error';
  }

  @override
  String get emailRawContentUnavailable => '无法加载邮件内容';

  @override
  String get emailRepostFailedEvent => '无法获取用于转发的邮件事件';

  @override
  String get emailRepostSuccess => '邮件转发成功';

  @override
  String emailRepostFailed(String error) {
    return '转发邮件失败: $error';
  }

  @override
  String get emailAttachmentLoadFailed => '加载附件失败';

  @override
  String get emailFileSaved => '附件已保存到“下载”文件夹';

  @override
  String emailFileSaveFailed(String error) {
    return '保存文件失败: $error';
  }

  @override
  String get emailShare => '分享';

  @override
  String emailFileShareFailed(String error) {
    return '分享文件失败: $error';
  }

  @override
  String emailDownloadedAllSuccess(int count) {
    return '成功下载 $count 个文件';
  }

  @override
  String emailDownloadedAllFailed(int count) {
    return '无法下载 $count 个文件';
  }

  @override
  String emailDownloadedMixed(int success, int failed) {
    return '成功 $success 个,失败 $failed 个';
  }

  @override
  String get emailDownload => '下载';

  @override
  String get emailImageLoadFailed => '加载图片失败';

  @override
  String get emailCopyImage => '复制图片';

  @override
  String get emailCopyImageFailed => '复制图片失败';

  @override
  String get emailPdfLoadFailed => '加载 PDF 失败';

  @override
  String get emailActionReply => '回复';

  @override
  String get emailActionReplyAll => '全部回复';

  @override
  String get emailActionForward => '转发';

  @override
  String get emailActionArchive => '归档';

  @override
  String get emailActionUnarchive => '取消归档';

  @override
  String get emailActionMarkRead => '已读';

  @override
  String get emailActionMarkUnread => '未读';

  @override
  String get emailActionNip59 => 'NIP-59 事件';

  @override
  String get emailActionRepost => '转发';

  @override
  String get emailActionDownload => '下载邮件';

  @override
  String get emailActionViewSource => '显示源代码';

  @override
  String get emailMoreActions => '更多操作';

  @override
  String get emailMoreOptions => '更多选项';

  @override
  String get emailShowRecipients => '显示收件人';

  @override
  String get emailImagesHidden => '为保护隐私,图片已隐藏';

  @override
  String get emailLoadImages => '加载图片';

  @override
  String get emailRecipientTo => '收件人';

  @override
  String get emailRecipientCc => '抄送';

  @override
  String get emailRecipientBcc => '密送';

  @override
  String get emailAttachmentsTitle => '附件';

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
  String get emailDownloadAll => '全部下载';

  @override
  String get emailDeliverySending => '正在发送';

  @override
  String get emailDeliveryWaitingForNetwork => '等待网络连接';

  @override
  String emailDeliveryNotDeliveredTo(String names) {
    return '$names 未收到';
  }

  @override
  String get emailDeliveryDetails => '详情';

  @override
  String get emailDeliveryRetry => '重试';

  @override
  String get emailDeliveryTitle => '投递状态';

  @override
  String get emailDeliveryDelivered => '已送达';

  @override
  String get emailDeliveryNotDelivered => '未送达';

  @override
  String get emailDeliveryHandedToBridge => '已交给网桥';

  @override
  String get emailDeliveryAccepted => '已接受';

  @override
  String get emailDeliveryWaiting => '等待中';

  @override
  String get emailDeliveryRefused => '已拒绝';

  @override
  String get emailDeliveryBlob => '加密内容';

  @override
  String get emailDeliverySelfCopy => '您的副本，供您的其他设备使用';

  @override
  String get emailDeliveryNoRelayList => '没有用于接收邮件的中继列表';

  @override
  String get emailNip59Dismiss => '关闭';

  @override
  String get emailNip59Title => 'NIP-59 事件';

  @override
  String get emailNip59GiftWrap => 'Gift Wrap';

  @override
  String get emailNip59Seal => 'Seal';

  @override
  String get emailNip59Rumor => 'Rumor';

  @override
  String get emailNip59CopyJson => '复制 JSON';

  @override
  String emailNip59Kind(int kind) {
    return 'Kind $kind';
  }

  @override
  String get emailNip59NotAvailable => '不可用';

  @override
  String get authHeaderTitle => '登录 Nmail';

  @override
  String get authSyncCodeLabel => '同步码';

  @override
  String get authInvalidSyncCode => '无效的同步码';

  @override
  String get authShowSyncCode => '显示同步码';

  @override
  String get authHideSyncCode => '隐藏同步码';

  @override
  String get authLogIn => '登录';

  @override
  String get authPasswordLabel => '密码';

  @override
  String get authWrongPassword => '密码错误';

  @override
  String get authBunkerConnectionFailed => '无法连接到 bunker';

  @override
  String get authBunkerApprovalRequired => '请在您的 bunker 中批准此次登录';

  @override
  String get authBunkerOpenApproval => '打开';

  @override
  String get authCreateAccount => '创建账户';

  @override
  String get authMoreOptions => '更多选项';

  @override
  String get authLogInWithExtension => '使用浏览器扩展登录';

  @override
  String get authInstallExtension => '安装浏览器扩展';

  @override
  String get authLogInWithSignerApp => '使用签名应用登录';

  @override
  String get authLogInWithNostrConnect => '使用 Nostr Connect 登录';

  @override
  String get authNostrConnectTitle => '用签名应用扫描';

  @override
  String get authNostrConnectHint => '请用您的 Nostr 签名应用扫描此代码，或复制链接并粘贴到签名应用中。';

  @override
  String get authNostrConnectFailed => '无法连接到您的签名应用。请关闭此窗口后重试。';

  @override
  String get authCopyLink => '复制链接';

  @override
  String get authRegisterPrompt => '其他人会看到什么?';

  @override
  String get authDisplayNameLabel => '显示名称';

  @override
  String get authDisplayNameHint => '例如 Alice';

  @override
  String get authDisplayNamePublicHelper => '任何人都能看到此名称，不仅限于您的收件人。';

  @override
  String get authShareLanguage => '公开显示我的语言';

  @override
  String authShareLanguageBenefit(String language) {
    return '$language。给您写信的人会知道该用哪种语言。';
  }

  @override
  String get authBackToLogin => '返回登录';

  @override
  String get authUnableRetrieveCode => '无法获取同步码';

  @override
  String get authYourSyncCode => '您的同步码';

  @override
  String get authSyncCodeIntro => '此代码是您账户的密钥。它赋予您完全的控制权,并允许您:';

  @override
  String get authSyncCodeFeatureRestore => '在任何设备上恢复您的账户';

  @override
  String get authSyncCodeFeatureLogin => '登录其他 Nostr 应用';

  @override
  String get authSyncCodeWarning => '切勿与任何人分享此代码。请保存在安全的地方。您随时可以在「设置」中找到它。';

  @override
  String get authCopied => '已复制!';

  @override
  String get authCopySyncCode => '复制同步码';

  @override
  String get authContinueToInbox => '进入收件箱';

  @override
  String get composeTitle => '新邮件';

  @override
  String get composeTo => '收件人';

  @override
  String get composeAddMore => '添加更多';

  @override
  String get composeHideExpanded => '隐藏抄送/密送/发件人';

  @override
  String get composeShowExpanded => '显示抄送/密送/发件人';

  @override
  String get composeExpandedFieldsButtonLabel => '抄送，发件人';

  @override
  String get composeCc => '抄送';

  @override
  String get composeBcc => '密送';

  @override
  String composeRecipientSendViaSmtp(String address) {
    return '通过 SMTP 发送至 $address';
  }

  @override
  String get composeRecipientSendViaNostr => '通过 Nostr 发送';

  @override
  String composeRecipientMoveTo(String field) {
    return '移至$field';
  }

  @override
  String get composeRecipientEdit => '编辑';

  @override
  String composeRecipientNostrNotFound(String address) {
    return '未找到 $address 的 Nostr 密钥';
  }

  @override
  String composeRecipientNostrUnreachable(String domain) {
    return '$domain 没有响应';
  }

  @override
  String get composeSubject => '主题';

  @override
  String get composeAttachFile => '添加附件';

  @override
  String get composePlaceholder => '撰写邮件';

  @override
  String get composeFrom => '发件人';

  @override
  String get composeSendAs => '发送身份';

  @override
  String get composeFromNostrOnly => '仅限 Nostr';

  @override
  String get composeCreateNewIdentity => '创建新身份';

  @override
  String get composeRemoveAttachment => '移除附件';

  @override
  String get composeRenameAttachment => '重命名附件';

  @override
  String get composeAttachmentFilename => '文件名';

  @override
  String get composeSend => '发送';

  @override
  String get composeMoreSendOptions => '更多发送选项';

  @override
  String get composeSendAsDeniable => '以私密(可否认)方式发送';

  @override
  String get composeSendAsSigned => '以私密(已签名)方式发送';

  @override
  String get composeSendAsPublic => '公开发送';

  @override
  String get composeScheduleAsDeniable => '以私密(可否认)方式定时发送';

  @override
  String get composeScheduleAsSigned => '以私密(已签名)方式定时发送';

  @override
  String get composeScheduleAsPublic => '公开定时发送';

  @override
  String get composeModePrivateDeniableDescription => '加密邮件。无签名，必要时可否认。';

  @override
  String get composeModePrivateSignedDescription => '加密邮件。签名可证明您是作者。';

  @override
  String get composeModePublicDescription => '任何人都能阅读的公开事件。无加密。';

  @override
  String get composePublicSendTitle => '将此消息公开？';

  @override
  String get composePublicSendMessage => '它不会被加密。任何人都能阅读，而不仅仅是收件人。';

  @override
  String get composeResolvingNip05 => '正在解析 NIP-05...';

  @override
  String get contactSourceAddressBook => '通讯录';

  @override
  String get contactSourceEmailHistory => '邮件历史';

  @override
  String get contactSourceFollowing => '关注中';

  @override
  String get contactSourceCachedProfile => '缓存的资料';

  @override
  String get contactSourceNip05Verified => '已验证 NIP-05';

  @override
  String get contactsTitle => '联系人';

  @override
  String get contactsAdd => '添加联系人';

  @override
  String get contactsAddButton => '添加';

  @override
  String get contactsAddToContacts => '添加到联系人';

  @override
  String get personCardCompose => '写邮件';

  @override
  String get personCardViewContact => '查看联系人';

  @override
  String get personCardCopyEmail => '复制邮箱地址';

  @override
  String personCardViaBridge(String bridge) {
    return '经由 $bridge';
  }

  @override
  String get contactsSync => '同步联系人';

  @override
  String get contactsRetry => '重试待处理的联系人更新';

  @override
  String get contactsSearchHint => '搜索联系人';

  @override
  String get contactsEmpty => '还没有联系人';

  @override
  String get contactsSearchEmpty => '没有匹配的联系人';

  @override
  String get contactsSelectPrompt => '选择联系人';

  @override
  String get contactsCreateTitle => '新联系人';

  @override
  String get contactsEditTitle => '编辑联系人';

  @override
  String get contactsNameLabel => '姓名';

  @override
  String get contactsEmailsLabel => '电子邮件地址';

  @override
  String get contactsAddEmailHint => '添加电子邮件地址';

  @override
  String get contactsPhonesLabel => '电话号码';

  @override
  String get contactsAddPhoneHint => '添加电话号码';

  @override
  String get contactsMoreFields => '更多字段';

  @override
  String get contactsOrganizationLabel => '公司';

  @override
  String get contactsJobTitleLabel => '职位';

  @override
  String get contactsBirthdayLabel => '生日';

  @override
  String get contactsBirthdayAdd => '添加生日';

  @override
  String get contactsBirthdayDayLabel => '日';

  @override
  String get contactsBirthdayMonthLabel => '月';

  @override
  String get contactsBirthdayYearLabel => '年';

  @override
  String get contactsNostrLabel => 'Nostr 身份';

  @override
  String get contactsAddNostrHint => '添加 npub、nprofile、hex 公钥或 NIP-05';

  @override
  String get contactsNoteLabel => '备注';

  @override
  String get contactsCancel => '取消';

  @override
  String get contactsSave => '保存';

  @override
  String get contactsNameRequired => '姓名为必填项';

  @override
  String contactsInvalidEmail(String value) {
    return '无效的电子邮件地址：$value';
  }

  @override
  String contactsInvalidPhone(String value) {
    return '无效的电话号码：$value';
  }

  @override
  String contactsInvalidNostrIdentifier(String value) {
    return '无效的 Nostr 身份：$value';
  }

  @override
  String get contactsEdit => '编辑联系人';

  @override
  String get contactsCopyVCard => '复制 vCard';

  @override
  String get contactsVCardCopied => 'vCard 已复制';

  @override
  String get contactsDelete => '删除';

  @override
  String get contactsDeleteTitle => '删除联系人？';

  @override
  String get contactsDeleteBody => '这会从你的私人通讯录中移除此联系人。';

  @override
  String get contactsEmailsTitle => '电子邮件';

  @override
  String get contactsPhonesTitle => '电话';

  @override
  String get contactsBirthdayTitle => '生日';

  @override
  String get contactsNostrTitle => 'Nostr';

  @override
  String get contactsNoteTitle => '备注';

  @override
  String get contactsCall => '拨打电话';

  @override
  String get contactsSendSms => '发送短信';

  @override
  String get contactsImport => '导入联系人';

  @override
  String get contactsExport => '导出联系人';

  @override
  String get contactsExportEmpty => '没有可导出的联系人';

  @override
  String contactsExportSaved(String path) {
    return '联系人已导出：$path';
  }

  @override
  String contactsExportFailed(String error) {
    return '导出联系人失败：$error';
  }

  @override
  String get contactsExportFilename => '联系人';

  @override
  String get contactsImportEmpty => '文件中未找到联系人';

  @override
  String contactsImportFailed(String error) {
    return '导入联系人失败：$error';
  }

  @override
  String contactsImportSummary(int imported, int skipped) {
    return '已导入 $imported 个，已跳过 $skipped 个';
  }

  @override
  String get contactsImportConflictTitle => '联系人已存在';

  @override
  String contactsImportConflictBody(int count) {
    return '导入的联系人中有 $count 个已存在。如何处理？';
  }

  @override
  String get contactsImportMergeAll => '全部合并';

  @override
  String get contactsImportReplaceAll => '全部替换';

  @override
  String get contactsImportSkip => '跳过重复项';

  @override
  String get profileEditTitle => '编辑个人资料';

  @override
  String get profileShareTitle => '个人资料';

  @override
  String get profileDisplayNameLabel => '显示名称';

  @override
  String get profileDisplayNameHint => '您的全名或别名';

  @override
  String get profileUsernameLabel => '用户名';

  @override
  String get profileUsernameHint => '用户名';

  @override
  String get profileAboutLabel => '关于';

  @override
  String get profileAboutHint => '关于您的简短介绍';

  @override
  String get profileAdvanced => '高级';

  @override
  String get profilePictureUrlLabel => '图片 URL';

  @override
  String get profilePictureUrlHint => 'https://example.com/avatar.png';

  @override
  String get profileChangePicture => '更换头像';

  @override
  String get profileLanguagesTitle => '语言';

  @override
  String get profileLanguagesDescription => '按偏好排序。第一个是您的主要语言。';

  @override
  String get profileLanguagesEmpty => '未设置语言';

  @override
  String get profileLanguageAdd => '添加语言';

  @override
  String get profileLanguageAddTitle => '添加语言';

  @override
  String get profileLanguageSearchHint => '名称或代码，例如 es-AR';

  @override
  String get profileLanguageNoMatch => '未找到语言';

  @override
  String get profileLanguageRemoveTooltip => '移除语言';

  @override
  String get profileLanguagesSuggested => '建议:';

  @override
  String get onboardingPage1Title => '欢迎使用 Nmail';

  @override
  String get onboardingPage1Body => '发现一种由您掌控的去中心化邮件体验。一种围绕您构建的全新沟通方式。';

  @override
  String get onboardingPage2Title => '不属于任何人的网络';

  @override
  String get onboardingPage2Body =>
      '您的消息通过 Nostr（一个由独立服务器组成的全球网络）传输。没有任何一家公司拥有您的收件箱。';

  @override
  String get onboardingPage3Title => '选择的自由';

  @override
  String get onboardingPage3Body => '您永远不会被锁定在单一提供商。随时切换桥接或中继,不会丢失身份或联系人。';

  @override
  String get onboardingPage4Title => '一个身份打通一切';

  @override
  String get onboardingPage4Body => '用您的账户发邮件、关注资料或使用其他应用。在众多应用中通用的永久身份。';

  @override
  String get onboardingAppUsageEmail => '邮件';

  @override
  String get onboardingAppUsageSocial => '社交网络';

  @override
  String get onboardingAppUsageArticles => '长文';

  @override
  String get onboardingAppUsageShortVideos => '短视频';

  @override
  String get onboardingAppUsageMusic => '音乐';

  @override
  String get onboardingAppUsageMessaging => '即时通讯';

  @override
  String get onboardingAppUsageVideoCalls => '视频通话';

  @override
  String get onboardingAppUsageAppStore => '应用商店';

  @override
  String get onboardingAppUsageLiveStreaming => '直播';

  @override
  String get onboardingAppUsageCommunities => '社区';

  @override
  String get onboardingAppUsagePayments => '支付';

  @override
  String get onboardingPage5Title => '为未来而设计';

  @override
  String get onboardingPage5Body =>
      '受益于专为隐私设计的现代架构。Nmail 助您平稳过渡到更安全、更具韧性的沟通方式。';

  @override
  String get onboardingPage6Title => '抢先体验';

  @override
  String get onboardingPage6Body =>
      'Nmail 及其背后的协议都还很年轻。一切都尽力做到最好，但仍可能出现 bug，有些功能可能显得缓慢或缺失。感谢你成为早期用户。你的耐心将塑造接下来的发展。';

  @override
  String get onboardingSkip => '跳过';

  @override
  String get onboardingNext => '下一步';

  @override
  String get onboardingDone => '完成';

  @override
  String get createIdentityTitle => '创建身份';

  @override
  String get createIdentityAddress => '地址';

  @override
  String get createIdentityCustomUsername => '自定义用户名';

  @override
  String get createIdentityBridge => '桥接';

  @override
  String get createIdentityNoBridges => '没有可用的桥接';

  @override
  String get createIdentityBridgeHint => 'bridge.com';

  @override
  String get createIdentityPreview => '预览';

  @override
  String get createIdentityPreviewEmpty => '输入地址并选择桥接以查看预览';

  @override
  String get createIdentityAlreadyExists => '此身份已存在';

  @override
  String get leftRailSettings => '设置';

  @override
  String get linkOpenTitle => '打开链接?';

  @override
  String get linkCopied => '已复制链接';

  @override
  String get debugNotAuthenticated => '未认证';

  @override
  String get debugTestEmailCreated => '测试邮件已创建并移至回收站(31 天)';

  @override
  String get debugTestEmailPartial => '邮件已创建并移至回收站,但无法更新时间戳';

  @override
  String get debugSyncCoverageCleared => '已清除同步覆盖范围';

  @override
  String debugError(String error) {
    return '错误: $error';
  }

  @override
  String get composeSelectAttachments => '选择附件';

  @override
  String composePickFilesFailed(String error) {
    return '选择文件失败: $error';
  }

  @override
  String get composeFilePickerMissingTitle => '文件选择器不可用';

  @override
  String get composeFilePickerMissingDescription => '请启用系统自带的文件应用，或安装文件管理器。';

  @override
  String composeAttachmentsTooLarge(String files, String limit) {
    return '无法附加 $files: 每封邮件的附件总大小上限为 $limit';
  }

  @override
  String get composePasteAsPlainText => '粘贴但不带格式';

  @override
  String get composePasteFailed => '无法读取剪贴板';

  @override
  String get composeForwardPartsFailed => '部分图片或附件无法加载';

  @override
  String get composeOriginalMessage => '原始邮件';

  @override
  String get composeRemoveQuote => '移除';

  @override
  String composeQuoteAttribution(String date, String time, String sender) {
    return '$sender 于 $date $time 写道：';
  }

  @override
  String get composeForwardedMessage => '---------- 转发的邮件 ----------';

  @override
  String composeForwardFrom(String sender) {
    return '发件人：$sender';
  }

  @override
  String composeForwardDate(String date, String time) {
    return '日期：$date $time';
  }

  @override
  String composeForwardSubject(String subject) {
    return '主题：$subject';
  }

  @override
  String composeForwardTo(String recipients) {
    return '收件人：$recipients';
  }

  @override
  String composeForwardCc(String recipients) {
    return '抄送：$recipients';
  }

  @override
  String get composeInvalidRecipient => '收件人格式无效';

  @override
  String get composeAddRecipient => '请至少添加一位收件人';

  @override
  String get composeSendFailed => '发送邮件失败';

  @override
  String composeRecipientLanguages(String name, String languages) {
    return '$name 使用的语言：$languages';
  }

  @override
  String composeRecipientsUnreachable(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names 没有中继列表，无法接收邮件',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUnchecked(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '无法确认 $names 能否接收邮件。请检查网络连接。',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUncheckedQueued(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '暂时无法确认 $names 能否接收邮件。恢复联网后，邮件将自动发出。',
    );
    return '$_temp0';
  }

  @override
  String get composeSenderUnreachable => '你的账户没有中继列表。请在设置中添加一个以发送邮件。';

  @override
  String get composeScheduleSend => '定时发送';

  @override
  String get composeScheduleClear => '取消定时发送';

  @override
  String get composeScheduleTimePast => '请选择未来的时间';

  @override
  String get composeScheduleFailed => '定时发送邮件失败';

  @override
  String get scheduledEmpty => '暂无定时邮件';

  @override
  String scheduledSendsAt(String time) {
    return '将于 $time 发送';
  }

  @override
  String get scheduledCancel => '取消发送';

  @override
  String get scheduledCancelFailed => '取消定时邮件失败';

  @override
  String get scheduledStatusPending => '等待确认';

  @override
  String get scheduledStatusScheduled => '已计划';

  @override
  String get scheduledStatusSending => '发送中';

  @override
  String get scheduledStatusOverdue => '已逾期';

  @override
  String get scheduledStatusFailed => '失败';

  @override
  String get scheduledStatusError => '已拒绝';

  @override
  String get draftsEmpty => '没有草稿';

  @override
  String get draftsNoRecipients => '无收件人';

  @override
  String get draftsDeleteFailed => '无法删除草稿';

  @override
  String get draftOpenFailed => '无法打开草稿';

  @override
  String get draftSaveFailed => '无法保存草稿';

  @override
  String get composeDiscardDraft => '舍弃草稿';

  @override
  String get composeDiscardDraftTitle => '舍弃此草稿?';

  @override
  String get composeDiscardDraftMessage => '它将从您的所有设备中删除。';

  @override
  String get profileLoadFailed => '加载个人资料失败';

  @override
  String get profileSelectPicture => '选择头像';

  @override
  String get profileUploadError => '上传过程中发生错误';

  @override
  String get profileUpdateFailed => '更新个人资料失败';

  @override
  String get authEnterUsername => '请输入用户名';

  @override
  String createIdentityFailed(String error) {
    return '创建身份失败: $error';
  }

  @override
  String get dateYesterday => '昨天';

  @override
  String get notFoundTitle => '页面未找到';

  @override
  String get notFoundBackToInbox => '返回收件箱';

  @override
  String get startupErrorTitle => 'Nmail 无法启动';

  @override
  String get startupErrorBody => '加载本地数据失败。请复制下面的详细信息并在 GitHub 上反馈，以便修复该问题。';

  @override
  String get startupErrorWebHint =>
      '常见原因是网站存储被阻止、使用了隐私窗口或浏览器扩展程序。请尝试重新加载页面，或允许该网站存储数据。';

  @override
  String get startupErrorDetails => '错误详情';

  @override
  String get startupErrorCopyDetails => '复制详情';

  @override
  String get startupErrorReport => '在 GitHub 上反馈';

  @override
  String get backgroundPresetAnimatedWaves => '动态波纹';

  @override
  String get backgroundPresetSoftGradient => '柔和渐变';

  @override
  String get backgroundPresetBloomImage => '花影图像';

  @override
  String get relaySetupSearching => '正在查找你的中继列表...';

  @override
  String get relaySetupUnreachableTitle => '无法连接任何中继';

  @override
  String get relaySetupUnreachableDescription =>
      '只要没有中继响应，就无法判断你的列表是否存在。请检查网络连接后重试。';

  @override
  String get relaySetupRetry => '重试';

  @override
  String get relaySetupMissingTitle => '没有找到你的中继列表';

  @override
  String get relaySetupMissingDescription =>
      '中继列表告诉应用你的账户在哪里。如果你已经有一个，请告诉我们去哪里查找。如果没有，可以现在创建一个。';

  @override
  String get relaySetupHintLabel => '去哪里查找？';

  @override
  String get relaySetupHintHelper => '一个中继、一个 Nostr 地址或一个 nprofile。也可以是别人的。';

  @override
  String get relaySetupHintHint => 'wss://relay.example.com';

  @override
  String get relaySetupHintErrorEmpty => '请输入中继、Nostr 地址或 nprofile';

  @override
  String get relaySetupHintErrorNpub =>
      'npub 不包含任何中继。请使用 nprofile、Nostr 地址或中继网址。';

  @override
  String get relaySetupHintErrorMalformed => '这既不是中继，也不是 Nostr 地址或 nprofile';

  @override
  String get relaySetupSearch => '查找';

  @override
  String get relaySetupHintNotFound => '那里没有你账户的中继列表';

  @override
  String get relaySetupHintUnreachable => '无法连接该中继';

  @override
  String get relaySetupHintNip05NotFound => '该 Nostr 地址没有指明任何中继';

  @override
  String get relaySetupHintNip05Unreachable => '无法解析该 Nostr 地址';

  @override
  String get relaySetupFoundTitle => '已找到中继列表';

  @override
  String relaySetupFoundCount(int count) {
    return '$count 个中继';
  }

  @override
  String get relaySetupUseFoundList => '使用此列表';

  @override
  String get relaySetupSearchAgain => '换个地方查找';

  @override
  String get relaySetupOr => '或';

  @override
  String get relaySetupCreate => '创建新的中继列表';

  @override
  String get relaySetupCreateDescription => '你可以随时在设置中修改。';

  @override
  String get mailboxFolders => '文件夹';

  @override
  String get mailboxTags => '标签';

  @override
  String get mailboxNewFolder => '新建文件夹';

  @override
  String get mailboxNewTag => '新建标签';

  @override
  String get mailboxEditFolder => '编辑文件夹';

  @override
  String get mailboxEditTag => '编辑标签';

  @override
  String get mailboxEdit => '编辑';

  @override
  String get mailboxName => '名称';

  @override
  String get mailboxNameTaken => '该名称已被使用';

  @override
  String get mailboxColor => '颜色';

  @override
  String get mailboxColorAuto => '自动颜色';

  @override
  String colorName(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'red': '红色',
      'pink': '粉色',
      'orange': '橙色',
      'yellow': '黄色',
      'green': '绿色',
      'darkGreen': '深绿色',
      'lightBlue': '浅蓝色',
      'cyan': '青色',
      'blue': '蓝色',
      'lavender': '薰衣草紫',
      'purple': '紫色',
      'gray': '灰色',
      'brown': '棕色',
      'other': '颜色',
    });
    return '$_temp0';
  }

  @override
  String get mailboxColorCustom => '自定义颜色';

  @override
  String get mailboxColorHue => '色相';

  @override
  String get mailboxColorHex => '十六进制代码';

  @override
  String get mailboxRules => '规则';

  @override
  String get mailboxRulesFolderHelp => '满足所有已填条件的邮件会进入此文件夹。';

  @override
  String get mailboxRulesTagHelp => '满足所有已填条件的邮件会加上此标签。';

  @override
  String get mailboxRuleFrom => '发件人';

  @override
  String get mailboxRuleFromHint => 'github.com, alice@example.com';

  @override
  String get mailboxRuleListHelper => '多个值用逗号分隔';

  @override
  String get mailboxRuleSubject => '主题包含';

  @override
  String get mailboxRuleAttachment => '附件';

  @override
  String get mailboxRuleAnyAttachment => '不限';

  @override
  String get mailboxRuleWithAttachment => '有';

  @override
  String get mailboxRuleWithoutAttachment => '无';

  @override
  String mailboxRuleSummaryFrom(String values) {
    return '发件人:$values';
  }

  @override
  String mailboxRuleSummarySubject(String values) {
    return '主题包含:$values';
  }

  @override
  String get mailboxRuleSummaryWithAttachment => '有附件';

  @override
  String get mailboxRuleSummaryWithoutAttachment => '无附件';

  @override
  String get mailboxSaveFailed => '无法保存,请重试。';

  @override
  String mailboxDeleteTitle(String name) {
    return '删除“$name”?';
  }

  @override
  String mailboxDeleteFolderMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '其中 $count 封邮件将回到收件箱或已发送。',
      zero: '此文件夹为空。',
    );
    return '$_temp0';
  }

  @override
  String mailboxDeleteTagMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '将从 $count 封邮件上移除此标签。',
      zero: '没有邮件带有此标签。',
    );
    return '$_temp0';
  }

  @override
  String get mailboxMoveTo => '移动到';

  @override
  String get mailboxApply => '应用';

  @override
  String get mailboxAppliedByRule => '由规则添加';

  @override
  String get mailboxNoFolders => '创建文件夹,手动或按规则归类邮件。';

  @override
  String get mailboxNoTags => '创建标签,手动或按规则标记邮件。';

  @override
  String mailboxRemoveTag(String name) {
    return '移除 $name';
  }

  @override
  String get mailboxEmptyFolder => '此文件夹为空';

  @override
  String get mailboxEmptyTag => '没有邮件带有此标签';

  @override
  String get mailboxSettingsTitle => '文件夹和标签';

  @override
  String mailboxUnreadCount(int count) {
    return '$count 封未读';
  }

  @override
  String mailboxPendingSenders(int count) {
    return '$count 位发件人待处理';
  }

  @override
  String get senderAccept => '接受发件人';

  @override
  String get senderBlock => '屏蔽发件人';

  @override
  String get senderUnblock => '取消屏蔽发件人';

  @override
  String get senderVerdictFailed => '无法更新发件人';

  @override
  String get requestsAccept => '接受';

  @override
  String get requestsBlock => '屏蔽';

  @override
  String requestsEmailCount(int count) {
    return '$count 封邮件';
  }

  @override
  String get requestsAcceptAll => '全部接受';

  @override
  String get requestsAcceptAllTitle => '接受所有发件人?';

  @override
  String requestsAcceptAllMessage(int count) {
    return '将接受请求中的 $count 位发件人，并把他们的邮件移到收件箱。';
  }

  @override
  String get emailRequestBanner => '接受此发件人后，其邮件将进入收件箱。';

  @override
  String get emailBlockedBanner => '你已屏蔽此发件人。';

  @override
  String pendingSendersBannerMessage(int count) {
    return '请求中有 $count 位新发件人等待处理';
  }

  @override
  String get pendingSendersBannerReview => '查看';

  @override
  String settingsUpdateAvailable(String version) {
    return '$version 版本可用';
  }

  @override
  String get settingsUpdateInstall => '更新';

  @override
  String get settingsUpdateReload => '重新加载';

  @override
  String get leftRailSettingsUpdateAvailable => '设置，有可用更新';

  @override
  String get inboxMenuUpdateAvailable => '菜单，有可用更新';

  @override
  String get settingsBackup => '备份';

  @override
  String get backupIntro =>
      '备份是一个文件，包含您的邮件、文件夹、草稿、设置和联系人。邮件在其中保持加密，只有您的密钥才能打开。请将其保存在安全的地方，以便在服务器丢失邮件时找回。';

  @override
  String get backupExport => '导出备份';

  @override
  String get backupExportSubtitle => '将整个邮箱保存到一个文件';

  @override
  String get backupRestore => '恢复备份';

  @override
  String get backupRestoreSubtitle => '从此账户的备份中找回邮件';

  @override
  String backupExportSaved(String path) {
    return '备份已保存：$path';
  }

  @override
  String backupExportMissingBlobs(int count) {
    return '有 $count 封大邮件未能包含：其内容不可用';
  }

  @override
  String backupExportFailed(String error) {
    return '导出备份失败：$error';
  }

  @override
  String get backupRestored => '备份已恢复';

  @override
  String backupRestoreRejected(int count) {
    return '已跳过 $count 个无效项';
  }

  @override
  String get backupRestoreWrongAccount => '此备份属于另一个账户。请切换到该账户后再恢复。';

  @override
  String get backupRestoreInvalidFile => '此文件不是 Nmail 备份';

  @override
  String backupRestoreFailed(String error) {
    return '恢复备份失败：$error';
  }

  @override
  String get backupMailTitle => '其他邮件应用';

  @override
  String get backupMailDescription =>
      '每个文件夹一个 mbox 文件，Thunderbird、Apple Mail 和大多数邮件应用都能导入。其中的邮件未加密。';

  @override
  String get backupExportMail => '导出邮件';

  @override
  String backupExportMailSaved(String path) {
    return '邮件已导出：$path';
  }

  @override
  String backupExportMailMissing(int count) {
    return '有 $count 封邮件未能包含：其内容不可用';
  }

  @override
  String backupExportMailFailed(String error) {
    return '导出邮件失败：$error';
  }

  @override
  String get settingsStorage => '存储空间';

  @override
  String get storageIntro =>
      'Nmail 会在本设备上保存您的邮件以及传送它们的 Nostr 事件，因此可以离线使用，并且无需网络即可重建邮箱。';

  @override
  String get storageOnDevice => '本设备';

  @override
  String get storageMail => '邮件';

  @override
  String get storageMailSubtitle => '已解密、可直接阅读的邮件';

  @override
  String get storageNostrEvents => 'Nostr 事件';

  @override
  String get storageNostrEventsSubtitle => '从您的中继收到的原始事件';

  @override
  String get storageLargeEmails => '大邮件';

  @override
  String get storageLargeEmailsSubtitle => '超出 Nostr 事件容量，以加密形式保存';

  @override
  String get storageAttachments => '附件';

  @override
  String get storageAttachmentsSubtitle => '从邮件中提取的副本，需要时会重新生成';

  @override
  String get storageCleanUp => '清理';

  @override
  String get storageCleanUpDescription =>
      '删除附件副本，打开时 Nmail 会从邮件中重新生成。同时压缩数据库。您的邮件仍保留在本设备上。';

  @override
  String get storageFreeSpace => '释放空间';

  @override
  String storageFreeSpaceSubtitle(String size) {
    return '可无损释放 $size';
  }

  @override
  String get storageNothingToFree => '暂无可释放的空间';

  @override
  String storageFreeSpaceFailed(String error) {
    return '释放空间失败：$error';
  }

  @override
  String get emailNotDownloaded => '邮件未下载';

  @override
  String emailNotDownloadedSized(String size) {
    return '邮件未下载 ($size)';
  }

  @override
  String get emailNotDownloadedDescription => '这封邮件超过了为其发件人设置的自动下载上限。';

  @override
  String emailDownloadSized(String size) {
    return '下载 ($size)';
  }

  @override
  String get emailDownloadFailed => '无法下载这封邮件';

  @override
  String get settingsAutoDownload => '自动下载';

  @override
  String get settingsAutoDownloadDescription =>
      '超出所选大小的邮件会等您手动下载。对于已屏蔽的发件人，只下载小邮件。';

  @override
  String get settingsAutoDownloadAccepted => '已接受的发件人';

  @override
  String get settingsAutoDownloadOthers => '请求中的发件人';

  @override
  String get settingsAutoDownloadSmallOnly => '仅限小邮件';

  @override
  String get settingsAutoDownloadAlways => '始终';

  @override
  String settingsAutoDownloadUpTo(String size) {
    return '最多 $size';
  }

  @override
  String signerRequestsWaiting(int count) {
    return '$count 个请求正在等待签名器';
  }

  @override
  String get signerRequestsTitle => '等待签名器批准';

  @override
  String signerRequestsHint(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'browserExtension': '请在浏览器扩展中批准。',
      'signerApp': '请在签名应用中批准。',
      'bunker': '请在远程签名器中批准。',
      'other': '请在签名器中批准。',
    });
    return '$_temp0';
  }

  @override
  String signerRequestsSign(int count) {
    return '$count 个签名';
  }

  @override
  String signerRequestsEncrypt(int count) {
    return '$count 个加密';
  }

  @override
  String signerRequestsDecrypt(int count) {
    return '$count 个解密';
  }

  @override
  String signerRequestsConnect(int count) {
    return '$count 个连接请求';
  }

  @override
  String get getTheApp => '下载应用';

  @override
  String getAppDownloadFor(String platform) {
    return '下载 $platform 版';
  }

  @override
  String get getAppTitle => '在您的所有设备上使用 Nmail';

  @override
  String get getAppBody => '使用同一账户登录,即可查看您的全部邮件。';

  @override
  String get getAppInstallZapstore => '通过 Zapstore 安装';

  @override
  String get getAppDownloadApk => '下载 APK';

  @override
  String get getAppAllDownloads => 'GitHub 上的全部下载';

  @override
  String get menuAbout => '关于 Nmail';

  @override
  String get menuHide => '隐藏 Nmail';

  @override
  String get menuHideOthers => '隐藏其他';

  @override
  String get menuShowAll => '全部显示';

  @override
  String get menuQuit => '退出 Nmail';

  @override
  String get menuEdit => '编辑';

  @override
  String get menuRedo => '重做';

  @override
  String get menuView => '显示';

  @override
  String get menuWindow => '窗口';

  @override
  String get menuMinimize => '最小化';

  @override
  String get menuZoom => '缩放';

  @override
  String get menuBringAllToFront => '前置全部窗口';

  @override
  String get menuHelp => '帮助';
}
