// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionSave => 'Save';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionAdd => 'Add';

  @override
  String get actionClear => 'Clear';

  @override
  String get actionContinue => 'Continue';

  @override
  String get actionCopy => 'Copy';

  @override
  String get actionOpen => 'Open';

  @override
  String get actionReset => 'Reset';

  @override
  String get actionUndo => 'Undo';

  @override
  String get actionRemove => 'Remove';

  @override
  String get actionRename => 'Rename';

  @override
  String get actionDiscard => 'Discard';

  @override
  String get actionKeepEditing => 'Keep editing';

  @override
  String get actionFinish => 'Finish';

  @override
  String get discardChangesTitle => 'Discard changes?';

  @override
  String get discardChangesMessage =>
      'You have unsaved changes. Leaving now will discard them.';

  @override
  String get stateLoadingEllipsis => 'Loading...';

  @override
  String get stateResetting => 'Resetting...';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsBackground => 'Background';

  @override
  String get settingsDynamicTheme => 'Dynamic theme';

  @override
  String get settingsDynamicThemeSubtitle =>
      'Generate colors from background image';

  @override
  String get settingsThemeColor => 'Theme color';

  @override
  String get settingsPaletteStyle => 'Palette style';

  @override
  String settingsPaletteStyleName(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'tonalSpot': 'Tonal spot',
      'fidelity': 'Fidelity',
      'monochrome': 'Monochrome',
      'neutral': 'Neutral',
      'vibrant': 'Vibrant',
      'expressive': 'Expressive',
      'content': 'Content',
      'rainbow': 'Rainbow',
      'fruitSalad': 'Fruit salad',
      'other': 'Tonal spot',
    });
    return '$_temp0';
  }

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'System default';

  @override
  String get settingsLanguageDialogTitle => 'Choose a language';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsMessages => 'Messages';

  @override
  String get settingsEnableNotifications => 'Enable notifications';

  @override
  String get settingsEnableNotificationsSubtitle =>
      'Get notified when a new email arrives.';

  @override
  String get notificationChannelName => 'Emails';

  @override
  String get notificationChannelDescription => 'Notifications for new emails';

  @override
  String get notificationNewEmail => 'New email';

  @override
  String get settingsUnifiedPushDistributorMissingTitle =>
      'Push notifications unavailable';

  @override
  String get settingsUnifiedPushDistributorMissingSubtitle =>
      'Install a UnifiedPush distributor like Sunup to receive notifications in the background.';

  @override
  String get settingsUnifiedPushDistributorInstallSunup => 'Install Sunup';

  @override
  String get settingsAlwaysLoadImages => 'Always load images';

  @override
  String get settingsAlwaysLoadImagesSubtitle =>
      'Images are blocked by default for privacy';

  @override
  String get settingsScreenSecurity => 'Screen security';

  @override
  String get settingsScreenSecuritySubtitle =>
      'Block screenshots and hide content in recent apps';

  @override
  String get settingsPreferNostr => 'Receive over Nostr';

  @override
  String get settingsPreferNostrSubtitle =>
      'When off, emails sent to your NIP-05 addresses go over SMTP';

  @override
  String get settingsPreferNostrSaveFailed => 'Could not save. Try again.';

  @override
  String get settingsIdentities => 'Identities';

  @override
  String get settingsEmailSignatureDefault => 'Sent with Nmail';

  @override
  String get signaturesTitle => 'Signatures';

  @override
  String get signaturesListHeader => 'Your signatures';

  @override
  String signaturesEmptyDescription(String text) {
    return 'Until you create one, emails end with \"$text\".';
  }

  @override
  String get signaturesLegacyName => 'Signature';

  @override
  String get signaturesNew => 'New signature';

  @override
  String get signaturesEdit => 'Edit signature';

  @override
  String get signaturesDefaultHeader => 'Default';

  @override
  String get signaturesDefaultDescription =>
      'For addresses without a choice of their own.';

  @override
  String get signatureUseNew => 'New emails';

  @override
  String get signatureUseReply => 'Replies and forwards';

  @override
  String get signatureNone => 'No signature';

  @override
  String signatureInheritDefault(String name) {
    return 'Default ($name)';
  }

  @override
  String get signatureName => 'Name';

  @override
  String get signatureNameHint => 'For example: Work, Personal';

  @override
  String get signatureNameTaken => 'Another signature has this name';

  @override
  String get signatureContent => 'Content';

  @override
  String get signatureContentHint => 'Your name, title, links...';

  @override
  String get signatureAddImage => 'Add an image';

  @override
  String get signatureImageFailed => 'Could not add the image.';

  @override
  String get signatureSaveFailed => 'Could not save. Try again.';

  @override
  String signatureDeleteTitle(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get signatureDeleteMessage =>
      'Addresses that use it will send without a signature.';

  @override
  String get composeSignatureImagesFailed =>
      'The signature images could not be loaded. The email goes without them.';

  @override
  String get settingsDohServer => 'DNS-over-HTTPS server';

  @override
  String get settingsDohServerDescription =>
      'Checks whether a Nostr address also receives email.';

  @override
  String get settingsDohServerHelper => 'Leave empty for the default server.';

  @override
  String get settingsDohServerInvalid => 'Enter an https:// address';

  @override
  String get settingsSchedulerDvms => 'Scheduled sending';

  @override
  String get settingsSchedulerDvmsDescription =>
      'These services send your emails at the chosen time. Only one needs to be online.';

  @override
  String get settingsSchedulerDvmAdd => 'Add a service';

  @override
  String get settingsSchedulerDvmDefault => 'Default service';

  @override
  String get settingsSchedulerDvmSilent => 'Not responding';

  @override
  String get settingsSchedulerDvmHelper =>
      'Enter an npub, or an nprofile to give its relays too.';

  @override
  String get settingsSchedulerDvmInvalid => 'Enter an npub or an nprofile';

  @override
  String get settingsSchedulerDvmSaveFailed => 'Could not save. Try again.';

  @override
  String get settingsHosting => 'Hosting';

  @override
  String get settingsDebugTools => 'Debug Tools';

  @override
  String get aboutDebugToolsUnlocked =>
      'Debug Tools are now available in Settings';

  @override
  String get settingsCopySyncCode => 'Copy sync code';

  @override
  String get settingsSyncCodeCopied => 'Sync code copied';

  @override
  String get settingsSyncCodeAuthReason =>
      'Anyone with your sync code can access your account.';

  @override
  String get settingsSyncCodeAuthMacosReason => 'copy your sync code';

  @override
  String get deviceAuthTitle => 'Confirm it\'s you';

  @override
  String get settingsLogOut => 'Log out';

  @override
  String get actionLogOut => 'Log out';

  @override
  String get logoutDialogTitle => 'Log out of this account?';

  @override
  String get logoutDialogMessage =>
      'This account and its local data are removed from this device. Your messages stay on your relays and come back when you log in again.';

  @override
  String get settingsResetApplication => 'Reset application';

  @override
  String get settingsResetConfirmMessage =>
      'This will delete all local data including settings, background images, and log you out.\n\nThis action cannot be undone.';

  @override
  String get settingsResetApplicationFailed =>
      'Could not reset the application';

  @override
  String get settingsDeleteAccount => 'Delete account';

  @override
  String get settingsDeleteAccountTitle => 'Delete this account?';

  @override
  String get settingsDeleteAccountMessage =>
      'Your relays are asked to erase your messages and your profile, and the account is removed from this device.';

  @override
  String get settingsDeleteAccountWarning =>
      'This cannot be undone. Nothing that is erased can be recovered.';

  @override
  String get settingsDeleteAccountConfirmWord => 'DELETE';

  @override
  String settingsDeleteAccountConfirmLabel(String word) {
    return 'Type $word to confirm';
  }

  @override
  String get settingsDeleteAccountSignFailed =>
      'The request was not signed. Nothing was deleted.';

  @override
  String get accountDeletedTitle => 'Account deleted from this device';

  @override
  String accountDeletedRelayCount(int erased, int total) {
    return '$erased of $total relays erased your data';
  }

  @override
  String get accountDeletedRelayErased => 'Erased';

  @override
  String get accountDeletedRelayNotErased => 'Not erased';

  @override
  String get accountDeletedRelayPending => 'Sending';

  @override
  String get accountDeletedPendingNote =>
      'The remaining relays are contacted again next time you open the app.';

  @override
  String get settingsAbout => 'About';

  @override
  String get settingsDeveloper => 'Developer';

  @override
  String get settingsLicense => 'License';

  @override
  String get settingsSourceCode => 'Source code';

  @override
  String get settingsSourceCodeSubtitle => 'View on GitHub';

  @override
  String get settingsPrivacyPolicy => 'Privacy Policy';

  @override
  String get settingsPrivacyPolicySubtitle => 'Apple App Store privacy details';

  @override
  String get settingsEarlyAccess => 'Early access';

  @override
  String get settingsEarlyAccessMessage =>
      'Nmail and the protocol behind it are very young. Everything is built to work as well as possible, but bugs can happen and some things may feel slow or missing. Thanks for being an early supporter.';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsCommunityThemes => 'Community themes';

  @override
  String get communityThemesFilterAll => 'All';

  @override
  String get communityThemesSearchHint => 'Search themes';

  @override
  String get communityThemesWithImage => 'With image';

  @override
  String get communityThemesWithoutImage => 'Without image';

  @override
  String get communityThemesEmpty => 'No themes found';

  @override
  String get communityThemesRetry => 'Try again';

  @override
  String get communityThemesImageError =>
      'Couldn\'t download this theme\'s background image';

  @override
  String get communityThemesAllColors => 'All colors';

  @override
  String get communityThemesNoMatch => 'No theme matches these filters';

  @override
  String get communityThemesSensitive => 'Sensitive content';

  @override
  String get communityThemesUnfollowedImage =>
      'Image from someone you don\'t follow';

  @override
  String get communityThemesUnfollowedNotice =>
      'Images from people you don\'t follow are hidden.';

  @override
  String get communityThemesShowAll => 'Show all';

  @override
  String get communityThemesShowImage => 'Show image';

  @override
  String get communityThemesUnfollowedShownNotice =>
      'Images from people you don\'t follow are shown.';

  @override
  String get communityThemesHideAll => 'Hide all';

  @override
  String get communityThemesHideImage => 'Hide image';

  @override
  String get communityThemesShow => 'Show';

  @override
  String get communityThemesShare => 'Share my theme';

  @override
  String get communityThemesShareName => 'Theme name';

  @override
  String get communityThemesSharePublic =>
      'Everyone will be able to see and apply this theme.';

  @override
  String get communityThemesSharePublicWithImage =>
      'Everyone will be able to see and apply this theme, background image included.';

  @override
  String get communityThemesShareNsfw => 'NSFW content';

  @override
  String get communityThemesShareAction => 'Share';

  @override
  String get communityThemesShareError => 'Couldn\'t share your theme';

  @override
  String communityThemesShareCopy(String title) {
    return 'Your appearance is already the published theme \"$title\". Change it to share a new theme.';
  }

  @override
  String get communityThemesShareCopyUnnamed =>
      'Your appearance is already a published theme. Change it to share a new theme.';

  @override
  String get communityThemeApply => 'Apply';

  @override
  String get communityThemeCurrent => 'Current theme';

  @override
  String get communityThemeCopyLink => 'Copy link';

  @override
  String communityThemeByAuthor(String name) {
    return 'By $name';
  }

  @override
  String get communityThemeNotFound => 'Theme not found';

  @override
  String get communityThemeMuteAuthor => 'Mute author';

  @override
  String communityThemeMuteTitle(String name) {
    return 'Mute $name?';
  }

  @override
  String get communityThemeMuteMessage =>
      'You won\'t see their themes anymore.';

  @override
  String get communityThemeMuteAction => 'Mute';

  @override
  String get communityThemeMuteError => 'Couldn\'t mute this author';

  @override
  String get communityThemeReport => 'Report theme';

  @override
  String get communityThemeReportTitle => 'Report this theme';

  @override
  String get communityThemeReportNudity => 'Nudity or sexual content';

  @override
  String get communityThemeReportProfanity => 'Offensive or hateful content';

  @override
  String get communityThemeReportIllegal => 'Illegal content';

  @override
  String get communityThemeReportSpam => 'Spam';

  @override
  String get communityThemeReportOther => 'Other';

  @override
  String get communityThemeReportAuthor => 'Also report the author';

  @override
  String get communityThemeReportAuthorHint =>
      'Covers everything they post, not just their themes.';

  @override
  String get communityThemeReportPublic =>
      'Everyone will be able to see your report.';

  @override
  String get communityThemeReportAction => 'Report';

  @override
  String get communityThemeReportError => 'Couldn\'t send the report';

  @override
  String get settingsBackgroundDefaultLabel => 'System color';

  @override
  String get settingsBackgroundSelectLabel => 'Select background image';

  @override
  String get settingsBackgroundDeleteLabel => 'Delete background image';

  @override
  String get settingsBackgroundAddLabel => 'Add background image';

  @override
  String get settingsBackgroundDeleteTitle => 'Delete background';

  @override
  String get settingsBackgroundDeleteMessage =>
      'Remove this image from your saved backgrounds?';

  @override
  String get settingsBackgroundDeleteFailed => 'Failed to delete image';

  @override
  String get settingsBackgroundDialogTitle => 'Background';

  @override
  String get settingsBackgroundSelectFile => 'Select file';

  @override
  String get settingsBackgroundPasteUrl => 'Paste URL';

  @override
  String get settingsBackgroundUrlTitle => 'Background URL';

  @override
  String get settingsBackgroundUrlHint => 'https://example.com/image.jpg';

  @override
  String get settingsBackgroundCopyFailed => 'Failed to copy image';

  @override
  String get settingsBackgroundUrlError =>
      'Image not accessible (CORS or network error)';

  @override
  String get settingsBackgroundDownloadFailed => 'Failed to download image';

  @override
  String get hostingRecommended => 'Recommended:';

  @override
  String hostingWillBeAddedAs(String url) {
    return 'Will be added as: $url';
  }

  @override
  String get relayAddTitle => 'Add Relay';

  @override
  String get relayUrlLabel => 'Relay URL';

  @override
  String get relayUrlHint => 'wss://relay.example.com';

  @override
  String get relayInvalidUrl => 'Invalid relay URL';

  @override
  String get relayDirection => 'Direction';

  @override
  String get relayReadWrite => 'Read & Write';

  @override
  String get relayRead => 'Read';

  @override
  String get relayWrite => 'Write';

  @override
  String get relayReadWriteDescription => 'Both at once';

  @override
  String get relayReadDescription => 'Receives what\'s meant for you';

  @override
  String get relayWriteDescription => 'Publishes from your account';

  @override
  String get relayMarkerReadWrite => 'read/write';

  @override
  String get relayMarkerRead => 'read';

  @override
  String get relayMarkerWrite => 'write';

  @override
  String get relayInboxOutboxTitle => 'Inbox Outbox Relays';

  @override
  String get relayInboxOutboxDescription =>
      'Relays your account publishes to and reads from.';

  @override
  String get relayAdd => 'Add relay';

  @override
  String get relayRemoveTooltip => 'Remove relay';

  @override
  String get relayKeepOneTooltip => 'Your relay list needs at least one relay';

  @override
  String get relayInboxOutboxEmpty => 'No Inbox/Outbox relays configured';

  @override
  String get dmRelayAddTitle => 'Add DM Relay';

  @override
  String get dmRelaySectionTitle => 'DM Relays';

  @override
  String get dmRelayDescription =>
      'Relays that receive your encrypted messages.';

  @override
  String get dmRelayAdd => 'Add DM relay';

  @override
  String get dmRelayEmpty => 'No DM relays configured';

  @override
  String get privateRelayAddTitle => 'Add Private Relay';

  @override
  String get privateRelaySectionTitle => 'Private Relays';

  @override
  String get privateRelayDescription =>
      'Relays that store your private data, such as drafts.';

  @override
  String get privateRelayAdd => 'Add private relay';

  @override
  String get privateRelayEmpty => 'No private relays configured';

  @override
  String get privateRelayLoadFailed =>
      'Couldn\'t read your private relays. Reopen this page to try again.';

  @override
  String get bridgeAddTitle => 'Add bridge';

  @override
  String get bridgeDomainLabel => 'Bridge domain';

  @override
  String get bridgeDomainHint => 'bridge.example.com';

  @override
  String get bridgeInvalidDomain => 'Invalid domain';

  @override
  String get bridgeSectionTitle => 'Bridges';

  @override
  String get bridgeDescription =>
      'Domains that give you a standard email address.';

  @override
  String get bridgeAdd => 'Add bridge';

  @override
  String get bridgeEmpty => 'No bridges configured';

  @override
  String get bridgeDefault => 'Default bridge';

  @override
  String get blossomAddTitle => 'Add Blossom Server';

  @override
  String get blossomServerUrlLabel => 'Server URL';

  @override
  String get blossomServerUrlHint => 'https://blossom.example.com';

  @override
  String get blossomInvalidUrl => 'Invalid server URL';

  @override
  String get blossomSectionTitle => 'File Hosting';

  @override
  String get blossomDescription =>
      'Servers that store your attachments and images.';

  @override
  String get blossomAdd => 'Add server';

  @override
  String get blossomRemoveTooltip => 'Remove server';

  @override
  String get blossomEmpty => 'No Blossom servers configured';

  @override
  String get blossomInboxSectionTitle => 'Inbox Servers';

  @override
  String get blossomInboxDescription =>
      'Servers that receive the large emails sent to you.';

  @override
  String get blossomInboxEmpty =>
      'No inbox servers, senders use your file hosting';

  @override
  String get connectivitySectionTitle => 'Realtime Connection';

  @override
  String connectivityConnectedCount(int connected, int total) {
    return '$connected of $total relays connected';
  }

  @override
  String get connectivityConnected => 'Connected';

  @override
  String get connectivityDisconnected => 'Not connected';

  @override
  String get connectivityDeviceOffline => 'No network connection';

  @override
  String get syncStatusSectionTitle => 'Sync Status';

  @override
  String get syncStatusEmpty => 'No sync data available';

  @override
  String get syncStatusResync => 'Resync';

  @override
  String get syncStatusResyncSubtitle =>
      'If your inbox seems incomplete, download everything again from your relays.';

  @override
  String get syncStatusBeginningOfTime => 'Beginning of time';

  @override
  String get identitiesTitle => 'Identities';

  @override
  String get identitiesEmptyTitle => 'No identities yet';

  @override
  String get identitiesEmptyMessage =>
      'Create one to send emails from a custom address.';

  @override
  String get identitiesCreate => 'Create identity';

  @override
  String get accountsTitle => 'Accounts';

  @override
  String get accountsRemove => 'Remove account';

  @override
  String get accountsRemoveTitle => 'Remove this account?';

  @override
  String accountsRemoveMessage(String name) {
    return '$name will be removed from this device and its local data will be erased: emails, contacts and settings. Nothing is deleted from the relays.';
  }

  @override
  String get accountsRemoveKeyWarning =>
      'Save this account\'s sync code first. Without it you will not be able to log in again.';

  @override
  String get accountsRemoveLastWarning =>
      'This is your last account, so you will be logged out.';

  @override
  String get accountsRemoveFailed => 'Could not remove this account';

  @override
  String get accountSignerPrivateKey => 'Sync code';

  @override
  String get accountSignerExtension => 'Browser extension';

  @override
  String get accountSignerApp => 'Signer app';

  @override
  String get accountSignerBunker => 'Remote signer';

  @override
  String get accountSignerExternal => 'External signer';

  @override
  String get debugToolsEmailTesting => 'Email Testing';

  @override
  String get debugToolsCreateOldTrashed => 'Create Old Trashed Email';

  @override
  String get debugToolsCreateOldTrashedDescription =>
      'Creates a test email in trash that is 31 days old. Use this to test the \"Delete old emails\" feature.';

  @override
  String get debugToolsTriggerNotification => 'Trigger Test Notification';

  @override
  String get debugToolsTriggerNotificationDescription =>
      'Shows a local notification as if a new email had arrived, to test notification display and tap handling.';

  @override
  String get debugToolsSync => 'Sync';

  @override
  String get debugToolsClearSyncCoverage => 'Clear Sync Coverage';

  @override
  String get debugToolsClearSyncCoverageDescription =>
      'Forgets which periods have already been fetched from each relay, so the sync engine fetches the whole history again. No message is deleted.';

  @override
  String get debugToolsHide => 'Hide Debug Tools';

  @override
  String get debugToolsHideDescription =>
      'Removes Debug Tools from Settings. To show them again, tap the Nmail tile in \"About\" 7 times.';

  @override
  String get debugNotificationPermissionDenied =>
      'Notification permission denied.';

  @override
  String get folderInbox => 'Inbox';

  @override
  String get folderSent => 'Sent';

  @override
  String get folderTrash => 'Trash';

  @override
  String get folderArchive => 'Archive';

  @override
  String get folderRequests => 'Requests';

  @override
  String get folderSpam => 'Spam';

  @override
  String get folderScheduled => 'Scheduled';

  @override
  String get folderDrafts => 'Drafts';

  @override
  String get inboxEmptyInbox => 'No emails yet';

  @override
  String get inboxEmptySent => 'No sent emails';

  @override
  String get inboxEmptyTrash => 'Trash is empty';

  @override
  String get inboxEmptyArchive => 'Archive is empty';

  @override
  String get inboxEmptyRequests => 'No requests';

  @override
  String get inboxEmptyRequestsHint =>
      'Emails from new senders land here. Accept a sender to get their emails in your Inbox.';

  @override
  String get inboxEmptySpam => 'No spam';

  @override
  String get inboxSyncFromRelays => 'Refresh';

  @override
  String get inboxSearch => 'Search';

  @override
  String get inboxSync => 'Refresh';

  @override
  String get inboxMenu => 'Menu';

  @override
  String get inboxClearSelection => 'Clear selection';

  @override
  String inboxSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String get inboxCopyNpub => 'Copy npub';

  @override
  String get inboxCopyEmail => 'Copy email address';

  @override
  String get inboxAddAccount => 'Add account';

  @override
  String get inboxLogout => 'Log out';

  @override
  String get inboxAccount => 'Account';

  @override
  String get inboxCompose => 'Compose';

  @override
  String get inboxEditProfile => 'Edit profile';

  @override
  String get inboxSettings => 'Settings';

  @override
  String get inboxDeleteOldEmailsTitle => 'Delete old emails';

  @override
  String inboxDeleteOldEmailsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emails',
      one: '$count email',
    );
    return 'This will permanently delete $_temp0 older than 30 days.\n\nThis action cannot be undone.';
  }

  @override
  String get inboxDeleteFailed => 'Delete failed';

  @override
  String inboxDeleteFailedDescription(String error) {
    return 'Failed to delete emails: $error';
  }

  @override
  String inboxTrashCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emails in trash',
      one: '$count email in trash',
    );
    return '$_temp0';
  }

  @override
  String get inboxDeleteOlderThan30Days => 'Delete older than 30 days';

  @override
  String get inboxEmptyTrashAction => 'Empty trash';

  @override
  String get inboxEmptyTrashTitle => 'Empty trash?';

  @override
  String inboxEmptyTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'all $count emails',
      one: '$count email',
    );
    return 'This will permanently delete $_temp0 in the trash.\n\nThis action cannot be undone.';
  }

  @override
  String inboxSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emails in spam',
      one: '$count email in spam',
    );
    return '$_temp0';
  }

  @override
  String get inboxEmptySpamAction => 'Empty spam';

  @override
  String get inboxEmptySpamTitle => 'Empty spam?';

  @override
  String inboxEmptySpamMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'all $count emails',
      one: '$count email',
    );
    return 'This will permanently delete $_temp0 in spam.\n\nThis action cannot be undone.';
  }

  @override
  String inboxDeleteSelectedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emails',
      one: '$count email',
    );
    return 'This will permanently delete $_temp0.\n\nThis action cannot be undone.';
  }

  @override
  String get inboxSearchHint => 'Search all emails';

  @override
  String get inboxCloseSearch => 'Close search';

  @override
  String get inboxShowReadingPane => 'Show reading pane';

  @override
  String get inboxHideReadingPane => 'Hide reading pane';

  @override
  String get inboxReadingPaneEmpty => 'Select an email';

  @override
  String get inboxSelectAll => 'Select all';

  @override
  String get inboxMoreActions => 'More actions';

  @override
  String get emailReply => 'Reply';

  @override
  String get emailForward => 'Forward';

  @override
  String get emailArchive => 'Archive';

  @override
  String get emailUnarchive => 'Unarchive';

  @override
  String get emailMarkAsRead => 'Mark as read';

  @override
  String get emailMarkAsUnread => 'Mark as unread';

  @override
  String get emailMoveToTrash => 'Move to trash';

  @override
  String get emailRestore => 'Restore';

  @override
  String get emailDeletePermanently => 'Delete permanently';

  @override
  String get emailNoSubject => '(No subject)';

  @override
  String emailExtraRecipients(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more recipients',
      one: '$count more recipient',
    );
    return '$_temp0';
  }

  @override
  String get emailUnread => 'Unread';

  @override
  String emailAttachmentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attachments',
      one: '$count attachment',
    );
    return '$_temp0';
  }

  @override
  String get emailSelectRow => 'Select';

  @override
  String get emailNotFound => 'Email not found';

  @override
  String get emailPrevious => 'Previous email';

  @override
  String get emailNext => 'Next email';

  @override
  String emailSenderNpub(String npub) {
    return 'Sender npub: $npub';
  }

  @override
  String get emailDeletePermanentlyTitle => 'Delete permanently?';

  @override
  String get emailDeletePermanentlyMessage => 'This action cannot be undone.';

  @override
  String get emailDefaultFilename => 'email';

  @override
  String get emailAttachmentDefaultFilename => 'attachment';

  @override
  String emailSaved(String path) {
    return 'Email saved: $path';
  }

  @override
  String emailSaveFailed(String error) {
    return 'Failed to save email: $error';
  }

  @override
  String get emailRawContentUnavailable => 'Email content could not be loaded';

  @override
  String get emailRepostFailedEvent => 'Failed to get email event for repost';

  @override
  String get emailRepostSuccess => 'Email reposted successfully';

  @override
  String emailRepostFailed(String error) {
    return 'Failed to repost email: $error';
  }

  @override
  String get emailAttachmentLoadFailed => 'Failed to load attachment';

  @override
  String get emailFileSaved => 'Attachment saved to Downloads';

  @override
  String emailFileSaveFailed(String error) {
    return 'Failed to save file: $error';
  }

  @override
  String get emailShare => 'Share';

  @override
  String emailFileShareFailed(String error) {
    return 'Failed to share file: $error';
  }

  @override
  String emailDownloadedAllSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Downloaded $count files successfully',
      one: 'Downloaded $count file successfully',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedAllFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Failed to download $count files',
      one: 'Failed to download $count file',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedMixed(int success, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      success,
      locale: localeName,
      other: 'Downloaded $success files',
      one: 'Downloaded $success file',
    );
    return '$_temp0, $failed failed';
  }

  @override
  String get emailDownload => 'Download';

  @override
  String get emailImageLoadFailed => 'Failed to load image';

  @override
  String get emailCopyImage => 'Copy image';

  @override
  String get emailCopyImageFailed => 'Failed to copy image';

  @override
  String get emailPdfLoadFailed => 'Failed to load PDF';

  @override
  String get emailActionReply => 'Reply';

  @override
  String get emailActionReplyAll => 'Reply all';

  @override
  String get emailActionForward => 'Forward';

  @override
  String get emailActionArchive => 'Archive';

  @override
  String get emailActionUnarchive => 'Unarchive';

  @override
  String get emailActionMarkRead => 'Mark read';

  @override
  String get emailActionMarkUnread => 'Mark unread';

  @override
  String get emailActionNip59 => 'NIP-59 Events';

  @override
  String get emailActionRepost => 'Repost';

  @override
  String get emailActionDownload => 'Download email';

  @override
  String get emailActionViewSource => 'View source';

  @override
  String get emailMoreActions => 'More actions';

  @override
  String get emailMoreOptions => 'More options';

  @override
  String get emailShowRecipients => 'Show recipients';

  @override
  String get emailImagesHidden => 'Images are hidden for privacy';

  @override
  String get emailLoadImages => 'Load images';

  @override
  String get emailRecipientTo => 'To';

  @override
  String get emailRecipientCc => 'Cc';

  @override
  String get emailRecipientBcc => 'Bcc';

  @override
  String get emailAttachmentsTitle => 'Attachments';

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
  String get emailDownloadAll => 'Download all';

  @override
  String get emailDeliverySending => 'Sending';

  @override
  String get emailDeliveryWaitingForNetwork => 'Waiting for network';

  @override
  String emailDeliveryNotDeliveredTo(String names) {
    return 'Not delivered to $names';
  }

  @override
  String get emailDeliveryDetails => 'Details';

  @override
  String get emailDeliveryRetry => 'Try again';

  @override
  String get emailDeliveryTitle => 'Delivery status';

  @override
  String get emailDeliveryDelivered => 'Delivered';

  @override
  String get emailDeliveryNotDelivered => 'Not delivered';

  @override
  String get emailDeliveryHandedToBridge => 'Handed to the bridge';

  @override
  String get emailDeliveryAccepted => 'Accepted';

  @override
  String get emailDeliveryWaiting => 'Waiting';

  @override
  String get emailDeliveryRefused => 'Refused';

  @override
  String get emailDeliveryBlob => 'Encrypted content';

  @override
  String get emailDeliverySelfCopy => 'Your copy, for your other devices';

  @override
  String get emailDeliveryNoRelayList => 'No relay list to receive emails';

  @override
  String get emailNip59Dismiss => 'Dismiss';

  @override
  String get emailNip59Title => 'NIP-59 Events';

  @override
  String get emailNip59GiftWrap => 'Gift Wrap';

  @override
  String get emailNip59Seal => 'Seal';

  @override
  String get emailNip59Rumor => 'Rumor';

  @override
  String get emailNip59CopyJson => 'Copy JSON';

  @override
  String emailNip59Kind(int kind) {
    return 'Kind $kind';
  }

  @override
  String get emailNip59NotAvailable => 'Not available';

  @override
  String get authHeaderTitle => 'Log in to Nmail';

  @override
  String get authSyncCodeLabel => 'Sync code';

  @override
  String get authInvalidSyncCode => 'Invalid sync code';

  @override
  String get authShowSyncCode => 'Show sync code';

  @override
  String get authHideSyncCode => 'Hide sync code';

  @override
  String get authLogIn => 'Log in';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get authWrongPassword => 'Wrong password';

  @override
  String get authBunkerConnectionFailed => 'Couldn\'t connect to the bunker';

  @override
  String get authBunkerApprovalRequired => 'Approve this login in your bunker';

  @override
  String get authBunkerOpenApproval => 'Open';

  @override
  String get authCreateAccount => 'Create an account';

  @override
  String get authMoreOptions => 'More options';

  @override
  String get authLogInWithExtension => 'Log in with a browser extension';

  @override
  String get authInstallExtension => 'Install a browser extension';

  @override
  String get authLogInWithSignerApp => 'Log in with a signer app';

  @override
  String get authLogInWithNostrConnect => 'Log in with Nostr Connect';

  @override
  String get authNostrConnectTitle => 'Scan with your signer';

  @override
  String get authNostrConnectHint =>
      'Scan this code with your Nostr signer, or copy the link and paste it there.';

  @override
  String get authNostrConnectFailed =>
      'Couldn\'t connect to your signer. Close this window and try again.';

  @override
  String get authCopyLink => 'Copy link';

  @override
  String get authRegisterPrompt => 'What should others see?';

  @override
  String get authDisplayNameLabel => 'Display name';

  @override
  String get authDisplayNameHint => 'e.g. Alice';

  @override
  String get authDisplayNamePublicHelper =>
      'Anyone can see this name, not just the people you write to.';

  @override
  String get authShareLanguage => 'Show my language publicly';

  @override
  String authShareLanguageBenefit(String language) {
    return '$language. People who write to you will know which language to use.';
  }

  @override
  String get authBackToLogin => 'Back to login';

  @override
  String get authUnableRetrieveCode => 'Unable to retrieve sync code';

  @override
  String get authYourSyncCode => 'Your sync code';

  @override
  String get authSyncCodeIntro =>
      'This code is the key to your account. It gives you full control and lets you:';

  @override
  String get authSyncCodeFeatureRestore => 'Restore your account on any device';

  @override
  String get authSyncCodeFeatureLogin => 'Log in to other Nostr apps';

  @override
  String get authSyncCodeWarning =>
      'Never share this code with anyone. Store it in a safe place. You can always find it later in Settings.';

  @override
  String get authCopied => 'Copied!';

  @override
  String get authCopySyncCode => 'Copy sync code';

  @override
  String get authContinueToInbox => 'Continue to Inbox';

  @override
  String get composeTitle => 'New message';

  @override
  String get composeTo => 'To';

  @override
  String get composeAddMore => 'Add more';

  @override
  String get composeHideExpanded => 'Hide CC/BCC/From';

  @override
  String get composeShowExpanded => 'Show CC/BCC/From';

  @override
  String get composeExpandedFieldsButtonLabel => 'Cc, From';

  @override
  String get composeCc => 'Cc';

  @override
  String get composeBcc => 'Bcc';

  @override
  String composeRecipientSendViaSmtp(String address) {
    return 'Send via SMTP to $address';
  }

  @override
  String get composeRecipientSendViaNostr => 'Send via Nostr';

  @override
  String composeRecipientMoveTo(String field) {
    return 'Move to $field';
  }

  @override
  String get composeRecipientEdit => 'Edit';

  @override
  String composeRecipientNostrNotFound(String address) {
    return 'No Nostr key found for $address';
  }

  @override
  String composeRecipientNostrUnreachable(String domain) {
    return '$domain did not respond';
  }

  @override
  String get composeSubject => 'Subject';

  @override
  String get composeAttachFile => 'Attach file';

  @override
  String get composePlaceholder => 'Compose email';

  @override
  String get composeFrom => 'From';

  @override
  String get composeSendAs => 'Send as';

  @override
  String get composeFromNostrOnly => 'Nostr only';

  @override
  String get composeCreateNewIdentity => 'Create new identity';

  @override
  String get composeRemoveAttachment => 'Remove attachment';

  @override
  String get composeRenameAttachment => 'Rename attachment';

  @override
  String get composeAttachmentFilename => 'File name';

  @override
  String get composeSend => 'Send';

  @override
  String get composeMoreSendOptions => 'More send options';

  @override
  String get composeSendAsDeniable => 'Send as private deniable';

  @override
  String get composeSendAsSigned => 'Send as private signed';

  @override
  String get composeSendAsPublic => 'Send as public';

  @override
  String get composeScheduleAsDeniable => 'Schedule as private deniable';

  @override
  String get composeScheduleAsSigned => 'Schedule as private signed';

  @override
  String get composeScheduleAsPublic => 'Schedule as public';

  @override
  String get composeModePrivateDeniableDescription =>
      'Encrypted email. No signature, so it stays deniable.';

  @override
  String get composeModePrivateSignedDescription =>
      'Encrypted email. The signature proves you\'re the author.';

  @override
  String get composeModePublicDescription =>
      'Public event that anyone can read. No encryption.';

  @override
  String get composePublicSendTitle => 'Make this message public?';

  @override
  String get composePublicSendMessage =>
      'It won\'t be encrypted. Anyone can read it, not just its recipients.';

  @override
  String get composeResolvingNip05 => 'Resolving NIP-05...';

  @override
  String get contactSourceAddressBook => 'Address book';

  @override
  String get contactSourceEmailHistory => 'Email history';

  @override
  String get contactSourceFollowing => 'Following';

  @override
  String get contactSourceCachedProfile => 'Cached profile';

  @override
  String get contactSourceNip05Verified => 'NIP-05 verified';

  @override
  String get contactsTitle => 'Contacts';

  @override
  String get contactsAdd => 'Add contact';

  @override
  String get contactsAddButton => 'Add';

  @override
  String get contactsAddToContacts => 'Add to contacts';

  @override
  String get personCardCompose => 'Write an email';

  @override
  String get personCardViewContact => 'View contact';

  @override
  String get personCardCopyEmail => 'Copy email address';

  @override
  String personCardViaBridge(String bridge) {
    return 'Via $bridge';
  }

  @override
  String get contactsSync => 'Sync contacts';

  @override
  String get contactsRetry => 'Retry pending contact updates';

  @override
  String get contactsSearchHint => 'Search contacts';

  @override
  String get contactsEmpty => 'No contacts yet';

  @override
  String get contactsSearchEmpty => 'No matching contacts';

  @override
  String get contactsSelectPrompt => 'Select a contact';

  @override
  String get contactsCreateTitle => 'New contact';

  @override
  String get contactsEditTitle => 'Edit contact';

  @override
  String get contactsNameLabel => 'Name';

  @override
  String get contactsEmailsLabel => 'Email addresses';

  @override
  String get contactsAddEmailHint => 'Add email address';

  @override
  String get contactsPhonesLabel => 'Phone numbers';

  @override
  String get contactsAddPhoneHint => 'Add phone number';

  @override
  String get contactsMoreFields => 'More fields';

  @override
  String get contactsOrganizationLabel => 'Company';

  @override
  String get contactsJobTitleLabel => 'Job title';

  @override
  String get contactsBirthdayLabel => 'Birthday';

  @override
  String get contactsBirthdayAdd => 'Add birthday';

  @override
  String get contactsBirthdayDayLabel => 'Day';

  @override
  String get contactsBirthdayMonthLabel => 'Month';

  @override
  String get contactsBirthdayYearLabel => 'Year';

  @override
  String get contactsNostrLabel => 'Nostr identities';

  @override
  String get contactsAddNostrHint =>
      'Add npub, nprofile, hex pubkey, or NIP-05';

  @override
  String get contactsNoteLabel => 'Notes';

  @override
  String get contactsCancel => 'Cancel';

  @override
  String get contactsSave => 'Save';

  @override
  String get contactsNameRequired => 'Name is required';

  @override
  String contactsInvalidEmail(String value) {
    return 'Invalid email address: $value';
  }

  @override
  String contactsInvalidPhone(String value) {
    return 'Invalid phone number: $value';
  }

  @override
  String contactsInvalidNostrIdentifier(String value) {
    return 'Invalid Nostr identifier: $value';
  }

  @override
  String get contactsEdit => 'Edit contact';

  @override
  String get contactsCopyVCard => 'Copy vCard';

  @override
  String get contactsVCardCopied => 'vCard copied';

  @override
  String get contactsDelete => 'Delete';

  @override
  String get contactsDeleteTitle => 'Delete contact?';

  @override
  String get contactsDeleteBody =>
      'This removes the contact from your private address book.';

  @override
  String get contactsEmailsTitle => 'Email';

  @override
  String get contactsPhonesTitle => 'Phone';

  @override
  String get contactsBirthdayTitle => 'Birthday';

  @override
  String get contactsNostrTitle => 'Nostr';

  @override
  String get contactsNoteTitle => 'Notes';

  @override
  String get contactsCall => 'Call';

  @override
  String get contactsSendSms => 'Send SMS';

  @override
  String get contactsImport => 'Import contacts';

  @override
  String get contactsExport => 'Export contacts';

  @override
  String get contactsExportEmpty => 'No contacts to export';

  @override
  String contactsExportSaved(String path) {
    return 'Contacts exported: $path';
  }

  @override
  String contactsExportFailed(String error) {
    return 'Failed to export contacts: $error';
  }

  @override
  String get contactsExportFilename => 'contacts';

  @override
  String get contactsImportEmpty => 'No contacts found in the file';

  @override
  String contactsImportFailed(String error) {
    return 'Failed to import contacts: $error';
  }

  @override
  String contactsImportSummary(int imported, int skipped) {
    return '$imported imported, $skipped skipped';
  }

  @override
  String get contactsImportConflictTitle => 'Contacts already present';

  @override
  String contactsImportConflictBody(int count) {
    return '$count of the imported contacts already exist. How should they be handled?';
  }

  @override
  String get contactsImportMergeAll => 'Merge all';

  @override
  String get contactsImportReplaceAll => 'Replace all';

  @override
  String get contactsImportSkip => 'Skip duplicates';

  @override
  String get profileEditTitle => 'Edit Profile';

  @override
  String get profileShareTitle => 'Profile';

  @override
  String get profileDisplayNameLabel => 'Display Name';

  @override
  String get profileDisplayNameHint => 'Your full name or alias';

  @override
  String get profileUsernameLabel => 'Username';

  @override
  String get profileUsernameHint => 'handle';

  @override
  String get profileAboutLabel => 'About';

  @override
  String get profileAboutHint => 'A short bio about yourself';

  @override
  String get profileAdvanced => 'Advanced';

  @override
  String get profilePictureUrlLabel => 'Picture URL';

  @override
  String get profilePictureUrlHint => 'https://example.com/avatar.png';

  @override
  String get profileChangePicture => 'Change profile picture';

  @override
  String get profileLanguagesTitle => 'Languages';

  @override
  String get profileLanguagesDescription =>
      'In order of preference. The first one is your main language.';

  @override
  String get profileLanguagesEmpty => 'No language set';

  @override
  String get profileLanguageAdd => 'Add language';

  @override
  String get profileLanguageAddTitle => 'Add a language';

  @override
  String get profileLanguageSearchHint => 'Name or code, like es-AR';

  @override
  String get profileLanguageNoMatch => 'No language found';

  @override
  String get profileLanguageRemoveTooltip => 'Remove language';

  @override
  String get profileLanguagesSuggested => 'Suggested:';

  @override
  String get onboardingPage1Title => 'Welcome to Nmail';

  @override
  String get onboardingPage1Body =>
      'Discover a decentralized email experience that puts you in control. A new way to communicate, centered around you.';

  @override
  String get onboardingPage2Title => 'A Network Without Masters';

  @override
  String get onboardingPage2Body =>
      'Your messages flow through Nostr, a global network of independent servers. No single company owns your inbox.';

  @override
  String get onboardingPage3Title => 'Freedom of Choice';

  @override
  String get onboardingPage3Body =>
      'You are never locked into a single provider. Switch bridges or relays at any time without ever losing your identity or contacts.';

  @override
  String get onboardingPage4Title => 'One Identity for Everything';

  @override
  String get onboardingPage4Body =>
      'Use your account to send emails, follow profiles, or use other apps. It\'s one permanent identity that works across many different applications.';

  @override
  String get onboardingAppUsageEmail => 'Email';

  @override
  String get onboardingAppUsageSocial => 'Social network';

  @override
  String get onboardingAppUsageArticles => 'Articles';

  @override
  String get onboardingAppUsageShortVideos => 'Short videos';

  @override
  String get onboardingAppUsageMusic => 'Music';

  @override
  String get onboardingAppUsageMessaging => 'Messaging';

  @override
  String get onboardingAppUsageVideoCalls => 'Video calls';

  @override
  String get onboardingAppUsageAppStore => 'App store';

  @override
  String get onboardingAppUsageLiveStreaming => 'Live streaming';

  @override
  String get onboardingAppUsageCommunities => 'Communities';

  @override
  String get onboardingAppUsagePayments => 'Payments';

  @override
  String get onboardingPage5Title => 'Built for the Future';

  @override
  String get onboardingPage5Body =>
      'Benefit from a modern architecture designed for privacy. Nmail helps you transition smoothly to a more secure and resilient way of communicating.';

  @override
  String get onboardingPage6Title => 'Early Access';

  @override
  String get onboardingPage6Body =>
      'Nmail and the protocol behind it are very young. Everything is built to work as well as possible, but bugs can happen and some things may feel slow or missing. Thanks for being an early supporter. Your patience helps shape what comes next.';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingDone => 'Done';

  @override
  String get createIdentityTitle => 'Create Identity';

  @override
  String get createIdentityAddress => 'Address';

  @override
  String get createIdentityCustomUsername => 'Custom username';

  @override
  String get createIdentityBridge => 'Bridge';

  @override
  String get createIdentityNoBridges => 'No bridges available';

  @override
  String get createIdentityBridgeHint => 'bridge.com';

  @override
  String get createIdentityPreview => 'Preview';

  @override
  String get createIdentityPreviewEmpty =>
      'Enter an address and select a bridge to see preview';

  @override
  String get createIdentityAlreadyExists => 'This identity already exists';

  @override
  String get leftRailSettings => 'Settings';

  @override
  String get linkOpenTitle => 'Open link?';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get debugNotAuthenticated => 'Not authenticated';

  @override
  String get debugTestEmailCreated =>
      'Created and trashed test email (31 days old)';

  @override
  String get debugTestEmailPartial =>
      'Email created and trashed, but could not update timestamp';

  @override
  String get debugSyncCoverageCleared => 'Sync coverage cleared';

  @override
  String debugError(String error) {
    return 'Error: $error';
  }

  @override
  String get composeSelectAttachments => 'Select Attachments';

  @override
  String composePickFilesFailed(String error) {
    return 'Failed to pick files: $error';
  }

  @override
  String get composeFilePickerMissingTitle => 'File picker unavailable';

  @override
  String get composeFilePickerMissingDescription =>
      'Turn on the system Files app or install a file manager.';

  @override
  String composeAttachmentsTooLarge(String files, String limit) {
    return 'Couldn\'t attach $files: attachments are limited to $limit per email';
  }

  @override
  String get composePasteAsPlainText => 'Paste without formatting';

  @override
  String get composePasteFailed => 'Couldn\'t read the clipboard';

  @override
  String get composeForwardPartsFailed =>
      'Some images or attachments couldn\'t be loaded';

  @override
  String get composeOriginalMessage => 'Original message';

  @override
  String get composeRemoveQuote => 'Remove';

  @override
  String composeQuoteAttribution(String date, String time, String sender) {
    return 'On $date at $time, $sender wrote:';
  }

  @override
  String get composeForwardedMessage =>
      '---------- Forwarded message ----------';

  @override
  String composeForwardFrom(String sender) {
    return 'From: $sender';
  }

  @override
  String composeForwardDate(String date, String time) {
    return 'Date: $date at $time';
  }

  @override
  String composeForwardSubject(String subject) {
    return 'Subject: $subject';
  }

  @override
  String composeForwardTo(String recipients) {
    return 'To: $recipients';
  }

  @override
  String composeForwardCc(String recipients) {
    return 'Cc: $recipients';
  }

  @override
  String get composeInvalidRecipient => 'Invalid recipient format';

  @override
  String get composeAddRecipient => 'Add at least one recipient';

  @override
  String get composeSendFailed => 'Failed to send email';

  @override
  String composeRecipientLanguages(String name, String languages) {
    return '$name speaks $languages';
  }

  @override
  String composeRecipientsUnreachable(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names have no relay list and can\'t receive emails',
      one: '$names has no relay list and can\'t receive emails',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUnchecked(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Couldn\'t check whether $names can receive emails. Check your connection.',
      one:
          'Couldn\'t check whether $names can receive emails. Check your connection.',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUncheckedQueued(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Couldn\'t check whether $names can receive emails yet. Your email will go out once you\'re back online.',
      one:
          'Couldn\'t check whether $names can receive emails yet. Your email will go out once you\'re back online.',
    );
    return '$_temp0';
  }

  @override
  String get composeSenderUnreachable =>
      'Your account has no relay list. Add one in Settings to send emails.';

  @override
  String get composeScheduleSend => 'Schedule send';

  @override
  String get composeScheduleClear => 'Remove schedule';

  @override
  String get composeScheduleTimePast => 'Pick a time in the future';

  @override
  String get composeScheduleFailed => 'Failed to schedule email';

  @override
  String get scheduledEmpty => 'No scheduled emails';

  @override
  String scheduledSendsAt(String time) {
    return 'Sends $time';
  }

  @override
  String get scheduledCancel => 'Cancel send';

  @override
  String get scheduledCancelFailed => 'Failed to cancel scheduled email';

  @override
  String get scheduledStatusPending => 'Awaiting confirmation';

  @override
  String get scheduledStatusScheduled => 'Scheduled';

  @override
  String get scheduledStatusSending => 'Sending';

  @override
  String get scheduledStatusOverdue => 'Overdue';

  @override
  String get scheduledStatusFailed => 'Failed';

  @override
  String get scheduledStatusError => 'Rejected';

  @override
  String get draftsEmpty => 'No drafts';

  @override
  String get draftsNoRecipients => 'No recipients';

  @override
  String get draftsDeleteFailed => 'Failed to delete draft';

  @override
  String get draftOpenFailed => 'Failed to open draft';

  @override
  String get draftSaveFailed => 'Failed to save draft';

  @override
  String get composeDiscardDraft => 'Discard draft';

  @override
  String get composeDiscardDraftTitle => 'Discard this draft?';

  @override
  String get composeDiscardDraftMessage =>
      'It will be deleted from all your devices.';

  @override
  String get profileLoadFailed => 'Failed to load profile data';

  @override
  String get profileSelectPicture => 'Select profile picture';

  @override
  String get profileUploadError => 'An error occurred during upload';

  @override
  String get profileUpdateFailed => 'Failed to update profile';

  @override
  String get authEnterUsername => 'Please enter a username';

  @override
  String createIdentityFailed(String error) {
    return 'Failed to create identity: $error';
  }

  @override
  String get dateYesterday => 'Yesterday';

  @override
  String get notFoundTitle => 'Page not found';

  @override
  String get notFoundBackToInbox => 'Back to inbox';

  @override
  String get startupErrorTitle => 'Nmail couldn\'t start';

  @override
  String get startupErrorBody =>
      'Loading the local data failed. Copy the details below and report them on GitHub so the problem can be fixed.';

  @override
  String get startupErrorWebHint =>
      'Blocked site storage, a private window, or a browser extension are the usual causes. Try reloading the page, or allow this site to store data.';

  @override
  String get startupErrorDetails => 'Error details';

  @override
  String get startupErrorCopyDetails => 'Copy details';

  @override
  String get startupErrorReport => 'Report on GitHub';

  @override
  String get backgroundPresetAnimatedWaves => 'Animated Waves';

  @override
  String get backgroundPresetSoftGradient => 'Soft Gradient';

  @override
  String get backgroundPresetBloomImage => 'Bloom Image';

  @override
  String get relaySetupSearching => 'Looking for your relay list...';

  @override
  String get relaySetupUnreachableTitle => 'No relay could be reached';

  @override
  String get relaySetupUnreachableDescription =>
      'We can\'t tell whether your relay list exists until at least one relay answers. Check your connection and try again.';

  @override
  String get relaySetupRetry => 'Try again';

  @override
  String get relaySetupMissingTitle => 'We couldn\'t find your relay list';

  @override
  String get relaySetupMissingDescription =>
      'Your relay list tells apps where your account lives. If you have one, tell us where to look. If you don\'t, you can create one now.';

  @override
  String get relaySetupHintLabel => 'Where should we look?';

  @override
  String get relaySetupHintHelper =>
      'A relay, a Nostr address, or an nprofile. It can be someone else\'s.';

  @override
  String get relaySetupHintHint => 'wss://relay.example.com';

  @override
  String get relaySetupHintErrorEmpty =>
      'Enter a relay, a Nostr address, or an nprofile';

  @override
  String get relaySetupHintErrorNpub =>
      'An npub carries no relay. Use an nprofile, a Nostr address, or a relay URL.';

  @override
  String get relaySetupHintErrorMalformed =>
      'This isn\'t a relay, a Nostr address, or an nprofile';

  @override
  String get relaySetupSearch => 'Search';

  @override
  String get relaySetupHintNotFound => 'No relay list there for your account';

  @override
  String get relaySetupHintUnreachable => 'Couldn\'t reach that relay';

  @override
  String get relaySetupHintNip05NotFound => 'That Nostr address names no relay';

  @override
  String get relaySetupHintNip05Unreachable =>
      'Couldn\'t resolve that Nostr address';

  @override
  String get relaySetupFoundTitle => 'Relay list found';

  @override
  String relaySetupFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relays',
      one: '1 relay',
    );
    return '$_temp0';
  }

  @override
  String get relaySetupUseFoundList => 'Use this list';

  @override
  String get relaySetupSearchAgain => 'Search somewhere else';

  @override
  String get relaySetupOr => 'or';

  @override
  String get relaySetupCreate => 'Create a new relay list';

  @override
  String get relaySetupCreateDescription =>
      'You can change it anytime in Settings.';

  @override
  String get mailboxFolders => 'Folders';

  @override
  String get mailboxTags => 'Labels';

  @override
  String get mailboxNewFolder => 'New folder';

  @override
  String get mailboxNewTag => 'New label';

  @override
  String get mailboxEditFolder => 'Edit folder';

  @override
  String get mailboxEditTag => 'Edit label';

  @override
  String get mailboxEdit => 'Edit';

  @override
  String get mailboxName => 'Name';

  @override
  String get mailboxNameTaken => 'This name is already taken';

  @override
  String get mailboxColor => 'Color';

  @override
  String get mailboxColorAuto => 'Automatic color';

  @override
  String colorName(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'red': 'Red',
      'pink': 'Pink',
      'orange': 'Orange',
      'yellow': 'Yellow',
      'green': 'Green',
      'darkGreen': 'Dark green',
      'lightBlue': 'Light blue',
      'cyan': 'Cyan',
      'blue': 'Blue',
      'lavender': 'Lavender',
      'purple': 'Purple',
      'gray': 'Gray',
      'brown': 'Brown',
      'other': 'Color',
    });
    return '$_temp0';
  }

  @override
  String get mailboxColorCustom => 'Custom color';

  @override
  String get mailboxColorHue => 'Hue';

  @override
  String get mailboxColorHex => 'Hex code';

  @override
  String get mailboxRules => 'Rules';

  @override
  String get mailboxRulesFolderHelp =>
      'Emails that meet every filled-in condition land in this folder.';

  @override
  String get mailboxRulesTagHelp =>
      'Emails that meet every filled-in condition get this label.';

  @override
  String get mailboxRuleFrom => 'From';

  @override
  String get mailboxRuleFromHint => 'github.com, alice@example.com';

  @override
  String get mailboxRuleListHelper => 'Separate several values with commas';

  @override
  String get mailboxRuleSubject => 'Subject contains';

  @override
  String get mailboxRuleAttachment => 'Attachments';

  @override
  String get mailboxRuleAnyAttachment => 'Any';

  @override
  String get mailboxRuleWithAttachment => 'With';

  @override
  String get mailboxRuleWithoutAttachment => 'Without';

  @override
  String mailboxRuleSummaryFrom(String values) {
    return 'From $values';
  }

  @override
  String mailboxRuleSummarySubject(String values) {
    return 'Subject contains $values';
  }

  @override
  String get mailboxRuleSummaryWithAttachment => 'With attachments';

  @override
  String get mailboxRuleSummaryWithoutAttachment => 'Without attachments';

  @override
  String get mailboxSaveFailed => 'Could not save. Try again.';

  @override
  String mailboxDeleteTitle(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String mailboxDeleteFolderMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Its $count emails go back to Inbox or Sent.',
      one: 'Its email goes back to Inbox or Sent.',
      zero: 'The folder is empty.',
    );
    return '$_temp0';
  }

  @override
  String mailboxDeleteTagMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'The label comes off $count emails.',
      one: 'The label comes off 1 email.',
      zero: 'No email has this label.',
    );
    return '$_temp0';
  }

  @override
  String get mailboxMoveTo => 'Move to';

  @override
  String get mailboxApply => 'Apply';

  @override
  String get mailboxAppliedByRule => 'Applied by a rule';

  @override
  String get mailboxNoFolders =>
      'Create a folder to file emails by hand or with a rule.';

  @override
  String get mailboxNoTags =>
      'Create a label to mark emails by hand or with a rule.';

  @override
  String mailboxRemoveTag(String name) {
    return 'Remove $name';
  }

  @override
  String get mailboxEmptyFolder => 'This folder is empty';

  @override
  String get mailboxEmptyTag => 'No email has this label';

  @override
  String get mailboxSettingsTitle => 'Folders and labels';

  @override
  String mailboxUnreadCount(int count) {
    return '$count unread';
  }

  @override
  String mailboxPendingSenders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count senders waiting',
      one: '$count sender waiting',
    );
    return '$_temp0';
  }

  @override
  String get senderAccept => 'Accept sender';

  @override
  String get senderBlock => 'Block sender';

  @override
  String get senderUnblock => 'Unblock sender';

  @override
  String get senderVerdictFailed => 'Could not update the sender';

  @override
  String get requestsAccept => 'Accept';

  @override
  String get requestsBlock => 'Block';

  @override
  String requestsEmailCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emails',
      one: '$count email',
    );
    return '$_temp0';
  }

  @override
  String get requestsAcceptAll => 'Accept all';

  @override
  String get requestsAcceptAllTitle => 'Accept all senders?';

  @override
  String requestsAcceptAllMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'All $count senders in Requests will be accepted and their emails moved to your Inbox.',
      one:
          'The sender in Requests will be accepted and their emails moved to your Inbox.',
    );
    return '$_temp0';
  }

  @override
  String get emailRequestBanner =>
      'Accept this sender to get their emails in your Inbox.';

  @override
  String get emailBlockedBanner => 'You blocked this sender.';

  @override
  String pendingSendersBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new senders are waiting in Requests',
      one: '$count new sender is waiting in Requests',
    );
    return '$_temp0';
  }

  @override
  String get pendingSendersBannerReview => 'Review';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Version $version available';
  }

  @override
  String get settingsUpdateInstall => 'Update';

  @override
  String get settingsUpdateReload => 'Reload';

  @override
  String get leftRailSettingsUpdateAvailable => 'Settings, update available';

  @override
  String get inboxMenuUpdateAvailable => 'Menu, update available';

  @override
  String get settingsBackup => 'Backup';

  @override
  String get backupIntro =>
      'A backup is a file with your emails, folders, drafts, settings and contacts. Your emails stay encrypted in it: only your key can open them. Store it somewhere safe to get your mail back if a server loses it.';

  @override
  String get backupExport => 'Export a backup';

  @override
  String get backupExportSubtitle => 'Save your whole mailbox to a file';

  @override
  String get backupRestore => 'Restore a backup';

  @override
  String get backupRestoreSubtitle =>
      'Bring back the emails of a backup of this account';

  @override
  String backupExportSaved(String path) {
    return 'Backup saved: $path';
  }

  @override
  String backupExportMissingBlobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count large emails could not be included: their content is unavailable',
      one: '1 large email could not be included: its content is unavailable',
    );
    return '$_temp0';
  }

  @override
  String backupExportFailed(String error) {
    return 'Failed to export the backup: $error';
  }

  @override
  String get backupRestored => 'Backup restored';

  @override
  String backupRestoreRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invalid items were skipped',
      one: '1 invalid item was skipped',
    );
    return '$_temp0';
  }

  @override
  String get backupRestoreWrongAccount =>
      'This backup belongs to another account. Switch to that account, then restore it.';

  @override
  String get backupRestoreInvalidFile => 'This file is not an Nmail backup';

  @override
  String backupRestoreFailed(String error) {
    return 'Failed to restore the backup: $error';
  }

  @override
  String get backupMailTitle => 'Other mail apps';

  @override
  String get backupMailDescription =>
      'An mbox file per folder, which Thunderbird, Apple Mail and most mail apps can import. Your emails are not encrypted in it.';

  @override
  String get backupExportMail => 'Export emails';

  @override
  String backupExportMailSaved(String path) {
    return 'Emails exported: $path';
  }

  @override
  String backupExportMailMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count emails could not be included: their content is unavailable',
      one: '1 email could not be included: its content is unavailable',
    );
    return '$_temp0';
  }

  @override
  String backupExportMailFailed(String error) {
    return 'Failed to export the emails: $error';
  }

  @override
  String get settingsStorage => 'Storage';

  @override
  String get storageIntro =>
      'Nmail keeps your emails and the Nostr events that brought them on this device, so it works offline and can rebuild your mailbox without the network.';

  @override
  String get storageOnDevice => 'On this device';

  @override
  String get storageMail => 'Emails';

  @override
  String get storageMailSubtitle => 'Your decrypted emails, ready to read';

  @override
  String get storageNostrEvents => 'Nostr events';

  @override
  String get storageNostrEventsSubtitle =>
      'The events received from your relays, as they came';

  @override
  String get storageLargeEmails => 'Large emails';

  @override
  String get storageLargeEmailsSubtitle =>
      'Too heavy for a Nostr event, kept encrypted';

  @override
  String get storageAttachments => 'Attachments';

  @override
  String get storageAttachmentsSubtitle =>
      'Copies taken out of your emails, made again when needed';

  @override
  String get storageCleanUp => 'Clean up';

  @override
  String get storageCleanUpDescription =>
      'Removes the copies of attachments: Nmail makes them again from their email when you open them. Also compacts the databases. Your emails stay on this device.';

  @override
  String get storageFreeSpace => 'Free up space';

  @override
  String storageFreeSpaceSubtitle(String size) {
    return '$size to free up without losing anything';
  }

  @override
  String get storageNothingToFree => 'Nothing to free up for now';

  @override
  String storageFreeSpaceFailed(String error) {
    return 'Failed to free up space: $error';
  }

  @override
  String get emailNotDownloaded => 'Email not downloaded';

  @override
  String emailNotDownloadedSized(String size) {
    return 'Email not downloaded ($size)';
  }

  @override
  String get emailNotDownloadedDescription =>
      'This email is larger than the automatic download limit for its sender.';

  @override
  String emailDownloadSized(String size) {
    return 'Download ($size)';
  }

  @override
  String get emailDownloadFailed => 'Could not download this email';

  @override
  String get settingsAutoDownload => 'Automatic download';

  @override
  String get settingsAutoDownloadDescription =>
      'An email over the chosen size waits until you download it. From blocked senders, only small emails are downloaded.';

  @override
  String get settingsAutoDownloadAccepted => 'Accepted senders';

  @override
  String get settingsAutoDownloadOthers => 'Senders in Requests';

  @override
  String get settingsAutoDownloadSmallOnly => 'Small emails only';

  @override
  String get settingsAutoDownloadAlways => 'Always';

  @override
  String settingsAutoDownloadUpTo(String size) {
    return 'Up to $size';
  }

  @override
  String signerRequestsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count requests waiting for your signer',
      one: '$count request waiting for your signer',
    );
    return '$_temp0';
  }

  @override
  String get signerRequestsTitle => 'Waiting for your signer';

  @override
  String signerRequestsHint(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'browserExtension': 'Approve in your browser extension.',
      'signerApp': 'Approve in your signer app.',
      'bunker': 'Approve in your remote signer.',
      'other': 'Approve in your signer.',
    });
    return '$_temp0';
  }

  @override
  String signerRequestsSign(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count signatures',
      one: '$count signature',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsEncrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count encryptions',
      one: '$count encryption',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsDecrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count decryptions',
      one: '$count decryption',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsConnect(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count connection requests',
      one: '$count connection request',
    );
    return '$_temp0';
  }

  @override
  String get getTheApp => 'Get the app';

  @override
  String getAppDownloadFor(String platform) {
    return 'Download for $platform';
  }

  @override
  String get getAppTitle => 'Nmail on all your devices';

  @override
  String get getAppBody =>
      'Log in with the same account to find all your mail.';

  @override
  String get getAppInstallZapstore => 'Install with Zapstore';

  @override
  String get getAppDownloadApk => 'Download the APK';

  @override
  String get getAppAllDownloads => 'All downloads on GitHub';

  @override
  String get menuAbout => 'About Nmail';

  @override
  String get menuHide => 'Hide Nmail';

  @override
  String get menuHideOthers => 'Hide Others';

  @override
  String get menuShowAll => 'Show All';

  @override
  String get menuQuit => 'Quit Nmail';

  @override
  String get menuEdit => 'Edit';

  @override
  String get menuRedo => 'Redo';

  @override
  String get menuView => 'View';

  @override
  String get menuWindow => 'Window';

  @override
  String get menuMinimize => 'Minimize';

  @override
  String get menuZoom => 'Zoom';

  @override
  String get menuBringAllToFront => 'Bring All to Front';

  @override
  String get menuHelp => 'Help';
}
