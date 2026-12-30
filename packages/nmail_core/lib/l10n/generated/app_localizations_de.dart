// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get actionCancel => 'Abbrechen';

  @override
  String get actionSave => 'Speichern';

  @override
  String get actionDelete => 'Löschen';

  @override
  String get actionAdd => 'Hinzufügen';

  @override
  String get actionClear => 'Löschen';

  @override
  String get actionContinue => 'Weiter';

  @override
  String get actionCopy => 'Kopieren';

  @override
  String get actionOpen => 'Öffnen';

  @override
  String get actionReset => 'Zurücksetzen';

  @override
  String get actionUndo => 'Rückgängig';

  @override
  String get actionRemove => 'Entfernen';

  @override
  String get actionRename => 'Umbenennen';

  @override
  String get actionDiscard => 'Verwerfen';

  @override
  String get actionKeepEditing => 'Weiter bearbeiten';

  @override
  String get actionFinish => 'Fertig';

  @override
  String get discardChangesTitle => 'Änderungen verwerfen?';

  @override
  String get discardChangesMessage =>
      'Du hast nicht gespeicherte Änderungen. Wenn du jetzt gehst, gehen sie verloren.';

  @override
  String get stateLoadingEllipsis => 'Lädt...';

  @override
  String get stateResetting => 'Wird zurückgesetzt...';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsAppearance => 'Darstellung';

  @override
  String get settingsBackground => 'Hintergrund';

  @override
  String get settingsDynamicTheme => 'Dynamisches Design';

  @override
  String get settingsDynamicThemeSubtitle =>
      'Farben aus dem Hintergrundbild erzeugen';

  @override
  String get settingsThemeColor => 'Designfarbe';

  @override
  String get settingsPaletteStyle => 'Palettenstil';

  @override
  String settingsPaletteStyleName(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'tonalSpot': 'Tonal',
      'fidelity': 'Originalgetreu',
      'monochrome': 'Monochrom',
      'neutral': 'Neutral',
      'vibrant': 'Lebhaft',
      'expressive': 'Ausdrucksstark',
      'content': 'Inhalt',
      'rainbow': 'Regenbogen',
      'fruitSalad': 'Obstsalat',
      'other': 'Tonal',
    });
    return '$_temp0';
  }

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageSystem => 'Systemsprache';

  @override
  String get settingsLanguageDialogTitle => 'Sprache wählen';

  @override
  String get settingsNotifications => 'Benachrichtigungen';

  @override
  String get settingsMessages => 'Nachrichten';

  @override
  String get settingsEnableNotifications => 'Benachrichtigungen aktivieren';

  @override
  String get settingsEnableNotificationsSubtitle =>
      'Werde benachrichtigt, wenn eine neue E-Mail eintrifft.';

  @override
  String get notificationChannelName => 'E-Mails';

  @override
  String get notificationChannelDescription =>
      'Benachrichtigungen über neue E-Mails';

  @override
  String get notificationNewEmail => 'Neue E-Mail';

  @override
  String get settingsUnifiedPushDistributorMissingTitle =>
      'Push-Benachrichtigungen nicht verfügbar';

  @override
  String get settingsUnifiedPushDistributorMissingSubtitle =>
      'Installiere einen UnifiedPush-Distributor wie Sunup, um Benachrichtigungen im Hintergrund zu empfangen.';

  @override
  String get settingsUnifiedPushDistributorInstallSunup => 'Sunup installieren';

  @override
  String get settingsAlwaysLoadImages => 'Bilder immer laden';

  @override
  String get settingsAlwaysLoadImagesSubtitle =>
      'Bilder werden standardmäßig aus Datenschutzgründen blockiert';

  @override
  String get settingsScreenSecurity => 'Bildschirmschutz';

  @override
  String get settingsScreenSecuritySubtitle =>
      'Blockiert Screenshots und verbirgt Inhalte in den letzten Apps';

  @override
  String get settingsPreferNostr => 'Über Nostr empfangen';

  @override
  String get settingsPreferNostrSubtitle =>
      'Wenn aus, gehen E-Mails an deine NIP-05-Adressen über SMTP';

  @override
  String get settingsPreferNostrSaveFailed =>
      'Speichern fehlgeschlagen. Versuch es noch einmal.';

  @override
  String get settingsIdentities => 'Identitäten';

  @override
  String get settingsEmailSignatureDefault => 'Gesendet mit Nmail';

  @override
  String get signaturesTitle => 'Signaturen';

  @override
  String get signaturesListHeader => 'Deine Signaturen';

  @override
  String signaturesEmptyDescription(String text) {
    return 'Bis du eine erstellst, enden E-Mails mit \"$text\".';
  }

  @override
  String get signaturesLegacyName => 'Signatur';

  @override
  String get signaturesNew => 'Neue Signatur';

  @override
  String get signaturesEdit => 'Signatur bearbeiten';

  @override
  String get signaturesDefaultHeader => 'Standard';

  @override
  String get signaturesDefaultDescription =>
      'Für Adressen ohne eigene Auswahl.';

  @override
  String get signatureUseNew => 'Neue E-Mails';

  @override
  String get signatureUseReply => 'Antworten und Weiterleitungen';

  @override
  String get signatureNone => 'Keine Signatur';

  @override
  String signatureInheritDefault(String name) {
    return 'Standard ($name)';
  }

  @override
  String get signatureName => 'Name';

  @override
  String get signatureNameHint => 'Zum Beispiel: Arbeit, Privat';

  @override
  String get signatureNameTaken => 'Eine andere Signatur hat diesen Namen';

  @override
  String get signatureContent => 'Inhalt';

  @override
  String get signatureContentHint => 'Dein Name, deine Position, Links...';

  @override
  String get signatureAddImage => 'Bild hinzufügen';

  @override
  String get signatureImageFailed =>
      'Das Bild konnte nicht hinzugefügt werden.';

  @override
  String get signatureSaveFailed =>
      'Speichern fehlgeschlagen. Versuch es noch einmal.';

  @override
  String signatureDeleteTitle(String name) {
    return '\"$name\" löschen?';
  }

  @override
  String get signatureDeleteMessage =>
      'Adressen, die sie verwenden, senden ohne Signatur.';

  @override
  String get composeSignatureImagesFailed =>
      'Die Bilder der Signatur konnten nicht geladen werden. Die E-Mail wird ohne sie gesendet.';

  @override
  String get settingsDohServer => 'DNS-over-HTTPS-Server';

  @override
  String get settingsDohServerDescription =>
      'Prüft, ob eine Nostr-Adresse auch E-Mails empfängt.';

  @override
  String get settingsDohServerHelper => 'Leer lassen für den Standardserver.';

  @override
  String get settingsDohServerInvalid => 'Gib eine https://-Adresse ein';

  @override
  String get settingsSchedulerDvms => 'Geplanter Versand';

  @override
  String get settingsSchedulerDvmsDescription =>
      'Diese Dienste verschicken deine E-Mails zum gewählten Zeitpunkt. Es reicht, wenn einer davon online ist.';

  @override
  String get settingsSchedulerDvmAdd => 'Dienst hinzufügen';

  @override
  String get settingsSchedulerDvmDefault => 'Standarddienst';

  @override
  String get settingsSchedulerDvmSilent => 'Antwortet nicht';

  @override
  String get settingsSchedulerDvmHelper =>
      'Gib ein npub ein, oder ein nprofile, um auch die Relays anzugeben.';

  @override
  String get settingsSchedulerDvmInvalid =>
      'Gib ein npub oder ein nprofile ein';

  @override
  String get settingsSchedulerDvmSaveFailed =>
      'Speichern fehlgeschlagen. Versuch es noch einmal.';

  @override
  String get settingsHosting => 'Hosting';

  @override
  String get settingsDebugTools => 'Debug-Werkzeuge';

  @override
  String get aboutDebugToolsUnlocked =>
      'Die Debug-Werkzeuge sind jetzt in den Einstellungen verfügbar';

  @override
  String get settingsCopySyncCode => 'Sync-Code kopieren';

  @override
  String get settingsSyncCodeCopied => 'Sync-Code kopiert';

  @override
  String get settingsSyncCodeAuthReason =>
      'Wer deinen Sync-Code hat, kann auf dein Konto zugreifen.';

  @override
  String get settingsSyncCodeAuthMacosReason => 'deinen Sync-Code zu kopieren';

  @override
  String get deviceAuthTitle => 'Bestätige, dass du es bist';

  @override
  String get settingsLogOut => 'Abmelden';

  @override
  String get actionLogOut => 'Abmelden';

  @override
  String get logoutDialogTitle => 'Von diesem Konto abmelden?';

  @override
  String get logoutDialogMessage =>
      'Dieses Konto und seine lokalen Daten werden von diesem Gerät entfernt. Deine Nachrichten bleiben auf deinen Relays und sind nach der nächsten Anmeldung wieder da.';

  @override
  String get settingsResetApplication => 'App zurücksetzen';

  @override
  String get settingsResetConfirmMessage =>
      'Dies löscht alle lokalen Daten einschließlich Einstellungen und Hintergrundbilder und meldet dich ab.\n\nDiese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get settingsResetApplicationFailed =>
      'App konnte nicht zurückgesetzt werden';

  @override
  String get settingsDeleteAccount => 'Konto löschen';

  @override
  String get settingsDeleteAccountTitle => 'Dieses Konto löschen?';

  @override
  String get settingsDeleteAccountMessage =>
      'Deine Relays werden gebeten, deine Nachrichten und dein Profil zu löschen, und das Konto wird von diesem Gerät entfernt.';

  @override
  String get settingsDeleteAccountWarning =>
      'Das lässt sich nicht rückgängig machen. Was gelöscht ist, kann nicht wiederhergestellt werden.';

  @override
  String get settingsDeleteAccountConfirmWord => 'LÖSCHEN';

  @override
  String settingsDeleteAccountConfirmLabel(String word) {
    return 'Gib $word ein, um zu bestätigen';
  }

  @override
  String get settingsDeleteAccountSignFailed =>
      'Die Anfrage wurde nicht signiert. Es wurde nichts gelöscht.';

  @override
  String get accountDeletedTitle => 'Konto von diesem Gerät gelöscht';

  @override
  String accountDeletedRelayCount(int erased, int total) {
    return '$erased von $total Relays haben deine Daten gelöscht';
  }

  @override
  String get accountDeletedRelayErased => 'Gelöscht';

  @override
  String get accountDeletedRelayNotErased => 'Nicht gelöscht';

  @override
  String get accountDeletedRelayPending => 'Wird gesendet';

  @override
  String get accountDeletedPendingNote =>
      'Die übrigen Relays werden beim nächsten Öffnen der App erneut kontaktiert.';

  @override
  String get settingsAbout => 'Über';

  @override
  String get settingsDeveloper => 'Entwickler';

  @override
  String get settingsLicense => 'Lizenz';

  @override
  String get settingsSourceCode => 'Quellcode';

  @override
  String get settingsSourceCodeSubtitle => 'Auf GitHub ansehen';

  @override
  String get settingsPrivacyPolicy => 'Datenschutzrichtlinie';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Datenschutzdetails für den Apple App Store';

  @override
  String get settingsEarlyAccess => 'Frühzugriff';

  @override
  String get settingsEarlyAccessMessage =>
      'Nmail und das zugrundeliegende Protokoll sind noch sehr jung. Alles ist darauf ausgelegt, so gut wie möglich zu funktionieren, doch Fehler können auftreten und manches kann sich langsam oder unvollständig anfühlen. Danke, dass du zu den frühen Nutzern gehörst.';

  @override
  String get settingsTheme => 'Design';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsThemeLight => 'Hell';

  @override
  String get settingsThemeDark => 'Dunkel';

  @override
  String get settingsCommunityThemes => 'Community-Themes';

  @override
  String get communityThemesFilterAll => 'Alle';

  @override
  String get communityThemesSearchHint => 'Themes durchsuchen';

  @override
  String get communityThemesWithImage => 'Mit Bild';

  @override
  String get communityThemesWithoutImage => 'Ohne Bild';

  @override
  String get communityThemesEmpty => 'Keine Themes gefunden';

  @override
  String get communityThemesRetry => 'Erneut versuchen';

  @override
  String get communityThemesImageError =>
      'Das Hintergrundbild dieses Themes konnte nicht heruntergeladen werden';

  @override
  String get communityThemesAllColors => 'Alle Farben';

  @override
  String get communityThemesNoMatch => 'Kein Theme passt zu diesen Filtern';

  @override
  String get communityThemesSensitive => 'Sensibler Inhalt';

  @override
  String get communityThemesUnfollowedImage =>
      'Bild von jemandem, dem du nicht folgst';

  @override
  String get communityThemesUnfollowedNotice =>
      'Bilder von Personen, denen du nicht folgst, sind ausgeblendet.';

  @override
  String get communityThemesShowAll => 'Alle anzeigen';

  @override
  String get communityThemesShowImage => 'Bild anzeigen';

  @override
  String get communityThemesUnfollowedShownNotice =>
      'Bilder von Personen, denen du nicht folgst, werden angezeigt.';

  @override
  String get communityThemesHideAll => 'Alle ausblenden';

  @override
  String get communityThemesHideImage => 'Bild ausblenden';

  @override
  String get communityThemesShow => 'Anzeigen';

  @override
  String get communityThemesShare => 'Mein Theme teilen';

  @override
  String get communityThemesShareName => 'Name des Themes';

  @override
  String get communityThemesSharePublic =>
      'Alle können dieses Theme sehen und anwenden.';

  @override
  String get communityThemesSharePublicWithImage =>
      'Alle können dieses Theme sehen und anwenden, einschließlich des Hintergrundbilds.';

  @override
  String get communityThemesShareNsfw => 'NSFW-Inhalt';

  @override
  String get communityThemesShareAction => 'Teilen';

  @override
  String get communityThemesShareError =>
      'Dein Theme konnte nicht geteilt werden';

  @override
  String communityThemesShareCopy(String title) {
    return 'Dein Erscheinungsbild ist bereits das veröffentlichte Theme \"$title\". Ändere es, um ein neues Theme zu teilen.';
  }

  @override
  String get communityThemesShareCopyUnnamed =>
      'Dein Erscheinungsbild ist bereits ein veröffentlichtes Theme. Ändere es, um ein neues Theme zu teilen.';

  @override
  String get communityThemeApply => 'Anwenden';

  @override
  String get communityThemeCurrent => 'Aktuelles Theme';

  @override
  String get communityThemeCopyLink => 'Link kopieren';

  @override
  String communityThemeByAuthor(String name) {
    return 'Von $name';
  }

  @override
  String get communityThemeNotFound => 'Theme nicht gefunden';

  @override
  String get communityThemeMuteAuthor => 'Autor stummschalten';

  @override
  String communityThemeMuteTitle(String name) {
    return '$name stummschalten?';
  }

  @override
  String get communityThemeMuteMessage =>
      'Du siehst die Themes dieser Person nicht mehr.';

  @override
  String get communityThemeMuteAction => 'Stummschalten';

  @override
  String get communityThemeMuteError =>
      'Autor konnte nicht stummgeschaltet werden';

  @override
  String get communityThemeReport => 'Theme melden';

  @override
  String get communityThemeReportTitle => 'Dieses Theme melden';

  @override
  String get communityThemeReportNudity => 'Nacktheit oder sexuelle Inhalte';

  @override
  String get communityThemeReportProfanity =>
      'Beleidigende oder hasserfüllte Inhalte';

  @override
  String get communityThemeReportIllegal => 'Illegale Inhalte';

  @override
  String get communityThemeReportSpam => 'Spam';

  @override
  String get communityThemeReportOther => 'Sonstiges';

  @override
  String get communityThemeReportAuthor => 'Auch den Autor melden';

  @override
  String get communityThemeReportAuthorHint =>
      'Betrifft alle Inhalte dieser Person, nicht nur ihre Themes.';

  @override
  String get communityThemeReportPublic => 'Alle können deine Meldung sehen.';

  @override
  String get communityThemeReportAction => 'Melden';

  @override
  String get communityThemeReportError =>
      'Meldung konnte nicht gesendet werden';

  @override
  String get settingsBackgroundDefaultLabel => 'Systemfarbe';

  @override
  String get settingsBackgroundSelectLabel => 'Hintergrundbild auswählen';

  @override
  String get settingsBackgroundDeleteLabel => 'Hintergrundbild löschen';

  @override
  String get settingsBackgroundAddLabel => 'Hintergrundbild hinzufügen';

  @override
  String get settingsBackgroundDeleteTitle => 'Hintergrund löschen';

  @override
  String get settingsBackgroundDeleteMessage =>
      'Dieses Bild aus deinen gespeicherten Hintergründen entfernen?';

  @override
  String get settingsBackgroundDeleteFailed =>
      'Bild konnte nicht gelöscht werden';

  @override
  String get settingsBackgroundDialogTitle => 'Hintergrund';

  @override
  String get settingsBackgroundSelectFile => 'Datei auswählen';

  @override
  String get settingsBackgroundPasteUrl => 'URL einfügen';

  @override
  String get settingsBackgroundUrlTitle => 'Hintergrund-URL';

  @override
  String get settingsBackgroundUrlHint => 'https://beispiel.de/bild.jpg';

  @override
  String get settingsBackgroundCopyFailed => 'Bild konnte nicht kopiert werden';

  @override
  String get settingsBackgroundUrlError =>
      'Bild nicht erreichbar (CORS- oder Netzwerkfehler)';

  @override
  String get settingsBackgroundDownloadFailed =>
      'Bild konnte nicht heruntergeladen werden';

  @override
  String get hostingRecommended => 'Empfohlen:';

  @override
  String hostingWillBeAddedAs(String url) {
    return 'Wird hinzugefügt als: $url';
  }

  @override
  String get relayAddTitle => 'Relay hinzufügen';

  @override
  String get relayUrlLabel => 'Relay-URL';

  @override
  String get relayUrlHint => 'wss://relay.beispiel.de';

  @override
  String get relayInvalidUrl => 'Ungültige Relay-URL';

  @override
  String get relayDirection => 'Richtung';

  @override
  String get relayReadWrite => 'Lesen & Schreiben';

  @override
  String get relayRead => 'Lesen';

  @override
  String get relayWrite => 'Schreiben';

  @override
  String get relayReadWriteDescription => 'Beides gleichzeitig';

  @override
  String get relayReadDescription => 'Empfängt, was für dich bestimmt ist';

  @override
  String get relayWriteDescription => 'Veröffentlicht von deinem Konto';

  @override
  String get relayMarkerReadWrite => 'lesen/schreiben';

  @override
  String get relayMarkerRead => 'lesen';

  @override
  String get relayMarkerWrite => 'schreiben';

  @override
  String get relayInboxOutboxTitle => 'Inbox/Outbox-Relays';

  @override
  String get relayInboxOutboxDescription =>
      'Relays, auf denen dein Konto veröffentlicht und liest.';

  @override
  String get relayAdd => 'Relay hinzufügen';

  @override
  String get relayRemoveTooltip => 'Relay entfernen';

  @override
  String get relayKeepOneTooltip =>
      'Deine Relay-Liste braucht mindestens ein Relay';

  @override
  String get relayInboxOutboxEmpty => 'Keine Inbox/Outbox-Relays konfiguriert';

  @override
  String get dmRelayAddTitle => 'DM-Relay hinzufügen';

  @override
  String get dmRelaySectionTitle => 'DM-Relays';

  @override
  String get dmRelayDescription =>
      'Relays, die deine verschlüsselten Nachrichten empfangen.';

  @override
  String get dmRelayAdd => 'DM-Relay hinzufügen';

  @override
  String get dmRelayEmpty => 'Keine DM-Relays konfiguriert';

  @override
  String get privateRelayAddTitle => 'Privates Relay hinzufügen';

  @override
  String get privateRelaySectionTitle => 'Private Relays';

  @override
  String get privateRelayDescription =>
      'Relays, die deine privaten Daten wie Entwürfe speichern.';

  @override
  String get privateRelayAdd => 'Privates Relay hinzufügen';

  @override
  String get privateRelayEmpty => 'Keine privaten Relays konfiguriert';

  @override
  String get privateRelayLoadFailed =>
      'Deine privaten Relays konnten nicht gelesen werden. Öffne diese Seite erneut, um es noch einmal zu versuchen.';

  @override
  String get bridgeAddTitle => 'Bridge hinzufügen';

  @override
  String get bridgeDomainLabel => 'Bridge-Domain';

  @override
  String get bridgeDomainHint => 'bridge.beispiel.de';

  @override
  String get bridgeInvalidDomain => 'Ungültige Domain';

  @override
  String get bridgeSectionTitle => 'Bridges';

  @override
  String get bridgeDescription =>
      'Domains, die dir eine normale E-Mail-Adresse geben.';

  @override
  String get bridgeAdd => 'Bridge hinzufügen';

  @override
  String get bridgeEmpty => 'Keine Bridges konfiguriert';

  @override
  String get bridgeDefault => 'Standard-Bridge';

  @override
  String get blossomAddTitle => 'Blossom-Server hinzufügen';

  @override
  String get blossomServerUrlLabel => 'Server-URL';

  @override
  String get blossomServerUrlHint => 'https://blossom.beispiel.de';

  @override
  String get blossomInvalidUrl => 'Ungültige Server-URL';

  @override
  String get blossomSectionTitle => 'Datei-Hosting';

  @override
  String get blossomDescription =>
      'Server, die deine Anhänge und Bilder speichern.';

  @override
  String get blossomAdd => 'Server hinzufügen';

  @override
  String get blossomRemoveTooltip => 'Server entfernen';

  @override
  String get blossomEmpty => 'Keine Blossom-Server konfiguriert';

  @override
  String get blossomInboxSectionTitle => 'Posteingangs-Server';

  @override
  String get blossomInboxDescription =>
      'Server, die große E-Mails an dich empfangen.';

  @override
  String get blossomInboxEmpty =>
      'Keine Posteingangs-Server, Absender nutzen dein Datei-Hosting';

  @override
  String get connectivitySectionTitle => 'Echtzeit-Verbindung';

  @override
  String connectivityConnectedCount(int connected, int total) {
    return '$connected von $total Relays verbunden';
  }

  @override
  String get connectivityConnected => 'Verbunden';

  @override
  String get connectivityDisconnected => 'Nicht verbunden';

  @override
  String get connectivityDeviceOffline => 'Keine Netzwerkverbindung';

  @override
  String get syncStatusSectionTitle => 'Sync-Status';

  @override
  String get syncStatusEmpty => 'Keine Sync-Daten verfügbar';

  @override
  String get syncStatusResync => 'Erneut synchronisieren';

  @override
  String get syncStatusResyncSubtitle =>
      'Wenn dein Posteingang unvollständig wirkt, lade alles erneut von deinen Relays herunter.';

  @override
  String get syncStatusBeginningOfTime => 'Anfang der Zeit';

  @override
  String get identitiesTitle => 'Identitäten';

  @override
  String get identitiesEmptyTitle => 'Noch keine Identitäten';

  @override
  String get identitiesEmptyMessage =>
      'Erstelle eine, um E-Mails von einer benutzerdefinierten Adresse zu senden.';

  @override
  String get identitiesCreate => 'Identität erstellen';

  @override
  String get accountsTitle => 'Konten';

  @override
  String get accountsRemove => 'Konto entfernen';

  @override
  String get accountsRemoveTitle => 'Dieses Konto entfernen?';

  @override
  String accountsRemoveMessage(String name) {
    return '$name wird von diesem Gerät entfernt und die lokalen Daten werden gelöscht: E-Mails, Kontakte und Einstellungen. Auf den Relays wird nichts gelöscht.';
  }

  @override
  String get accountsRemoveKeyWarning =>
      'Sichere zuerst den Sync-Code dieses Kontos. Ohne ihn kannst du dich nicht mehr anmelden.';

  @override
  String get accountsRemoveLastWarning =>
      'Das ist dein letztes Konto, du wirst also abgemeldet.';

  @override
  String get accountsRemoveFailed => 'Konto konnte nicht entfernt werden';

  @override
  String get accountSignerPrivateKey => 'Sync-Code';

  @override
  String get accountSignerExtension => 'Browser-Erweiterung';

  @override
  String get accountSignerApp => 'Signier-App';

  @override
  String get accountSignerBunker => 'Remote-Signierer';

  @override
  String get accountSignerExternal => 'Externer Signierer';

  @override
  String get debugToolsEmailTesting => 'E-Mail-Tests';

  @override
  String get debugToolsCreateOldTrashed => 'Alte gelöschte E-Mail erstellen';

  @override
  String get debugToolsCreateOldTrashedDescription =>
      'Erstellt eine Test-E-Mail im Papierkorb, die 31 Tage alt ist. Zum Testen der Funktion \"Alte E-Mails löschen\".';

  @override
  String get debugToolsTriggerNotification => 'Testbenachrichtigung auslösen';

  @override
  String get debugToolsTriggerNotificationDescription =>
      'Zeigt eine lokale Benachrichtigung an, als wäre eine neue E-Mail eingegangen, um die Anzeige und die Tipp-Verarbeitung zu testen.';

  @override
  String get debugToolsSync => 'Synchronisierung';

  @override
  String get debugToolsClearSyncCoverage => 'Sync-Abdeckung löschen';

  @override
  String get debugToolsClearSyncCoverageDescription =>
      'Vergisst, welche Zeiträume bereits von jedem Relay abgerufen wurden, sodass die Sync-Engine den gesamten Verlauf erneut abruft. Es werden keine Nachrichten gelöscht.';

  @override
  String get debugToolsHide => 'Debug-Werkzeuge ausblenden';

  @override
  String get debugToolsHideDescription =>
      'Entfernt die Debug-Werkzeuge aus den Einstellungen. Um sie wieder anzuzeigen, tippe unter \"Über\" 7-mal auf die Nmail-Kachel.';

  @override
  String get debugNotificationPermissionDenied =>
      'Benachrichtigungsberechtigung verweigert.';

  @override
  String get folderInbox => 'Posteingang';

  @override
  String get folderSent => 'Gesendet';

  @override
  String get folderTrash => 'Papierkorb';

  @override
  String get folderArchive => 'Archiv';

  @override
  String get folderRequests => 'Anfragen';

  @override
  String get folderSpam => 'Spam';

  @override
  String get folderScheduled => 'Geplant';

  @override
  String get folderDrafts => 'Entwürfe';

  @override
  String get inboxEmptyInbox => 'Noch keine E-Mails';

  @override
  String get inboxEmptySent => 'Keine gesendeten E-Mails';

  @override
  String get inboxEmptyTrash => 'Papierkorb ist leer';

  @override
  String get inboxEmptyArchive => 'Archiv ist leer';

  @override
  String get inboxEmptyRequests => 'Keine Anfragen';

  @override
  String get inboxEmptyRequestsHint =>
      'E-Mails von neuen Absendern landen hier. Akzeptiere einen Absender, um seine E-Mails im Posteingang zu erhalten.';

  @override
  String get inboxEmptySpam => 'Kein Spam';

  @override
  String get inboxSyncFromRelays => 'Aktualisieren';

  @override
  String get inboxSearch => 'Suchen';

  @override
  String get inboxSync => 'Aktualisieren';

  @override
  String get inboxMenu => 'Menü';

  @override
  String get inboxClearSelection => 'Auswahl aufheben';

  @override
  String inboxSelectedCount(int count) {
    return '$count ausgewählt';
  }

  @override
  String get inboxCopyNpub => 'npub kopieren';

  @override
  String get inboxCopyEmail => 'E-Mail-Adresse kopieren';

  @override
  String get inboxAddAccount => 'Konto hinzufügen';

  @override
  String get inboxLogout => 'Abmelden';

  @override
  String get inboxAccount => 'Konto';

  @override
  String get inboxCompose => 'Schreiben';

  @override
  String get inboxEditProfile => 'Profil bearbeiten';

  @override
  String get inboxSettings => 'Einstellungen';

  @override
  String get inboxDeleteOldEmailsTitle => 'Alte E-Mails löschen';

  @override
  String inboxDeleteOldEmailsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count E-Mails',
      one: '$count E-Mail',
    );
    return 'Dies löscht dauerhaft $_temp0, die älter als 30 Tage sind.\n\nDiese Aktion kann nicht rückgängig gemacht werden.';
  }

  @override
  String get inboxDeleteFailed => 'Löschen fehlgeschlagen';

  @override
  String inboxDeleteFailedDescription(String error) {
    return 'E-Mails konnten nicht gelöscht werden: $error';
  }

  @override
  String inboxTrashCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count E-Mails im Papierkorb',
      one: '$count E-Mail im Papierkorb',
    );
    return '$_temp0';
  }

  @override
  String get inboxDeleteOlderThan30Days => 'Älter als 30 Tage löschen';

  @override
  String get inboxEmptyTrashAction => 'Papierkorb leeren';

  @override
  String get inboxEmptyTrashTitle => 'Papierkorb leeren?';

  @override
  String inboxEmptyTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'alle $count E-Mails',
      one: '$count E-Mail',
    );
    return 'Dies löscht dauerhaft $_temp0 im Papierkorb.\n\nDiese Aktion kann nicht rückgängig gemacht werden.';
  }

  @override
  String inboxSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count E-Mails im Spam',
      one: '$count E-Mail im Spam',
    );
    return '$_temp0';
  }

  @override
  String get inboxEmptySpamAction => 'Spam leeren';

  @override
  String get inboxEmptySpamTitle => 'Spam leeren?';

  @override
  String inboxEmptySpamMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'alle $count E-Mails',
      one: '$count E-Mail',
    );
    return 'Dies löscht dauerhaft $_temp0 im Spam.\n\nDiese Aktion kann nicht rückgängig gemacht werden.';
  }

  @override
  String inboxDeleteSelectedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count E-Mails',
      one: '$count E-Mail',
    );
    return 'Dies löscht dauerhaft $_temp0.\n\nDiese Aktion kann nicht rückgängig gemacht werden.';
  }

  @override
  String get inboxSearchHint => 'Alle E-Mails durchsuchen';

  @override
  String get inboxCloseSearch => 'Suche schließen';

  @override
  String get inboxShowReadingPane => 'Lesebereich einblenden';

  @override
  String get inboxHideReadingPane => 'Lesebereich ausblenden';

  @override
  String get inboxReadingPaneEmpty => 'E-Mail auswählen';

  @override
  String get inboxSelectAll => 'Alle auswählen';

  @override
  String get inboxMoreActions => 'Weitere Aktionen';

  @override
  String get emailReply => 'Antworten';

  @override
  String get emailForward => 'Weiterleiten';

  @override
  String get emailArchive => 'Archivieren';

  @override
  String get emailUnarchive => 'Aus Archiv holen';

  @override
  String get emailMarkAsRead => 'Als gelesen markieren';

  @override
  String get emailMarkAsUnread => 'Als ungelesen markieren';

  @override
  String get emailMoveToTrash => 'In den Papierkorb';

  @override
  String get emailRestore => 'Wiederherstellen';

  @override
  String get emailDeletePermanently => 'Endgültig löschen';

  @override
  String get emailNoSubject => '(Kein Betreff)';

  @override
  String emailExtraRecipients(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Empfänger',
      one: '$count weiterer Empfänger',
    );
    return '$_temp0';
  }

  @override
  String get emailUnread => 'Ungelesen';

  @override
  String emailAttachmentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Anhänge',
      one: '$count Anhang',
    );
    return '$_temp0';
  }

  @override
  String get emailSelectRow => 'Auswählen';

  @override
  String get emailNotFound => 'E-Mail nicht gefunden';

  @override
  String get emailPrevious => 'Vorherige E-Mail';

  @override
  String get emailNext => 'Nächste E-Mail';

  @override
  String emailSenderNpub(String npub) {
    return 'Absender-npub: $npub';
  }

  @override
  String get emailDeletePermanentlyTitle => 'Endgültig löschen?';

  @override
  String get emailDeletePermanentlyMessage =>
      'Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get emailDefaultFilename => 'email';

  @override
  String get emailAttachmentDefaultFilename => 'Anhang';

  @override
  String emailSaved(String path) {
    return 'E-Mail gespeichert: $path';
  }

  @override
  String emailSaveFailed(String error) {
    return 'E-Mail konnte nicht gespeichert werden: $error';
  }

  @override
  String get emailRawContentUnavailable =>
      'E-Mail-Inhalt konnte nicht geladen werden';

  @override
  String get emailRepostFailedEvent =>
      'E-Mail-Ereignis zum Reposten nicht gefunden';

  @override
  String get emailRepostSuccess => 'E-Mail erfolgreich erneut veröffentlicht';

  @override
  String emailRepostFailed(String error) {
    return 'Reposten der E-Mail fehlgeschlagen: $error';
  }

  @override
  String get emailAttachmentLoadFailed => 'Anhang konnte nicht geladen werden';

  @override
  String get emailFileSaved => 'Anhang in Downloads gespeichert';

  @override
  String emailFileSaveFailed(String error) {
    return 'Datei konnte nicht gespeichert werden: $error';
  }

  @override
  String get emailShare => 'Teilen';

  @override
  String emailFileShareFailed(String error) {
    return 'Datei konnte nicht geteilt werden: $error';
  }

  @override
  String emailDownloadedAllSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien erfolgreich heruntergeladen',
      one: '$count Datei erfolgreich heruntergeladen',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedAllFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien konnten nicht heruntergeladen werden',
      one: '$count Datei konnte nicht heruntergeladen werden',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedMixed(int success, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      success,
      locale: localeName,
      other: '$success Dateien heruntergeladen',
      one: '$success Datei heruntergeladen',
    );
    return '$_temp0, $failed fehlgeschlagen';
  }

  @override
  String get emailDownload => 'Herunterladen';

  @override
  String get emailImageLoadFailed => 'Bild konnte nicht geladen werden';

  @override
  String get emailCopyImage => 'Bild kopieren';

  @override
  String get emailCopyImageFailed => 'Bild konnte nicht kopiert werden';

  @override
  String get emailPdfLoadFailed => 'PDF konnte nicht geladen werden';

  @override
  String get emailActionReply => 'Antworten';

  @override
  String get emailActionReplyAll => 'Allen antworten';

  @override
  String get emailActionForward => 'Weiterleiten';

  @override
  String get emailActionArchive => 'Archivieren';

  @override
  String get emailActionUnarchive => 'Aus Archiv holen';

  @override
  String get emailActionMarkRead => 'Gelesen';

  @override
  String get emailActionMarkUnread => 'Ungelesen';

  @override
  String get emailActionNip59 => 'NIP-59-Ereignisse';

  @override
  String get emailActionRepost => 'Reposten';

  @override
  String get emailActionDownload => 'E-Mail herunterladen';

  @override
  String get emailActionViewSource => 'Quelle anzeigen';

  @override
  String get emailMoreActions => 'Weitere Aktionen';

  @override
  String get emailMoreOptions => 'Weitere Optionen';

  @override
  String get emailShowRecipients => 'Empfänger anzeigen';

  @override
  String get emailImagesHidden =>
      'Bilder zum Schutz der Privatsphäre ausgeblendet';

  @override
  String get emailLoadImages => 'Bilder laden';

  @override
  String get emailRecipientTo => 'An';

  @override
  String get emailRecipientCc => 'Cc';

  @override
  String get emailRecipientBcc => 'Bcc';

  @override
  String get emailAttachmentsTitle => 'Anhänge';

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
  String get emailDownloadAll => 'Alle herunterladen';

  @override
  String get emailDeliverySending => 'Wird gesendet';

  @override
  String get emailDeliveryWaitingForNetwork => 'Warten auf Netzwerk';

  @override
  String emailDeliveryNotDeliveredTo(String names) {
    return 'Nicht zugestellt an $names';
  }

  @override
  String get emailDeliveryDetails => 'Details';

  @override
  String get emailDeliveryRetry => 'Erneut versuchen';

  @override
  String get emailDeliveryTitle => 'Zustellstatus';

  @override
  String get emailDeliveryDelivered => 'Zugestellt';

  @override
  String get emailDeliveryNotDelivered => 'Nicht zugestellt';

  @override
  String get emailDeliveryHandedToBridge => 'An die Bridge übergeben';

  @override
  String get emailDeliveryAccepted => 'Angenommen';

  @override
  String get emailDeliveryWaiting => 'Ausstehend';

  @override
  String get emailDeliveryRefused => 'Abgelehnt';

  @override
  String get emailDeliveryBlob => 'Verschlüsselter Inhalt';

  @override
  String get emailDeliverySelfCopy => 'Deine Kopie für deine anderen Geräte';

  @override
  String get emailDeliveryNoRelayList =>
      'Keine Relay-Liste zum Empfangen von E-Mails';

  @override
  String get emailNip59Dismiss => 'Schließen';

  @override
  String get emailNip59Title => 'NIP-59-Ereignisse';

  @override
  String get emailNip59GiftWrap => 'Gift Wrap';

  @override
  String get emailNip59Seal => 'Seal';

  @override
  String get emailNip59Rumor => 'Rumor';

  @override
  String get emailNip59CopyJson => 'JSON kopieren';

  @override
  String emailNip59Kind(int kind) {
    return 'Kind $kind';
  }

  @override
  String get emailNip59NotAvailable => 'Nicht verfügbar';

  @override
  String get authHeaderTitle => 'Bei Nmail anmelden';

  @override
  String get authSyncCodeLabel => 'Sync-Code';

  @override
  String get authInvalidSyncCode => 'Ungültiger Sync-Code';

  @override
  String get authShowSyncCode => 'Sync-Code anzeigen';

  @override
  String get authHideSyncCode => 'Sync-Code verbergen';

  @override
  String get authLogIn => 'Anmelden';

  @override
  String get authPasswordLabel => 'Passwort';

  @override
  String get authWrongPassword => 'Falsches Passwort';

  @override
  String get authBunkerConnectionFailed =>
      'Verbindung zum Bunker fehlgeschlagen';

  @override
  String get authBunkerApprovalRequired =>
      'Bestätige diese Anmeldung in deinem Bunker';

  @override
  String get authBunkerOpenApproval => 'Öffnen';

  @override
  String get authCreateAccount => 'Konto erstellen';

  @override
  String get authMoreOptions => 'Weitere Optionen';

  @override
  String get authLogInWithExtension => 'Mit Browser-Erweiterung anmelden';

  @override
  String get authInstallExtension => 'Browser-Erweiterung installieren';

  @override
  String get authLogInWithSignerApp => 'Mit Signier-App anmelden';

  @override
  String get authLogInWithNostrConnect => 'Mit Nostr Connect anmelden';

  @override
  String get authNostrConnectTitle => 'Mit deinem Signer scannen';

  @override
  String get authNostrConnectHint =>
      'Scanne diesen Code mit deinem Nostr-Signer oder kopiere den Link und füge ihn dort ein.';

  @override
  String get authNostrConnectFailed =>
      'Verbindung zu deinem Signer fehlgeschlagen. Schließe dieses Fenster und versuche es erneut.';

  @override
  String get authCopyLink => 'Link kopieren';

  @override
  String get authRegisterPrompt => 'Was sollen andere sehen?';

  @override
  String get authDisplayNameLabel => 'Anzeigename';

  @override
  String get authDisplayNameHint => 'z. B. Alice';

  @override
  String get authDisplayNamePublicHelper =>
      'Jeder kann diesen Namen sehen, nicht nur die Leute, denen du schreibst.';

  @override
  String get authShareLanguage => 'Meine Sprache öffentlich zeigen';

  @override
  String authShareLanguageBenefit(String language) {
    return '$language. Wer dir schreibt, sieht, welche Sprache du sprichst.';
  }

  @override
  String get authBackToLogin => 'Zurück zur Anmeldung';

  @override
  String get authUnableRetrieveCode =>
      'Sync-Code konnte nicht abgerufen werden';

  @override
  String get authYourSyncCode => 'Dein Sync-Code';

  @override
  String get authSyncCodeIntro =>
      'Dieser Code ist der Schlüssel zu deinem Konto. Er gibt dir volle Kontrolle und ermöglicht dir:';

  @override
  String get authSyncCodeFeatureRestore =>
      'Dein Konto auf jedem Gerät wiederherzustellen';

  @override
  String get authSyncCodeFeatureLogin =>
      'Dich in andere Nostr-Apps einzuloggen';

  @override
  String get authSyncCodeWarning =>
      'Teile diesen Code niemals. Bewahre ihn an einem sicheren Ort auf. Du findest ihn jederzeit wieder in den Einstellungen.';

  @override
  String get authCopied => 'Kopiert!';

  @override
  String get authCopySyncCode => 'Sync-Code kopieren';

  @override
  String get authContinueToInbox => 'Weiter zum Posteingang';

  @override
  String get composeTitle => 'Neue Nachricht';

  @override
  String get composeTo => 'An';

  @override
  String get composeAddMore => 'Weitere hinzufügen';

  @override
  String get composeHideExpanded => 'Cc/Bcc/Von ausblenden';

  @override
  String get composeShowExpanded => 'Cc/Bcc/Von anzeigen';

  @override
  String get composeExpandedFieldsButtonLabel => 'Cc, Von';

  @override
  String get composeCc => 'Cc';

  @override
  String get composeBcc => 'Bcc';

  @override
  String composeRecipientSendViaSmtp(String address) {
    return 'Über SMTP an $address senden';
  }

  @override
  String get composeRecipientSendViaNostr => 'Über Nostr senden';

  @override
  String composeRecipientMoveTo(String field) {
    return 'Nach $field verschieben';
  }

  @override
  String get composeRecipientEdit => 'Bearbeiten';

  @override
  String composeRecipientNostrNotFound(String address) {
    return 'Kein Nostr-Schlüssel für $address gefunden';
  }

  @override
  String composeRecipientNostrUnreachable(String domain) {
    return '$domain hat nicht geantwortet';
  }

  @override
  String get composeSubject => 'Betreff';

  @override
  String get composeAttachFile => 'Datei anhängen';

  @override
  String get composePlaceholder => 'E-Mail verfassen';

  @override
  String get composeFrom => 'Von';

  @override
  String get composeSendAs => 'Senden als';

  @override
  String get composeFromNostrOnly => 'Nur Nostr';

  @override
  String get composeCreateNewIdentity => 'Neue Identität erstellen';

  @override
  String get composeRemoveAttachment => 'Anhang entfernen';

  @override
  String get composeRenameAttachment => 'Anhang umbenennen';

  @override
  String get composeAttachmentFilename => 'Dateiname';

  @override
  String get composeSend => 'Senden';

  @override
  String get composeMoreSendOptions => 'Weitere Sendeoptionen';

  @override
  String get composeSendAsDeniable => 'Privat & abstreitbar senden';

  @override
  String get composeSendAsSigned => 'Privat & signiert senden';

  @override
  String get composeSendAsPublic => 'Öffentlich senden';

  @override
  String get composeScheduleAsDeniable => 'Privat & abstreitbar planen';

  @override
  String get composeScheduleAsSigned => 'Privat & signiert planen';

  @override
  String get composeScheduleAsPublic => 'Öffentlich planen';

  @override
  String get composeModePrivateDeniableDescription =>
      'Verschlüsselte E-Mail. Ohne Signatur, daher bei Bedarf abstreitbar.';

  @override
  String get composeModePrivateSignedDescription =>
      'Verschlüsselte E-Mail. Die Signatur beweist deine Urheberschaft.';

  @override
  String get composeModePublicDescription =>
      'Öffentliches Ereignis, für alle lesbar. Keine Verschlüsselung.';

  @override
  String get composePublicSendTitle => 'Diese Nachricht öffentlich machen?';

  @override
  String get composePublicSendMessage =>
      'Sie wird nicht verschlüsselt. Jeder kann sie lesen, nicht nur die Empfänger.';

  @override
  String get composeResolvingNip05 => 'NIP-05 wird aufgelöst...';

  @override
  String get contactSourceAddressBook => 'Adressbuch';

  @override
  String get contactSourceEmailHistory => 'E-Mail-Verlauf';

  @override
  String get contactSourceFollowing => 'Folgt';

  @override
  String get contactSourceCachedProfile => 'Profil im Cache';

  @override
  String get contactSourceNip05Verified => 'NIP-05-verifiziert';

  @override
  String get contactsTitle => 'Kontakte';

  @override
  String get contactsAdd => 'Kontakt hinzufügen';

  @override
  String get contactsAddButton => 'Hinzufügen';

  @override
  String get contactsAddToContacts => 'Zu Kontakten hinzufügen';

  @override
  String get personCardCompose => 'E-Mail schreiben';

  @override
  String get personCardViewContact => 'Kontakt anzeigen';

  @override
  String get personCardCopyEmail => 'E-Mail-Adresse kopieren';

  @override
  String personCardViaBridge(String bridge) {
    return 'Über $bridge';
  }

  @override
  String get contactsSync => 'Kontakte synchronisieren';

  @override
  String get contactsRetry => 'Ausstehende Kontakt-Updates erneut versuchen';

  @override
  String get contactsSearchHint => 'Kontakte suchen';

  @override
  String get contactsEmpty => 'Noch keine Kontakte';

  @override
  String get contactsSearchEmpty => 'Keine passenden Kontakte';

  @override
  String get contactsSelectPrompt => 'Kontakt auswählen';

  @override
  String get contactsCreateTitle => 'Neuer Kontakt';

  @override
  String get contactsEditTitle => 'Kontakt bearbeiten';

  @override
  String get contactsNameLabel => 'Name';

  @override
  String get contactsEmailsLabel => 'E-Mail-Adressen';

  @override
  String get contactsAddEmailHint => 'E-Mail-Adresse hinzufügen';

  @override
  String get contactsPhonesLabel => 'Telefonnummern';

  @override
  String get contactsAddPhoneHint => 'Telefonnummer hinzufügen';

  @override
  String get contactsMoreFields => 'Weitere Felder';

  @override
  String get contactsOrganizationLabel => 'Firma';

  @override
  String get contactsJobTitleLabel => 'Position';

  @override
  String get contactsBirthdayLabel => 'Geburtstag';

  @override
  String get contactsBirthdayAdd => 'Geburtstag hinzufügen';

  @override
  String get contactsBirthdayDayLabel => 'Tag';

  @override
  String get contactsBirthdayMonthLabel => 'Monat';

  @override
  String get contactsBirthdayYearLabel => 'Jahr';

  @override
  String get contactsNostrLabel => 'Nostr-Identitäten';

  @override
  String get contactsAddNostrHint =>
      'npub, nprofile, Hex-Pubkey oder NIP-05 hinzufügen';

  @override
  String get contactsNoteLabel => 'Notizen';

  @override
  String get contactsCancel => 'Abbrechen';

  @override
  String get contactsSave => 'Speichern';

  @override
  String get contactsNameRequired => 'Name ist erforderlich';

  @override
  String contactsInvalidEmail(String value) {
    return 'Ungültige E-Mail-Adresse: $value';
  }

  @override
  String contactsInvalidPhone(String value) {
    return 'Ungültige Telefonnummer: $value';
  }

  @override
  String contactsInvalidNostrIdentifier(String value) {
    return 'Ungültige Nostr-Identität: $value';
  }

  @override
  String get contactsEdit => 'Kontakt bearbeiten';

  @override
  String get contactsCopyVCard => 'vCard kopieren';

  @override
  String get contactsVCardCopied => 'vCard kopiert';

  @override
  String get contactsDelete => 'Löschen';

  @override
  String get contactsDeleteTitle => 'Kontakt löschen?';

  @override
  String get contactsDeleteBody =>
      'Dies entfernt den Kontakt aus deinem privaten Adressbuch.';

  @override
  String get contactsEmailsTitle => 'E-Mail';

  @override
  String get contactsPhonesTitle => 'Telefon';

  @override
  String get contactsBirthdayTitle => 'Geburtstag';

  @override
  String get contactsNostrTitle => 'Nostr';

  @override
  String get contactsNoteTitle => 'Notizen';

  @override
  String get contactsCall => 'Anrufen';

  @override
  String get contactsSendSms => 'SMS senden';

  @override
  String get contactsImport => 'Kontakte importieren';

  @override
  String get contactsExport => 'Kontakte exportieren';

  @override
  String get contactsExportEmpty => 'Keine Kontakte zum Exportieren';

  @override
  String contactsExportSaved(String path) {
    return 'Kontakte exportiert: $path';
  }

  @override
  String contactsExportFailed(String error) {
    return 'Export der Kontakte fehlgeschlagen: $error';
  }

  @override
  String get contactsExportFilename => 'Kontakte';

  @override
  String get contactsImportEmpty => 'Keine Kontakte in der Datei gefunden';

  @override
  String contactsImportFailed(String error) {
    return 'Import der Kontakte fehlgeschlagen: $error';
  }

  @override
  String contactsImportSummary(int imported, int skipped) {
    return '$imported importiert, $skipped übersprungen';
  }

  @override
  String get contactsImportConflictTitle => 'Kontakte bereits vorhanden';

  @override
  String contactsImportConflictBody(int count) {
    return '$count der importierten Kontakte sind bereits vorhanden. Wie sollen sie behandelt werden?';
  }

  @override
  String get contactsImportMergeAll => 'Alle zusammenführen';

  @override
  String get contactsImportReplaceAll => 'Alle ersetzen';

  @override
  String get contactsImportSkip => 'Duplikate überspringen';

  @override
  String get profileEditTitle => 'Profil bearbeiten';

  @override
  String get profileShareTitle => 'Profil';

  @override
  String get profileDisplayNameLabel => 'Anzeigename';

  @override
  String get profileDisplayNameHint => 'Dein vollständiger Name oder Pseudonym';

  @override
  String get profileUsernameLabel => 'Benutzername';

  @override
  String get profileUsernameHint => 'kennung';

  @override
  String get profileAboutLabel => 'Über mich';

  @override
  String get profileAboutHint => 'Eine kurze Biografie über dich';

  @override
  String get profileAdvanced => 'Erweitert';

  @override
  String get profilePictureUrlLabel => 'Bild-URL';

  @override
  String get profilePictureUrlHint => 'https://beispiel.de/avatar.png';

  @override
  String get profileChangePicture => 'Profilbild ändern';

  @override
  String get profileLanguagesTitle => 'Sprachen';

  @override
  String get profileLanguagesDescription =>
      'Nach Vorliebe geordnet. Die erste ist deine Hauptsprache.';

  @override
  String get profileLanguagesEmpty => 'Keine Sprache festgelegt';

  @override
  String get profileLanguageAdd => 'Sprache hinzufügen';

  @override
  String get profileLanguageAddTitle => 'Sprache hinzufügen';

  @override
  String get profileLanguageSearchHint => 'Name oder Code, z. B. es-AR';

  @override
  String get profileLanguageNoMatch => 'Keine Sprache gefunden';

  @override
  String get profileLanguageRemoveTooltip => 'Sprache entfernen';

  @override
  String get profileLanguagesSuggested => 'Vorschläge:';

  @override
  String get onboardingPage1Title => 'Willkommen bei Nmail';

  @override
  String get onboardingPage1Body =>
      'Entdecke eine dezentrale E-Mail-Erfahrung, bei der du die Kontrolle hast. Eine neue Art zu kommunizieren – ganz auf dich ausgerichtet.';

  @override
  String get onboardingPage2Title => 'Ein Netzwerk, das niemandem gehört';

  @override
  String get onboardingPage2Body =>
      'Deine Nachrichten laufen über Nostr, ein globales Netzwerk unabhängiger Server. Kein einzelnes Unternehmen besitzt deinen Posteingang.';

  @override
  String get onboardingPage3Title => 'Freie Wahl';

  @override
  String get onboardingPage3Body =>
      'Du bist nie an einen einzigen Anbieter gebunden. Wechsle Bridges oder Relays jederzeit, ohne deine Identität oder Kontakte zu verlieren.';

  @override
  String get onboardingPage4Title => 'Eine Identität für alles';

  @override
  String get onboardingPage4Body =>
      'Nutze dein Konto, um E-Mails zu senden, Profilen zu folgen oder andere Apps zu nutzen. Eine permanente Identität, die in vielen verschiedenen Anwendungen funktioniert.';

  @override
  String get onboardingAppUsageEmail => 'E-Mail';

  @override
  String get onboardingAppUsageSocial => 'Soziales Netzwerk';

  @override
  String get onboardingAppUsageArticles => 'Artikel';

  @override
  String get onboardingAppUsageShortVideos => 'Kurzvideos';

  @override
  String get onboardingAppUsageMusic => 'Musik';

  @override
  String get onboardingAppUsageMessaging => 'Messenger';

  @override
  String get onboardingAppUsageVideoCalls => 'Videoanrufe';

  @override
  String get onboardingAppUsageAppStore => 'App-Store';

  @override
  String get onboardingAppUsageLiveStreaming => 'Livestreams';

  @override
  String get onboardingAppUsageCommunities => 'Communitys';

  @override
  String get onboardingAppUsagePayments => 'Zahlungen';

  @override
  String get onboardingPage5Title => 'Für die Zukunft gebaut';

  @override
  String get onboardingPage5Body =>
      'Profitiere von einer modernen, datenschutzorientierten Architektur. Nmail hilft dir, sanft zu einer sichereren und widerstandsfähigeren Kommunikation überzugehen.';

  @override
  String get onboardingPage6Title => 'Frühzugriff';

  @override
  String get onboardingPage6Body =>
      'Nmail und das zugrundeliegende Protokoll sind noch sehr jung. Alles ist darauf ausgelegt, so gut wie möglich zu funktionieren, doch Fehler können auftreten und manches kann sich langsam oder unvollständig anfühlen. Danke, dass du zu den frühen Nutzern gehörst. Deine Geduld hilft, das Projekt zu gestalten.';

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String get onboardingNext => 'Weiter';

  @override
  String get onboardingDone => 'Fertig';

  @override
  String get createIdentityTitle => 'Identität erstellen';

  @override
  String get createIdentityAddress => 'Adresse';

  @override
  String get createIdentityCustomUsername => 'Eigener Benutzername';

  @override
  String get createIdentityBridge => 'Bridge';

  @override
  String get createIdentityNoBridges => 'Keine Bridges verfügbar';

  @override
  String get createIdentityBridgeHint => 'bridge.de';

  @override
  String get createIdentityPreview => 'Vorschau';

  @override
  String get createIdentityPreviewEmpty =>
      'Adresse eingeben und Bridge auswählen, um die Vorschau zu sehen';

  @override
  String get createIdentityAlreadyExists => 'Diese Identität existiert bereits';

  @override
  String get leftRailSettings => 'Einstellungen';

  @override
  String get linkOpenTitle => 'Link öffnen?';

  @override
  String get linkCopied => 'Link kopiert';

  @override
  String get debugNotAuthenticated => 'Nicht authentifiziert';

  @override
  String get debugTestEmailCreated =>
      'Test-E-Mail erstellt und in den Papierkorb verschoben (31 Tage alt)';

  @override
  String get debugTestEmailPartial =>
      'E-Mail erstellt und in den Papierkorb verschoben, aber Zeitstempel konnte nicht aktualisiert werden';

  @override
  String get debugSyncCoverageCleared => 'Sync-Abdeckung gelöscht';

  @override
  String debugError(String error) {
    return 'Fehler: $error';
  }

  @override
  String get composeSelectAttachments => 'Anhänge auswählen';

  @override
  String composePickFilesFailed(String error) {
    return 'Dateien konnten nicht ausgewählt werden: $error';
  }

  @override
  String get composeFilePickerMissingTitle => 'Dateiauswahl nicht verfügbar';

  @override
  String get composeFilePickerMissingDescription =>
      'Aktiviere die System-App Dateien oder installiere einen Dateimanager.';

  @override
  String composeAttachmentsTooLarge(String files, String limit) {
    return '$files konnte nicht angehängt werden: Anhänge sind auf $limit pro E-Mail begrenzt';
  }

  @override
  String get composePasteAsPlainText => 'Ohne Formatierung einfügen';

  @override
  String get composePasteFailed =>
      'Die Zwischenablage konnte nicht gelesen werden';

  @override
  String get composeForwardPartsFailed =>
      'Einige Bilder oder Anhänge konnten nicht geladen werden';

  @override
  String get composeOriginalMessage => 'Ursprüngliche Nachricht';

  @override
  String get composeRemoveQuote => 'Entfernen';

  @override
  String composeQuoteAttribution(String date, String time, String sender) {
    return 'Am $date um $time schrieb $sender:';
  }

  @override
  String get composeForwardedMessage =>
      '---------- Weitergeleitete Nachricht ----------';

  @override
  String composeForwardFrom(String sender) {
    return 'Von: $sender';
  }

  @override
  String composeForwardDate(String date, String time) {
    return 'Datum: $date um $time';
  }

  @override
  String composeForwardSubject(String subject) {
    return 'Betreff: $subject';
  }

  @override
  String composeForwardTo(String recipients) {
    return 'An: $recipients';
  }

  @override
  String composeForwardCc(String recipients) {
    return 'Cc: $recipients';
  }

  @override
  String get composeInvalidRecipient => 'Ungültiges Empfängerformat';

  @override
  String get composeAddRecipient => 'Mindestens einen Empfänger hinzufügen';

  @override
  String get composeSendFailed => 'E-Mail konnte nicht gesendet werden';

  @override
  String composeRecipientLanguages(String name, String languages) {
    return 'Sprachen von $name: $languages';
  }

  @override
  String composeRecipientsUnreachable(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$names haben keine Relay-Liste und können keine E-Mails empfangen',
      one: '$names hat keine Relay-Liste und kann keine E-Mails empfangen',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUnchecked(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Konnte nicht prüfen, ob $names E-Mails empfangen können. Prüfe deine Verbindung.',
      one:
          'Konnte nicht prüfen, ob $names E-Mails empfangen kann. Prüfe deine Verbindung.',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUncheckedQueued(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Konnte noch nicht prüfen, ob $names E-Mails empfangen können. Deine E-Mail wird gesendet, sobald du wieder online bist.',
      one:
          'Konnte noch nicht prüfen, ob $names E-Mails empfangen kann. Deine E-Mail wird gesendet, sobald du wieder online bist.',
    );
    return '$_temp0';
  }

  @override
  String get composeSenderUnreachable =>
      'Dein Konto hat keine Relay-Liste. Füge in den Einstellungen eine hinzu, um E-Mails zu senden.';

  @override
  String get composeScheduleSend => 'Senden planen';

  @override
  String get composeScheduleClear => 'Zeitplan entfernen';

  @override
  String get composeScheduleTimePast => 'Einen Zeitpunkt in der Zukunft wählen';

  @override
  String get composeScheduleFailed => 'E-Mail konnte nicht geplant werden';

  @override
  String get scheduledEmpty => 'Keine geplanten E-Mails';

  @override
  String scheduledSendsAt(String time) {
    return 'Wird gesendet $time';
  }

  @override
  String get scheduledCancel => 'Senden abbrechen';

  @override
  String get scheduledCancelFailed =>
      'Geplante E-Mail konnte nicht abgebrochen werden';

  @override
  String get scheduledStatusPending => 'Wartet auf Bestätigung';

  @override
  String get scheduledStatusScheduled => 'Geplant';

  @override
  String get scheduledStatusSending => 'Wird gesendet';

  @override
  String get scheduledStatusOverdue => 'Überfällig';

  @override
  String get scheduledStatusFailed => 'Fehlgeschlagen';

  @override
  String get scheduledStatusError => 'Abgelehnt';

  @override
  String get draftsEmpty => 'Keine Entwürfe';

  @override
  String get draftsNoRecipients => 'Keine Empfänger';

  @override
  String get draftsDeleteFailed => 'Entwurf konnte nicht gelöscht werden';

  @override
  String get draftOpenFailed => 'Entwurf konnte nicht geöffnet werden';

  @override
  String get draftSaveFailed => 'Entwurf konnte nicht gespeichert werden';

  @override
  String get composeDiscardDraft => 'Entwurf verwerfen';

  @override
  String get composeDiscardDraftTitle => 'Diesen Entwurf verwerfen?';

  @override
  String get composeDiscardDraftMessage =>
      'Er wird von allen deinen Geräten gelöscht.';

  @override
  String get profileLoadFailed => 'Profildaten konnten nicht geladen werden';

  @override
  String get profileSelectPicture => 'Profilbild auswählen';

  @override
  String get profileUploadError => 'Beim Upload ist ein Fehler aufgetreten';

  @override
  String get profileUpdateFailed => 'Profil konnte nicht aktualisiert werden';

  @override
  String get authEnterUsername => 'Bitte einen Benutzernamen eingeben';

  @override
  String createIdentityFailed(String error) {
    return 'Identität konnte nicht erstellt werden: $error';
  }

  @override
  String get dateYesterday => 'Gestern';

  @override
  String get notFoundTitle => 'Seite nicht gefunden';

  @override
  String get notFoundBackToInbox => 'Zurück zum Posteingang';

  @override
  String get startupErrorTitle => 'Nmail konnte nicht starten';

  @override
  String get startupErrorBody =>
      'Die lokalen Daten konnten nicht geladen werden. Kopiere die Details unten und melde sie auf GitHub, damit das Problem behoben werden kann.';

  @override
  String get startupErrorWebHint =>
      'Meist liegt es an blockiertem Website-Speicher, einem privaten Fenster oder einer Browser-Erweiterung. Lade die Seite neu oder erlaube dieser Website, Daten zu speichern.';

  @override
  String get startupErrorDetails => 'Fehlerdetails';

  @override
  String get startupErrorCopyDetails => 'Details kopieren';

  @override
  String get startupErrorReport => 'Auf GitHub melden';

  @override
  String get backgroundPresetAnimatedWaves => 'Animierte Wellen';

  @override
  String get backgroundPresetSoftGradient => 'Sanfter Verlauf';

  @override
  String get backgroundPresetBloomImage => 'Blüte';

  @override
  String get relaySetupSearching => 'Suche nach deiner Relay-Liste...';

  @override
  String get relaySetupUnreachableTitle => 'Kein Relay erreichbar';

  @override
  String get relaySetupUnreachableDescription =>
      'Solange kein Relay antwortet, lässt sich nicht sagen, ob deine Relay-Liste existiert. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get relaySetupRetry => 'Erneut versuchen';

  @override
  String get relaySetupMissingTitle => 'Deine Relay-Liste wurde nicht gefunden';

  @override
  String get relaySetupMissingDescription =>
      'Deine Relay-Liste sagt Apps, wo dein Konto lebt. Wenn du eine hast, sag uns, wo wir suchen sollen. Wenn nicht, kannst du jetzt eine anlegen.';

  @override
  String get relaySetupHintLabel => 'Wo sollen wir suchen?';

  @override
  String get relaySetupHintHelper =>
      'Ein Relay, eine Nostr-Adresse oder ein nprofile. Es darf auch das einer anderen Person sein.';

  @override
  String get relaySetupHintHint => 'wss://relay.example.com';

  @override
  String get relaySetupHintErrorEmpty =>
      'Gib ein Relay, eine Nostr-Adresse oder ein nprofile ein';

  @override
  String get relaySetupHintErrorNpub =>
      'Ein npub enthält kein Relay. Nutze ein nprofile, eine Nostr-Adresse oder eine Relay-URL.';

  @override
  String get relaySetupHintErrorMalformed =>
      'Das ist weder ein Relay noch eine Nostr-Adresse noch ein nprofile';

  @override
  String get relaySetupSearch => 'Suchen';

  @override
  String get relaySetupHintNotFound =>
      'Dort liegt keine Relay-Liste für dein Konto';

  @override
  String get relaySetupHintUnreachable => 'Dieses Relay ist nicht erreichbar';

  @override
  String get relaySetupHintNip05NotFound =>
      'Diese Nostr-Adresse nennt kein Relay';

  @override
  String get relaySetupHintNip05Unreachable =>
      'Diese Nostr-Adresse konnte nicht aufgelöst werden';

  @override
  String get relaySetupFoundTitle => 'Relay-Liste gefunden';

  @override
  String relaySetupFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Relays',
      one: '$count Relay',
    );
    return '$_temp0';
  }

  @override
  String get relaySetupUseFoundList => 'Diese Liste verwenden';

  @override
  String get relaySetupSearchAgain => 'Woanders suchen';

  @override
  String get relaySetupOr => 'oder';

  @override
  String get relaySetupCreate => 'Neue Relay-Liste anlegen';

  @override
  String get relaySetupCreateDescription =>
      'Du kannst sie jederzeit in den Einstellungen ändern.';

  @override
  String get mailboxFolders => 'Ordner';

  @override
  String get mailboxTags => 'Labels';

  @override
  String get mailboxNewFolder => 'Neuer Ordner';

  @override
  String get mailboxNewTag => 'Neues Label';

  @override
  String get mailboxEditFolder => 'Ordner bearbeiten';

  @override
  String get mailboxEditTag => 'Label bearbeiten';

  @override
  String get mailboxEdit => 'Bearbeiten';

  @override
  String get mailboxName => 'Name';

  @override
  String get mailboxNameTaken => 'Dieser Name ist bereits vergeben';

  @override
  String get mailboxColor => 'Farbe';

  @override
  String get mailboxColorAuto => 'Automatische Farbe';

  @override
  String colorName(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'red': 'Rot',
      'pink': 'Rosa',
      'orange': 'Orange',
      'yellow': 'Gelb',
      'green': 'Grün',
      'darkGreen': 'Dunkelgrün',
      'lightBlue': 'Hellblau',
      'cyan': 'Cyan',
      'blue': 'Blau',
      'lavender': 'Lavendel',
      'purple': 'Lila',
      'gray': 'Grau',
      'brown': 'Braun',
      'other': 'Farbe',
    });
    return '$_temp0';
  }

  @override
  String get mailboxColorCustom => 'Eigene Farbe';

  @override
  String get mailboxColorHue => 'Farbton';

  @override
  String get mailboxColorHex => 'Hex-Code';

  @override
  String get mailboxRules => 'Regeln';

  @override
  String get mailboxRulesFolderHelp =>
      'E-Mails, die alle ausgefüllten Bedingungen erfüllen, landen in diesem Ordner.';

  @override
  String get mailboxRulesTagHelp =>
      'E-Mails, die alle ausgefüllten Bedingungen erfüllen, erhalten dieses Label.';

  @override
  String get mailboxRuleFrom => 'Von';

  @override
  String get mailboxRuleFromHint => 'github.com, alice@example.com';

  @override
  String get mailboxRuleListHelper => 'Mehrere Werte durch Kommas trennen';

  @override
  String get mailboxRuleSubject => 'Betreff enthält';

  @override
  String get mailboxRuleAttachment => 'Anhänge';

  @override
  String get mailboxRuleAnyAttachment => 'Egal';

  @override
  String get mailboxRuleWithAttachment => 'Mit';

  @override
  String get mailboxRuleWithoutAttachment => 'Ohne';

  @override
  String mailboxRuleSummaryFrom(String values) {
    return 'Von $values';
  }

  @override
  String mailboxRuleSummarySubject(String values) {
    return 'Betreff enthält $values';
  }

  @override
  String get mailboxRuleSummaryWithAttachment => 'Mit Anhängen';

  @override
  String get mailboxRuleSummaryWithoutAttachment => 'Ohne Anhänge';

  @override
  String get mailboxSaveFailed =>
      'Speichern fehlgeschlagen. Versuch es noch einmal.';

  @override
  String mailboxDeleteTitle(String name) {
    return '\"$name\" löschen?';
  }

  @override
  String mailboxDeleteFolderMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Seine $count E-Mails kehren in den Posteingang oder zu Gesendet zurück.',
      one: 'Seine E-Mail kehrt in den Posteingang oder zu Gesendet zurück.',
      zero: 'Der Ordner ist leer.',
    );
    return '$_temp0';
  }

  @override
  String mailboxDeleteTagMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Das Label wird von $count E-Mails entfernt.',
      one: 'Das Label wird von 1 E-Mail entfernt.',
      zero: 'Keine E-Mail hat dieses Label.',
    );
    return '$_temp0';
  }

  @override
  String get mailboxMoveTo => 'Verschieben nach';

  @override
  String get mailboxApply => 'Anwenden';

  @override
  String get mailboxAppliedByRule => 'Durch eine Regel vergeben';

  @override
  String get mailboxNoFolders =>
      'Erstelle einen Ordner, um E-Mails von Hand oder per Regel abzulegen.';

  @override
  String get mailboxNoTags =>
      'Erstelle ein Label, um E-Mails von Hand oder per Regel zu markieren.';

  @override
  String mailboxRemoveTag(String name) {
    return '$name entfernen';
  }

  @override
  String get mailboxEmptyFolder => 'Dieser Ordner ist leer';

  @override
  String get mailboxEmptyTag => 'Keine E-Mail hat dieses Label';

  @override
  String get mailboxSettingsTitle => 'Ordner und Labels';

  @override
  String mailboxUnreadCount(int count) {
    return '$count ungelesen';
  }

  @override
  String mailboxPendingSenders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Absender warten',
      one: '$count Absender wartet',
    );
    return '$_temp0';
  }

  @override
  String get senderAccept => 'Absender akzeptieren';

  @override
  String get senderBlock => 'Absender blockieren';

  @override
  String get senderUnblock => 'Absender entsperren';

  @override
  String get senderVerdictFailed => 'Absender konnte nicht aktualisiert werden';

  @override
  String get requestsAccept => 'Akzeptieren';

  @override
  String get requestsBlock => 'Blockieren';

  @override
  String requestsEmailCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count E-Mails',
      one: '$count E-Mail',
    );
    return '$_temp0';
  }

  @override
  String get requestsAcceptAll => 'Alle akzeptieren';

  @override
  String get requestsAcceptAllTitle => 'Alle Absender akzeptieren?';

  @override
  String requestsAcceptAllMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Alle $count Absender in Anfragen werden akzeptiert und ihre E-Mails in den Posteingang verschoben.',
      one:
          'Der Absender in Anfragen wird akzeptiert und seine E-Mails werden in den Posteingang verschoben.',
    );
    return '$_temp0';
  }

  @override
  String get emailRequestBanner =>
      'Akzeptiere diesen Absender, um seine E-Mails im Posteingang zu erhalten.';

  @override
  String get emailBlockedBanner => 'Du hast diesen Absender blockiert.';

  @override
  String pendingSendersBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Absender warten in Anfragen',
      one: '$count neuer Absender wartet in Anfragen',
    );
    return '$_temp0';
  }

  @override
  String get pendingSendersBannerReview => 'Ansehen';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Version $version verfügbar';
  }

  @override
  String get settingsUpdateInstall => 'Aktualisieren';

  @override
  String get settingsUpdateReload => 'Neu laden';

  @override
  String get leftRailSettingsUpdateAvailable =>
      'Einstellungen, Update verfügbar';

  @override
  String get inboxMenuUpdateAvailable => 'Menü, Update verfügbar';

  @override
  String get settingsBackup => 'Sicherung';

  @override
  String get backupIntro =>
      'Eine Sicherung ist eine Datei mit deinen E-Mails, Ordnern, Entwürfen, Einstellungen und Kontakten. Deine E-Mails bleiben darin verschlüsselt: Nur dein Schlüssel kann sie öffnen. Bewahre sie an einem sicheren Ort auf, um deine E-Mails zurückzuholen, falls ein Server sie verliert.';

  @override
  String get backupExport => 'Sicherung exportieren';

  @override
  String get backupExportSubtitle =>
      'Speichere dein ganzes Postfach in einer Datei';

  @override
  String get backupRestore => 'Sicherung wiederherstellen';

  @override
  String get backupRestoreSubtitle =>
      'Hol die E-Mails einer Sicherung dieses Kontos zurück';

  @override
  String backupExportSaved(String path) {
    return 'Sicherung gespeichert: $path';
  }

  @override
  String backupExportMissingBlobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count große E-Mails konnten nicht aufgenommen werden: Ihr Inhalt ist nicht verfügbar',
      one:
          '1 große E-Mail konnte nicht aufgenommen werden: Ihr Inhalt ist nicht verfügbar',
    );
    return '$_temp0';
  }

  @override
  String backupExportFailed(String error) {
    return 'Export der Sicherung fehlgeschlagen: $error';
  }

  @override
  String get backupRestored => 'Sicherung wiederhergestellt';

  @override
  String backupRestoreRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ungültige Elemente wurden übersprungen',
      one: '1 ungültiges Element wurde übersprungen',
    );
    return '$_temp0';
  }

  @override
  String get backupRestoreWrongAccount =>
      'Diese Sicherung gehört zu einem anderen Konto. Wechsle zu diesem Konto und stelle sie dann wieder her.';

  @override
  String get backupRestoreInvalidFile =>
      'Diese Datei ist keine Nmail-Sicherung';

  @override
  String backupRestoreFailed(String error) {
    return 'Wiederherstellung der Sicherung fehlgeschlagen: $error';
  }

  @override
  String get backupMailTitle => 'Andere Mail-Apps';

  @override
  String get backupMailDescription =>
      'Eine mbox-Datei pro Ordner, die Thunderbird, Apple Mail und die meisten Mail-Apps importieren können. Deine E-Mails sind darin nicht verschlüsselt.';

  @override
  String get backupExportMail => 'E-Mails exportieren';

  @override
  String backupExportMailSaved(String path) {
    return 'E-Mails exportiert: $path';
  }

  @override
  String backupExportMailMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count E-Mails konnten nicht aufgenommen werden: Ihr Inhalt ist nicht verfügbar',
      one:
          '1 E-Mail konnte nicht aufgenommen werden: Ihr Inhalt ist nicht verfügbar',
    );
    return '$_temp0';
  }

  @override
  String backupExportMailFailed(String error) {
    return 'Export der E-Mails fehlgeschlagen: $error';
  }

  @override
  String get settingsStorage => 'Speicher';

  @override
  String get storageIntro =>
      'Nmail speichert deine E-Mails und die Nostr-Events, die sie gebracht haben, auf diesem Gerät. So funktioniert es offline und kann dein Postfach ohne Netzwerk wiederherstellen.';

  @override
  String get storageOnDevice => 'Auf diesem Gerät';

  @override
  String get storageMail => 'E-Mails';

  @override
  String get storageMailSubtitle =>
      'Deine entschlüsselten E-Mails, bereit zum Lesen';

  @override
  String get storageNostrEvents => 'Nostr-Events';

  @override
  String get storageNostrEventsSubtitle =>
      'Die Events deiner Relays, so wie sie ankamen';

  @override
  String get storageLargeEmails => 'Große E-Mails';

  @override
  String get storageLargeEmailsSubtitle =>
      'Zu groß für ein Nostr-Event, verschlüsselt aufbewahrt';

  @override
  String get storageAttachments => 'Anhänge';

  @override
  String get storageAttachmentsSubtitle =>
      'Aus deinen E-Mails kopiert, bei Bedarf neu erstellt';

  @override
  String get storageCleanUp => 'Aufräumen';

  @override
  String get storageCleanUpDescription =>
      'Löscht die Kopien der Anhänge: Nmail erstellt sie beim Öffnen aus ihrer E-Mail neu. Komprimiert außerdem die Datenbanken. Deine E-Mails bleiben auf diesem Gerät.';

  @override
  String get storageFreeSpace => 'Speicher freigeben';

  @override
  String storageFreeSpaceSubtitle(String size) {
    return '$size lassen sich ohne Verlust freigeben';
  }

  @override
  String get storageNothingToFree => 'Im Moment nichts freizugeben';

  @override
  String storageFreeSpaceFailed(String error) {
    return 'Speicher konnte nicht freigegeben werden: $error';
  }

  @override
  String get emailNotDownloaded => 'E-Mail nicht heruntergeladen';

  @override
  String emailNotDownloadedSized(String size) {
    return 'E-Mail nicht heruntergeladen ($size)';
  }

  @override
  String get emailNotDownloadedDescription =>
      'Diese E-Mail ist größer als das Limit für automatische Downloads ihres Absenders.';

  @override
  String emailDownloadSized(String size) {
    return 'Herunterladen ($size)';
  }

  @override
  String get emailDownloadFailed =>
      'Diese E-Mail konnte nicht heruntergeladen werden';

  @override
  String get settingsAutoDownload => 'Automatischer Download';

  @override
  String get settingsAutoDownloadDescription =>
      'Eine E-Mail über der gewählten Größe wartet, bis du sie herunterlädst. Von blockierten Absendern werden nur kleine E-Mails heruntergeladen.';

  @override
  String get settingsAutoDownloadAccepted => 'Akzeptierte Absender';

  @override
  String get settingsAutoDownloadOthers => 'Absender in Anfragen';

  @override
  String get settingsAutoDownloadSmallOnly => 'Nur kleine E-Mails';

  @override
  String get settingsAutoDownloadAlways => 'Immer';

  @override
  String settingsAutoDownloadUpTo(String size) {
    return 'Bis $size';
  }

  @override
  String signerRequestsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Anfragen warten auf deinen Signierer',
      one: '$count Anfrage wartet auf deinen Signierer',
    );
    return '$_temp0';
  }

  @override
  String get signerRequestsTitle => 'Wartet auf deinen Signierer';

  @override
  String signerRequestsHint(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'browserExtension': 'In deiner Browser-Erweiterung bestätigen.',
      'signerApp': 'In deiner Signier-App bestätigen.',
      'bunker': 'In deinem Remote-Signierer bestätigen.',
      'other': 'In deinem Signierer bestätigen.',
    });
    return '$_temp0';
  }

  @override
  String signerRequestsSign(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Signaturen',
      one: '$count Signatur',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsEncrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Verschlüsselungen',
      one: '$count Verschlüsselung',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsDecrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Entschlüsselungen',
      one: '$count Entschlüsselung',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsConnect(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Verbindungsanfragen',
      one: '$count Verbindungsanfrage',
    );
    return '$_temp0';
  }

  @override
  String get getTheApp => 'App herunterladen';

  @override
  String getAppDownloadFor(String platform) {
    return 'Für $platform herunterladen';
  }

  @override
  String get getAppTitle => 'Nmail auf all deinen Geräten';

  @override
  String get getAppBody =>
      'Melde dich mit demselben Konto an, um all deine Nachrichten wiederzufinden.';

  @override
  String get getAppInstallZapstore => 'Mit Zapstore installieren';

  @override
  String get getAppDownloadApk => 'APK herunterladen';

  @override
  String get getAppAllDownloads => 'Alle Downloads auf GitHub';

  @override
  String get menuAbout => 'Über Nmail';

  @override
  String get menuHide => 'Nmail ausblenden';

  @override
  String get menuHideOthers => 'Andere ausblenden';

  @override
  String get menuShowAll => 'Alle einblenden';

  @override
  String get menuQuit => 'Nmail beenden';

  @override
  String get menuEdit => 'Bearbeiten';

  @override
  String get menuRedo => 'Wiederholen';

  @override
  String get menuView => 'Darstellung';

  @override
  String get menuWindow => 'Fenster';

  @override
  String get menuMinimize => 'Im Dock ablegen';

  @override
  String get menuZoom => 'Zoomen';

  @override
  String get menuBringAllToFront => 'Alle nach vorne bringen';

  @override
  String get menuHelp => 'Hilfe';
}
