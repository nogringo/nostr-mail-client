import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fi'),
    Locale('fr'),
    Locale('it'),
    Locale('ja'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('ru'),
    Locale('zh'),
  ];

  /// Generic Cancel button label, used in dialogs and forms
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// Generic Save button label, used to commit edits
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// Generic Delete button label, used in destructive dialogs
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// Generic Add button label, used in dialogs to confirm adding an item
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get actionAdd;

  /// Generic clear action label
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get actionClear;

  /// Continue button label used to advance a flow (e.g. registration)
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get actionContinue;

  /// Generic Copy button label, e.g. copy a link or value to clipboard
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get actionCopy;

  /// Generic Open button label, used to confirm opening an external link
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get actionOpen;

  /// Reset button label used in destructive reset dialogs
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get actionReset;

  /// Undo button/tooltip used to revert a pending deletion
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get actionUndo;

  /// Generic Remove tooltip/label for removing list items
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get actionRemove;

  /// Generic Rename button label confirming a new name
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get actionRename;

  /// Discard button label used when leaving a form with unsaved changes
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get actionDiscard;

  /// Button label to stay on the screen and continue editing
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get actionKeepEditing;

  /// Button label that closes a terminal screen at the end of a flow
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get actionFinish;

  /// Dialog title shown when leaving a screen with unsaved changes
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get discardChangesTitle;

  /// Message in the discard-changes dialog
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes. Leaving now will discard them.'**
  String get discardChangesMessage;

  /// Loading state label with ellipsis, used in list tiles and progress dialogs
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get stateLoadingEllipsis;

  /// Progress label shown while resetting the application
  ///
  /// In en, this message translates to:
  /// **'Resetting...'**
  String get stateResetting;

  /// Title of the Settings screen and drawer entry
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Settings section header for theme and background options
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// Label above the background image gallery in appearance settings
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get settingsBackground;

  /// Settings switch title: derive theme colors from the background image
  ///
  /// In en, this message translates to:
  /// **'Dynamic theme'**
  String get settingsDynamicTheme;

  /// Subtitle explaining the dynamic theme switch
  ///
  /// In en, this message translates to:
  /// **'Generate colors from background image'**
  String get settingsDynamicThemeSubtitle;

  /// Title of the color choices that seed the theme when the dynamic theme is off
  ///
  /// In en, this message translates to:
  /// **'Theme color'**
  String get settingsThemeColor;

  /// Title of the Material palette style choices in appearance settings
  ///
  /// In en, this message translates to:
  /// **'Palette style'**
  String get settingsPaletteStyle;

  /// Name of a Material 3 dynamic color scheme variant
  ///
  /// In en, this message translates to:
  /// **'{style, select, tonalSpot{Tonal spot} fidelity{Fidelity} monochrome{Monochrome} neutral{Neutral} vibrant{Vibrant} expressive{Expressive} content{Content} rainbow{Rainbow} fruitSalad{Fruit salad} other{Tonal spot}}'**
  String settingsPaletteStyleName(String style);

  /// Settings tile title for the app language selector
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// Language picker option that follows the device language
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get settingsLanguageSystem;

  /// Title of the dialog that lets the user pick the app language
  ///
  /// In en, this message translates to:
  /// **'Choose a language'**
  String get settingsLanguageDialogTitle;

  /// Settings section header for notification options
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// Settings tile and screen title for message options (signature, remote images)
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get settingsMessages;

  /// Toggle label to enable OS notifications for new emails
  ///
  /// In en, this message translates to:
  /// **'Enable notifications'**
  String get settingsEnableNotifications;

  /// Helper text under the enable-notifications toggle
  ///
  /// In en, this message translates to:
  /// **'Get notified when a new email arrives.'**
  String get settingsEnableNotificationsSubtitle;

  /// Name of the Android notification channel for new emails, shown in the system notification settings
  ///
  /// In en, this message translates to:
  /// **'Emails'**
  String get notificationChannelName;

  /// Description of the Android notification channel for new emails, shown in the system notification settings
  ///
  /// In en, this message translates to:
  /// **'Notifications for new emails'**
  String get notificationChannelDescription;

  /// Notification title used when a push message arrives without one
  ///
  /// In en, this message translates to:
  /// **'New email'**
  String get notificationNewEmail;

  /// Settings tile title shown on Android FOSS builds when no UnifiedPush distributor is installed
  ///
  /// In en, this message translates to:
  /// **'Push notifications unavailable'**
  String get settingsUnifiedPushDistributorMissingTitle;

  /// Settings tile subtitle explaining that a UnifiedPush distributor is required for push notifications
  ///
  /// In en, this message translates to:
  /// **'Install a UnifiedPush distributor like Sunup to receive notifications in the background.'**
  String get settingsUnifiedPushDistributorMissingSubtitle;

  /// Button label opening the Sunup UnifiedPush distributor install page
  ///
  /// In en, this message translates to:
  /// **'Install Sunup'**
  String get settingsUnifiedPushDistributorInstallSunup;

  /// Settings switch title controlling automatic image loading in emails
  ///
  /// In en, this message translates to:
  /// **'Always load images'**
  String get settingsAlwaysLoadImages;

  /// Subtitle explaining why images are blocked by default
  ///
  /// In en, this message translates to:
  /// **'Images are blocked by default for privacy'**
  String get settingsAlwaysLoadImagesSubtitle;

  /// Settings switch title for blocking screenshots (Android only)
  ///
  /// In en, this message translates to:
  /// **'Screen security'**
  String get settingsScreenSecurity;

  /// Subtitle explaining what the screen security switch does
  ///
  /// In en, this message translates to:
  /// **'Block screenshots and hide content in recent apps'**
  String get settingsScreenSecuritySubtitle;

  /// Settings switch title: asks Nostr Mail apps to send over Nostr, rather than SMTP, the emails addressed to the NIP-05 addresses of the account (prefer_nostr public setting)
  ///
  /// In en, this message translates to:
  /// **'Receive over Nostr'**
  String get settingsPreferNostr;

  /// Subtitle of the receive over Nostr switch, an option for experienced users: it answers whether emails sent to the user's NIP-05 addresses (prefer_nostr) come over Nostr or over SMTP. On by default
  ///
  /// In en, this message translates to:
  /// **'When off, emails sent to your NIP-05 addresses go over SMTP'**
  String get settingsPreferNostrSubtitle;

  /// Error shown when the receive over Nostr setting could not be published
  ///
  /// In en, this message translates to:
  /// **'Could not save. Try again.'**
  String get settingsPreferNostrSaveFailed;

  /// Settings section header and identities screen title
  ///
  /// In en, this message translates to:
  /// **'Identities'**
  String get settingsIdentities;

  /// Line of the default email signature, between the "--" delimiter and the Nmail website URL
  ///
  /// In en, this message translates to:
  /// **'Sent with Nmail'**
  String get settingsEmailSignatureDefault;

  /// Title of the signatures settings screen and of its row in the Messages settings
  ///
  /// In en, this message translates to:
  /// **'Signatures'**
  String get signaturesTitle;

  /// Header above the list of the user's signatures
  ///
  /// In en, this message translates to:
  /// **'Your signatures'**
  String get signaturesListHeader;

  /// Line under the signatures header while the user has none; text is the default signature line
  ///
  /// In en, this message translates to:
  /// **'Until you create one, emails end with \"{text}\".'**
  String signaturesEmptyDescription(String text);

  /// Name given to the plain text signature of earlier versions when it becomes a signature
  ///
  /// In en, this message translates to:
  /// **'Signature'**
  String get signaturesLegacyName;

  /// Row adding a signature, and title of the form creating one
  ///
  /// In en, this message translates to:
  /// **'New signature'**
  String get signaturesNew;

  /// Title of the form editing a signature
  ///
  /// In en, this message translates to:
  /// **'Edit signature'**
  String get signaturesEdit;

  /// Header above the signatures used when an address has no choice of its own
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get signaturesDefaultHeader;

  /// Line under the default signatures header
  ///
  /// In en, this message translates to:
  /// **'For addresses without a choice of their own.'**
  String get signaturesDefaultDescription;

  /// Which signature goes on a new email
  ///
  /// In en, this message translates to:
  /// **'New emails'**
  String get signatureUseNew;

  /// Which signature goes on a reply or a forward
  ///
  /// In en, this message translates to:
  /// **'Replies and forwards'**
  String get signatureUseReply;

  /// Choice of no signature
  ///
  /// In en, this message translates to:
  /// **'No signature'**
  String get signatureNone;

  /// Choice of an identity that falls back to the default signature; name is that default
  ///
  /// In en, this message translates to:
  /// **'Default ({name})'**
  String signatureInheritDefault(String name);

  /// Label of the signature name field
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get signatureName;

  /// Helper under the signature name field
  ///
  /// In en, this message translates to:
  /// **'For example: Work, Personal'**
  String get signatureNameHint;

  /// Error under the name field when another signature has that name
  ///
  /// In en, this message translates to:
  /// **'Another signature has this name'**
  String get signatureNameTaken;

  /// Label of the signature rich text editor
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get signatureContent;

  /// Placeholder of the empty signature editor
  ///
  /// In en, this message translates to:
  /// **'Your name, title, links...'**
  String get signatureContentHint;

  /// Tooltip of the toolbar button adding an image to a signature
  ///
  /// In en, this message translates to:
  /// **'Add an image'**
  String get signatureAddImage;

  /// Error when a picked image could not be added to a signature
  ///
  /// In en, this message translates to:
  /// **'Could not add the image.'**
  String get signatureImageFailed;

  /// Error when a signature or a signature choice could not be saved
  ///
  /// In en, this message translates to:
  /// **'Could not save. Try again.'**
  String get signatureSaveFailed;

  /// Title of the dialog confirming the deletion of a signature
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?'**
  String signatureDeleteTitle(String name);

  /// Body of the dialog confirming the deletion of a signature
  ///
  /// In en, this message translates to:
  /// **'Addresses that use it will send without a signature.'**
  String get signatureDeleteMessage;

  /// Error toast when the images of the signature could not be loaded in compose
  ///
  /// In en, this message translates to:
  /// **'The signature images could not be loaded. The email goes without them.'**
  String get composeSignatureImagesFailed;

  /// Title of the settings section holding the DNS-over-HTTPS server URL, and of its dialog
  ///
  /// In en, this message translates to:
  /// **'DNS-over-HTTPS server'**
  String get settingsDohServer;

  /// Line under the title of the DNS-over-HTTPS server section, saying what it is used for
  ///
  /// In en, this message translates to:
  /// **'Checks whether a Nostr address also receives email.'**
  String get settingsDohServerDescription;

  /// Helper text under the DNS-over-HTTPS server field
  ///
  /// In en, this message translates to:
  /// **'Leave empty for the default server.'**
  String get settingsDohServerHelper;

  /// Error under the DNS-over-HTTPS server field when the value is not an https URL
  ///
  /// In en, this message translates to:
  /// **'Enter an https:// address'**
  String get settingsDohServerInvalid;

  /// Title of the settings section listing the Nostr DVMs (Data Vending Machines) that send scheduled emails
  ///
  /// In en, this message translates to:
  /// **'Scheduled sending'**
  String get settingsSchedulerDvms;

  /// Line under the title of the scheduling services section
  ///
  /// In en, this message translates to:
  /// **'These services send your emails at the chosen time. Only one needs to be online.'**
  String get settingsSchedulerDvmsDescription;

  /// Row adding a scheduling service, and title of its dialog
  ///
  /// In en, this message translates to:
  /// **'Add a service'**
  String get settingsSchedulerDvmAdd;

  /// Subtitle of the scheduling service the app comes with
  ///
  /// In en, this message translates to:
  /// **'Default service'**
  String get settingsSchedulerDvmDefault;

  /// Line on a scheduling service that sent nothing back for a scheduled email while another service did
  ///
  /// In en, this message translates to:
  /// **'Not responding'**
  String get settingsSchedulerDvmSilent;

  /// Helper text under the field of the dialog adding a scheduling service
  ///
  /// In en, this message translates to:
  /// **'Enter an npub, or an nprofile to give its relays too.'**
  String get settingsSchedulerDvmHelper;

  /// Error under the scheduling service field when the value is neither an npub nor an nprofile
  ///
  /// In en, this message translates to:
  /// **'Enter an npub or an nprofile'**
  String get settingsSchedulerDvmInvalid;

  /// Error toast when adding or removing a scheduling service could not be saved
  ///
  /// In en, this message translates to:
  /// **'Could not save. Try again.'**
  String get settingsSchedulerDvmSaveFailed;

  /// Settings tile and screen title for relays/blossom/bridges
  ///
  /// In en, this message translates to:
  /// **'Hosting'**
  String get settingsHosting;

  /// Debug tools tile/screen title (debug builds, or release builds once unlocked from About)
  ///
  /// In en, this message translates to:
  /// **'Debug Tools'**
  String get settingsDebugTools;

  /// Toast after tapping the app tile in About seven times, which reveals the Debug Tools entry in Settings
  ///
  /// In en, this message translates to:
  /// **'Debug Tools are now available in Settings'**
  String get aboutDebugToolsUnlocked;

  /// Settings tile title to copy the user's sync code (nsec) to the clipboard
  ///
  /// In en, this message translates to:
  /// **'Copy sync code'**
  String get settingsCopySyncCode;

  /// Toast confirmation after the sync code is copied
  ///
  /// In en, this message translates to:
  /// **'Sync code copied'**
  String get settingsSyncCodeCopied;

  /// Explanation shown in the device lock prompt (pattern, PIN, password or biometrics) before copying the sync code
  ///
  /// In en, this message translates to:
  /// **'Anyone with your sync code can access your account.'**
  String get settingsSyncCodeAuthReason;

  /// Completes the macOS system sentence 'Nmail is trying to ...' in the device lock prompt before copying the sync code. Verb phrase, lowercase, no final period.
  ///
  /// In en, this message translates to:
  /// **'copy your sync code'**
  String get settingsSyncCodeAuthMacosReason;

  /// Title of the device lock prompt (pattern, PIN, password or biometrics) on Android
  ///
  /// In en, this message translates to:
  /// **'Confirm it\'s you'**
  String get deviceAuthTitle;

  /// Log out tile label in settings
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get settingsLogOut;

  /// Button label confirming the log out in the log out dialog
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get actionLogOut;

  /// Title of the dialog confirming the log out
  ///
  /// In en, this message translates to:
  /// **'Log out of this account?'**
  String get logoutDialogTitle;

  /// Explanation in the log out dialog of what logging out removes and what stays
  ///
  /// In en, this message translates to:
  /// **'This account and its local data are removed from this device. Your messages stay on your relays and come back when you log in again.'**
  String get logoutDialogMessage;

  /// Destructive tile title and confirmation dialog title for resetting the app
  ///
  /// In en, this message translates to:
  /// **'Reset application'**
  String get settingsResetApplication;

  /// Confirmation message shown before resetting the application
  ///
  /// In en, this message translates to:
  /// **'This will delete all local data including settings, background images, and log you out.\n\nThis action cannot be undone.'**
  String get settingsResetConfirmMessage;

  /// Error toast shown when resetting the application fails
  ///
  /// In en, this message translates to:
  /// **'Could not reset the application'**
  String get settingsResetApplicationFailed;

  /// Destructive tile title in settings that starts deleting the Nostr account
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get settingsDeleteAccount;

  /// Title of the dialog confirming deletion of the Nostr account
  ///
  /// In en, this message translates to:
  /// **'Delete this account?'**
  String get settingsDeleteAccountTitle;

  /// Main explanation in the delete-account confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Your relays are asked to erase your messages and your profile, and the account is removed from this device.'**
  String get settingsDeleteAccountMessage;

  /// Warning that the deletion is final, shown in red in the delete-account dialog
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone. Nothing that is erased can be recovered.'**
  String get settingsDeleteAccountWarning;

  /// Word the user must type to unlock the delete button. Translate it, and keep it short and uppercase where the script allows
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get settingsDeleteAccountConfirmWord;

  /// Label of the text field where the user types the confirmation word
  ///
  /// In en, this message translates to:
  /// **'Type {word} to confirm'**
  String settingsDeleteAccountConfirmLabel(String word);

  /// Inline error shown in the delete-account dialog when the signer did not sign the request
  ///
  /// In en, this message translates to:
  /// **'The request was not signed. Nothing was deleted.'**
  String get settingsDeleteAccountSignFailed;

  /// Title of the screen reporting how relays answered the deletion
  ///
  /// In en, this message translates to:
  /// **'Account deleted from this device'**
  String get accountDeletedTitle;

  /// Running count of relays that have erased the account's data
  ///
  /// In en, this message translates to:
  /// **'{erased} of {total} relays erased your data'**
  String accountDeletedRelayCount(int erased, int total);

  /// Status of a relay that confirmed it erased the account's data
  ///
  /// In en, this message translates to:
  /// **'Erased'**
  String get accountDeletedRelayErased;

  /// Status of a relay the app has given up on, whether it turned the request down or stayed out of reach
  ///
  /// In en, this message translates to:
  /// **'Not erased'**
  String get accountDeletedRelayNotErased;

  /// Status of a relay that has not answered yet
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get accountDeletedRelayPending;

  /// Note explaining when the relays that have not answered will be contacted again
  ///
  /// In en, this message translates to:
  /// **'The remaining relays are contacted again next time you open the app.'**
  String get accountDeletedPendingNote;

  /// Settings section header for app info (version, source code)
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// Tile subtitle under the developer's Nostr name, linking to their profile
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get settingsDeveloper;

  /// Tile title for the link to the project's license
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get settingsLicense;

  /// Tile title for the link to the project's GitHub repository
  ///
  /// In en, this message translates to:
  /// **'Source code'**
  String get settingsSourceCode;

  /// Subtitle for the source code tile, hinting that tapping opens GitHub
  ///
  /// In en, this message translates to:
  /// **'View on GitHub'**
  String get settingsSourceCodeSubtitle;

  /// Tile title for the Apple App Store privacy policy link in the About section
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settingsPrivacyPolicy;

  /// Subtitle for the Apple App Store privacy policy link
  ///
  /// In en, this message translates to:
  /// **'Apple App Store privacy details'**
  String get settingsPrivacyPolicySubtitle;

  /// Tile title in the About section warning that the app is in early development
  ///
  /// In en, this message translates to:
  /// **'Early access'**
  String get settingsEarlyAccess;

  /// Subtitle/body for the early-access tile in About, setting expectations about bugs and missing features
  ///
  /// In en, this message translates to:
  /// **'Nmail and the protocol behind it are very young. Everything is built to work as well as possible, but bugs can happen and some things may feel slow or missing. Thanks for being an early supporter.'**
  String get settingsEarlyAccessMessage;

  /// Tile title for the theme mode selector (Auto/Light/Dark)
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// Theme mode option: follow system
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get settingsThemeAuto;

  /// Theme mode option: light
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// Theme mode option: dark
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// Settings row and page title for browsing themes published by the Nostr community
  ///
  /// In en, this message translates to:
  /// **'Community themes'**
  String get settingsCommunityThemes;

  /// Filter option on the community themes page showing both light and dark themes
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get communityThemesFilterAll;

  /// Placeholder of the search bar on the community themes page, which matches theme names and descriptions
  ///
  /// In en, this message translates to:
  /// **'Search themes'**
  String get communityThemesSearchHint;

  /// Filter option on the community themes page showing only themes with a background image
  ///
  /// In en, this message translates to:
  /// **'With image'**
  String get communityThemesWithImage;

  /// Filter option on the community themes page showing only themes without a background image
  ///
  /// In en, this message translates to:
  /// **'Without image'**
  String get communityThemesWithoutImage;

  /// Empty state on the community themes page when no theme could be loaded
  ///
  /// In en, this message translates to:
  /// **'No themes found'**
  String get communityThemesEmpty;

  /// Button on the community themes empty state that loads the themes again
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get communityThemesRetry;

  /// Error toast when a community theme cannot be applied because its background image failed to download
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t download this theme\'s background image'**
  String get communityThemesImageError;

  /// Label of the color filter swatch on the community themes page that shows themes of every color
  ///
  /// In en, this message translates to:
  /// **'All colors'**
  String get communityThemesAllColors;

  /// Shown on the community themes page when the selected filters leave no theme
  ///
  /// In en, this message translates to:
  /// **'No theme matches these filters'**
  String get communityThemesNoMatch;

  /// Shown over a community theme hidden by a NIP-36 content warning that gives no reason
  ///
  /// In en, this message translates to:
  /// **'Sensitive content'**
  String get communityThemesSensitive;

  /// Shown over a community theme whose background image is hidden because the user does not follow its author
  ///
  /// In en, this message translates to:
  /// **'Image from someone you don\'t follow'**
  String get communityThemesUnfollowedImage;

  /// Line above the community themes grid while it hides the background image of a theme because the user does not follow its author
  ///
  /// In en, this message translates to:
  /// **'Images from people you don\'t follow are hidden.'**
  String get communityThemesUnfollowedNotice;

  /// Button next to the line explaining hidden community theme images, which shows every image hidden because the user does not follow its author
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get communityThemesShowAll;

  /// Tooltip of the eye button on a community theme card whose background image is hidden because the user does not follow its author
  ///
  /// In en, this message translates to:
  /// **'Show image'**
  String get communityThemesShowImage;

  /// Line above the community themes grid once every background image hidden because the user does not follow its author is shown
  ///
  /// In en, this message translates to:
  /// **'Images from people you don\'t follow are shown.'**
  String get communityThemesUnfollowedShownNotice;

  /// Button next to the line about shown community theme images, which hides again every image from an author the user does not follow
  ///
  /// In en, this message translates to:
  /// **'Hide all'**
  String get communityThemesHideAll;

  /// Tooltip of the eye button on a community theme whose background image was shown past its warning, which hides it again
  ///
  /// In en, this message translates to:
  /// **'Hide image'**
  String get communityThemesHideImage;

  /// Button that shows the background image of a community theme hidden by a content warning, or because the user does not follow its author
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get communityThemesShow;

  /// Button on the community themes page, and title of the dialog, that publishes the current appearance as a community theme
  ///
  /// In en, this message translates to:
  /// **'Share my theme'**
  String get communityThemesShare;

  /// Label of the theme name field in the share theme dialog
  ///
  /// In en, this message translates to:
  /// **'Theme name'**
  String get communityThemesShareName;

  /// Notice in the share theme dialog that a published theme is public
  ///
  /// In en, this message translates to:
  /// **'Everyone will be able to see and apply this theme.'**
  String get communityThemesSharePublic;

  /// Notice in the share theme dialog that a published theme is public, its background image too
  ///
  /// In en, this message translates to:
  /// **'Everyone will be able to see and apply this theme, background image included.'**
  String get communityThemesSharePublicWithImage;

  /// Switch in the share theme dialog that marks the theme NSFW with a NIP-36 content warning
  ///
  /// In en, this message translates to:
  /// **'NSFW content'**
  String get communityThemesShareNsfw;

  /// Button of the share theme dialog that publishes the theme
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get communityThemesShareAction;

  /// Error toast when publishing the theme fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t share your theme'**
  String get communityThemesShareError;

  /// Shown instead of the share form when the current appearance is a published theme, named by its title
  ///
  /// In en, this message translates to:
  /// **'Your appearance is already the published theme \"{title}\". Change it to share a new theme.'**
  String communityThemesShareCopy(String title);

  /// Shown instead of the share form when the current appearance is a published theme whose title is unknown
  ///
  /// In en, this message translates to:
  /// **'Your appearance is already a published theme. Change it to share a new theme.'**
  String get communityThemesShareCopyUnnamed;

  /// Button on a community theme page that applies the theme to the app
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get communityThemeApply;

  /// Disabled button on a community theme page when the theme is already the app's appearance
  ///
  /// In en, this message translates to:
  /// **'Current theme'**
  String get communityThemeCurrent;

  /// Button on a community theme page that copies the theme's share link
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get communityThemeCopyLink;

  /// Byline under the title of a community theme page, naming its author
  ///
  /// In en, this message translates to:
  /// **'By {name}'**
  String communityThemeByAuthor(String name);

  /// Shown on a community theme page when the theme could not be loaded
  ///
  /// In en, this message translates to:
  /// **'Theme not found'**
  String get communityThemeNotFound;

  /// Menu item on a community theme page that mutes the theme's author, hiding all their themes
  ///
  /// In en, this message translates to:
  /// **'Mute author'**
  String get communityThemeMuteAuthor;

  /// Title of the dialog confirming that the author of a community theme is muted, naming the author
  ///
  /// In en, this message translates to:
  /// **'Mute {name}?'**
  String communityThemeMuteTitle(String name);

  /// Body of the dialog confirming that the author of a community theme is muted
  ///
  /// In en, this message translates to:
  /// **'You won\'t see their themes anymore.'**
  String get communityThemeMuteMessage;

  /// Confirm button of the dialog that mutes the author of a community theme
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get communityThemeMuteAction;

  /// Error toast when muting the author of a community theme fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t mute this author'**
  String get communityThemeMuteError;

  /// Menu item on a community theme page that opens the dialog reporting the theme (NIP-56)
  ///
  /// In en, this message translates to:
  /// **'Report theme'**
  String get communityThemeReport;

  /// Title of the dialog where the user picks why they report a community theme
  ///
  /// In en, this message translates to:
  /// **'Report this theme'**
  String get communityThemeReportTitle;

  /// Report reason for a community theme: nudity or sexual content
  ///
  /// In en, this message translates to:
  /// **'Nudity or sexual content'**
  String get communityThemeReportNudity;

  /// Report reason for a community theme: profanity, offensive or hateful content
  ///
  /// In en, this message translates to:
  /// **'Offensive or hateful content'**
  String get communityThemeReportProfanity;

  /// Report reason for a community theme: illegal content
  ///
  /// In en, this message translates to:
  /// **'Illegal content'**
  String get communityThemeReportIllegal;

  /// Report reason for a community theme: spam
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get communityThemeReportSpam;

  /// Report reason for a community theme that fits no other reason
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get communityThemeReportOther;

  /// Checkbox in the report dialog of a community theme that also reports the theme's author (a NIP-56 profile report)
  ///
  /// In en, this message translates to:
  /// **'Also report the author'**
  String get communityThemeReportAuthor;

  /// Subtitle of the checkbox that also reports the author of a community theme: other clients may then act on all the author's content
  ///
  /// In en, this message translates to:
  /// **'Covers everything they post, not just their themes.'**
  String get communityThemeReportAuthorHint;

  /// Notice in the report dialog: reports are public Nostr events signed by the user
  ///
  /// In en, this message translates to:
  /// **'Everyone will be able to see your report.'**
  String get communityThemeReportPublic;

  /// Confirm button of the dialog that reports a community theme
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get communityThemeReportAction;

  /// Error toast when reporting a community theme fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the report'**
  String get communityThemeReportError;

  /// Accessibility label for the background swatch that follows the device system accent color
  ///
  /// In en, this message translates to:
  /// **'System color'**
  String get settingsBackgroundDefaultLabel;

  /// Accessibility label for tapping a saved background image to select it
  ///
  /// In en, this message translates to:
  /// **'Select background image'**
  String get settingsBackgroundSelectLabel;

  /// Accessibility label for the small delete button on a saved background thumbnail
  ///
  /// In en, this message translates to:
  /// **'Delete background image'**
  String get settingsBackgroundDeleteLabel;

  /// Accessibility label for the + button that adds a new background image
  ///
  /// In en, this message translates to:
  /// **'Add background image'**
  String get settingsBackgroundAddLabel;

  /// Dialog title when confirming deletion of a saved background image
  ///
  /// In en, this message translates to:
  /// **'Delete background'**
  String get settingsBackgroundDeleteTitle;

  /// Confirmation message for deleting a saved background image
  ///
  /// In en, this message translates to:
  /// **'Remove this image from your saved backgrounds?'**
  String get settingsBackgroundDeleteMessage;

  /// Error toast shown when deleting a saved background image fails
  ///
  /// In en, this message translates to:
  /// **'Failed to delete image'**
  String get settingsBackgroundDeleteFailed;

  /// Dialog title for choosing how to add a background (file vs URL)
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get settingsBackgroundDialogTitle;

  /// Option in the background dialog to pick a local file
  ///
  /// In en, this message translates to:
  /// **'Select file'**
  String get settingsBackgroundSelectFile;

  /// Option in the background dialog to paste an image URL
  ///
  /// In en, this message translates to:
  /// **'Paste URL'**
  String get settingsBackgroundPasteUrl;

  /// Dialog title for entering a background image URL
  ///
  /// In en, this message translates to:
  /// **'Background URL'**
  String get settingsBackgroundUrlTitle;

  /// Placeholder example URL in the background URL input
  ///
  /// In en, this message translates to:
  /// **'https://example.com/image.jpg'**
  String get settingsBackgroundUrlHint;

  /// Error toast when copying a picked image into local storage fails
  ///
  /// In en, this message translates to:
  /// **'Failed to copy image'**
  String get settingsBackgroundCopyFailed;

  /// Error toast when a background image URL cannot be loaded due to network/CORS issues
  ///
  /// In en, this message translates to:
  /// **'Image not accessible (CORS or network error)'**
  String get settingsBackgroundUrlError;

  /// Error toast when downloading a background image fails
  ///
  /// In en, this message translates to:
  /// **'Failed to download image'**
  String get settingsBackgroundDownloadFailed;

  /// Title above recommendation chips in relay/bridge/blossom sections
  ///
  /// In en, this message translates to:
  /// **'Recommended:'**
  String get hostingRecommended;

  /// Preview shown below the URL input when the entered value will be normalized (e.g. wss:// prepended)
  ///
  /// In en, this message translates to:
  /// **'Will be added as: {url}'**
  String hostingWillBeAddedAs(String url);

  /// Dialog title for adding a NIP-65 inbox/outbox relay
  ///
  /// In en, this message translates to:
  /// **'Add Relay'**
  String get relayAddTitle;

  /// Input label for a relay URL
  ///
  /// In en, this message translates to:
  /// **'Relay URL'**
  String get relayUrlLabel;

  /// Placeholder example for a relay URL input
  ///
  /// In en, this message translates to:
  /// **'wss://relay.example.com'**
  String get relayUrlHint;

  /// Error message shown when a relay URL fails validation
  ///
  /// In en, this message translates to:
  /// **'Invalid relay URL'**
  String get relayInvalidUrl;

  /// Label above the read/write direction selector for a relay
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get relayDirection;

  /// Direction option: relay used for both reading and writing
  ///
  /// In en, this message translates to:
  /// **'Read & Write'**
  String get relayReadWrite;

  /// Direction option: read-only relay
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get relayRead;

  /// Direction option: write-only relay
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get relayWrite;

  /// Subtitle of the read & write direction option
  ///
  /// In en, this message translates to:
  /// **'Both at once'**
  String get relayReadWriteDescription;

  /// Subtitle of the read-only direction option
  ///
  /// In en, this message translates to:
  /// **'Receives what\'s meant for you'**
  String get relayReadDescription;

  /// Subtitle of the write-only direction option
  ///
  /// In en, this message translates to:
  /// **'Publishes from your account'**
  String get relayWriteDescription;

  /// Inline marker below a relay row showing it is read/write
  ///
  /// In en, this message translates to:
  /// **'read/write'**
  String get relayMarkerReadWrite;

  /// Inline marker below a relay row showing it is read-only
  ///
  /// In en, this message translates to:
  /// **'read'**
  String get relayMarkerRead;

  /// Inline marker below a relay row showing it is write-only
  ///
  /// In en, this message translates to:
  /// **'write'**
  String get relayMarkerWrite;

  /// Section header for NIP-65 inbox/outbox relays
  ///
  /// In en, this message translates to:
  /// **'Inbox Outbox Relays'**
  String get relayInboxOutboxTitle;

  /// One-line explanation under the inbox/outbox relays section header
  ///
  /// In en, this message translates to:
  /// **'Relays your account publishes to and reads from.'**
  String get relayInboxOutboxDescription;

  /// Label of the row that opens the add-relay dialog
  ///
  /// In en, this message translates to:
  /// **'Add relay'**
  String get relayAdd;

  /// Tooltip on the X icon used to mark a relay for deletion
  ///
  /// In en, this message translates to:
  /// **'Remove relay'**
  String get relayRemoveTooltip;

  /// Tooltip on the disabled remove button of the last relay in the NIP-65 list
  ///
  /// In en, this message translates to:
  /// **'Your relay list needs at least one relay'**
  String get relayKeepOneTooltip;

  /// Empty-state message shown when no NIP-65 relays are configured
  ///
  /// In en, this message translates to:
  /// **'No Inbox/Outbox relays configured'**
  String get relayInboxOutboxEmpty;

  /// Dialog title for adding a NIP-17 DM relay
  ///
  /// In en, this message translates to:
  /// **'Add DM Relay'**
  String get dmRelayAddTitle;

  /// Section header for DM (direct message) relays
  ///
  /// In en, this message translates to:
  /// **'DM Relays'**
  String get dmRelaySectionTitle;

  /// One-line explanation under the DM relays section header
  ///
  /// In en, this message translates to:
  /// **'Relays that receive your encrypted messages.'**
  String get dmRelayDescription;

  /// Label of the row that opens the add-DM-relay dialog
  ///
  /// In en, this message translates to:
  /// **'Add DM relay'**
  String get dmRelayAdd;

  /// Empty-state message shown when no DM relays are configured
  ///
  /// In en, this message translates to:
  /// **'No DM relays configured'**
  String get dmRelayEmpty;

  /// Dialog title for adding a NIP-37 private relay
  ///
  /// In en, this message translates to:
  /// **'Add Private Relay'**
  String get privateRelayAddTitle;

  /// Section header for NIP-37 private relays (kind 10013)
  ///
  /// In en, this message translates to:
  /// **'Private Relays'**
  String get privateRelaySectionTitle;

  /// One-line explanation under the private relays section header
  ///
  /// In en, this message translates to:
  /// **'Relays that store your private data, such as drafts.'**
  String get privateRelayDescription;

  /// Label of the row that opens the add-private-relay dialog
  ///
  /// In en, this message translates to:
  /// **'Add private relay'**
  String get privateRelayAdd;

  /// Empty-state message shown when no private relays are configured
  ///
  /// In en, this message translates to:
  /// **'No private relays configured'**
  String get privateRelayEmpty;

  /// Shown in place of the private relays list when it could not be fetched or decrypted
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read your private relays. Reopen this page to try again.'**
  String get privateRelayLoadFailed;

  /// Dialog title and IconButton tooltip for adding a bridge domain
  ///
  /// In en, this message translates to:
  /// **'Add bridge'**
  String get bridgeAddTitle;

  /// Input label for a bridge domain (e.g. uid.ovh)
  ///
  /// In en, this message translates to:
  /// **'Bridge domain'**
  String get bridgeDomainLabel;

  /// Placeholder example for the bridge domain input
  ///
  /// In en, this message translates to:
  /// **'bridge.example.com'**
  String get bridgeDomainHint;

  /// Error message shown when the bridge domain fails validation
  ///
  /// In en, this message translates to:
  /// **'Invalid domain'**
  String get bridgeInvalidDomain;

  /// Section header for bridges in the hosting settings
  ///
  /// In en, this message translates to:
  /// **'Bridges'**
  String get bridgeSectionTitle;

  /// One-line explanation under the bridges section header
  ///
  /// In en, this message translates to:
  /// **'Domains that give you a standard email address.'**
  String get bridgeDescription;

  /// Label of the row that opens the add-bridge dialog
  ///
  /// In en, this message translates to:
  /// **'Add bridge'**
  String get bridgeAdd;

  /// Empty-state message shown when no bridges are configured
  ///
  /// In en, this message translates to:
  /// **'No bridges configured'**
  String get bridgeEmpty;

  /// Subtitle shown next to the bundled default bridge (uid.ovh)
  ///
  /// In en, this message translates to:
  /// **'Default bridge'**
  String get bridgeDefault;

  /// Dialog title for adding a Blossom file-hosting server
  ///
  /// In en, this message translates to:
  /// **'Add Blossom Server'**
  String get blossomAddTitle;

  /// Input label for a Blossom server URL
  ///
  /// In en, this message translates to:
  /// **'Server URL'**
  String get blossomServerUrlLabel;

  /// Placeholder example for a Blossom server URL
  ///
  /// In en, this message translates to:
  /// **'https://blossom.example.com'**
  String get blossomServerUrlHint;

  /// Error message shown when a Blossom server URL fails validation
  ///
  /// In en, this message translates to:
  /// **'Invalid server URL'**
  String get blossomInvalidUrl;

  /// Section header for Blossom file-hosting servers
  ///
  /// In en, this message translates to:
  /// **'File Hosting'**
  String get blossomSectionTitle;

  /// One-line explanation under the file hosting section header
  ///
  /// In en, this message translates to:
  /// **'Servers that store your attachments and images.'**
  String get blossomDescription;

  /// Label of the row that opens the add-Blossom-server dialog
  ///
  /// In en, this message translates to:
  /// **'Add server'**
  String get blossomAdd;

  /// Tooltip on the X icon used to mark a Blossom server for deletion
  ///
  /// In en, this message translates to:
  /// **'Remove server'**
  String get blossomRemoveTooltip;

  /// Empty-state message shown when no Blossom servers are configured
  ///
  /// In en, this message translates to:
  /// **'No Blossom servers configured'**
  String get blossomEmpty;

  /// Section header for Blossom inbox servers (kind 11708), where others send the account large emails
  ///
  /// In en, this message translates to:
  /// **'Inbox Servers'**
  String get blossomInboxSectionTitle;

  /// One-line explanation under the inbox servers section header
  ///
  /// In en, this message translates to:
  /// **'Servers that receive the large emails sent to you.'**
  String get blossomInboxDescription;

  /// Empty-state message of the inbox servers section: senders then upload to the file hosting servers
  ///
  /// In en, this message translates to:
  /// **'No inbox servers, senders use your file hosting'**
  String get blossomInboxEmpty;

  /// Section header for the live relay connectivity status block
  ///
  /// In en, this message translates to:
  /// **'Realtime Connection'**
  String get connectivitySectionTitle;

  /// Title of the expandable relay connectivity row, counting live connections
  ///
  /// In en, this message translates to:
  /// **'{connected} of {total} relays connected'**
  String connectivityConnectedCount(int connected, int total);

  /// Status of a relay the app is currently connected to
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connectivityConnected;

  /// Status of a relay the app is not connected to
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get connectivityDisconnected;

  /// Shown under the relay count when the device itself has no network, to distinguish it from the relays being down
  ///
  /// In en, this message translates to:
  /// **'No network connection'**
  String get connectivityDeviceOffline;

  /// Section header for per-relay email sync status
  ///
  /// In en, this message translates to:
  /// **'Sync Status'**
  String get syncStatusSectionTitle;

  /// Empty-state message when no sync data exists yet
  ///
  /// In en, this message translates to:
  /// **'No sync data available'**
  String get syncStatusEmpty;

  /// Row label that clears the sync coverage and downloads everything again
  ///
  /// In en, this message translates to:
  /// **'Resync'**
  String get syncStatusResync;

  /// Subtitle under the resync row saying when to use it
  ///
  /// In en, this message translates to:
  /// **'If your inbox seems incomplete, download everything again from your relays.'**
  String get syncStatusResyncSubtitle;

  /// Sentinel label for a zero timestamp (i.e. sync started from the dawn of time)
  ///
  /// In en, this message translates to:
  /// **'Beginning of time'**
  String get syncStatusBeginningOfTime;

  /// AppBar title of the identities management screen
  ///
  /// In en, this message translates to:
  /// **'Identities'**
  String get identitiesTitle;

  /// Empty-state heading on the identities screen
  ///
  /// In en, this message translates to:
  /// **'No identities yet'**
  String get identitiesEmptyTitle;

  /// Empty-state body on the identities screen
  ///
  /// In en, this message translates to:
  /// **'Create one to send emails from a custom address.'**
  String get identitiesEmptyMessage;

  /// FAB tooltip and primary button label to create a new identity
  ///
  /// In en, this message translates to:
  /// **'Create identity'**
  String get identitiesCreate;

  /// AppBar title of the accounts management screen
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get accountsTitle;

  /// Tooltip of the button that removes an account from the device
  ///
  /// In en, this message translates to:
  /// **'Remove account'**
  String get accountsRemove;

  /// Title of the dialog confirming removal of an account
  ///
  /// In en, this message translates to:
  /// **'Remove this account?'**
  String get accountsRemoveTitle;

  /// Body of the dialog confirming removal of an account
  ///
  /// In en, this message translates to:
  /// **'{name} will be removed from this device and its local data will be erased: emails, contacts and settings. Nothing is deleted from the relays.'**
  String accountsRemoveMessage(String name);

  /// Extra warning in the removal dialog when the account is backed by a private key
  ///
  /// In en, this message translates to:
  /// **'Save this account\'s sync code first. Without it you will not be able to log in again.'**
  String get accountsRemoveKeyWarning;

  /// Extra warning in the removal dialog when removing the only remaining account
  ///
  /// In en, this message translates to:
  /// **'This is your last account, so you will be logged out.'**
  String get accountsRemoveLastWarning;

  /// Error toast shown when removing an account fails
  ///
  /// In en, this message translates to:
  /// **'Could not remove this account'**
  String get accountsRemoveFailed;

  /// Badge on an account whose key is stored on this device
  ///
  /// In en, this message translates to:
  /// **'Sync code'**
  String get accountSignerPrivateKey;

  /// Badge on an account signing through a NIP-07 browser extension
  ///
  /// In en, this message translates to:
  /// **'Browser extension'**
  String get accountSignerExtension;

  /// Badge on an account signing through a NIP-55 signer app such as Amber
  ///
  /// In en, this message translates to:
  /// **'Signer app'**
  String get accountSignerApp;

  /// Badge on an account signing through a NIP-46 remote signer (bunker)
  ///
  /// In en, this message translates to:
  /// **'Remote signer'**
  String get accountSignerBunker;

  /// Badge on an account signing through an unrecognized external signer
  ///
  /// In en, this message translates to:
  /// **'External signer'**
  String get accountSignerExternal;

  /// Section heading in the debug tools screen for email-related test actions
  ///
  /// In en, this message translates to:
  /// **'Email Testing'**
  String get debugToolsEmailTesting;

  /// Button label to seed a test email that is 31 days old and trashed
  ///
  /// In en, this message translates to:
  /// **'Create Old Trashed Email'**
  String get debugToolsCreateOldTrashed;

  /// Helper text explaining the seed-old-email debug action
  ///
  /// In en, this message translates to:
  /// **'Creates a test email in trash that is 31 days old. Use this to test the \"Delete old emails\" feature.'**
  String get debugToolsCreateOldTrashedDescription;

  /// Button label to show a local notification simulating a newly arrived email
  ///
  /// In en, this message translates to:
  /// **'Trigger Test Notification'**
  String get debugToolsTriggerNotification;

  /// Helper text explaining the test-notification debug action
  ///
  /// In en, this message translates to:
  /// **'Shows a local notification as if a new email had arrived, to test notification display and tap handling.'**
  String get debugToolsTriggerNotificationDescription;

  /// Section heading in the debug tools screen for sync engine actions
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get debugToolsSync;

  /// Button label to forget everything the sync engine has fetched, so it walks every relay's history again
  ///
  /// In en, this message translates to:
  /// **'Clear Sync Coverage'**
  String get debugToolsClearSyncCoverage;

  /// Helper text explaining the clear-sync-coverage debug action
  ///
  /// In en, this message translates to:
  /// **'Forgets which periods have already been fetched from each relay, so the sync engine fetches the whole history again. No message is deleted.'**
  String get debugToolsClearSyncCoverageDescription;

  /// Button label that removes the Debug Tools entry from Settings until it is unlocked again
  ///
  /// In en, this message translates to:
  /// **'Hide Debug Tools'**
  String get debugToolsHide;

  /// Helper text explaining the hide-debug-tools action and how to bring them back from About
  ///
  /// In en, this message translates to:
  /// **'Removes Debug Tools from Settings. To show them again, tap the Nmail tile in \"About\" 7 times.'**
  String get debugToolsHideDescription;

  /// Error shown when the OS or browser denied notification permission
  ///
  /// In en, this message translates to:
  /// **'Notification permission denied.'**
  String get debugNotificationPermissionDenied;

  /// Folder name: Inbox (used in toolbar titles and drawer)
  ///
  /// In en, this message translates to:
  /// **'Inbox'**
  String get folderInbox;

  /// Folder name: Sent
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get folderSent;

  /// Folder name: Trash
  ///
  /// In en, this message translates to:
  /// **'Trash'**
  String get folderTrash;

  /// Folder name: Archive
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get folderArchive;

  /// Folder name: Requests (mail from senders the user has not accepted or refused yet)
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get folderRequests;

  /// Folder name: Spam (mail from blocked senders)
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get folderSpam;

  /// Folder name: Scheduled (emails queued for future delivery)
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get folderScheduled;

  /// Folder name: Drafts (emails being written, not sent yet)
  ///
  /// In en, this message translates to:
  /// **'Drafts'**
  String get folderDrafts;

  /// Empty-state message when the inbox folder is empty
  ///
  /// In en, this message translates to:
  /// **'No emails yet'**
  String get inboxEmptyInbox;

  /// Empty-state message when the sent folder is empty
  ///
  /// In en, this message translates to:
  /// **'No sent emails'**
  String get inboxEmptySent;

  /// Empty-state message when the trash folder is empty
  ///
  /// In en, this message translates to:
  /// **'Trash is empty'**
  String get inboxEmptyTrash;

  /// Empty-state message when the archive folder is empty
  ///
  /// In en, this message translates to:
  /// **'Archive is empty'**
  String get inboxEmptyArchive;

  /// Empty-state message when the requests folder is empty
  ///
  /// In en, this message translates to:
  /// **'No requests'**
  String get inboxEmptyRequests;

  /// Explains the requests folder below its empty-state message
  ///
  /// In en, this message translates to:
  /// **'Emails from new senders land here. Accept a sender to get their emails in your Inbox.'**
  String get inboxEmptyRequestsHint;

  /// Empty-state message when the spam folder is empty
  ///
  /// In en, this message translates to:
  /// **'No spam'**
  String get inboxEmptySpam;

  /// Button shown below the empty inbox to refresh it
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get inboxSyncFromRelays;

  /// Tooltip on the search icon in the inbox toolbar
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get inboxSearch;

  /// Tooltip on the refresh icon in the inbox toolbar
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get inboxSync;

  /// Tooltip on the hamburger menu in the inbox (mobile)
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get inboxMenu;

  /// Tooltip on the X button that exits multi-select mode
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get inboxClearSelection;

  /// Label in the inbox toolbar showing how many emails are currently selected
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String inboxSelectedCount(int count);

  /// Account menu entry/Semantics label to copy the user's npub to the clipboard
  ///
  /// In en, this message translates to:
  /// **'Copy npub'**
  String get inboxCopyNpub;

  /// Account menu entry/Semantics label to copy the user's own email address to the clipboard
  ///
  /// In en, this message translates to:
  /// **'Copy email address'**
  String get inboxCopyEmail;

  /// Account menu entry that opens the login flow to add another account
  ///
  /// In en, this message translates to:
  /// **'Add account'**
  String get inboxAddAccount;

  /// Account menu entry to log the user out
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get inboxLogout;

  /// Tooltip/Semantics label on the account avatar button
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get inboxAccount;

  /// FAB tooltip and drawer button to open the compose screen
  ///
  /// In en, this message translates to:
  /// **'Compose'**
  String get inboxCompose;

  /// Semantics label on the drawer avatar and account menu header button, both open the profile editor
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get inboxEditProfile;

  /// Tooltip/drawer entry that opens the settings screen
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get inboxSettings;

  /// Confirmation dialog title for permanently deleting old trashed emails
  ///
  /// In en, this message translates to:
  /// **'Delete old emails'**
  String get inboxDeleteOldEmailsTitle;

  /// Confirmation message for deleting old trashed emails. Plural-aware on `count`.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete {count, plural, one{{count} email} other{{count} emails}} older than 30 days.\n\nThis action cannot be undone.'**
  String inboxDeleteOldEmailsMessage(int count);

  /// Toast title shown when permanently deleting emails from trash fails
  ///
  /// In en, this message translates to:
  /// **'Delete failed'**
  String get inboxDeleteFailed;

  /// Toast description appended to the delete-failed toast, includes the error message
  ///
  /// In en, this message translates to:
  /// **'Failed to delete emails: {error}'**
  String inboxDeleteFailedDescription(String error);

  /// Banner text at the top of the trash folder. Plural-aware.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} email in trash} other{{count} emails in trash}}'**
  String inboxTrashCount(int count);

  /// Trash banner action that permanently deletes emails trashed more than 30 days ago
  ///
  /// In en, this message translates to:
  /// **'Delete older than 30 days'**
  String get inboxDeleteOlderThan30Days;

  /// Trash banner action and confirm button that permanently deletes every email in the trash
  ///
  /// In en, this message translates to:
  /// **'Empty trash'**
  String get inboxEmptyTrashAction;

  /// Confirmation dialog title for emptying the trash
  ///
  /// In en, this message translates to:
  /// **'Empty trash?'**
  String get inboxEmptyTrashTitle;

  /// Confirmation message for emptying the trash. Plural-aware on `count`.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete {count, plural, one{{count} email} other{all {count} emails}} in the trash.\n\nThis action cannot be undone.'**
  String inboxEmptyTrashMessage(int count);

  /// Banner text at the top of the spam folder. Plural-aware.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} email in spam} other{{count} emails in spam}}'**
  String inboxSpamCount(int count);

  /// Spam banner action and confirm button that permanently deletes every email in spam
  ///
  /// In en, this message translates to:
  /// **'Empty spam'**
  String get inboxEmptySpamAction;

  /// Confirmation dialog title for emptying spam
  ///
  /// In en, this message translates to:
  /// **'Empty spam?'**
  String get inboxEmptySpamTitle;

  /// Confirmation message for emptying spam. Plural-aware on `count`.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete {count, plural, one{{count} email} other{all {count} emails}} in spam.\n\nThis action cannot be undone.'**
  String inboxEmptySpamMessage(int count);

  /// Confirmation message when permanently deleting the selected emails from trash. Plural-aware on `count`.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete {count, plural, one{{count} email} other{{count} emails}}.\n\nThis action cannot be undone.'**
  String inboxDeleteSelectedMessage(int count);

  /// Placeholder text in the inbox search field
  ///
  /// In en, this message translates to:
  /// **'Search all emails'**
  String get inboxSearchHint;

  /// Tooltip on the X button that exits the search field
  ///
  /// In en, this message translates to:
  /// **'Close search'**
  String get inboxCloseSearch;

  /// Tooltip on the inbox toolbar button that opens emails beside the list instead of over it
  ///
  /// In en, this message translates to:
  /// **'Show reading pane'**
  String get inboxShowReadingPane;

  /// Tooltip on the inbox toolbar button that goes back to opening emails over the list
  ///
  /// In en, this message translates to:
  /// **'Hide reading pane'**
  String get inboxHideReadingPane;

  /// Placeholder in the reading pane beside the email list while no email is open
  ///
  /// In en, this message translates to:
  /// **'Select an email'**
  String get inboxReadingPaneEmpty;

  /// Action label in the selection toolbar to select every visible email
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get inboxSelectAll;

  /// Tooltip on the overflow (kebab) menu in the selection toolbar
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get inboxMoreActions;

  /// Email context-menu entry to reply
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get emailReply;

  /// Email context-menu entry to forward
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get emailForward;

  /// Email context-menu entry to archive
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get emailArchive;

  /// Email context-menu entry to move out of archive
  ///
  /// In en, this message translates to:
  /// **'Unarchive'**
  String get emailUnarchive;

  /// Email context-menu entry to mark as read
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get emailMarkAsRead;

  /// Email context-menu entry to mark as unread
  ///
  /// In en, this message translates to:
  /// **'Mark as unread'**
  String get emailMarkAsUnread;

  /// Email context-menu entry to move to trash
  ///
  /// In en, this message translates to:
  /// **'Move to trash'**
  String get emailMoveToTrash;

  /// Email context-menu entry to restore from trash/archive
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get emailRestore;

  /// Destructive context-menu entry that permanently deletes an email from trash
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get emailDeletePermanently;

  /// Placeholder shown when an email has no subject
  ///
  /// In en, this message translates to:
  /// **'(No subject)'**
  String get emailNoSubject;

  /// Semantics label on the +N badge over a sent-email avatar, announced by screen readers to indicate the count of additional recipients beyond the one whose avatar is shown
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} more recipient} other{{count} more recipients}}'**
  String emailExtraRecipients(int count);

  /// Leading fragment of a mailbox row's Semantics label, announced for a row the user has not opened yet. The read/unread state is otherwise carried only by a colored dot and a bolder subject
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get emailUnread;

  /// Trailing fragment of a mailbox row's Semantics label, announcing how many files the email carries. Plural-aware
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} attachment} other{{count} attachments}}'**
  String emailAttachmentCount(int count);

  /// Name of the custom accessibility action on a mailbox row that adds it to the selection, the screen-reader equivalent of tapping the avatar and of long-pressing the row
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get emailSelectRow;

  /// Error shown on the email screen when the email id does not resolve
  ///
  /// In en, this message translates to:
  /// **'Email not found'**
  String get emailNotFound;

  /// Tooltip on the email screen app bar button that opens the email listed above this one
  ///
  /// In en, this message translates to:
  /// **'Previous email'**
  String get emailPrevious;

  /// Tooltip on the email screen app bar button that opens the email listed below this one
  ///
  /// In en, this message translates to:
  /// **'Next email'**
  String get emailNext;

  /// Header above the raw email source, showing the sender's npub-encoded pubkey
  ///
  /// In en, this message translates to:
  /// **'Sender npub: {npub}'**
  String emailSenderNpub(String npub);

  /// Confirmation dialog title when permanently deleting an email from trash
  ///
  /// In en, this message translates to:
  /// **'Delete permanently?'**
  String get emailDeletePermanentlyTitle;

  /// Confirmation message body when permanently deleting an email
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get emailDeletePermanentlyMessage;

  /// Fallback filename used when downloading an email without a subject
  ///
  /// In en, this message translates to:
  /// **'email'**
  String get emailDefaultFilename;

  /// Fallback filename used when saving an attachment that has no name
  ///
  /// In en, this message translates to:
  /// **'attachment'**
  String get emailAttachmentDefaultFilename;

  /// Toast shown after downloading an email to disk, includes the saved path
  ///
  /// In en, this message translates to:
  /// **'Email saved: {path}'**
  String emailSaved(String path);

  /// Error toast shown when downloading an email fails
  ///
  /// In en, this message translates to:
  /// **'Failed to save email: {error}'**
  String emailSaveFailed(String error);

  /// Error toast when the raw MIME content can't be reconstructed for .eml download
  ///
  /// In en, this message translates to:
  /// **'Email content could not be loaded'**
  String get emailRawContentUnavailable;

  /// Error toast when the underlying rumor event can't be fetched for repost
  ///
  /// In en, this message translates to:
  /// **'Failed to get email event for repost'**
  String get emailRepostFailedEvent;

  /// Success toast after rebroadcasting an email
  ///
  /// In en, this message translates to:
  /// **'Email reposted successfully'**
  String get emailRepostSuccess;

  /// Error toast when reposting an email fails
  ///
  /// In en, this message translates to:
  /// **'Failed to repost email: {error}'**
  String emailRepostFailed(String error);

  /// Error toast when an attachment's bytes can't be decoded
  ///
  /// In en, this message translates to:
  /// **'Failed to load attachment'**
  String get emailAttachmentLoadFailed;

  /// Toast shown after saving an attachment to the default downloads folder
  ///
  /// In en, this message translates to:
  /// **'Attachment saved to Downloads'**
  String get emailFileSaved;

  /// Error toast when saving an attachment fails
  ///
  /// In en, this message translates to:
  /// **'Failed to save file: {error}'**
  String emailFileSaveFailed(String error);

  /// Button and menu item that opens the system share sheet for an attachment
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get emailShare;

  /// Error toast when sharing an attachment fails
  ///
  /// In en, this message translates to:
  /// **'Failed to share file: {error}'**
  String emailFileShareFailed(String error);

  /// Success toast after downloading all attachments. Plural-aware.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Downloaded {count} file successfully} other{Downloaded {count} files successfully}}'**
  String emailDownloadedAllSuccess(int count);

  /// Error toast when no attachments were saved. Plural-aware.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Failed to download {count} file} other{Failed to download {count} files}}'**
  String emailDownloadedAllFailed(int count);

  /// Info toast when downloading attachments partially succeeded. Plural-aware on `success` and `failed`.
  ///
  /// In en, this message translates to:
  /// **'{success, plural, one{Downloaded {success} file} other{Downloaded {success} files}}, {failed} failed'**
  String emailDownloadedMixed(int success, int failed);

  /// Tooltip on the download icon in the image/PDF viewer
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get emailDownload;

  /// Message shown in the image viewer when an image attachment can't be loaded
  ///
  /// In en, this message translates to:
  /// **'Failed to load image'**
  String get emailImageLoadFailed;

  /// Right-click menu item in the image viewer that copies the image to the clipboard
  ///
  /// In en, this message translates to:
  /// **'Copy image'**
  String get emailCopyImage;

  /// Error toast when the image viewer can't copy the image to the clipboard
  ///
  /// In en, this message translates to:
  /// **'Failed to copy image'**
  String get emailCopyImageFailed;

  /// Error toast when a PDF attachment can't be displayed
  ///
  /// In en, this message translates to:
  /// **'Failed to load PDF'**
  String get emailPdfLoadFailed;

  /// Button label in the email actions bar for replying
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get emailActionReply;

  /// Button label in the email actions bar for reply-all
  ///
  /// In en, this message translates to:
  /// **'Reply all'**
  String get emailActionReplyAll;

  /// Button label in the email actions bar for forwarding
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get emailActionForward;

  /// Button label in the email actions bar for archiving
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get emailActionArchive;

  /// Button label in the email actions bar for unarchiving
  ///
  /// In en, this message translates to:
  /// **'Unarchive'**
  String get emailActionUnarchive;

  /// Short button label to mark email as read (actions bar)
  ///
  /// In en, this message translates to:
  /// **'Mark read'**
  String get emailActionMarkRead;

  /// Short button label to mark email as unread (actions bar)
  ///
  /// In en, this message translates to:
  /// **'Mark unread'**
  String get emailActionMarkUnread;

  /// Button label that opens the NIP-59 event-inspection dialog
  ///
  /// In en, this message translates to:
  /// **'NIP-59 Events'**
  String get emailActionNip59;

  /// Button label to rebroadcast an email's underlying event
  ///
  /// In en, this message translates to:
  /// **'Repost'**
  String get emailActionRepost;

  /// Button label to download the email as a .eml file
  ///
  /// In en, this message translates to:
  /// **'Download email'**
  String get emailActionDownload;

  /// Button label that opens the raw email source dialog
  ///
  /// In en, this message translates to:
  /// **'View source'**
  String get emailActionViewSource;

  /// Tooltip on the overflow menu in the desktop email actions bar
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get emailMoreActions;

  /// Tooltip on the overflow menu in the mobile email actions bar
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get emailMoreOptions;

  /// Tooltip on the chevron that expands the recipients list in the email header
  ///
  /// In en, this message translates to:
  /// **'Show recipients'**
  String get emailShowRecipients;

  /// Banner shown above HTML email body when image loading is blocked
  ///
  /// In en, this message translates to:
  /// **'Images are hidden for privacy'**
  String get emailImagesHidden;

  /// Button label on the privacy banner to allow images for this email
  ///
  /// In en, this message translates to:
  /// **'Load images'**
  String get emailLoadImages;

  /// Recipients list header: To (primary recipients)
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get emailRecipientTo;

  /// Recipients list header: Cc (carbon copy)
  ///
  /// In en, this message translates to:
  /// **'Cc'**
  String get emailRecipientCc;

  /// Recipients list header: Bcc (blind carbon copy)
  ///
  /// In en, this message translates to:
  /// **'Bcc'**
  String get emailRecipientBcc;

  /// Section header above the attachment cards in the email body
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get emailAttachmentsTitle;

  /// File size in bytes. size is already formatted for the locale
  ///
  /// In en, this message translates to:
  /// **'{size} B'**
  String fileSizeBytes(String size);

  /// File size in kilobytes. size is already formatted for the locale
  ///
  /// In en, this message translates to:
  /// **'{size} KB'**
  String fileSizeKilobytes(String size);

  /// File size in megabytes. size is already formatted for the locale
  ///
  /// In en, this message translates to:
  /// **'{size} MB'**
  String fileSizeMegabytes(String size);

  /// File size in gigabytes. size is already formatted for the locale
  ///
  /// In en, this message translates to:
  /// **'{size} GB'**
  String fileSizeGigabytes(String size);

  /// A size too small to show, under the smallest one that can be (e.g. '< 0.1 MB'). size is an already formatted size with its unit
  ///
  /// In en, this message translates to:
  /// **'< {size}'**
  String fileSizeUnder(String size);

  /// Button label to download every attachment of the current email
  ///
  /// In en, this message translates to:
  /// **'Download all'**
  String get emailDownloadAll;

  /// Shown on a sent email, in the list and above its body, while a recipient has not received it yet
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get emailDeliverySending;

  /// Status of a sent email, or of one of its recipients, still to send while the device is offline
  ///
  /// In en, this message translates to:
  /// **'Waiting for network'**
  String get emailDeliveryWaitingForNetwork;

  /// Shown on a sent email, in the list and in a banner above its body, when some recipients did not receive it. `names` is a comma-separated list of their display names, or email addresses
  ///
  /// In en, this message translates to:
  /// **'Not delivered to {names}'**
  String emailDeliveryNotDeliveredTo(String names);

  /// Button opening the delivery details of a sent email
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get emailDeliveryDetails;

  /// Button sending again a sent email that some recipients did not receive
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get emailDeliveryRetry;

  /// Title of the sheet listing, recipient by recipient, which relays and servers accepted a sent email
  ///
  /// In en, this message translates to:
  /// **'Delivery status'**
  String get emailDeliveryTitle;

  /// Status of a recipient who can read the email
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get emailDeliveryDelivered;

  /// Status of a recipient whose relays or servers all refused the email
  ///
  /// In en, this message translates to:
  /// **'Not delivered'**
  String get emailDeliveryNotDelivered;

  /// Status of email-address recipients once the bridge relaying to them has the email. What happens after the bridge is not known
  ///
  /// In en, this message translates to:
  /// **'Handed to the bridge'**
  String get emailDeliveryHandedToBridge;

  /// Status of a relay or Blossom server that accepted the email
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get emailDeliveryAccepted;

  /// Status of a relay or Blossom server that has not answered yet
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get emailDeliveryWaiting;

  /// Status of a relay or Blossom server that refused the email for good
  ///
  /// In en, this message translates to:
  /// **'Refused'**
  String get emailDeliveryRefused;

  /// Heading above the Blossom servers holding the encrypted body of a large email
  ///
  /// In en, this message translates to:
  /// **'Encrypted content'**
  String get emailDeliveryBlob;

  /// Heading of the sender's own copy, the one the sender's other devices sync
  ///
  /// In en, this message translates to:
  /// **'Your copy, for your other devices'**
  String get emailDeliverySelfCopy;

  /// Under a recipient of a sent email whose relays, looked up after the send, turned out to be none
  ///
  /// In en, this message translates to:
  /// **'No relay list to receive emails'**
  String get emailDeliveryNoRelayList;

  /// Barrier label for the NIP-59 events dialog (accessibility)
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get emailNip59Dismiss;

  /// Dialog title for the NIP-59 event inspector
  ///
  /// In en, this message translates to:
  /// **'NIP-59 Events'**
  String get emailNip59Title;

  /// Card label for the outermost NIP-59 layer (kind 1059). Technical Nostr term.
  ///
  /// In en, this message translates to:
  /// **'Gift Wrap'**
  String get emailNip59GiftWrap;

  /// Card label for the middle NIP-59 layer (kind 13). Technical Nostr term.
  ///
  /// In en, this message translates to:
  /// **'Seal'**
  String get emailNip59Seal;

  /// Card label for the innermost NIP-59 layer (the actual unsigned event). Technical Nostr term.
  ///
  /// In en, this message translates to:
  /// **'Rumor'**
  String get emailNip59Rumor;

  /// Button label to copy a NIP-59 event JSON to the clipboard
  ///
  /// In en, this message translates to:
  /// **'Copy JSON'**
  String get emailNip59CopyJson;

  /// Chip label showing the Nostr event kind number (e.g. "Kind 1059")
  ///
  /// In en, this message translates to:
  /// **'Kind {kind}'**
  String emailNip59Kind(int kind);

  /// Shown on a NIP-59 card when that layer wasn't captured/stored
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get emailNip59NotAvailable;

  /// Headline on the login screen
  ///
  /// In en, this message translates to:
  /// **'Log in to Nmail'**
  String get authHeaderTitle;

  /// Label for the nsec/sync-code input field
  ///
  /// In en, this message translates to:
  /// **'Sync code'**
  String get authSyncCodeLabel;

  /// Error under the sync code field when the code is not an nsec, ncryptsec or bunker URL
  ///
  /// In en, this message translates to:
  /// **'Invalid sync code'**
  String get authInvalidSyncCode;

  /// Tooltip of the eye button that reveals the masked sync code field
  ///
  /// In en, this message translates to:
  /// **'Show sync code'**
  String get authShowSyncCode;

  /// Tooltip of the eye button that masks the sync code field again
  ///
  /// In en, this message translates to:
  /// **'Hide sync code'**
  String get authHideSyncCode;

  /// Primary log-in button label
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get authLogIn;

  /// Label of the password field shown when the sync code is a NIP-49 ncryptsec
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPasswordLabel;

  /// Error under the password field when the ncryptsec can't be decrypted
  ///
  /// In en, this message translates to:
  /// **'Wrong password'**
  String get authWrongPassword;

  /// Error under the sync code field when the NIP-46 bunker connection fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t connect to the bunker'**
  String get authBunkerConnectionFailed;

  /// Shown while a NIP-46 bunker waits for the user to approve the login on a web page
  ///
  /// In en, this message translates to:
  /// **'Approve this login in your bunker'**
  String get authBunkerApprovalRequired;

  /// Button that opens the bunker's approval page
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get authBunkerOpenApproval;

  /// Secondary button label that switches to the registration form
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get authCreateAccount;

  /// Expandable button label that reveals additional login methods (browser extension, signer app, Nostr Connect)
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get authMoreOptions;

  /// Button under More options on the login screen (web): logs in through a NIP-07 browser extension
  ///
  /// In en, this message translates to:
  /// **'Log in with a browser extension'**
  String get authLogInWithExtension;

  /// Same button when no NIP-07 browser extension is detected: opens a page to install one
  ///
  /// In en, this message translates to:
  /// **'Install a browser extension'**
  String get authInstallExtension;

  /// Button under More options on the login screen (Android): logs in through a NIP-55 signer app such as Amber
  ///
  /// In en, this message translates to:
  /// **'Log in with a signer app'**
  String get authLogInWithSignerApp;

  /// Button under More options on the login screen: shows a NIP-46 Nostr Connect QR code
  ///
  /// In en, this message translates to:
  /// **'Log in with Nostr Connect'**
  String get authLogInWithNostrConnect;

  /// Title of the dialog showing the Nostr Connect QR code
  ///
  /// In en, this message translates to:
  /// **'Scan with your signer'**
  String get authNostrConnectTitle;

  /// Text above the Nostr Connect QR code
  ///
  /// In en, this message translates to:
  /// **'Scan this code with your Nostr signer, or copy the link and paste it there.'**
  String get authNostrConnectHint;

  /// Shown in the Nostr Connect dialog, in place of the QR code, when no signer paired before the timeout
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t connect to your signer. Close this window and try again.'**
  String get authNostrConnectFailed;

  /// Button in the Nostr Connect dialog that copies the nostrconnect:// link
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get authCopyLink;

  /// Heading on the registration form asking for a display name
  ///
  /// In en, this message translates to:
  /// **'What should others see?'**
  String get authRegisterPrompt;

  /// Input label for the display name during registration
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get authDisplayNameLabel;

  /// Placeholder example for the display name input
  ///
  /// In en, this message translates to:
  /// **'e.g. Alice'**
  String get authDisplayNameHint;

  /// Helper text under the display name field at registration: the name is published in the public Nostr profile
  ///
  /// In en, this message translates to:
  /// **'Anyone can see this name, not just the people you write to.'**
  String get authDisplayNamePublicHelper;

  /// Switch on the registration form, on by default: the app language goes in the languages field of the public Nostr profile (NIP-24). Its subtitle is the language name
  ///
  /// In en, this message translates to:
  /// **'Show my language publicly'**
  String get authShareLanguage;

  /// Subtitle of the registration switch that publishes the app language in the profile. `language` is the language name in its own language (Français).
  ///
  /// In en, this message translates to:
  /// **'{language}. People who write to you will know which language to use.'**
  String authShareLanguageBenefit(String language);

  /// Link that returns from the registration form to the login form
  ///
  /// In en, this message translates to:
  /// **'Back to login'**
  String get authBackToLogin;

  /// Error toast when the user's nsec can't be read after registration
  ///
  /// In en, this message translates to:
  /// **'Unable to retrieve sync code'**
  String get authUnableRetrieveCode;

  /// Title of the post-registration screen explaining the sync code
  ///
  /// In en, this message translates to:
  /// **'Your sync code'**
  String get authYourSyncCode;

  /// Intro paragraph above the bullet list of sync-code features
  ///
  /// In en, this message translates to:
  /// **'This code is the key to your account. It gives you full control and lets you:'**
  String get authSyncCodeIntro;

  /// Sync-code feature bullet: account restoration
  ///
  /// In en, this message translates to:
  /// **'Restore your account on any device'**
  String get authSyncCodeFeatureRestore;

  /// Sync-code feature bullet: cross-app login
  ///
  /// In en, this message translates to:
  /// **'Log in to other Nostr apps'**
  String get authSyncCodeFeatureLogin;

  /// Warning callout below the sync-code feature list
  ///
  /// In en, this message translates to:
  /// **'Never share this code with anyone. Store it in a safe place. You can always find it later in Settings.'**
  String get authSyncCodeWarning;

  /// Transient label on the copy button after a successful copy
  ///
  /// In en, this message translates to:
  /// **'Copied!'**
  String get authCopied;

  /// Primary button on the sync-code screen that copies the nsec to the clipboard
  ///
  /// In en, this message translates to:
  /// **'Copy sync code'**
  String get authCopySyncCode;

  /// Secondary button on the sync-code screen that proceeds to the inbox
  ///
  /// In en, this message translates to:
  /// **'Continue to Inbox'**
  String get authContinueToInbox;

  /// AppBar title of the compose screen
  ///
  /// In en, this message translates to:
  /// **'New message'**
  String get composeTitle;

  /// Placeholder for the To recipients field when empty
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get composeTo;

  /// Placeholder for the To recipients field when at least one recipient is already added
  ///
  /// In en, this message translates to:
  /// **'Add more'**
  String get composeAddMore;

  /// Tooltip on the chevron that hides the expanded Cc/Bcc/From fields
  ///
  /// In en, this message translates to:
  /// **'Hide CC/BCC/From'**
  String get composeHideExpanded;

  /// Tooltip on the chevron that shows the expanded Cc/Bcc/From fields
  ///
  /// In en, this message translates to:
  /// **'Show CC/BCC/From'**
  String get composeShowExpanded;

  /// Short desktop button label next to the compose chevron that reveals Cc/Bcc/From fields
  ///
  /// In en, this message translates to:
  /// **'Cc, From'**
  String get composeExpandedFieldsButtonLabel;

  /// Placeholder for the Cc recipients field
  ///
  /// In en, this message translates to:
  /// **'Cc'**
  String get composeCc;

  /// Placeholder for the Bcc recipients field
  ///
  /// In en, this message translates to:
  /// **'Bcc'**
  String get composeBcc;

  /// Action on a compose recipient chip that sends to this recipient's email address through SMTP instead of Nostr
  ///
  /// In en, this message translates to:
  /// **'Send via SMTP to {address}'**
  String composeRecipientSendViaSmtp(String address);

  /// Action on a compose recipient chip that looks up the address's Nostr key (NIP-05) and sends through Nostr instead of SMTP
  ///
  /// In en, this message translates to:
  /// **'Send via Nostr'**
  String get composeRecipientSendViaNostr;

  /// Action on a compose recipient chip that moves it to another field (To, Cc or Bcc)
  ///
  /// In en, this message translates to:
  /// **'Move to {field}'**
  String composeRecipientMoveTo(String field);

  /// Action on a compose recipient chip that turns it back into editable text
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get composeRecipientEdit;

  /// Error toast when the address's domain answers but publishes no Nostr key for it
  ///
  /// In en, this message translates to:
  /// **'No Nostr key found for {address}'**
  String composeRecipientNostrNotFound(String address);

  /// Error toast when the address's domain could not be reached to look up its Nostr key
  ///
  /// In en, this message translates to:
  /// **'{domain} did not respond'**
  String composeRecipientNostrUnreachable(String domain);

  /// Placeholder for the subject field
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get composeSubject;

  /// Tooltip on the paperclip icon used to attach files
  ///
  /// In en, this message translates to:
  /// **'Attach file'**
  String get composeAttachFile;

  /// Placeholder text inside the Quill rich-text editor
  ///
  /// In en, this message translates to:
  /// **'Compose email'**
  String get composePlaceholder;

  /// Label of the From-address selector row
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get composeFrom;

  /// Title of the From-address picker bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Send as'**
  String get composeSendAs;

  /// Shown instead of the npub@nostr address in the From picker: the sender is reachable over Nostr only, not by email
  ///
  /// In en, this message translates to:
  /// **'Nostr only'**
  String get composeFromNostrOnly;

  /// Entry in the From-address picker that opens the create-identity flow
  ///
  /// In en, this message translates to:
  /// **'Create new identity'**
  String get composeCreateNewIdentity;

  /// Accessibility label on the X button of an attachment chip
  ///
  /// In en, this message translates to:
  /// **'Remove attachment'**
  String get composeRemoveAttachment;

  /// Title of the dialog renaming a compose attachment
  ///
  /// In en, this message translates to:
  /// **'Rename attachment'**
  String get composeRenameAttachment;

  /// Label of the text field in the rename attachment dialog
  ///
  /// In en, this message translates to:
  /// **'File name'**
  String get composeAttachmentFilename;

  /// Primary Send button label
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get composeSend;

  /// Tooltip on the arrow half of the split Send button, which opens the send menu
  ///
  /// In en, this message translates to:
  /// **'More send options'**
  String get composeMoreSendOptions;

  /// Send menu item: sends now, encrypted and unsigned (deniable)
  ///
  /// In en, this message translates to:
  /// **'Send as private deniable'**
  String get composeSendAsDeniable;

  /// Send menu item: sends now, encrypted and signed
  ///
  /// In en, this message translates to:
  /// **'Send as private signed'**
  String get composeSendAsSigned;

  /// Send menu item: sends now as a public event, without encryption
  ///
  /// In en, this message translates to:
  /// **'Send as public'**
  String get composeSendAsPublic;

  /// Send menu item when a send time is set: schedules encrypted and unsigned (deniable)
  ///
  /// In en, this message translates to:
  /// **'Schedule as private deniable'**
  String get composeScheduleAsDeniable;

  /// Send menu item when a send time is set: schedules encrypted and signed
  ///
  /// In en, this message translates to:
  /// **'Schedule as private signed'**
  String get composeScheduleAsSigned;

  /// Send menu item when a send time is set: schedules as a public event, without encryption
  ///
  /// In en, this message translates to:
  /// **'Schedule as public'**
  String get composeScheduleAsPublic;

  /// Description for the deniable send mode
  ///
  /// In en, this message translates to:
  /// **'Encrypted email. No signature, so it stays deniable.'**
  String get composeModePrivateDeniableDescription;

  /// Description for the signed send mode
  ///
  /// In en, this message translates to:
  /// **'Encrypted email. The signature proves you\'re the author.'**
  String get composeModePrivateSignedDescription;

  /// Description for the public send mode
  ///
  /// In en, this message translates to:
  /// **'Public event that anyone can read. No encryption.'**
  String get composeModePublicDescription;

  /// Title of the dialog confirming an email goes out as a public, unencrypted event
  ///
  /// In en, this message translates to:
  /// **'Make this message public?'**
  String get composePublicSendTitle;

  /// Body of the dialog confirming an email goes out as a public, unencrypted event
  ///
  /// In en, this message translates to:
  /// **'It won\'t be encrypted. Anyone can read it, not just its recipients.'**
  String get composePublicSendMessage;

  /// Loading text shown in the recipient autocomplete while resolving a NIP-05 identifier
  ///
  /// In en, this message translates to:
  /// **'Resolving NIP-05...'**
  String get composeResolvingNip05;

  /// Tooltip on a suggestion sourced from the private address book
  ///
  /// In en, this message translates to:
  /// **'Address book'**
  String get contactSourceAddressBook;

  /// Tooltip on a suggestion sourced from previous email history
  ///
  /// In en, this message translates to:
  /// **'Email history'**
  String get contactSourceEmailHistory;

  /// Tooltip on a suggestion sourced from the user's Nostr follow list
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get contactSourceFollowing;

  /// Tooltip on a suggestion sourced from the local profile cache
  ///
  /// In en, this message translates to:
  /// **'Cached profile'**
  String get contactSourceCachedProfile;

  /// Tooltip on a suggestion verified via NIP-05 lookup
  ///
  /// In en, this message translates to:
  /// **'NIP-05 verified'**
  String get contactSourceNip05Verified;

  /// Title for the contacts section
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get contactsTitle;

  /// Tooltip of the add-contact icon button on mobile
  ///
  /// In en, this message translates to:
  /// **'Add contact'**
  String get contactsAdd;

  /// Label of the add-contact button in the contacts sidebar, next to a person icon. One short word so it fits on one line.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get contactsAddButton;

  /// Tooltip or action label to save a sender/recipient to contacts
  ///
  /// In en, this message translates to:
  /// **'Add to contacts'**
  String get contactsAddToContacts;

  /// Action in the person card (opened from an avatar in the email header) that starts a new email to that person
  ///
  /// In en, this message translates to:
  /// **'Write an email'**
  String get personCardCompose;

  /// Action in the person card that opens the matching address book contact
  ///
  /// In en, this message translates to:
  /// **'View contact'**
  String get personCardViewContact;

  /// Action in the person card that copies the person's email address
  ///
  /// In en, this message translates to:
  /// **'Copy email address'**
  String get personCardCopyEmail;

  /// Line in the person card naming the bridge that relayed the email
  ///
  /// In en, this message translates to:
  /// **'Via {bridge}'**
  String personCardViaBridge(String bridge);

  /// Tooltip for syncing private contacts from relays
  ///
  /// In en, this message translates to:
  /// **'Sync contacts'**
  String get contactsSync;

  /// Tooltip for retrying queued contact broadcasts
  ///
  /// In en, this message translates to:
  /// **'Retry pending contact updates'**
  String get contactsRetry;

  /// Placeholder for the contacts search field
  ///
  /// In en, this message translates to:
  /// **'Search contacts'**
  String get contactsSearchHint;

  /// Empty state text for the contacts list
  ///
  /// In en, this message translates to:
  /// **'No contacts yet'**
  String get contactsEmpty;

  /// Empty state text for a contacts search with no results
  ///
  /// In en, this message translates to:
  /// **'No matching contacts'**
  String get contactsSearchEmpty;

  /// Placeholder shown when no contact is selected
  ///
  /// In en, this message translates to:
  /// **'Select a contact'**
  String get contactsSelectPrompt;

  /// Title of the create contact form
  ///
  /// In en, this message translates to:
  /// **'New contact'**
  String get contactsCreateTitle;

  /// Title of the edit contact form
  ///
  /// In en, this message translates to:
  /// **'Edit contact'**
  String get contactsEditTitle;

  /// Label for the contact display name field
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get contactsNameLabel;

  /// Label for the contact emails field
  ///
  /// In en, this message translates to:
  /// **'Email addresses'**
  String get contactsEmailsLabel;

  /// Hint for the add-email input in the contact form
  ///
  /// In en, this message translates to:
  /// **'Add email address'**
  String get contactsAddEmailHint;

  /// Label for the contact phone numbers field
  ///
  /// In en, this message translates to:
  /// **'Phone numbers'**
  String get contactsPhonesLabel;

  /// Hint for the add-phone input in the contact form
  ///
  /// In en, this message translates to:
  /// **'Add phone number'**
  String get contactsAddPhoneHint;

  /// Button revealing the optional company and job title fields in the contact form
  ///
  /// In en, this message translates to:
  /// **'More fields'**
  String get contactsMoreFields;

  /// Label for the contact company field
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get contactsOrganizationLabel;

  /// Label for the contact job title field
  ///
  /// In en, this message translates to:
  /// **'Job title'**
  String get contactsJobTitleLabel;

  /// Label for the contact birthday field
  ///
  /// In en, this message translates to:
  /// **'Birthday'**
  String get contactsBirthdayLabel;

  /// Button to reveal the birthday selector
  ///
  /// In en, this message translates to:
  /// **'Add birthday'**
  String get contactsBirthdayAdd;

  /// Label for the birthday day selector
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get contactsBirthdayDayLabel;

  /// Label for the birthday month selector
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get contactsBirthdayMonthLabel;

  /// Label for the optional birthday year field
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get contactsBirthdayYearLabel;

  /// Label for Nostr identifiers in the contact form
  ///
  /// In en, this message translates to:
  /// **'Nostr identities'**
  String get contactsNostrLabel;

  /// Hint for the add-Nostr-identity input in the contact form
  ///
  /// In en, this message translates to:
  /// **'Add npub, nprofile, hex pubkey, or NIP-05'**
  String get contactsAddNostrHint;

  /// Label for the free-text notes field in the contact form
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get contactsNoteLabel;

  /// Cancel button in contact dialogs
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get contactsCancel;

  /// Save button in contact dialogs
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get contactsSave;

  /// Contact form error shown when saving a contact without a name
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get contactsNameRequired;

  /// Contact form error naming the email address that failed validation
  ///
  /// In en, this message translates to:
  /// **'Invalid email address: {value}'**
  String contactsInvalidEmail(String value);

  /// Contact form error naming the phone number that failed validation
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number: {value}'**
  String contactsInvalidPhone(String value);

  /// Contact form error naming the Nostr identifier (npub, nprofile, hex pubkey or NIP-05) that could not be resolved
  ///
  /// In en, this message translates to:
  /// **'Invalid Nostr identifier: {value}'**
  String contactsInvalidNostrIdentifier(String value);

  /// Tooltip for editing a contact
  ///
  /// In en, this message translates to:
  /// **'Edit contact'**
  String get contactsEdit;

  /// Tooltip for copying a contact's raw vCard
  ///
  /// In en, this message translates to:
  /// **'Copy vCard'**
  String get contactsCopyVCard;

  /// Toast shown after copying a contact vCard
  ///
  /// In en, this message translates to:
  /// **'vCard copied'**
  String get contactsVCardCopied;

  /// Delete action for a contact
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get contactsDelete;

  /// Title for deleting a contact confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Delete contact?'**
  String get contactsDeleteTitle;

  /// Body text for deleting a contact confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'This removes the contact from your private address book.'**
  String get contactsDeleteBody;

  /// Section title for contact email addresses
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get contactsEmailsTitle;

  /// Section title for contact phone numbers
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get contactsPhonesTitle;

  /// Section title for a contact birthday
  ///
  /// In en, this message translates to:
  /// **'Birthday'**
  String get contactsBirthdayTitle;

  /// Section title for contact Nostr identities
  ///
  /// In en, this message translates to:
  /// **'Nostr'**
  String get contactsNostrTitle;

  /// Section title for contact notes
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get contactsNoteTitle;

  /// Tooltip for the button that calls a contact's phone number
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get contactsCall;

  /// Tooltip for the button that texts a contact's phone number
  ///
  /// In en, this message translates to:
  /// **'Send SMS'**
  String get contactsSendSms;

  /// Menu entry to import contacts from a vCard file
  ///
  /// In en, this message translates to:
  /// **'Import contacts'**
  String get contactsImport;

  /// Menu entry to export all contacts to a vCard file
  ///
  /// In en, this message translates to:
  /// **'Export contacts'**
  String get contactsExport;

  /// Toast shown when trying to export with an empty address book
  ///
  /// In en, this message translates to:
  /// **'No contacts to export'**
  String get contactsExportEmpty;

  /// Toast shown after exporting contacts to a file, includes the saved path
  ///
  /// In en, this message translates to:
  /// **'Contacts exported: {path}'**
  String contactsExportSaved(String path);

  /// Error toast shown when exporting contacts fails
  ///
  /// In en, this message translates to:
  /// **'Failed to export contacts: {error}'**
  String contactsExportFailed(String error);

  /// Default filename, without the .vcf extension, of the exported contacts file
  ///
  /// In en, this message translates to:
  /// **'contacts'**
  String get contactsExportFilename;

  /// Toast shown when an imported vCard file contains no contacts
  ///
  /// In en, this message translates to:
  /// **'No contacts found in the file'**
  String get contactsImportEmpty;

  /// Error toast shown when importing contacts fails
  ///
  /// In en, this message translates to:
  /// **'Failed to import contacts: {error}'**
  String contactsImportFailed(String error);

  /// Toast summarizing how many contacts were imported and skipped
  ///
  /// In en, this message translates to:
  /// **'{imported} imported, {skipped} skipped'**
  String contactsImportSummary(int imported, int skipped);

  /// Title of the dialog shown when imported contacts already exist
  ///
  /// In en, this message translates to:
  /// **'Contacts already present'**
  String get contactsImportConflictTitle;

  /// Body of the import conflict dialog, includes how many contacts already exist
  ///
  /// In en, this message translates to:
  /// **'{count} of the imported contacts already exist. How should they be handled?'**
  String contactsImportConflictBody(int count);

  /// Conflict dialog action that merges imported contacts into existing ones
  ///
  /// In en, this message translates to:
  /// **'Merge all'**
  String get contactsImportMergeAll;

  /// Conflict dialog action that overwrites existing contacts with imported ones
  ///
  /// In en, this message translates to:
  /// **'Replace all'**
  String get contactsImportReplaceAll;

  /// Conflict dialog action that skips contacts already present
  ///
  /// In en, this message translates to:
  /// **'Skip duplicates'**
  String get contactsImportSkip;

  /// AppBar title of the profile editor
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get profileEditTitle;

  /// Title of the page opened from a shared npub or nprofile link
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileShareTitle;

  /// Input label for the display name on the profile editor
  ///
  /// In en, this message translates to:
  /// **'Display Name'**
  String get profileDisplayNameLabel;

  /// Placeholder for the display name input
  ///
  /// In en, this message translates to:
  /// **'Your full name or alias'**
  String get profileDisplayNameHint;

  /// Input label for the lowercase handle on the profile editor
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get profileUsernameLabel;

  /// Placeholder for the username input
  ///
  /// In en, this message translates to:
  /// **'handle'**
  String get profileUsernameHint;

  /// Input label for the About/bio field
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get profileAboutLabel;

  /// Placeholder for the About/bio field
  ///
  /// In en, this message translates to:
  /// **'A short bio about yourself'**
  String get profileAboutHint;

  /// Expand-toggle label that reveals the picture URL field
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get profileAdvanced;

  /// Input label for the profile picture URL
  ///
  /// In en, this message translates to:
  /// **'Picture URL'**
  String get profilePictureUrlLabel;

  /// Placeholder example for the profile picture URL input
  ///
  /// In en, this message translates to:
  /// **'https://example.com/avatar.png'**
  String get profilePictureUrlHint;

  /// Accessibility label on the avatar preview that opens a file picker
  ///
  /// In en, this message translates to:
  /// **'Change profile picture'**
  String get profileChangePicture;

  /// Header of the profile editor section listing the NIP-24 languages
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get profileLanguagesTitle;

  /// Line under the languages header explaining that the list is ordered
  ///
  /// In en, this message translates to:
  /// **'In order of preference. The first one is your main language.'**
  String get profileLanguagesDescription;

  /// Placeholder row when the profile has no languages
  ///
  /// In en, this message translates to:
  /// **'No language set'**
  String get profileLanguagesEmpty;

  /// Row that opens the language picker on the profile editor
  ///
  /// In en, this message translates to:
  /// **'Add language'**
  String get profileLanguageAdd;

  /// Title of the language picker dialog
  ///
  /// In en, this message translates to:
  /// **'Add a language'**
  String get profileLanguageAddTitle;

  /// Placeholder of the language picker search field; es-AR is a BCP 47 code and stays as is
  ///
  /// In en, this message translates to:
  /// **'Name or code, like es-AR'**
  String get profileLanguageSearchHint;

  /// Shown in the language picker when the search matches nothing
  ///
  /// In en, this message translates to:
  /// **'No language found'**
  String get profileLanguageNoMatch;

  /// Tooltip on the button removing a language from the profile
  ///
  /// In en, this message translates to:
  /// **'Remove language'**
  String get profileLanguageRemoveTooltip;

  /// Title above chips suggesting the device languages
  ///
  /// In en, this message translates to:
  /// **'Suggested:'**
  String get profileLanguagesSuggested;

  /// Onboarding page 1 title (welcome)
  ///
  /// In en, this message translates to:
  /// **'Welcome to Nmail'**
  String get onboardingPage1Title;

  /// Onboarding page 1 body
  ///
  /// In en, this message translates to:
  /// **'Discover a decentralized email experience that puts you in control. A new way to communicate, centered around you.'**
  String get onboardingPage1Body;

  /// Onboarding page 2 title (decentralization pitch)
  ///
  /// In en, this message translates to:
  /// **'A Network Without Masters'**
  String get onboardingPage2Title;

  /// Onboarding page 2 body
  ///
  /// In en, this message translates to:
  /// **'Your messages flow through Nostr, a global network of independent servers. No single company owns your inbox.'**
  String get onboardingPage2Body;

  /// Onboarding page 3 title (provider freedom)
  ///
  /// In en, this message translates to:
  /// **'Freedom of Choice'**
  String get onboardingPage3Title;

  /// Onboarding page 3 body
  ///
  /// In en, this message translates to:
  /// **'You are never locked into a single provider. Switch bridges or relays at any time without ever losing your identity or contacts.'**
  String get onboardingPage3Body;

  /// Onboarding page 4 title (cross-app identity)
  ///
  /// In en, this message translates to:
  /// **'One Identity for Everything'**
  String get onboardingPage4Title;

  /// Onboarding page 4 body
  ///
  /// In en, this message translates to:
  /// **'Use your account to send emails, follow profiles, or use other apps. It\'s one permanent identity that works across many different applications.'**
  String get onboardingPage4Body;

  /// Onboarding page 4: what a showcased Nostr app is used for, shown under its name
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get onboardingAppUsageEmail;

  /// Onboarding page 4: what a showcased Nostr app is used for, shown under its name
  ///
  /// In en, this message translates to:
  /// **'Social network'**
  String get onboardingAppUsageSocial;

  /// Onboarding page 4: what a showcased Nostr app is used for, shown under its name
  ///
  /// In en, this message translates to:
  /// **'Articles'**
  String get onboardingAppUsageArticles;

  /// Onboarding page 4: what a showcased Nostr app is used for, shown under its name
  ///
  /// In en, this message translates to:
  /// **'Short videos'**
  String get onboardingAppUsageShortVideos;

  /// Onboarding page 4: what a showcased Nostr app is used for, shown under its name
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get onboardingAppUsageMusic;

  /// Onboarding page 4: what a showcased Nostr app is used for, shown under its name
  ///
  /// In en, this message translates to:
  /// **'Messaging'**
  String get onboardingAppUsageMessaging;

  /// Onboarding page 4: what a showcased Nostr app is used for, shown under its name
  ///
  /// In en, this message translates to:
  /// **'Video calls'**
  String get onboardingAppUsageVideoCalls;

  /// Onboarding page 4: what a showcased Nostr app is used for, shown under its name
  ///
  /// In en, this message translates to:
  /// **'App store'**
  String get onboardingAppUsageAppStore;

  /// Onboarding page 4: what a showcased Nostr app is used for, shown under its name
  ///
  /// In en, this message translates to:
  /// **'Live streaming'**
  String get onboardingAppUsageLiveStreaming;

  /// Onboarding page 4: what a showcased Nostr app is used for, shown under its name
  ///
  /// In en, this message translates to:
  /// **'Communities'**
  String get onboardingAppUsageCommunities;

  /// Onboarding page 4: what a showcased Nostr app is used for, shown under its name
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get onboardingAppUsagePayments;

  /// Onboarding page 5 title (future-proof pitch)
  ///
  /// In en, this message translates to:
  /// **'Built for the Future'**
  String get onboardingPage5Title;

  /// Onboarding page 5 body
  ///
  /// In en, this message translates to:
  /// **'Benefit from a modern architecture designed for privacy. Nmail helps you transition smoothly to a more secure and resilient way of communicating.'**
  String get onboardingPage5Body;

  /// Onboarding page 6 title (early-access disclaimer)
  ///
  /// In en, this message translates to:
  /// **'Early Access'**
  String get onboardingPage6Title;

  /// Onboarding page 6 body (early-access disclaimer)
  ///
  /// In en, this message translates to:
  /// **'Nmail and the protocol behind it are very young. Everything is built to work as well as possible, but bugs can happen and some things may feel slow or missing. Thanks for being an early supporter. Your patience helps shape what comes next.'**
  String get onboardingPage6Body;

  /// Skip button label on the onboarding screen
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// Semantic label for the Next arrow on the onboarding screen
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// Done button label on the final onboarding page
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get onboardingDone;

  /// AppBar title of the create-identity screen
  ///
  /// In en, this message translates to:
  /// **'Create Identity'**
  String get createIdentityTitle;

  /// Section heading for the address (local part) selector
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get createIdentityAddress;

  /// Placeholder in the custom local-part input field
  ///
  /// In en, this message translates to:
  /// **'Custom username'**
  String get createIdentityCustomUsername;

  /// Section heading for the bridge domain selector
  ///
  /// In en, this message translates to:
  /// **'Bridge'**
  String get createIdentityBridge;

  /// Empty-state message when no bridge options are available
  ///
  /// In en, this message translates to:
  /// **'No bridges available'**
  String get createIdentityNoBridges;

  /// Placeholder example for the bridge domain input
  ///
  /// In en, this message translates to:
  /// **'bridge.com'**
  String get createIdentityBridgeHint;

  /// Section heading for the address preview block
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get createIdentityPreview;

  /// Helper text shown in the preview block when the form is incomplete
  ///
  /// In en, this message translates to:
  /// **'Enter an address and select a bridge to see preview'**
  String get createIdentityPreviewEmpty;

  /// Inline error shown when creating an exact duplicate identity
  ///
  /// In en, this message translates to:
  /// **'This identity already exists'**
  String get createIdentityAlreadyExists;

  /// Tooltip on the settings icon in the desktop left rail
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get leftRailSettings;

  /// Title of the dialog confirming whether to open an external link
  ///
  /// In en, this message translates to:
  /// **'Open link?'**
  String get linkOpenTitle;

  /// Toast confirmation shown after copying a link to the clipboard
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get linkCopied;

  /// SnackBar message shown by debug tools when no user is logged in
  ///
  /// In en, this message translates to:
  /// **'Not authenticated'**
  String get debugNotAuthenticated;

  /// Debug SnackBar after the seed-old-email action succeeds
  ///
  /// In en, this message translates to:
  /// **'Created and trashed test email (31 days old)'**
  String get debugTestEmailCreated;

  /// Debug SnackBar when seeding succeeds but the timestamp override fails
  ///
  /// In en, this message translates to:
  /// **'Email created and trashed, but could not update timestamp'**
  String get debugTestEmailPartial;

  /// Debug SnackBar after the sync engine coverage was cleared
  ///
  /// In en, this message translates to:
  /// **'Sync coverage cleared'**
  String get debugSyncCoverageCleared;

  /// Generic debug error SnackBar prefix
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String debugError(String error);

  /// Native file picker dialog title for attaching files to a compose draft
  ///
  /// In en, this message translates to:
  /// **'Select Attachments'**
  String get composeSelectAttachments;

  /// Error toast when the file picker fails
  ///
  /// In en, this message translates to:
  /// **'Failed to pick files: {error}'**
  String composePickFilesFailed(String error);

  /// Error toast title when the device has no app that can pick files (Android system Files app disabled or removed)
  ///
  /// In en, this message translates to:
  /// **'File picker unavailable'**
  String get composeFilePickerMissingTitle;

  /// Error toast body telling the user how to get a file picker back
  ///
  /// In en, this message translates to:
  /// **'Turn on the system Files app or install a file manager.'**
  String get composeFilePickerMissingDescription;

  /// Error toast when picked files would push the email's attachments over the size limit
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t attach {files}: attachments are limited to {limit} per email'**
  String composeAttachmentsTooLarge(String files, String limit);

  /// Item of the right-click and text selection menus of the editor, right after Paste: inserts only the text of the clipboard, without its colors, fonts and other styles
  ///
  /// In en, this message translates to:
  /// **'Paste without formatting'**
  String get composePasteAsPlainText;

  /// Error toast when the right-click Paste in the compose editor cannot read the clipboard, e.g. the browser denied access
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the clipboard'**
  String get composePasteFailed;

  /// Error toast in the compose screen when some inline images or attachments of the email being forwarded cannot be loaded
  ///
  /// In en, this message translates to:
  /// **'Some images or attachments couldn\'t be loaded'**
  String get composeForwardPartsFailed;

  /// Button label next to a chevron that unfolds or folds the original message a reply quotes below the compose editor
  ///
  /// In en, this message translates to:
  /// **'Original message'**
  String get composeOriginalMessage;

  /// Button next to the original message label that removes the quoted original message from a reply
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get composeRemoveQuote;

  /// Line above the original message quoted in a reply, sent in the email; date and time are already formatted for the locale, sender is a name and address
  ///
  /// In en, this message translates to:
  /// **'On {date} at {time}, {sender} wrote:'**
  String composeQuoteAttribution(String date, String time, String sender);

  /// First line above the original message quoted in a forward, sent in the email
  ///
  /// In en, this message translates to:
  /// **'---------- Forwarded message ----------'**
  String get composeForwardedMessage;

  /// Sender line above the original message quoted in a forward, sent in the email
  ///
  /// In en, this message translates to:
  /// **'From: {sender}'**
  String composeForwardFrom(String sender);

  /// Date line above the original message quoted in a forward, sent in the email; date and time are already formatted for the locale
  ///
  /// In en, this message translates to:
  /// **'Date: {date} at {time}'**
  String composeForwardDate(String date, String time);

  /// Subject line above the original message quoted in a forward, sent in the email
  ///
  /// In en, this message translates to:
  /// **'Subject: {subject}'**
  String composeForwardSubject(String subject);

  /// To line above the original message quoted in a forward, sent in the email
  ///
  /// In en, this message translates to:
  /// **'To: {recipients}'**
  String composeForwardTo(String recipients);

  /// Cc line above the original message quoted in a forward, sent in the email
  ///
  /// In en, this message translates to:
  /// **'Cc: {recipients}'**
  String composeForwardCc(String recipients);

  /// Error toast when a submitted recipient string can't be parsed
  ///
  /// In en, this message translates to:
  /// **'Invalid recipient format'**
  String get composeInvalidRecipient;

  /// Error toast when trying to send with no recipients
  ///
  /// In en, this message translates to:
  /// **'Add at least one recipient'**
  String get composeAddRecipient;

  /// Error toast when sending an email fails
  ///
  /// In en, this message translates to:
  /// **'Failed to send email'**
  String get composeSendFailed;

  /// Inline text under the recipient chips, one line per Nostr recipient whose profile languages (NIP-24) include none of the sender's. `languages` is a comma-separated list of language names, each in its own language (日本語, Deutsch).
  ///
  /// In en, this message translates to:
  /// **'{name} speaks {languages}'**
  String composeRecipientLanguages(String name, String languages);

  /// Inline text under the recipient chips, and error toast when sending, naming the Nostr recipients without NIP-65 read relays. `names` is a comma-separated list of display names, `count` how many there are.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{names} has no relay list and can\'t receive emails} other{{names} have no relay list and can\'t receive emails}}'**
  String composeRecipientsUnreachable(int count, String names);

  /// Inline text under the recipient chips, and error toast when sending, naming the Nostr recipients whose relay list lookup got no answer (offline). `names` is a comma-separated list of display names, `count` how many there are.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Couldn\'t check whether {names} can receive emails. Check your connection.} other{Couldn\'t check whether {names} can receive emails. Check your connection.}}'**
  String composeRecipientsUnchecked(int count, String names);

  /// Inline text under the recipient chips naming the Nostr recipients whose relay list lookup got no answer (offline), when the email can still be sent and will look them up later. `names` is a comma-separated list of display names, `count` how many there are.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Couldn\'t check whether {names} can receive emails yet. Your email will go out once you\'re back online.} other{Couldn\'t check whether {names} can receive emails yet. Your email will go out once you\'re back online.}}'**
  String composeRecipientsUncheckedQueued(int count, String names);

  /// Error toast when sending fails because the sender's own account has no relay list to keep its copy on
  ///
  /// In en, this message translates to:
  /// **'Your account has no relay list. Add one in Settings to send emails.'**
  String get composeSenderUnreachable;

  /// Send menu item that picks a later send time, and the Send button label once one is set
  ///
  /// In en, this message translates to:
  /// **'Schedule send'**
  String get composeScheduleSend;

  /// Tooltip on the button that clears the pending send time so the email sends immediately
  ///
  /// In en, this message translates to:
  /// **'Remove schedule'**
  String get composeScheduleClear;

  /// Error toast when the chosen schedule time is not in the future
  ///
  /// In en, this message translates to:
  /// **'Pick a time in the future'**
  String get composeScheduleTimePast;

  /// Error toast when scheduling an email fails
  ///
  /// In en, this message translates to:
  /// **'Failed to schedule email'**
  String get composeScheduleFailed;

  /// Empty-state message when there are no emails queued for future delivery
  ///
  /// In en, this message translates to:
  /// **'No scheduled emails'**
  String get scheduledEmpty;

  /// Label showing when a scheduled email will be delivered, e.g. 'Sends Jul 3, 2:30 PM'
  ///
  /// In en, this message translates to:
  /// **'Sends {time}'**
  String scheduledSendsAt(String time);

  /// Tooltip/label on the action that cancels a scheduled email
  ///
  /// In en, this message translates to:
  /// **'Cancel send'**
  String get scheduledCancel;

  /// Error toast when cancelling a scheduled email fails
  ///
  /// In en, this message translates to:
  /// **'Failed to cancel scheduled email'**
  String get scheduledCancelFailed;

  /// Status chip on a scheduled email the scheduling service has not acknowledged yet
  ///
  /// In en, this message translates to:
  /// **'Awaiting confirmation'**
  String get scheduledStatusPending;

  /// Status chip on a scheduled email the scheduling service has accepted and queued
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get scheduledStatusScheduled;

  /// Status chip on a scheduled email already delivered to some recipients but not all yet
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get scheduledStatusSending;

  /// Status chip on a scheduled email whose send time has passed without it being sent
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get scheduledStatusOverdue;

  /// Status chip on a scheduled email whose delivery failed
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get scheduledStatusFailed;

  /// Status chip on a scheduled email the DVM rejected as invalid
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get scheduledStatusError;

  /// Empty-state message when there are no drafts
  ///
  /// In en, this message translates to:
  /// **'No drafts'**
  String get draftsEmpty;

  /// Shown in a draft row in place of the recipient when the draft has none yet
  ///
  /// In en, this message translates to:
  /// **'No recipients'**
  String get draftsNoRecipients;

  /// Error toast when deleting a draft fails
  ///
  /// In en, this message translates to:
  /// **'Failed to delete draft'**
  String get draftsDeleteFailed;

  /// Error toast when a draft cannot be loaded into the composer
  ///
  /// In en, this message translates to:
  /// **'Failed to open draft'**
  String get draftOpenFailed;

  /// Error toast when the email being written cannot be saved as a draft
  ///
  /// In en, this message translates to:
  /// **'Failed to save draft'**
  String get draftSaveFailed;

  /// Tooltip on the composer button that throws the email being written away
  ///
  /// In en, this message translates to:
  /// **'Discard draft'**
  String get composeDiscardDraft;

  /// Title of the dialog confirming that the email being written is thrown away
  ///
  /// In en, this message translates to:
  /// **'Discard this draft?'**
  String get composeDiscardDraftTitle;

  /// Body of the dialog confirming that the email being written is thrown away
  ///
  /// In en, this message translates to:
  /// **'It will be deleted from all your devices.'**
  String get composeDiscardDraftMessage;

  /// Error toast when the user's profile metadata can't be loaded
  ///
  /// In en, this message translates to:
  /// **'Failed to load profile data'**
  String get profileLoadFailed;

  /// Native file picker dialog title for selecting a new profile picture
  ///
  /// In en, this message translates to:
  /// **'Select profile picture'**
  String get profileSelectPicture;

  /// Error toast when an exception is thrown during profile picture upload
  ///
  /// In en, this message translates to:
  /// **'An error occurred during upload'**
  String get profileUploadError;

  /// Error toast when saving the profile metadata event fails
  ///
  /// In en, this message translates to:
  /// **'Failed to update profile'**
  String get profileUpdateFailed;

  /// Error toast when submitting the registration form with an empty display name
  ///
  /// In en, this message translates to:
  /// **'Please enter a username'**
  String get authEnterUsername;

  /// Error toast when saving a new identity to private settings fails
  ///
  /// In en, this message translates to:
  /// **'Failed to create identity: {error}'**
  String createIdentityFailed(String error);

  /// Relative date label shown in the email list for emails received the day before today
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get dateYesterday;

  /// Heading shown on the 404 page when go_router cannot resolve the requested URL
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get notFoundTitle;

  /// Button label on the 404 page that returns the user to the inbox
  ///
  /// In en, this message translates to:
  /// **'Back to inbox'**
  String get notFoundBackToInbox;

  /// Heading of the screen shown when the app bootstrap throws before the first frame
  ///
  /// In en, this message translates to:
  /// **'Nmail couldn\'t start'**
  String get startupErrorTitle;

  /// Body of the startup error screen, asking the user to send the error details
  ///
  /// In en, this message translates to:
  /// **'Loading the local data failed. Copy the details below and report them on GitHub so the problem can be fixed.'**
  String get startupErrorBody;

  /// Extra line on the startup error screen, web only, listing what usually blocks local storage in a browser
  ///
  /// In en, this message translates to:
  /// **'Blocked site storage, a private window, or a browser extension are the usual causes. Try reloading the page, or allow this site to store data.'**
  String get startupErrorWebHint;

  /// Label above the box holding the startup error message and its stack trace
  ///
  /// In en, this message translates to:
  /// **'Error details'**
  String get startupErrorDetails;

  /// Button on the startup error screen that copies the error and stack trace to the clipboard
  ///
  /// In en, this message translates to:
  /// **'Copy details'**
  String get startupErrorCopyDetails;

  /// Button on the startup error screen that opens a prefilled GitHub issue
  ///
  /// In en, this message translates to:
  /// **'Report on GitHub'**
  String get startupErrorReport;

  /// Name of the bundled animated background preset with light and dark variants
  ///
  /// In en, this message translates to:
  /// **'Animated Waves'**
  String get backgroundPresetAnimatedWaves;

  /// Name of the bundled gradient background preset with light and dark variants
  ///
  /// In en, this message translates to:
  /// **'Soft Gradient'**
  String get backgroundPresetSoftGradient;

  /// Name of the bundled image background preset with light and dark variants
  ///
  /// In en, this message translates to:
  /// **'Bloom Image'**
  String get backgroundPresetBloomImage;

  /// Status line shown under the spinner while the app sweeps every relay for the account's kind 10002
  ///
  /// In en, this message translates to:
  /// **'Looking for your relay list...'**
  String get relaySetupSearching;

  /// Heading shown when the search found nothing because the device is offline or every relay is down
  ///
  /// In en, this message translates to:
  /// **'No relay could be reached'**
  String get relaySetupUnreachableTitle;

  /// Explains that an empty result means nothing while no relay answered
  ///
  /// In en, this message translates to:
  /// **'We can\'t tell whether your relay list exists until at least one relay answers. Check your connection and try again.'**
  String get relaySetupUnreachableDescription;

  /// Button that restarts the relay list search after a connection failure
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get relaySetupRetry;

  /// Heading shown when relays answered but this account has no NIP-65 list on them
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find your relay list'**
  String get relaySetupMissingTitle;

  /// Explains what a NIP-65 relay list is for and the two ways out of this screen
  ///
  /// In en, this message translates to:
  /// **'Your relay list tells apps where your account lives. If you have one, tell us where to look. If you don\'t, you can create one now.'**
  String get relaySetupMissingDescription;

  /// Label of the field where the user types a relay, a NIP-05 identifier or an nprofile
  ///
  /// In en, this message translates to:
  /// **'Where should we look?'**
  String get relaySetupHintLabel;

  /// Helper text clarifying that the hint may point at any account, not only the user's own
  ///
  /// In en, this message translates to:
  /// **'A relay, a Nostr address, or an nprofile. It can be someone else\'s.'**
  String get relaySetupHintHelper;

  /// Placeholder text of the hint field
  ///
  /// In en, this message translates to:
  /// **'wss://relay.example.com'**
  String get relaySetupHintHint;

  /// Validation error shown when the hint field is left empty
  ///
  /// In en, this message translates to:
  /// **'Enter a relay, a Nostr address, or an nprofile'**
  String get relaySetupHintErrorEmpty;

  /// Validation error shown when the user pastes an npub, which contains no relay hint
  ///
  /// In en, this message translates to:
  /// **'An npub carries no relay. Use an nprofile, a Nostr address, or a relay URL.'**
  String get relaySetupHintErrorNpub;

  /// Validation error shown when the hint matches none of the accepted formats
  ///
  /// In en, this message translates to:
  /// **'This isn\'t a relay, a Nostr address, or an nprofile'**
  String get relaySetupHintErrorMalformed;

  /// Button that searches for the relay list using the hint the user typed
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get relaySetupSearch;

  /// Error shown when the hinted relays answered but hold no kind 10002 for this account
  ///
  /// In en, this message translates to:
  /// **'No relay list there for your account'**
  String get relaySetupHintNotFound;

  /// Error shown when none of the hinted relays could be connected to
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach that relay'**
  String get relaySetupHintUnreachable;

  /// Error shown when the NIP-05 resolved but its nostr.json lists no relays
  ///
  /// In en, this message translates to:
  /// **'That Nostr address names no relay'**
  String get relaySetupHintNip05NotFound;

  /// Error shown when the NIP-05 .well-known/nostr.json could not be fetched
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t resolve that Nostr address'**
  String get relaySetupHintNip05Unreachable;

  /// Heading of the preview shown after the hint located the account's relay list
  ///
  /// In en, this message translates to:
  /// **'Relay list found'**
  String get relaySetupFoundTitle;

  /// Number of relays in the relay list found through the hint
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 relay} other{{count} relays}}'**
  String relaySetupFoundCount(int count);

  /// Button that adopts the relay list found through the hint and finishes the login
  ///
  /// In en, this message translates to:
  /// **'Use this list'**
  String get relaySetupUseFoundList;

  /// Button that discards the found list and returns to the hint field
  ///
  /// In en, this message translates to:
  /// **'Search somewhere else'**
  String get relaySetupSearchAgain;

  /// Separator between searching for an existing relay list and creating a new one
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get relaySetupOr;

  /// Button that publishes a fresh NIP-65 list built from the recommended relays
  ///
  /// In en, this message translates to:
  /// **'Create a new relay list'**
  String get relaySetupCreate;

  /// Caption under the create button, reassuring that the new relay list can be edited later
  ///
  /// In en, this message translates to:
  /// **'You can change it anytime in Settings.'**
  String get relaySetupCreateDescription;

  /// Sidebar section heading and settings tab listing the user's own folders
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get mailboxFolders;

  /// Sidebar section heading, settings tab, and action that opens the tag picker for emails
  ///
  /// In en, this message translates to:
  /// **'Labels'**
  String get mailboxTags;

  /// Button and dialog title to create a user folder
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get mailboxNewFolder;

  /// Button and dialog title to create a user tag
  ///
  /// In en, this message translates to:
  /// **'New label'**
  String get mailboxNewTag;

  /// Dialog title when editing a user folder
  ///
  /// In en, this message translates to:
  /// **'Edit folder'**
  String get mailboxEditFolder;

  /// Dialog title when editing a user tag
  ///
  /// In en, this message translates to:
  /// **'Edit label'**
  String get mailboxEditTag;

  /// Menu entry to edit a user folder or tag
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get mailboxEdit;

  /// Label of the name field of a folder or tag
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get mailboxName;

  /// Error under the name field when another folder or tag has that name
  ///
  /// In en, this message translates to:
  /// **'This name is already taken'**
  String get mailboxNameTaken;

  /// Heading of the color choices of a folder or tag
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get mailboxColor;

  /// The color choice derived from the folder or tag itself
  ///
  /// In en, this message translates to:
  /// **'Automatic color'**
  String get mailboxColorAuto;

  /// Name of a suggested color, shown on hover and read by screen readers
  ///
  /// In en, this message translates to:
  /// **'{color, select, red{Red} pink{Pink} orange{Orange} yellow{Yellow} green{Green} darkGreen{Dark green} lightBlue{Light blue} cyan{Cyan} blue{Blue} lavender{Lavender} purple{Purple} gray{Gray} brown{Brown} other{Color}}'**
  String colorName(String color);

  /// Opens the dialog to pick any color for a folder or tag, its title, and the screen reader label of the swatch holding that color
  ///
  /// In en, this message translates to:
  /// **'Custom color'**
  String get mailboxColorCustom;

  /// Screen reader label of the slider that picks the hue of a custom color
  ///
  /// In en, this message translates to:
  /// **'Hue'**
  String get mailboxColorHue;

  /// Label of the field that takes a custom color as six hexadecimal digits
  ///
  /// In en, this message translates to:
  /// **'Hex code'**
  String get mailboxColorHex;

  /// Heading of the conditions that file emails into a folder or tag automatically
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get mailboxRules;

  /// Explains that folder conditions combine with AND
  ///
  /// In en, this message translates to:
  /// **'Emails that meet every filled-in condition land in this folder.'**
  String get mailboxRulesFolderHelp;

  /// Explains that tag conditions combine with AND
  ///
  /// In en, this message translates to:
  /// **'Emails that meet every filled-in condition get this label.'**
  String get mailboxRulesTagHelp;

  /// Label of the sender condition field
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get mailboxRuleFrom;

  /// Example values in the sender condition field
  ///
  /// In en, this message translates to:
  /// **'github.com, alice@example.com'**
  String get mailboxRuleFromHint;

  /// Helper under a condition field that takes several values
  ///
  /// In en, this message translates to:
  /// **'Separate several values with commas'**
  String get mailboxRuleListHelper;

  /// Label of the subject condition field
  ///
  /// In en, this message translates to:
  /// **'Subject contains'**
  String get mailboxRuleSubject;

  /// Label of the attachment condition
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get mailboxRuleAttachment;

  /// Attachment condition: no constraint
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get mailboxRuleAnyAttachment;

  /// Attachment condition: must have attachments
  ///
  /// In en, this message translates to:
  /// **'With'**
  String get mailboxRuleWithAttachment;

  /// Attachment condition: must have none
  ///
  /// In en, this message translates to:
  /// **'Without'**
  String get mailboxRuleWithoutAttachment;

  /// Summary of a sender condition, values joined with commas
  ///
  /// In en, this message translates to:
  /// **'From {values}'**
  String mailboxRuleSummaryFrom(String values);

  /// Summary of a subject condition, values joined with commas
  ///
  /// In en, this message translates to:
  /// **'Subject contains {values}'**
  String mailboxRuleSummarySubject(String values);

  /// Summary of the with-attachments condition
  ///
  /// In en, this message translates to:
  /// **'With attachments'**
  String get mailboxRuleSummaryWithAttachment;

  /// Summary of the without-attachments condition
  ///
  /// In en, this message translates to:
  /// **'Without attachments'**
  String get mailboxRuleSummaryWithoutAttachment;

  /// Error when a folder or tag could not be saved
  ///
  /// In en, this message translates to:
  /// **'Could not save. Try again.'**
  String get mailboxSaveFailed;

  /// Title of the dialog confirming the deletion of a folder or tag
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?'**
  String mailboxDeleteTitle(String name);

  /// What deleting a folder does to the emails it holds
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{The folder is empty.} one{Its email goes back to Inbox or Sent.} other{Its {count} emails go back to Inbox or Sent.}}'**
  String mailboxDeleteFolderMessage(int count);

  /// What deleting a tag does to the emails it holds
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No email has this label.} one{The label comes off 1 email.} other{The label comes off {count} emails.}}'**
  String mailboxDeleteTagMessage(int count);

  /// Action and dialog title to move emails to another folder
  ///
  /// In en, this message translates to:
  /// **'Move to'**
  String get mailboxMoveTo;

  /// Button that applies the tag changes
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get mailboxApply;

  /// Under a tag the email holds through a rule, which cannot be taken off by hand
  ///
  /// In en, this message translates to:
  /// **'Applied by a rule'**
  String get mailboxAppliedByRule;

  /// Empty state of the folders settings tab
  ///
  /// In en, this message translates to:
  /// **'Create a folder to file emails by hand or with a rule.'**
  String get mailboxNoFolders;

  /// Empty state of the tags settings tab and of the tag picker
  ///
  /// In en, this message translates to:
  /// **'Create a label to mark emails by hand or with a rule.'**
  String get mailboxNoTags;

  /// Tooltip of the button that takes a tag off an email
  ///
  /// In en, this message translates to:
  /// **'Remove {name}'**
  String mailboxRemoveTag(String name);

  /// Empty state of a user folder
  ///
  /// In en, this message translates to:
  /// **'This folder is empty'**
  String get mailboxEmptyFolder;

  /// Empty state of a user tag listing
  ///
  /// In en, this message translates to:
  /// **'No email has this label'**
  String get mailboxEmptyTag;

  /// Settings page and entry to manage folders and tags
  ///
  /// In en, this message translates to:
  /// **'Folders and labels'**
  String get mailboxSettingsTitle;

  /// Screen reader label of a sidebar unread count
  ///
  /// In en, this message translates to:
  /// **'{count} unread'**
  String mailboxUnreadCount(int count);

  /// Senders waiting to be accepted or refused: banner text at the top of Requests, and screen reader label of the sidebar count on Requests
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} sender waiting} other{{count} senders waiting}}'**
  String mailboxPendingSenders(int count);

  /// Menu action that accepts the sender of an email in Requests: all their emails move to the Inbox
  ///
  /// In en, this message translates to:
  /// **'Accept sender'**
  String get senderAccept;

  /// Action that blocks the sender of an email: all their emails move to Spam
  ///
  /// In en, this message translates to:
  /// **'Block sender'**
  String get senderBlock;

  /// Action on an email in Spam that unblocks its sender: all their emails move to the Inbox
  ///
  /// In en, this message translates to:
  /// **'Unblock sender'**
  String get senderUnblock;

  /// Toast title when accepting, refusing, blocking or unblocking a sender fails
  ///
  /// In en, this message translates to:
  /// **'Could not update the sender'**
  String get senderVerdictFailed;

  /// Button above an email opened from Requests that accepts its sender: their emails move to the Inbox
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get requestsAccept;

  /// Button above an email opened from Requests that blocks its sender: all their emails move to Spam
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get requestsBlock;

  /// Under a sender in Requests: how many emails they sent
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} email} other{{count} emails}}'**
  String requestsEmailCount(int count);

  /// Banner action in Requests, and its confirm button, that accepts every waiting sender
  ///
  /// In en, this message translates to:
  /// **'Accept all'**
  String get requestsAcceptAll;

  /// Title of the dialog confirming that every sender in Requests is accepted
  ///
  /// In en, this message translates to:
  /// **'Accept all senders?'**
  String get requestsAcceptAllTitle;

  /// Body of the dialog confirming that every sender in Requests is accepted. Plural-aware on `count`, the number of senders.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{The sender in Requests will be accepted and their emails moved to your Inbox.} other{All {count} senders in Requests will be accepted and their emails moved to your Inbox.}}'**
  String requestsAcceptAllMessage(int count);

  /// Banner above an email opened from Requests, next to the Refuse and Accept buttons
  ///
  /// In en, this message translates to:
  /// **'Accept this sender to get their emails in your Inbox.'**
  String get emailRequestBanner;

  /// Banner above an email opened from Spam, next to the Unblock sender button
  ///
  /// In en, this message translates to:
  /// **'You blocked this sender.'**
  String get emailBlockedBanner;

  /// Inbox banner while senders wait in Requests for a verdict. Plural-aware on `count`, the number of senders.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} new sender is waiting in Requests} other{{count} new senders are waiting in Requests}}'**
  String pendingSendersBannerMessage(int count);

  /// Inbox banner action that opens Requests
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get pendingSendersBannerReview;

  /// About page row shown when a newer Nmail release exists
  ///
  /// In en, this message translates to:
  /// **'Version {version} available'**
  String settingsUpdateAvailable(String version);

  /// Button that opens the store or download page of the newer release
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get settingsUpdateInstall;

  /// Button that reloads the web app to pick up the newer release
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get settingsUpdateReload;

  /// Tooltip on the desktop settings icon when a newer release exists
  ///
  /// In en, this message translates to:
  /// **'Settings, update available'**
  String get leftRailSettingsUpdateAvailable;

  /// Tooltip on the mobile hamburger menu when a newer release exists
  ///
  /// In en, this message translates to:
  /// **'Menu, update available'**
  String get inboxMenuUpdateAvailable;

  /// Settings row and page title for exporting and restoring a backup file
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get settingsBackup;

  /// Paragraph at the top of the backup page saying what a backup holds
  ///
  /// In en, this message translates to:
  /// **'A backup is a file with your emails, folders, drafts, settings and contacts. Your emails stay encrypted in it: only your key can open them. Store it somewhere safe to get your mail back if a server loses it.'**
  String get backupIntro;

  /// Backup page row that exports a backup file
  ///
  /// In en, this message translates to:
  /// **'Export a backup'**
  String get backupExport;

  /// Subtitle of the export backup row
  ///
  /// In en, this message translates to:
  /// **'Save your whole mailbox to a file'**
  String get backupExportSubtitle;

  /// Backup page row that restores a backup file, also the file picker title
  ///
  /// In en, this message translates to:
  /// **'Restore a backup'**
  String get backupRestore;

  /// Subtitle of the restore backup row
  ///
  /// In en, this message translates to:
  /// **'Bring back the emails of a backup of this account'**
  String get backupRestoreSubtitle;

  /// Toast shown on Android after the backup was saved to Downloads, includes the saved path
  ///
  /// In en, this message translates to:
  /// **'Backup saved: {path}'**
  String backupExportSaved(String path);

  /// Shown after an export when the content of some large emails could not be read nor downloaded
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 large email could not be included: its content is unavailable} other{{count} large emails could not be included: their content is unavailable}}'**
  String backupExportMissingBlobs(int count);

  /// Error toast shown when exporting the backup fails
  ///
  /// In en, this message translates to:
  /// **'Failed to export the backup: {error}'**
  String backupExportFailed(String error);

  /// Toast shown once a backup was restored
  ///
  /// In en, this message translates to:
  /// **'Backup restored'**
  String get backupRestored;

  /// Shown under the restored toast when invalid events or files of the backup were skipped
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 invalid item was skipped} other{{count} invalid items were skipped}}'**
  String backupRestoreRejected(int count);

  /// Error toast shown when the picked backup belongs to another account than the active one
  ///
  /// In en, this message translates to:
  /// **'This backup belongs to another account. Switch to that account, then restore it.'**
  String get backupRestoreWrongAccount;

  /// Error toast shown when the picked file is not an Nmail backup
  ///
  /// In en, this message translates to:
  /// **'This file is not an Nmail backup'**
  String get backupRestoreInvalidFile;

  /// Error toast shown when restoring the backup fails
  ///
  /// In en, this message translates to:
  /// **'Failed to restore the backup: {error}'**
  String backupRestoreFailed(String error);

  /// Backup page section header above the mbox export row
  ///
  /// In en, this message translates to:
  /// **'Other mail apps'**
  String get backupMailTitle;

  /// Line under the section header saying what the mbox export is
  ///
  /// In en, this message translates to:
  /// **'An mbox file per folder, which Thunderbird, Apple Mail and most mail apps can import. Your emails are not encrypted in it.'**
  String get backupMailDescription;

  /// Backup page row that exports the emails as mbox files
  ///
  /// In en, this message translates to:
  /// **'Export emails'**
  String get backupExportMail;

  /// Toast shown on Android after the mbox export was saved to Downloads, includes the saved path
  ///
  /// In en, this message translates to:
  /// **'Emails exported: {path}'**
  String backupExportMailSaved(String path);

  /// Shown after an mbox export when the content of some emails could not be read nor downloaded
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 email could not be included: its content is unavailable} other{{count} emails could not be included: their content is unavailable}}'**
  String backupExportMailMissing(int count);

  /// Error toast shown when the mbox export fails
  ///
  /// In en, this message translates to:
  /// **'Failed to export the emails: {error}'**
  String backupExportMailFailed(String error);

  /// Settings row and page title showing how much space the app takes on this device
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get settingsStorage;

  /// Paragraph at the top of the storage page saying why the app keeps data on the device
  ///
  /// In en, this message translates to:
  /// **'Nmail keeps your emails and the Nostr events that brought them on this device, so it works offline and can rebuild your mailbox without the network.'**
  String get storageIntro;

  /// Storage page section header above the space each kind of data takes
  ///
  /// In en, this message translates to:
  /// **'On this device'**
  String get storageOnDevice;

  /// Storage page row for the mail database
  ///
  /// In en, this message translates to:
  /// **'Emails'**
  String get storageMail;

  /// Subtitle of the emails row of the storage page
  ///
  /// In en, this message translates to:
  /// **'Your decrypted emails, ready to read'**
  String get storageMailSubtitle;

  /// Storage page row for the cache of raw Nostr events
  ///
  /// In en, this message translates to:
  /// **'Nostr events'**
  String get storageNostrEvents;

  /// Subtitle of the Nostr events row of the storage page
  ///
  /// In en, this message translates to:
  /// **'The events received from your relays, as they came'**
  String get storageNostrEventsSubtitle;

  /// Storage page row for the encrypted bodies of large emails, which stay on the device. Opens the automatic download settings
  ///
  /// In en, this message translates to:
  /// **'Large emails'**
  String get storageLargeEmails;

  /// Subtitle of the large emails row of the storage page
  ///
  /// In en, this message translates to:
  /// **'Too heavy for a Nostr event, kept encrypted'**
  String get storageLargeEmailsSubtitle;

  /// Storage page row for the attachments copied out of emails, which freeing up space removes
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get storageAttachments;

  /// Subtitle of the attachments row of the storage page
  ///
  /// In en, this message translates to:
  /// **'Copies taken out of your emails, made again when needed'**
  String get storageAttachmentsSubtitle;

  /// Storage page section header above the free up space row
  ///
  /// In en, this message translates to:
  /// **'Clean up'**
  String get storageCleanUp;

  /// Line under the clean up header saying what freeing up space removes
  ///
  /// In en, this message translates to:
  /// **'Removes the copies of attachments: Nmail makes them again from their email when you open them. Also compacts the databases. Your emails stay on this device.'**
  String get storageCleanUpDescription;

  /// Storage page row that removes extracted attachments and compacts the databases
  ///
  /// In en, this message translates to:
  /// **'Free up space'**
  String get storageFreeSpace;

  /// Subtitle of the free up space row, with the space it would free up
  ///
  /// In en, this message translates to:
  /// **'{size} to free up without losing anything'**
  String storageFreeSpaceSubtitle(String size);

  /// Subtitle of the free up space row when there is nothing to free up
  ///
  /// In en, this message translates to:
  /// **'Nothing to free up for now'**
  String get storageNothingToFree;

  /// Error toast shown when freeing up space fails
  ///
  /// In en, this message translates to:
  /// **'Failed to free up space: {error}'**
  String storageFreeSpaceFailed(String error);

  /// Shown in place of the subject of an email whose content was held back by the automatic download limit and whose subject is unknown, in the list, the email view and notifications
  ///
  /// In en, this message translates to:
  /// **'Email not downloaded'**
  String get emailNotDownloaded;

  /// List preview of an email held back by the automatic download limit whose subject is known. size is already formatted, e.g. 4.2 MB
  ///
  /// In en, this message translates to:
  /// **'Email not downloaded ({size})'**
  String emailNotDownloadedSized(String size);

  /// Explanation in the email view of an email whose content was not downloaded automatically
  ///
  /// In en, this message translates to:
  /// **'This email is larger than the automatic download limit for its sender.'**
  String get emailNotDownloadedDescription;

  /// Button downloading the content of an email held back by the automatic download limit. size is already formatted, e.g. 4.2 MB
  ///
  /// In en, this message translates to:
  /// **'Download ({size})'**
  String emailDownloadSized(String size);

  /// Error toast when the content of an email held back cannot be downloaded
  ///
  /// In en, this message translates to:
  /// **'Could not download this email'**
  String get emailDownloadFailed;

  /// Settings section header for the size limits under which emails are downloaded automatically
  ///
  /// In en, this message translates to:
  /// **'Automatic download'**
  String get settingsAutoDownload;

  /// Description under the automatic download section header
  ///
  /// In en, this message translates to:
  /// **'An email over the chosen size waits until you download it. From blocked senders, only small emails are downloaded.'**
  String get settingsAutoDownloadDescription;

  /// Settings tile title: automatic download limit for senders the user accepted
  ///
  /// In en, this message translates to:
  /// **'Accepted senders'**
  String get settingsAutoDownloadAccepted;

  /// Settings tile title: automatic download limit for senders the user has neither accepted nor blocked, whose emails land in Requests. Name the folder as folderRequests does
  ///
  /// In en, this message translates to:
  /// **'Senders in Requests'**
  String get settingsAutoDownloadOthers;

  /// Automatic download limit choice: only emails small enough to travel inside the Nostr event (under 32 KB) arrive; those stored on Blossom are never downloaded automatically
  ///
  /// In en, this message translates to:
  /// **'Small emails only'**
  String get settingsAutoDownloadSmallOnly;

  /// Automatic download limit choice: emails are downloaded whatever their size
  ///
  /// In en, this message translates to:
  /// **'Always'**
  String get settingsAutoDownloadAlways;

  /// Automatic download limit choice: emails are downloaded up to this size. size is already formatted, e.g. 1 MB
  ///
  /// In en, this message translates to:
  /// **'Up to {size}'**
  String settingsAutoDownloadUpTo(String size);

  /// Tooltip and screen reader label of the button that appears while requests wait for the user's external signer (browser extension, signer app or remote signer)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} request waiting for your signer} other{{count} requests waiting for your signer}}'**
  String signerRequestsWaiting(int count);

  /// Title of the menu listing the requests that wait for the user's external signer
  ///
  /// In en, this message translates to:
  /// **'Waiting for your signer'**
  String get signerRequestsTitle;

  /// Line under the title of that menu: where to approve the requests. kind is the account's signer: browserExtension (NIP-07), signerApp (NIP-55, e.g. Amber), bunker (NIP-46 remote signer) or another
  ///
  /// In en, this message translates to:
  /// **'{kind, select, browserExtension{Approve in your browser extension.} signerApp{Approve in your signer app.} bunker{Approve in your remote signer.} other{Approve in your signer.}}'**
  String signerRequestsHint(String kind);

  /// Row of that menu: events waiting to be signed
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} signature} other{{count} signatures}}'**
  String signerRequestsSign(int count);

  /// Row of that menu: messages waiting to be encrypted
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} encryption} other{{count} encryptions}}'**
  String signerRequestsEncrypt(int count);

  /// Row of that menu: messages waiting to be decrypted
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} decryption} other{{count} decryptions}}'**
  String signerRequestsDecrypt(int count);

  /// Row of that menu: requests that set up or check the connection to the signer
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} connection request} other{{count} connection requests}}'**
  String signerRequestsConnect(int count);

  /// Web only: left rail tooltip and drawer entry that open the dialog listing where to download the native apps
  ///
  /// In en, this message translates to:
  /// **'Get the app'**
  String get getTheApp;

  /// Main button of the get the app dialog, for the device the browser runs on
  ///
  /// In en, this message translates to:
  /// **'Download for {platform}'**
  String getAppDownloadFor(String platform);

  /// Title of the get the app dialog
  ///
  /// In en, this message translates to:
  /// **'Nmail on all your devices'**
  String get getAppTitle;

  /// Line under that title: the same Nostr account works on every device
  ///
  /// In en, this message translates to:
  /// **'Log in with the same account to find all your mail.'**
  String get getAppBody;

  /// Main button of the get the app dialog on Android: opens the Zapstore page of Nmail
  ///
  /// In en, this message translates to:
  /// **'Install with Zapstore'**
  String get getAppInstallZapstore;

  /// Link under that button: downloads the Android APK file directly
  ///
  /// In en, this message translates to:
  /// **'Download the APK'**
  String get getAppDownloadApk;

  /// Footer link of the get the app dialog to the GitHub release page
  ///
  /// In en, this message translates to:
  /// **'All downloads on GitHub'**
  String get getAppAllDownloads;

  /// macOS menu bar, Nmail menu: opens the About window. Use the wording of Apple apps for every menu* key
  ///
  /// In en, this message translates to:
  /// **'About Nmail'**
  String get menuAbout;

  /// macOS menu bar, Nmail menu: hides the windows of Nmail
  ///
  /// In en, this message translates to:
  /// **'Hide Nmail'**
  String get menuHide;

  /// macOS menu bar, Nmail menu: hides the other apps
  ///
  /// In en, this message translates to:
  /// **'Hide Others'**
  String get menuHideOthers;

  /// macOS menu bar, Nmail menu: shows the hidden apps again
  ///
  /// In en, this message translates to:
  /// **'Show All'**
  String get menuShowAll;

  /// macOS menu bar, Nmail menu: quits Nmail
  ///
  /// In en, this message translates to:
  /// **'Quit Nmail'**
  String get menuQuit;

  /// Title of the Edit menu in the macOS menu bar
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get menuEdit;

  /// macOS menu bar, Edit menu: does again what Undo reverted
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get menuRedo;

  /// Title of the View menu in the macOS menu bar, which holds Enter Full Screen
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get menuView;

  /// Title of the Window menu in the macOS menu bar
  ///
  /// In en, this message translates to:
  /// **'Window'**
  String get menuWindow;

  /// macOS menu bar, Window menu: minimizes the window to the Dock
  ///
  /// In en, this message translates to:
  /// **'Minimize'**
  String get menuMinimize;

  /// macOS menu bar, Window menu: toggles the window between its size and the largest one
  ///
  /// In en, this message translates to:
  /// **'Zoom'**
  String get menuZoom;

  /// macOS menu bar, Window menu: brings all the windows of Nmail in front of those of other apps
  ///
  /// In en, this message translates to:
  /// **'Bring All to Front'**
  String get menuBringAllToFront;

  /// Title of the Help menu in the macOS menu bar
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get menuHelp;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fi',
    'fr',
    'it',
    'ja',
    'pt',
    'ru',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
