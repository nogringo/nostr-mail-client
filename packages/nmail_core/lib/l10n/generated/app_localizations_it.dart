// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get actionCancel => 'Annulla';

  @override
  String get actionSave => 'Salva';

  @override
  String get actionDelete => 'Elimina';

  @override
  String get actionAdd => 'Aggiungi';

  @override
  String get actionClear => 'Cancella';

  @override
  String get actionContinue => 'Continua';

  @override
  String get actionCopy => 'Copia';

  @override
  String get actionOpen => 'Apri';

  @override
  String get actionReset => 'Reimposta';

  @override
  String get actionUndo => 'Annulla';

  @override
  String get actionRemove => 'Rimuovi';

  @override
  String get actionRename => 'Rinomina';

  @override
  String get actionDiscard => 'Scarta';

  @override
  String get actionKeepEditing => 'Continua a modificare';

  @override
  String get actionFinish => 'Fine';

  @override
  String get discardChangesTitle => 'Scartare le modifiche?';

  @override
  String get discardChangesMessage =>
      'Hai modifiche non salvate. Uscendo ora andranno perse.';

  @override
  String get stateLoadingEllipsis => 'Caricamento...';

  @override
  String get stateResetting => 'Reimpostazione...';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsAppearance => 'Aspetto';

  @override
  String get settingsBackground => 'Sfondo';

  @override
  String get settingsDynamicTheme => 'Tema dinamico';

  @override
  String get settingsDynamicThemeSubtitle =>
      'Genera colori dall\'immagine di sfondo';

  @override
  String get settingsThemeColor => 'Colore del tema';

  @override
  String get settingsPaletteStyle => 'Stile tavolozza';

  @override
  String settingsPaletteStyleName(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'tonalSpot': 'Tonale',
      'fidelity': 'Fedeltà',
      'monochrome': 'Monocromatico',
      'neutral': 'Neutro',
      'vibrant': 'Vivace',
      'expressive': 'Espressivo',
      'content': 'Contenuto',
      'rainbow': 'Arcobaleno',
      'fruitSalad': 'Macedonia',
      'other': 'Tonale',
    });
    return '$_temp0';
  }

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsLanguageSystem => 'Predefinita di sistema';

  @override
  String get settingsLanguageDialogTitle => 'Scegli una lingua';

  @override
  String get settingsNotifications => 'Notifiche';

  @override
  String get settingsMessages => 'Messaggi';

  @override
  String get settingsEnableNotifications => 'Attiva le notifiche';

  @override
  String get settingsEnableNotificationsSubtitle =>
      'Ricevi un avviso quando arriva una nuova email.';

  @override
  String get notificationChannelName => 'Email';

  @override
  String get notificationChannelDescription => 'Notifiche delle nuove email';

  @override
  String get notificationNewEmail => 'Nuova email';

  @override
  String get settingsUnifiedPushDistributorMissingTitle =>
      'Notifiche push non disponibili';

  @override
  String get settingsUnifiedPushDistributorMissingSubtitle =>
      'Installa un distributore UnifiedPush come Sunup per ricevere le notifiche in background.';

  @override
  String get settingsUnifiedPushDistributorInstallSunup => 'Installa Sunup';

  @override
  String get settingsAlwaysLoadImages => 'Carica sempre le immagini';

  @override
  String get settingsAlwaysLoadImagesSubtitle =>
      'Le immagini sono bloccate per impostazione predefinita per la privacy';

  @override
  String get settingsScreenSecurity => 'Sicurezza schermo';

  @override
  String get settingsScreenSecuritySubtitle =>
      'Blocca gli screenshot e nasconde i contenuti nelle app recenti';

  @override
  String get settingsPreferNostr => 'Ricevi tramite Nostr';

  @override
  String get settingsPreferNostrSubtitle =>
      'Se disattivato, le email inviate ai tuoi indirizzi NIP-05 passano per SMTP';

  @override
  String get settingsPreferNostrSaveFailed =>
      'Salvataggio non riuscito. Riprova.';

  @override
  String get settingsIdentities => 'Identità';

  @override
  String get settingsEmailSignatureDefault => 'Inviato con Nmail';

  @override
  String get signaturesTitle => 'Firme';

  @override
  String get signaturesListHeader => 'Le tue firme';

  @override
  String signaturesEmptyDescription(String text) {
    return 'Finché non ne crei una, le email terminano con \"$text\".';
  }

  @override
  String get signaturesLegacyName => 'Firma';

  @override
  String get signaturesNew => 'Nuova firma';

  @override
  String get signaturesEdit => 'Modifica firma';

  @override
  String get signaturesDefaultHeader => 'Predefinita';

  @override
  String get signaturesDefaultDescription =>
      'Per gli indirizzi senza una scelta propria.';

  @override
  String get signatureUseNew => 'Nuove email';

  @override
  String get signatureUseReply => 'Risposte e inoltri';

  @override
  String get signatureNone => 'Nessuna firma';

  @override
  String signatureInheritDefault(String name) {
    return 'Predefinita ($name)';
  }

  @override
  String get signatureName => 'Nome';

  @override
  String get signatureNameHint => 'Per esempio: Lavoro, Personale';

  @override
  String get signatureNameTaken => 'Un\'altra firma ha questo nome';

  @override
  String get signatureContent => 'Contenuto';

  @override
  String get signatureContentHint => 'Il tuo nome, ruolo, link...';

  @override
  String get signatureAddImage => 'Aggiungi un\'immagine';

  @override
  String get signatureImageFailed => 'Impossibile aggiungere l\'immagine.';

  @override
  String get signatureSaveFailed => 'Salvataggio non riuscito. Riprova.';

  @override
  String signatureDeleteTitle(String name) {
    return 'Eliminare \"$name\"?';
  }

  @override
  String get signatureDeleteMessage =>
      'Gli indirizzi che la usano invieranno senza firma.';

  @override
  String get composeSignatureImagesFailed =>
      'Impossibile caricare le immagini della firma. L\'email parte senza di esse.';

  @override
  String get settingsDohServer => 'Server DNS-over-HTTPS';

  @override
  String get settingsDohServerDescription =>
      'Verifica se un indirizzo Nostr riceve anche email.';

  @override
  String get settingsDohServerHelper =>
      'Lascia vuoto per il server predefinito.';

  @override
  String get settingsDohServerInvalid => 'Inserisci un indirizzo https://';

  @override
  String get settingsSchedulerDvms => 'Invio programmato';

  @override
  String get settingsSchedulerDvmsDescription =>
      'Questi servizi inviano le tue email all\'ora scelta. Basta che uno sia online.';

  @override
  String get settingsSchedulerDvmAdd => 'Aggiungi un servizio';

  @override
  String get settingsSchedulerDvmDefault => 'Servizio predefinito';

  @override
  String get settingsSchedulerDvmSilent => 'Non risponde';

  @override
  String get settingsSchedulerDvmHelper =>
      'Inserisci un npub, o un nprofile per indicare anche i suoi relay.';

  @override
  String get settingsSchedulerDvmInvalid => 'Inserisci un npub o un nprofile';

  @override
  String get settingsSchedulerDvmSaveFailed =>
      'Salvataggio non riuscito. Riprova.';

  @override
  String get settingsHosting => 'Hosting';

  @override
  String get settingsDebugTools => 'Strumenti di debug';

  @override
  String get aboutDebugToolsUnlocked =>
      'Gli strumenti di debug sono ora disponibili nelle Impostazioni';

  @override
  String get settingsCopySyncCode => 'Copia codice di sincronizzazione';

  @override
  String get settingsSyncCodeCopied => 'Codice di sincronizzazione copiato';

  @override
  String get settingsSyncCodeAuthReason =>
      'Chiunque abbia il tuo codice di sincronizzazione può accedere al tuo account.';

  @override
  String get settingsSyncCodeAuthMacosReason =>
      'copiare il tuo codice di sincronizzazione';

  @override
  String get deviceAuthTitle => 'Conferma la tua identità';

  @override
  String get settingsLogOut => 'Esci';

  @override
  String get actionLogOut => 'Esci';

  @override
  String get logoutDialogTitle => 'Uscire da questo account?';

  @override
  String get logoutDialogMessage =>
      'Questo account e i suoi dati locali vengono rimossi da questo dispositivo. I tuoi messaggi restano sui tuoi relay e tornano al prossimo accesso.';

  @override
  String get settingsResetApplication => 'Reimposta applicazione';

  @override
  String get settingsResetConfirmMessage =>
      'Verranno eliminati tutti i dati locali, comprese le impostazioni e le immagini di sfondo, e verrai disconnesso.\n\nQuesta azione non può essere annullata.';

  @override
  String get settingsResetApplicationFailed =>
      'Impossibile reimpostare l\'applicazione';

  @override
  String get settingsDeleteAccount => 'Elimina account';

  @override
  String get settingsDeleteAccountTitle => 'Eliminare questo account?';

  @override
  String get settingsDeleteAccountMessage =>
      'Ai tuoi relay viene chiesto di cancellare i tuoi messaggi e il tuo profilo, e l\'account viene rimosso da questo dispositivo.';

  @override
  String get settingsDeleteAccountWarning =>
      'Questa azione non può essere annullata. Nulla di ciò che viene cancellato può essere recuperato.';

  @override
  String get settingsDeleteAccountConfirmWord => 'ELIMINA';

  @override
  String settingsDeleteAccountConfirmLabel(String word) {
    return 'Digita $word per confermare';
  }

  @override
  String get settingsDeleteAccountSignFailed =>
      'La richiesta non è stata firmata. Non è stato eliminato nulla.';

  @override
  String get accountDeletedTitle => 'Account eliminato da questo dispositivo';

  @override
  String accountDeletedRelayCount(int erased, int total) {
    return '$erased di $total relay hanno cancellato i tuoi dati';
  }

  @override
  String get accountDeletedRelayErased => 'Cancellato';

  @override
  String get accountDeletedRelayNotErased => 'Non cancellato';

  @override
  String get accountDeletedRelayPending => 'Invio';

  @override
  String get accountDeletedPendingNote =>
      'I relay rimanenti verranno ricontattati alla prossima apertura dell\'app.';

  @override
  String get settingsAbout => 'Informazioni';

  @override
  String get settingsDeveloper => 'Sviluppatore';

  @override
  String get settingsLicense => 'Licenza';

  @override
  String get settingsSourceCode => 'Codice sorgente';

  @override
  String get settingsSourceCodeSubtitle => 'Vedi su GitHub';

  @override
  String get settingsPrivacyPolicy => 'Informativa sulla privacy';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Dettagli sulla privacy per l\'Apple App Store';

  @override
  String get settingsEarlyAccess => 'Accesso anticipato';

  @override
  String get settingsEarlyAccessMessage =>
      'Nmail e il protocollo che la alimenta sono ancora molto giovani. Tutto è pensato per funzionare al meglio, ma possono comparire bug e alcune cose possono sembrare lente o mancanti. Grazie di essere tra i primi utenti.';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsThemeLight => 'Chiaro';

  @override
  String get settingsThemeDark => 'Scuro';

  @override
  String get settingsCommunityThemes => 'Temi della community';

  @override
  String get communityThemesFilterAll => 'Tutti';

  @override
  String get communityThemesSearchHint => 'Cerca temi';

  @override
  String get communityThemesWithImage => 'Con immagine';

  @override
  String get communityThemesWithoutImage => 'Senza immagine';

  @override
  String get communityThemesEmpty => 'Nessun tema trovato';

  @override
  String get communityThemesRetry => 'Riprova';

  @override
  String get communityThemesImageError =>
      'Impossibile scaricare l\'immagine di sfondo di questo tema';

  @override
  String get communityThemesAllColors => 'Tutti i colori';

  @override
  String get communityThemesNoMatch =>
      'Nessun tema corrisponde a questi filtri';

  @override
  String get communityThemesSensitive => 'Contenuto sensibile';

  @override
  String get communityThemesUnfollowedImage =>
      'Immagine di qualcuno che non segui';

  @override
  String get communityThemesUnfollowedNotice =>
      'Le immagini di chi non segui sono nascoste.';

  @override
  String get communityThemesShowAll => 'Mostra tutto';

  @override
  String get communityThemesShowImage => 'Mostra immagine';

  @override
  String get communityThemesUnfollowedShownNotice =>
      'Le immagini di chi non segui sono visibili.';

  @override
  String get communityThemesHideAll => 'Nascondi tutto';

  @override
  String get communityThemesHideImage => 'Nascondi immagine';

  @override
  String get communityThemesShow => 'Mostra';

  @override
  String get communityThemesShare => 'Condividi il mio tema';

  @override
  String get communityThemesShareName => 'Nome del tema';

  @override
  String get communityThemesSharePublic =>
      'Tutti potranno vedere e applicare questo tema.';

  @override
  String get communityThemesSharePublicWithImage =>
      'Tutti potranno vedere e applicare questo tema, immagine di sfondo compresa.';

  @override
  String get communityThemesShareNsfw => 'Contenuto NSFW';

  @override
  String get communityThemesShareAction => 'Condividi';

  @override
  String get communityThemesShareError => 'Impossibile condividere il tuo tema';

  @override
  String communityThemesShareCopy(String title) {
    return 'Il tuo aspetto è già il tema pubblicato \"$title\". Modificalo per condividere un nuovo tema.';
  }

  @override
  String get communityThemesShareCopyUnnamed =>
      'Il tuo aspetto è già un tema pubblicato. Modificalo per condividere un nuovo tema.';

  @override
  String get communityThemeApply => 'Applica';

  @override
  String get communityThemeCurrent => 'Tema attuale';

  @override
  String get communityThemeCopyLink => 'Copia link';

  @override
  String communityThemeByAuthor(String name) {
    return 'Di $name';
  }

  @override
  String get communityThemeNotFound => 'Tema non trovato';

  @override
  String get communityThemeMuteAuthor => 'Silenzia autore';

  @override
  String communityThemeMuteTitle(String name) {
    return 'Silenziare $name?';
  }

  @override
  String get communityThemeMuteMessage => 'Non vedrai più i suoi temi.';

  @override
  String get communityThemeMuteAction => 'Silenzia';

  @override
  String get communityThemeMuteError => 'Impossibile silenziare questo autore';

  @override
  String get communityThemeReport => 'Segnala tema';

  @override
  String get communityThemeReportTitle => 'Segnala questo tema';

  @override
  String get communityThemeReportNudity => 'Nudità o contenuti sessuali';

  @override
  String get communityThemeReportProfanity => 'Contenuti offensivi o d\'odio';

  @override
  String get communityThemeReportIllegal => 'Contenuti illegali';

  @override
  String get communityThemeReportSpam => 'Spam';

  @override
  String get communityThemeReportOther => 'Altro';

  @override
  String get communityThemeReportAuthor => 'Segnala anche l\'autore';

  @override
  String get communityThemeReportAuthorHint =>
      'Riguarda tutti i suoi contenuti, non solo i temi.';

  @override
  String get communityThemeReportPublic =>
      'Tutti potranno vedere la tua segnalazione.';

  @override
  String get communityThemeReportAction => 'Segnala';

  @override
  String get communityThemeReportError => 'Impossibile inviare la segnalazione';

  @override
  String get settingsBackgroundDefaultLabel => 'Colore di sistema';

  @override
  String get settingsBackgroundSelectLabel => 'Seleziona immagine di sfondo';

  @override
  String get settingsBackgroundDeleteLabel => 'Elimina immagine di sfondo';

  @override
  String get settingsBackgroundAddLabel => 'Aggiungi immagine di sfondo';

  @override
  String get settingsBackgroundDeleteTitle => 'Elimina sfondo';

  @override
  String get settingsBackgroundDeleteMessage =>
      'Rimuovere questa immagine dagli sfondi salvati?';

  @override
  String get settingsBackgroundDeleteFailed =>
      'Impossibile eliminare l\'immagine';

  @override
  String get settingsBackgroundDialogTitle => 'Sfondo';

  @override
  String get settingsBackgroundSelectFile => 'Seleziona file';

  @override
  String get settingsBackgroundPasteUrl => 'Incolla URL';

  @override
  String get settingsBackgroundUrlTitle => 'URL dello sfondo';

  @override
  String get settingsBackgroundUrlHint => 'https://esempio.it/immagine.jpg';

  @override
  String get settingsBackgroundCopyFailed => 'Impossibile copiare l\'immagine';

  @override
  String get settingsBackgroundUrlError =>
      'Immagine non accessibile (errore CORS o di rete)';

  @override
  String get settingsBackgroundDownloadFailed =>
      'Impossibile scaricare l\'immagine';

  @override
  String get hostingRecommended => 'Consigliati:';

  @override
  String hostingWillBeAddedAs(String url) {
    return 'Sarà aggiunto come: $url';
  }

  @override
  String get relayAddTitle => 'Aggiungi relay';

  @override
  String get relayUrlLabel => 'URL del relay';

  @override
  String get relayUrlHint => 'wss://relay.esempio.it';

  @override
  String get relayInvalidUrl => 'URL del relay non valida';

  @override
  String get relayDirection => 'Direzione';

  @override
  String get relayReadWrite => 'Lettura e scrittura';

  @override
  String get relayRead => 'Lettura';

  @override
  String get relayWrite => 'Scrittura';

  @override
  String get relayReadWriteDescription => 'Entrambe contemporaneamente';

  @override
  String get relayReadDescription => 'Riceve ciò che è destinato a te';

  @override
  String get relayWriteDescription => 'Pubblica dal tuo account';

  @override
  String get relayMarkerReadWrite => 'lettura/scrittura';

  @override
  String get relayMarkerRead => 'lettura';

  @override
  String get relayMarkerWrite => 'scrittura';

  @override
  String get relayInboxOutboxTitle => 'Relay di entrata e uscita';

  @override
  String get relayInboxOutboxDescription =>
      'Relay su cui il tuo account pubblica e legge.';

  @override
  String get relayAdd => 'Aggiungi relay';

  @override
  String get relayRemoveTooltip => 'Rimuovi relay';

  @override
  String get relayKeepOneTooltip =>
      'Il tuo elenco di relay deve contenere almeno un relay';

  @override
  String get relayInboxOutboxEmpty =>
      'Nessun relay di entrata/uscita configurato';

  @override
  String get dmRelayAddTitle => 'Aggiungi relay DM';

  @override
  String get dmRelaySectionTitle => 'Relay DM';

  @override
  String get dmRelayDescription =>
      'Relay che ricevono i tuoi messaggi cifrati.';

  @override
  String get dmRelayAdd => 'Aggiungi relay DM';

  @override
  String get dmRelayEmpty => 'Nessun relay DM configurato';

  @override
  String get privateRelayAddTitle => 'Aggiungi relay privato';

  @override
  String get privateRelaySectionTitle => 'Relay privati';

  @override
  String get privateRelayDescription =>
      'Relay che conservano i tuoi dati privati, come le bozze.';

  @override
  String get privateRelayAdd => 'Aggiungi relay privato';

  @override
  String get privateRelayEmpty => 'Nessun relay privato configurato';

  @override
  String get privateRelayLoadFailed =>
      'Impossibile leggere i tuoi relay privati. Riapri questa pagina per riprovare.';

  @override
  String get bridgeAddTitle => 'Aggiungi bridge';

  @override
  String get bridgeDomainLabel => 'Dominio del bridge';

  @override
  String get bridgeDomainHint => 'bridge.esempio.it';

  @override
  String get bridgeInvalidDomain => 'Dominio non valido';

  @override
  String get bridgeSectionTitle => 'Bridge';

  @override
  String get bridgeDescription =>
      'Domini che ti danno un indirizzo email standard.';

  @override
  String get bridgeAdd => 'Aggiungi bridge';

  @override
  String get bridgeEmpty => 'Nessun bridge configurato';

  @override
  String get bridgeDefault => 'Bridge predefinito';

  @override
  String get blossomAddTitle => 'Aggiungi server Blossom';

  @override
  String get blossomServerUrlLabel => 'URL del server';

  @override
  String get blossomServerUrlHint => 'https://blossom.esempio.it';

  @override
  String get blossomInvalidUrl => 'URL del server non valida';

  @override
  String get blossomSectionTitle => 'Hosting file';

  @override
  String get blossomDescription =>
      'Server che conservano i tuoi allegati e le tue immagini.';

  @override
  String get blossomAdd => 'Aggiungi server';

  @override
  String get blossomRemoveTooltip => 'Rimuovi server';

  @override
  String get blossomEmpty => 'Nessun server Blossom configurato';

  @override
  String get blossomInboxSectionTitle => 'Server in arrivo';

  @override
  String get blossomInboxDescription =>
      'Server che ricevono le email grandi che ti vengono inviate.';

  @override
  String get blossomInboxEmpty =>
      'Nessun server in arrivo, i mittenti usano il tuo hosting file';

  @override
  String get connectivitySectionTitle => 'Connessione in tempo reale';

  @override
  String connectivityConnectedCount(int connected, int total) {
    return '$connected di $total relay connessi';
  }

  @override
  String get connectivityConnected => 'Connesso';

  @override
  String get connectivityDisconnected => 'Non connesso';

  @override
  String get connectivityDeviceOffline => 'Nessuna connessione di rete';

  @override
  String get syncStatusSectionTitle => 'Stato sincronizzazione';

  @override
  String get syncStatusEmpty => 'Nessun dato di sincronizzazione disponibile';

  @override
  String get syncStatusResync => 'Risincronizza';

  @override
  String get syncStatusResyncSubtitle =>
      'Se la posta in arrivo sembra incompleta, scarica di nuovo tutto dai tuoi relay.';

  @override
  String get syncStatusBeginningOfTime => 'Inizio dei tempi';

  @override
  String get identitiesTitle => 'Identità';

  @override
  String get identitiesEmptyTitle => 'Nessuna identità ancora';

  @override
  String get identitiesEmptyMessage =>
      'Creane una per inviare email da un indirizzo personalizzato.';

  @override
  String get identitiesCreate => 'Crea identità';

  @override
  String get accountsTitle => 'Account';

  @override
  String get accountsRemove => 'Rimuovi account';

  @override
  String get accountsRemoveTitle => 'Rimuovere questo account?';

  @override
  String accountsRemoveMessage(String name) {
    return '$name verrà rimosso da questo dispositivo e i suoi dati locali verranno cancellati: email, contatti e impostazioni. Nulla viene eliminato dai relay.';
  }

  @override
  String get accountsRemoveKeyWarning =>
      'Salva prima il codice di sincronizzazione di questo account. Senza di esso non potrai più accedere.';

  @override
  String get accountsRemoveLastWarning =>
      'È il tuo ultimo account, quindi verrai disconnesso.';

  @override
  String get accountsRemoveFailed => 'Impossibile rimuovere questo account';

  @override
  String get accountSignerPrivateKey => 'Codice di sincronizzazione';

  @override
  String get accountSignerExtension => 'Estensione del browser';

  @override
  String get accountSignerApp => 'App di firma';

  @override
  String get accountSignerBunker => 'Firmatario remoto';

  @override
  String get accountSignerExternal => 'Firmatario esterno';

  @override
  String get debugToolsEmailTesting => 'Test email';

  @override
  String get debugToolsCreateOldTrashed => 'Crea email vecchia nel cestino';

  @override
  String get debugToolsCreateOldTrashedDescription =>
      'Crea un\'email di test nel cestino vecchia di 31 giorni. Usala per testare la funzione \"Elimina email vecchie\".';

  @override
  String get debugToolsTriggerNotification => 'Attiva notifica di test';

  @override
  String get debugToolsTriggerNotificationDescription =>
      'Mostra una notifica locale come se fosse arrivata una nuova email, per testare la visualizzazione della notifica e la gestione del tocco.';

  @override
  String get debugToolsSync => 'Sincronizzazione';

  @override
  String get debugToolsClearSyncCoverage =>
      'Cancella la copertura di sincronizzazione';

  @override
  String get debugToolsClearSyncCoverageDescription =>
      'Dimentica quali periodi sono già stati recuperati da ciascun relay, così il motore di sincronizzazione recupera di nuovo tutta la cronologia. Nessun messaggio viene eliminato.';

  @override
  String get debugToolsHide => 'Nascondi gli strumenti di debug';

  @override
  String get debugToolsHideDescription =>
      'Rimuove gli strumenti di debug dalle Impostazioni. Per mostrarli di nuovo, tocca 7 volte il riquadro Nmail in \"Informazioni\".';

  @override
  String get debugNotificationPermissionDenied =>
      'Autorizzazione alle notifiche negata.';

  @override
  String get folderInbox => 'Posta in arrivo';

  @override
  String get folderSent => 'Inviate';

  @override
  String get folderTrash => 'Cestino';

  @override
  String get folderArchive => 'Archivio';

  @override
  String get folderRequests => 'Richieste';

  @override
  String get folderSpam => 'Spam';

  @override
  String get folderScheduled => 'Programmate';

  @override
  String get folderDrafts => 'Bozze';

  @override
  String get inboxEmptyInbox => 'Nessuna email';

  @override
  String get inboxEmptySent => 'Nessuna email inviata';

  @override
  String get inboxEmptyTrash => 'Il cestino è vuoto';

  @override
  String get inboxEmptyArchive => 'L\'archivio è vuoto';

  @override
  String get inboxEmptyRequests => 'Nessuna richiesta';

  @override
  String get inboxEmptyRequestsHint =>
      'Le email dei nuovi mittenti arrivano qui. Accetta un mittente per ricevere le sue email in Posta in arrivo.';

  @override
  String get inboxEmptySpam => 'Nessuno spam';

  @override
  String get inboxSyncFromRelays => 'Aggiorna';

  @override
  String get inboxSearch => 'Cerca';

  @override
  String get inboxSync => 'Aggiorna';

  @override
  String get inboxMenu => 'Menu';

  @override
  String get inboxClearSelection => 'Deseleziona';

  @override
  String inboxSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selezionate',
      one: '$count selezionata',
    );
    return '$_temp0';
  }

  @override
  String get inboxCopyNpub => 'Copia npub';

  @override
  String get inboxCopyEmail => 'Copia indirizzo email';

  @override
  String get inboxAddAccount => 'Aggiungi account';

  @override
  String get inboxLogout => 'Esci';

  @override
  String get inboxAccount => 'Account';

  @override
  String get inboxCompose => 'Scrivi';

  @override
  String get inboxEditProfile => 'Modifica profilo';

  @override
  String get inboxSettings => 'Impostazioni';

  @override
  String get inboxDeleteOldEmailsTitle => 'Elimina email vecchie';

  @override
  String inboxDeleteOldEmailsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count email',
      one: '$count email',
    );
    return 'Verranno eliminate definitivamente $_temp0 più vecchie di 30 giorni.\n\nQuesta azione non può essere annullata.';
  }

  @override
  String get inboxDeleteFailed => 'Eliminazione non riuscita';

  @override
  String inboxDeleteFailedDescription(String error) {
    return 'Impossibile eliminare le email: $error';
  }

  @override
  String inboxTrashCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count email nel cestino',
      one: '$count email nel cestino',
    );
    return '$_temp0';
  }

  @override
  String get inboxDeleteOlderThan30Days =>
      'Elimina quelle più vecchie di 30 giorni';

  @override
  String get inboxEmptyTrashAction => 'Svuota cestino';

  @override
  String get inboxEmptyTrashTitle => 'Svuotare il cestino?';

  @override
  String inboxEmptyTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tutte le $count email',
      one: '$count email',
    );
    return 'Verranno eliminate definitivamente $_temp0 nel cestino.\n\nQuesta azione non può essere annullata.';
  }

  @override
  String inboxSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count email nello spam',
      one: '$count email nello spam',
    );
    return '$_temp0';
  }

  @override
  String get inboxEmptySpamAction => 'Svuota spam';

  @override
  String get inboxEmptySpamTitle => 'Svuotare lo spam?';

  @override
  String inboxEmptySpamMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tutte le $count email',
      one: '$count email',
    );
    return 'Verranno eliminate definitivamente $_temp0 nello spam.\n\nQuesta azione non può essere annullata.';
  }

  @override
  String inboxDeleteSelectedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count email',
      one: '$count email',
    );
    return 'Verranno eliminate definitivamente $_temp0.\n\nQuesta azione non può essere annullata.';
  }

  @override
  String get inboxSearchHint => 'Cerca in tutte le email';

  @override
  String get inboxCloseSearch => 'Chiudi ricerca';

  @override
  String get inboxShowReadingPane => 'Mostra riquadro di lettura';

  @override
  String get inboxHideReadingPane => 'Nascondi riquadro di lettura';

  @override
  String get inboxReadingPaneEmpty => 'Seleziona un\'email';

  @override
  String get inboxSelectAll => 'Seleziona tutto';

  @override
  String get inboxMoreActions => 'Altre azioni';

  @override
  String get emailReply => 'Rispondi';

  @override
  String get emailForward => 'Inoltra';

  @override
  String get emailArchive => 'Archivia';

  @override
  String get emailUnarchive => 'Sposta dall\'archivio';

  @override
  String get emailMarkAsRead => 'Segna come letta';

  @override
  String get emailMarkAsUnread => 'Segna come non letta';

  @override
  String get emailMoveToTrash => 'Sposta nel cestino';

  @override
  String get emailRestore => 'Ripristina';

  @override
  String get emailDeletePermanently => 'Elimina definitivamente';

  @override
  String get emailNoSubject => '(Nessun oggetto)';

  @override
  String emailExtraRecipients(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count altri destinatari',
      one: '$count altro destinatario',
    );
    return '$_temp0';
  }

  @override
  String get emailUnread => 'Non letto';

  @override
  String emailAttachmentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count allegati',
      one: '$count allegato',
    );
    return '$_temp0';
  }

  @override
  String get emailSelectRow => 'Seleziona';

  @override
  String get emailNotFound => 'Email non trovata';

  @override
  String get emailPrevious => 'Email precedente';

  @override
  String get emailNext => 'Email successiva';

  @override
  String emailSenderNpub(String npub) {
    return 'npub del mittente: $npub';
  }

  @override
  String get emailDeletePermanentlyTitle => 'Eliminare definitivamente?';

  @override
  String get emailDeletePermanentlyMessage =>
      'Questa azione non può essere annullata.';

  @override
  String get emailDefaultFilename => 'email';

  @override
  String get emailAttachmentDefaultFilename => 'allegato';

  @override
  String emailSaved(String path) {
    return 'Email salvata: $path';
  }

  @override
  String emailSaveFailed(String error) {
    return 'Impossibile salvare l\'email: $error';
  }

  @override
  String get emailRawContentUnavailable =>
      'Impossibile caricare il contenuto dell\'email';

  @override
  String get emailRepostFailedEvent =>
      'Impossibile recuperare l\'evento per il repost';

  @override
  String get emailRepostSuccess => 'Email ripubblicata con successo';

  @override
  String emailRepostFailed(String error) {
    return 'Impossibile ripubblicare l\'email: $error';
  }

  @override
  String get emailAttachmentLoadFailed => 'Impossibile caricare l\'allegato';

  @override
  String get emailFileSaved => 'Allegato salvato in Download';

  @override
  String emailFileSaveFailed(String error) {
    return 'Impossibile salvare il file: $error';
  }

  @override
  String get emailShare => 'Condividi';

  @override
  String emailFileShareFailed(String error) {
    return 'Impossibile condividere il file: $error';
  }

  @override
  String emailDownloadedAllSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Scaricati $count file con successo',
      one: 'Scaricato $count file con successo',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedAllFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossibile scaricare $count file',
      one: 'Impossibile scaricare $count file',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedMixed(int success, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      success,
      locale: localeName,
      other: 'Scaricati $success file',
      one: 'Scaricato $success file',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed non riusciti',
      one: '$failed non riuscito',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get emailDownload => 'Scarica';

  @override
  String get emailImageLoadFailed => 'Impossibile caricare l\'immagine';

  @override
  String get emailCopyImage => 'Copia immagine';

  @override
  String get emailCopyImageFailed => 'Impossibile copiare l\'immagine';

  @override
  String get emailPdfLoadFailed => 'Impossibile caricare il PDF';

  @override
  String get emailActionReply => 'Rispondi';

  @override
  String get emailActionReplyAll => 'Rispondi a tutti';

  @override
  String get emailActionForward => 'Inoltra';

  @override
  String get emailActionArchive => 'Archivia';

  @override
  String get emailActionUnarchive => 'Sposta dall\'archivio';

  @override
  String get emailActionMarkRead => 'Segna letta';

  @override
  String get emailActionMarkUnread => 'Segna non letta';

  @override
  String get emailActionNip59 => 'Eventi NIP-59';

  @override
  String get emailActionRepost => 'Repost';

  @override
  String get emailActionDownload => 'Scarica email';

  @override
  String get emailActionViewSource => 'Mostra sorgente';

  @override
  String get emailMoreActions => 'Altre azioni';

  @override
  String get emailMoreOptions => 'Altre opzioni';

  @override
  String get emailShowRecipients => 'Mostra destinatari';

  @override
  String get emailImagesHidden => 'Immagini nascoste per privacy';

  @override
  String get emailLoadImages => 'Carica immagini';

  @override
  String get emailRecipientTo => 'A';

  @override
  String get emailRecipientCc => 'Cc';

  @override
  String get emailRecipientBcc => 'Ccn';

  @override
  String get emailAttachmentsTitle => 'Allegati';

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
  String get emailDownloadAll => 'Scarica tutto';

  @override
  String get emailDeliverySending => 'Invio in corso';

  @override
  String get emailDeliveryWaitingForNetwork => 'In attesa di rete';

  @override
  String emailDeliveryNotDeliveredTo(String names) {
    return 'Non consegnato a $names';
  }

  @override
  String get emailDeliveryDetails => 'Dettagli';

  @override
  String get emailDeliveryRetry => 'Riprova';

  @override
  String get emailDeliveryTitle => 'Stato dell\'invio';

  @override
  String get emailDeliveryDelivered => 'Consegnato';

  @override
  String get emailDeliveryNotDelivered => 'Non consegnato';

  @override
  String get emailDeliveryHandedToBridge => 'Consegnato al bridge';

  @override
  String get emailDeliveryAccepted => 'Accettato';

  @override
  String get emailDeliveryWaiting => 'In attesa';

  @override
  String get emailDeliveryRefused => 'Rifiutato';

  @override
  String get emailDeliveryBlob => 'Contenuto cifrato';

  @override
  String get emailDeliverySelfCopy => 'La tua copia, per gli altri dispositivi';

  @override
  String get emailDeliveryNoRelayList =>
      'Nessun elenco di relay per ricevere email';

  @override
  String get emailNip59Dismiss => 'Chiudi';

  @override
  String get emailNip59Title => 'Eventi NIP-59';

  @override
  String get emailNip59GiftWrap => 'Gift Wrap';

  @override
  String get emailNip59Seal => 'Seal';

  @override
  String get emailNip59Rumor => 'Rumor';

  @override
  String get emailNip59CopyJson => 'Copia JSON';

  @override
  String emailNip59Kind(int kind) {
    return 'Kind $kind';
  }

  @override
  String get emailNip59NotAvailable => 'Non disponibile';

  @override
  String get authHeaderTitle => 'Accedi a Nmail';

  @override
  String get authSyncCodeLabel => 'Codice di sincronizzazione';

  @override
  String get authInvalidSyncCode => 'Codice di sincronizzazione non valido';

  @override
  String get authShowSyncCode => 'Mostra codice di sincronizzazione';

  @override
  String get authHideSyncCode => 'Nascondi codice di sincronizzazione';

  @override
  String get authLogIn => 'Accedi';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get authWrongPassword => 'Password errata';

  @override
  String get authBunkerConnectionFailed => 'Impossibile connettersi al bunker';

  @override
  String get authBunkerApprovalRequired =>
      'Approva questo accesso nel tuo bunker';

  @override
  String get authBunkerOpenApproval => 'Apri';

  @override
  String get authCreateAccount => 'Crea un account';

  @override
  String get authMoreOptions => 'Altre opzioni';

  @override
  String get authLogInWithExtension => 'Accedi con un\'estensione del browser';

  @override
  String get authInstallExtension => 'Installa un\'estensione del browser';

  @override
  String get authLogInWithSignerApp => 'Accedi con un\'app di firma';

  @override
  String get authLogInWithNostrConnect => 'Accedi con Nostr Connect';

  @override
  String get authNostrConnectTitle => 'Scansiona con la tua app di firma';

  @override
  String get authNostrConnectHint =>
      'Scansiona questo codice con la tua app di firma Nostr, oppure copia il link e incollalo lì.';

  @override
  String get authNostrConnectFailed =>
      'Impossibile connettersi alla tua app di firma. Chiudi questa finestra e riprova.';

  @override
  String get authCopyLink => 'Copia link';

  @override
  String get authRegisterPrompt => 'Cosa devono vedere gli altri?';

  @override
  String get authDisplayNameLabel => 'Nome visualizzato';

  @override
  String get authDisplayNameHint => 'es. Alice';

  @override
  String get authDisplayNamePublicHelper =>
      'Chiunque può vedere questo nome, non solo le persone a cui scrivi.';

  @override
  String get authShareLanguage => 'Mostra pubblicamente la mia lingua';

  @override
  String authShareLanguageBenefit(String language) {
    return '$language. Chi ti scrive saprà quale lingua usare.';
  }

  @override
  String get authBackToLogin => 'Torna all\'accesso';

  @override
  String get authUnableRetrieveCode =>
      'Impossibile recuperare il codice di sincronizzazione';

  @override
  String get authYourSyncCode => 'Il tuo codice di sincronizzazione';

  @override
  String get authSyncCodeIntro =>
      'Questo codice è la chiave del tuo account. Ti dà il controllo totale e ti permette di:';

  @override
  String get authSyncCodeFeatureRestore =>
      'Ripristinare il tuo account su qualsiasi dispositivo';

  @override
  String get authSyncCodeFeatureLogin => 'Accedere ad altre app Nostr';

  @override
  String get authSyncCodeWarning =>
      'Non condividere mai questo codice con nessuno. Conservalo in un posto sicuro. Potrai sempre ritrovarlo nelle Impostazioni.';

  @override
  String get authCopied => 'Copiato!';

  @override
  String get authCopySyncCode => 'Copia codice di sincronizzazione';

  @override
  String get authContinueToInbox => 'Vai alla posta in arrivo';

  @override
  String get composeTitle => 'Nuovo messaggio';

  @override
  String get composeTo => 'A';

  @override
  String get composeAddMore => 'Aggiungi altri';

  @override
  String get composeHideExpanded => 'Nascondi Cc/Ccn/Da';

  @override
  String get composeShowExpanded => 'Mostra Cc/Ccn/Da';

  @override
  String get composeExpandedFieldsButtonLabel => 'Cc, Da';

  @override
  String get composeCc => 'Cc';

  @override
  String get composeBcc => 'Ccn';

  @override
  String composeRecipientSendViaSmtp(String address) {
    return 'Invia tramite SMTP a $address';
  }

  @override
  String get composeRecipientSendViaNostr => 'Invia tramite Nostr';

  @override
  String composeRecipientMoveTo(String field) {
    return 'Sposta in $field';
  }

  @override
  String get composeRecipientEdit => 'Modifica';

  @override
  String composeRecipientNostrNotFound(String address) {
    return 'Nessuna chiave Nostr trovata per $address';
  }

  @override
  String composeRecipientNostrUnreachable(String domain) {
    return '$domain non ha risposto';
  }

  @override
  String get composeSubject => 'Oggetto';

  @override
  String get composeAttachFile => 'Allega file';

  @override
  String get composePlaceholder => 'Componi email';

  @override
  String get composeFrom => 'Da';

  @override
  String get composeSendAs => 'Invia come';

  @override
  String get composeFromNostrOnly => 'Solo Nostr';

  @override
  String get composeCreateNewIdentity => 'Crea nuova identità';

  @override
  String get composeRemoveAttachment => 'Rimuovi allegato';

  @override
  String get composeRenameAttachment => 'Rinomina allegato';

  @override
  String get composeAttachmentFilename => 'Nome del file';

  @override
  String get composeSend => 'Invia';

  @override
  String get composeMoreSendOptions => 'Altre opzioni di invio';

  @override
  String get composeSendAsDeniable => 'Invia come privato negabile';

  @override
  String get composeSendAsSigned => 'Invia come privato firmato';

  @override
  String get composeSendAsPublic => 'Invia come pubblico';

  @override
  String get composeScheduleAsDeniable => 'Pianifica come privato negabile';

  @override
  String get composeScheduleAsSigned => 'Pianifica come privato firmato';

  @override
  String get composeScheduleAsPublic => 'Pianifica come pubblico';

  @override
  String get composeModePrivateDeniableDescription =>
      'Email criptata. Senza firma, quindi negabile se necessario.';

  @override
  String get composeModePrivateSignedDescription =>
      'Email criptata. La firma dimostra che sei l\'autore.';

  @override
  String get composeModePublicDescription =>
      'Evento pubblico che chiunque può leggere. Senza crittografia.';

  @override
  String get composePublicSendTitle => 'Rendere pubblico questo messaggio?';

  @override
  String get composePublicSendMessage =>
      'Non sarà criptato. Chiunque potrà leggerlo, non solo i destinatari.';

  @override
  String get composeResolvingNip05 => 'Risoluzione NIP-05...';

  @override
  String get contactSourceAddressBook => 'Rubrica';

  @override
  String get contactSourceEmailHistory => 'Cronologia email';

  @override
  String get contactSourceFollowing => 'Seguiti';

  @override
  String get contactSourceCachedProfile => 'Profilo in cache';

  @override
  String get contactSourceNip05Verified => 'Verificato NIP-05';

  @override
  String get contactsTitle => 'Contatti';

  @override
  String get contactsAdd => 'Aggiungi contatto';

  @override
  String get contactsAddButton => 'Aggiungi';

  @override
  String get contactsAddToContacts => 'Aggiungi ai contatti';

  @override
  String get personCardCompose => 'Scrivi un\'email';

  @override
  String get personCardViewContact => 'Visualizza contatto';

  @override
  String get personCardCopyEmail => 'Copia indirizzo email';

  @override
  String personCardViaBridge(String bridge) {
    return 'Tramite $bridge';
  }

  @override
  String get contactsSync => 'Sincronizza contatti';

  @override
  String get contactsRetry => 'Riprova aggiornamenti contatto in sospeso';

  @override
  String get contactsSearchHint => 'Cerca contatti';

  @override
  String get contactsEmpty => 'Ancora nessun contatto';

  @override
  String get contactsSearchEmpty => 'Nessun contatto corrispondente';

  @override
  String get contactsSelectPrompt => 'Seleziona un contatto';

  @override
  String get contactsCreateTitle => 'Nuovo contatto';

  @override
  String get contactsEditTitle => 'Modifica contatto';

  @override
  String get contactsNameLabel => 'Nome';

  @override
  String get contactsEmailsLabel => 'Indirizzi email';

  @override
  String get contactsAddEmailHint => 'Aggiungi indirizzo email';

  @override
  String get contactsPhonesLabel => 'Numeri di telefono';

  @override
  String get contactsAddPhoneHint => 'Aggiungi numero di telefono';

  @override
  String get contactsMoreFields => 'Altri campi';

  @override
  String get contactsOrganizationLabel => 'Azienda';

  @override
  String get contactsJobTitleLabel => 'Ruolo';

  @override
  String get contactsBirthdayLabel => 'Compleanno';

  @override
  String get contactsBirthdayAdd => 'Aggiungi compleanno';

  @override
  String get contactsBirthdayDayLabel => 'Giorno';

  @override
  String get contactsBirthdayMonthLabel => 'Mese';

  @override
  String get contactsBirthdayYearLabel => 'Anno';

  @override
  String get contactsNostrLabel => 'Identità Nostr';

  @override
  String get contactsAddNostrHint =>
      'Aggiungi npub, nprofile, chiave pubblica hex o NIP-05';

  @override
  String get contactsNoteLabel => 'Note';

  @override
  String get contactsCancel => 'Annulla';

  @override
  String get contactsSave => 'Salva';

  @override
  String get contactsNameRequired => 'Il nome è obbligatorio';

  @override
  String contactsInvalidEmail(String value) {
    return 'Indirizzo email non valido: $value';
  }

  @override
  String contactsInvalidPhone(String value) {
    return 'Numero di telefono non valido: $value';
  }

  @override
  String contactsInvalidNostrIdentifier(String value) {
    return 'Identità Nostr non valida: $value';
  }

  @override
  String get contactsEdit => 'Modifica contatto';

  @override
  String get contactsCopyVCard => 'Copia vCard';

  @override
  String get contactsVCardCopied => 'vCard copiata';

  @override
  String get contactsDelete => 'Elimina';

  @override
  String get contactsDeleteTitle => 'Eliminare il contatto?';

  @override
  String get contactsDeleteBody =>
      'Questo rimuove il contatto dalla tua rubrica privata.';

  @override
  String get contactsEmailsTitle => 'Email';

  @override
  String get contactsPhonesTitle => 'Telefono';

  @override
  String get contactsBirthdayTitle => 'Compleanno';

  @override
  String get contactsNostrTitle => 'Nostr';

  @override
  String get contactsNoteTitle => 'Note';

  @override
  String get contactsCall => 'Chiama';

  @override
  String get contactsSendSms => 'Invia SMS';

  @override
  String get contactsImport => 'Importa contatti';

  @override
  String get contactsExport => 'Esporta contatti';

  @override
  String get contactsExportEmpty => 'Nessun contatto da esportare';

  @override
  String contactsExportSaved(String path) {
    return 'Contatti esportati: $path';
  }

  @override
  String contactsExportFailed(String error) {
    return 'Esportazione dei contatti non riuscita: $error';
  }

  @override
  String get contactsExportFilename => 'contatti';

  @override
  String get contactsImportEmpty => 'Nessun contatto trovato nel file';

  @override
  String contactsImportFailed(String error) {
    return 'Importazione dei contatti non riuscita: $error';
  }

  @override
  String contactsImportSummary(int imported, int skipped) {
    return '$imported importati, $skipped ignorati';
  }

  @override
  String get contactsImportConflictTitle => 'Contatti già presenti';

  @override
  String contactsImportConflictBody(int count) {
    return '$count dei contatti importati esistono già. Come gestirli?';
  }

  @override
  String get contactsImportMergeAll => 'Unisci tutto';

  @override
  String get contactsImportReplaceAll => 'Sostituisci tutto';

  @override
  String get contactsImportSkip => 'Ignora duplicati';

  @override
  String get profileEditTitle => 'Modifica profilo';

  @override
  String get profileShareTitle => 'Profilo';

  @override
  String get profileDisplayNameLabel => 'Nome visualizzato';

  @override
  String get profileDisplayNameHint => 'Il tuo nome completo o pseudonimo';

  @override
  String get profileUsernameLabel => 'Nome utente';

  @override
  String get profileUsernameHint => 'identificativo';

  @override
  String get profileAboutLabel => 'Informazioni';

  @override
  String get profileAboutHint => 'Una breve biografia su di te';

  @override
  String get profileAdvanced => 'Avanzate';

  @override
  String get profilePictureUrlLabel => 'URL dell\'immagine';

  @override
  String get profilePictureUrlHint => 'https://esempio.it/avatar.png';

  @override
  String get profileChangePicture => 'Cambia foto profilo';

  @override
  String get profileLanguagesTitle => 'Lingue';

  @override
  String get profileLanguagesDescription =>
      'In ordine di preferenza. La prima è la tua lingua principale.';

  @override
  String get profileLanguagesEmpty => 'Nessuna lingua impostata';

  @override
  String get profileLanguageAdd => 'Aggiungi lingua';

  @override
  String get profileLanguageAddTitle => 'Aggiungi una lingua';

  @override
  String get profileLanguageSearchHint => 'Nome o codice, ad es. es-AR';

  @override
  String get profileLanguageNoMatch => 'Nessuna lingua trovata';

  @override
  String get profileLanguageRemoveTooltip => 'Rimuovi lingua';

  @override
  String get profileLanguagesSuggested => 'Suggerimenti:';

  @override
  String get onboardingPage1Title => 'Benvenuto su Nmail';

  @override
  String get onboardingPage1Body =>
      'Scopri un\'esperienza email decentralizzata che mette te al comando. Un nuovo modo di comunicare, centrato su di te.';

  @override
  String get onboardingPage2Title => 'Una rete che non appartiene a nessuno';

  @override
  String get onboardingPage2Body =>
      'I tuoi messaggi viaggiano attraverso Nostr, una rete globale di server indipendenti. Nessuna singola azienda possiede la tua casella di posta.';

  @override
  String get onboardingPage3Title => 'Libertà di scelta';

  @override
  String get onboardingPage3Body =>
      'Non sei mai legato a un singolo provider. Cambia bridge o relay in qualsiasi momento senza perdere la tua identità o i tuoi contatti.';

  @override
  String get onboardingPage4Title => 'Un\'identità per tutto';

  @override
  String get onboardingPage4Body =>
      'Usa il tuo account per inviare email, seguire profili o usare altre app. Un\'identità permanente che funziona in molte applicazioni diverse.';

  @override
  String get onboardingAppUsageEmail => 'Email';

  @override
  String get onboardingAppUsageSocial => 'Social network';

  @override
  String get onboardingAppUsageArticles => 'Articoli';

  @override
  String get onboardingAppUsageShortVideos => 'Video brevi';

  @override
  String get onboardingAppUsageMusic => 'Musica';

  @override
  String get onboardingAppUsageMessaging => 'Messaggistica';

  @override
  String get onboardingAppUsageVideoCalls => 'Videochiamate';

  @override
  String get onboardingAppUsageAppStore => 'App store';

  @override
  String get onboardingAppUsageLiveStreaming => 'Dirette';

  @override
  String get onboardingAppUsageCommunities => 'Community';

  @override
  String get onboardingAppUsagePayments => 'Pagamenti';

  @override
  String get onboardingPage5Title => 'Costruito per il futuro';

  @override
  String get onboardingPage5Body =>
      'Beneficia di un\'architettura moderna pensata per la privacy. Nmail ti aiuta a passare in modo fluido a un modo di comunicare più sicuro e resiliente.';

  @override
  String get onboardingPage6Title => 'Accesso anticipato';

  @override
  String get onboardingPage6Body =>
      'Nmail e il protocollo che la alimenta sono ancora molto giovani. Tutto è pensato per funzionare al meglio, ma possono comparire bug e alcune cose possono sembrare lente o mancanti. Grazie di essere tra i primi utenti. La tua pazienza aiuta a plasmare ciò che verrà.';

  @override
  String get onboardingSkip => 'Salta';

  @override
  String get onboardingNext => 'Avanti';

  @override
  String get onboardingDone => 'Fine';

  @override
  String get createIdentityTitle => 'Crea identità';

  @override
  String get createIdentityAddress => 'Indirizzo';

  @override
  String get createIdentityCustomUsername => 'Nome utente personalizzato';

  @override
  String get createIdentityBridge => 'Bridge';

  @override
  String get createIdentityNoBridges => 'Nessun bridge disponibile';

  @override
  String get createIdentityBridgeHint => 'bridge.com';

  @override
  String get createIdentityPreview => 'Anteprima';

  @override
  String get createIdentityPreviewEmpty =>
      'Inserisci un indirizzo e seleziona un bridge per vedere l\'anteprima';

  @override
  String get createIdentityAlreadyExists => 'Questa identità esiste già';

  @override
  String get leftRailSettings => 'Impostazioni';

  @override
  String get linkOpenTitle => 'Aprire il link?';

  @override
  String get linkCopied => 'Link copiato';

  @override
  String get debugNotAuthenticated => 'Non autenticato';

  @override
  String get debugTestEmailCreated =>
      'Email di test creata e spostata nel cestino (31 giorni)';

  @override
  String get debugTestEmailPartial =>
      'Email creata e spostata nel cestino, ma impossibile aggiornare il timestamp';

  @override
  String get debugSyncCoverageCleared =>
      'Copertura di sincronizzazione cancellata';

  @override
  String debugError(String error) {
    return 'Errore: $error';
  }

  @override
  String get composeSelectAttachments => 'Seleziona allegati';

  @override
  String composePickFilesFailed(String error) {
    return 'Impossibile selezionare i file: $error';
  }

  @override
  String get composeFilePickerMissingTitle =>
      'Selettore di file non disponibile';

  @override
  String get composeFilePickerMissingDescription =>
      'Attiva l\'app di sistema File o installa un gestore di file.';

  @override
  String composeAttachmentsTooLarge(String files, String limit) {
    return 'Impossibile allegare $files: gli allegati sono limitati a $limit per email';
  }

  @override
  String get composePasteAsPlainText => 'Incolla senza formattazione';

  @override
  String get composePasteFailed => 'Impossibile leggere gli appunti';

  @override
  String get composeForwardPartsFailed =>
      'Impossibile caricare alcune immagini o allegati';

  @override
  String get composeOriginalMessage => 'Messaggio originale';

  @override
  String get composeRemoveQuote => 'Rimuovi';

  @override
  String composeQuoteAttribution(String date, String time, String sender) {
    return 'Il giorno $date alle ore $time $sender ha scritto:';
  }

  @override
  String get composeForwardedMessage =>
      '---------- Messaggio inoltrato ----------';

  @override
  String composeForwardFrom(String sender) {
    return 'Da: $sender';
  }

  @override
  String composeForwardDate(String date, String time) {
    return 'Data: $date alle ore $time';
  }

  @override
  String composeForwardSubject(String subject) {
    return 'Oggetto: $subject';
  }

  @override
  String composeForwardTo(String recipients) {
    return 'A: $recipients';
  }

  @override
  String composeForwardCc(String recipients) {
    return 'Cc: $recipients';
  }

  @override
  String get composeInvalidRecipient => 'Formato destinatario non valido';

  @override
  String get composeAddRecipient => 'Aggiungi almeno un destinatario';

  @override
  String get composeSendFailed => 'Impossibile inviare l\'email';

  @override
  String composeRecipientLanguages(String name, String languages) {
    return 'Lingue parlate da $name: $languages';
  }

  @override
  String composeRecipientsUnreachable(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names non hanno un elenco di relay e non possono ricevere email',
      one: '$names non ha un elenco di relay e non può ricevere email',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUnchecked(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Impossibile verificare se $names possono ricevere email. Controlla la connessione.',
      one:
          'Impossibile verificare se $names può ricevere email. Controlla la connessione.',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUncheckedQueued(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Impossibile verificare per ora se $names possono ricevere email. La tua email partirà appena sarai di nuovo online.',
      one:
          'Impossibile verificare per ora se $names può ricevere email. La tua email partirà appena sarai di nuovo online.',
    );
    return '$_temp0';
  }

  @override
  String get composeSenderUnreachable =>
      'Il tuo account non ha un elenco di relay. Aggiungine uno nelle impostazioni per inviare email.';

  @override
  String get composeScheduleSend => 'Pianifica invio';

  @override
  String get composeScheduleClear => 'Rimuovi la programmazione';

  @override
  String get composeScheduleTimePast => 'Scegli un orario futuro';

  @override
  String get composeScheduleFailed => 'Impossibile pianificare l\'email';

  @override
  String get scheduledEmpty => 'Nessuna email programmata';

  @override
  String scheduledSendsAt(String time) {
    return 'Invio $time';
  }

  @override
  String get scheduledCancel => 'Annulla invio';

  @override
  String get scheduledCancelFailed =>
      'Impossibile annullare l\'email programmata';

  @override
  String get scheduledStatusPending => 'In attesa di conferma';

  @override
  String get scheduledStatusScheduled => 'Programmata';

  @override
  String get scheduledStatusSending => 'Invio in corso';

  @override
  String get scheduledStatusOverdue => 'In ritardo';

  @override
  String get scheduledStatusFailed => 'Non riuscito';

  @override
  String get scheduledStatusError => 'Rifiutato';

  @override
  String get draftsEmpty => 'Nessuna bozza';

  @override
  String get draftsNoRecipients => 'Nessun destinatario';

  @override
  String get draftsDeleteFailed => 'Impossibile eliminare la bozza';

  @override
  String get draftOpenFailed => 'Impossibile aprire la bozza';

  @override
  String get draftSaveFailed => 'Impossibile salvare la bozza';

  @override
  String get composeDiscardDraft => 'Elimina bozza';

  @override
  String get composeDiscardDraftTitle => 'Eliminare questa bozza?';

  @override
  String get composeDiscardDraftMessage =>
      'Verrà eliminata da tutti i tuoi dispositivi.';

  @override
  String get profileLoadFailed => 'Impossibile caricare i dati del profilo';

  @override
  String get profileSelectPicture => 'Seleziona foto profilo';

  @override
  String get profileUploadError =>
      'Si è verificato un errore durante l\'upload';

  @override
  String get profileUpdateFailed => 'Impossibile aggiornare il profilo';

  @override
  String get authEnterUsername => 'Inserisci un nome utente';

  @override
  String createIdentityFailed(String error) {
    return 'Impossibile creare l\'identità: $error';
  }

  @override
  String get dateYesterday => 'Ieri';

  @override
  String get notFoundTitle => 'Pagina non trovata';

  @override
  String get notFoundBackToInbox => 'Torna alla posta in arrivo';

  @override
  String get startupErrorTitle => 'Nmail non è riuscito ad avviarsi';

  @override
  String get startupErrorBody =>
      'Il caricamento dei dati locali non è riuscito. Copia i dettagli qui sotto e segnalali su GitHub per far correggere il problema.';

  @override
  String get startupErrorWebHint =>
      'Le cause più comuni sono l\'archiviazione del sito bloccata, una finestra privata o un\'estensione del browser. Prova a ricaricare la pagina oppure consenti a questo sito di memorizzare dati.';

  @override
  String get startupErrorDetails => 'Dettagli dell\'errore';

  @override
  String get startupErrorCopyDetails => 'Copia i dettagli';

  @override
  String get startupErrorReport => 'Segnala su GitHub';

  @override
  String get backgroundPresetAnimatedWaves => 'Onde animate';

  @override
  String get backgroundPresetSoftGradient => 'Gradiente morbido';

  @override
  String get backgroundPresetBloomImage => 'Fioritura';

  @override
  String get relaySetupSearching => 'Ricerca del tuo elenco di relay...';

  @override
  String get relaySetupUnreachableTitle => 'Nessun relay raggiungibile';

  @override
  String get relaySetupUnreachableDescription =>
      'Finché nessun relay risponde, non possiamo sapere se il tuo elenco esiste. Controlla la connessione e riprova.';

  @override
  String get relaySetupRetry => 'Riprova';

  @override
  String get relaySetupMissingTitle =>
      'Non abbiamo trovato il tuo elenco di relay';

  @override
  String get relaySetupMissingDescription =>
      'Il tuo elenco di relay dice alle app dove vive il tuo account. Se ne hai uno, dicci dove cercare. Altrimenti puoi crearne uno adesso.';

  @override
  String get relaySetupHintLabel => 'Dove dobbiamo cercare?';

  @override
  String get relaySetupHintHelper =>
      'Un relay, un indirizzo Nostr o un nprofile. Può anche essere quello di qualcun altro.';

  @override
  String get relaySetupHintHint => 'wss://relay.example.com';

  @override
  String get relaySetupHintErrorEmpty =>
      'Inserisci un relay, un indirizzo Nostr o un nprofile';

  @override
  String get relaySetupHintErrorNpub =>
      'Un npub non contiene alcun relay. Usa un nprofile, un indirizzo Nostr o un URL di relay.';

  @override
  String get relaySetupHintErrorMalformed =>
      'Questo non è né un relay, né un indirizzo Nostr, né un nprofile';

  @override
  String get relaySetupSearch => 'Cerca';

  @override
  String get relaySetupHintNotFound =>
      'Lì non c\'è nessun elenco di relay per il tuo account';

  @override
  String get relaySetupHintUnreachable =>
      'Non è stato possibile raggiungere quel relay';

  @override
  String get relaySetupHintNip05NotFound =>
      'Quell\'indirizzo Nostr non indica alcun relay';

  @override
  String get relaySetupHintNip05Unreachable =>
      'Non è stato possibile risolvere quell\'indirizzo Nostr';

  @override
  String get relaySetupFoundTitle => 'Elenco di relay trovato';

  @override
  String relaySetupFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relay',
      one: '$count relay',
    );
    return '$_temp0';
  }

  @override
  String get relaySetupUseFoundList => 'Usa questo elenco';

  @override
  String get relaySetupSearchAgain => 'Cerca altrove';

  @override
  String get relaySetupOr => 'oppure';

  @override
  String get relaySetupCreate => 'Crea un nuovo elenco di relay';

  @override
  String get relaySetupCreateDescription =>
      'Puoi modificarlo in qualsiasi momento nelle impostazioni.';

  @override
  String get mailboxFolders => 'Cartelle';

  @override
  String get mailboxTags => 'Etichette';

  @override
  String get mailboxNewFolder => 'Nuova cartella';

  @override
  String get mailboxNewTag => 'Nuova etichetta';

  @override
  String get mailboxEditFolder => 'Modifica cartella';

  @override
  String get mailboxEditTag => 'Modifica etichetta';

  @override
  String get mailboxEdit => 'Modifica';

  @override
  String get mailboxName => 'Nome';

  @override
  String get mailboxNameTaken => 'Questo nome è già in uso';

  @override
  String get mailboxColor => 'Colore';

  @override
  String get mailboxColorAuto => 'Colore automatico';

  @override
  String colorName(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'red': 'Rosso',
      'pink': 'Rosa',
      'orange': 'Arancione',
      'yellow': 'Giallo',
      'green': 'Verde',
      'darkGreen': 'Verde scuro',
      'lightBlue': 'Azzurro',
      'cyan': 'Ciano',
      'blue': 'Blu',
      'lavender': 'Lavanda',
      'purple': 'Viola',
      'gray': 'Grigio',
      'brown': 'Marrone',
      'other': 'Colore',
    });
    return '$_temp0';
  }

  @override
  String get mailboxColorCustom => 'Colore personalizzato';

  @override
  String get mailboxColorHue => 'Tonalità';

  @override
  String get mailboxColorHex => 'Codice esadecimale';

  @override
  String get mailboxRules => 'Regole';

  @override
  String get mailboxRulesFolderHelp =>
      'Le email che soddisfano tutte le condizioni compilate finiscono in questa cartella.';

  @override
  String get mailboxRulesTagHelp =>
      'Le email che soddisfano tutte le condizioni compilate ricevono questa etichetta.';

  @override
  String get mailboxRuleFrom => 'Da';

  @override
  String get mailboxRuleFromHint => 'github.com, alice@example.com';

  @override
  String get mailboxRuleListHelper => 'Separa più valori con virgole';

  @override
  String get mailboxRuleSubject => 'L\'oggetto contiene';

  @override
  String get mailboxRuleAttachment => 'Allegati';

  @override
  String get mailboxRuleAnyAttachment => 'Qualsiasi';

  @override
  String get mailboxRuleWithAttachment => 'Con';

  @override
  String get mailboxRuleWithoutAttachment => 'Senza';

  @override
  String mailboxRuleSummaryFrom(String values) {
    return 'Da $values';
  }

  @override
  String mailboxRuleSummarySubject(String values) {
    return 'L\'oggetto contiene $values';
  }

  @override
  String get mailboxRuleSummaryWithAttachment => 'Con allegati';

  @override
  String get mailboxRuleSummaryWithoutAttachment => 'Senza allegati';

  @override
  String get mailboxSaveFailed => 'Salvataggio non riuscito. Riprova.';

  @override
  String mailboxDeleteTitle(String name) {
    return 'Eliminare \"$name\"?';
  }

  @override
  String mailboxDeleteFolderMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Le sue $count email tornano in Posta in arrivo o in Inviate.',
      one: 'La sua email torna in Posta in arrivo o in Inviate.',
      zero: 'La cartella è vuota.',
    );
    return '$_temp0';
  }

  @override
  String mailboxDeleteTagMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'L\'etichetta viene tolta da $count email.',
      one: 'L\'etichetta viene tolta da 1 email.',
      zero: 'Nessuna email ha questa etichetta.',
    );
    return '$_temp0';
  }

  @override
  String get mailboxMoveTo => 'Sposta in';

  @override
  String get mailboxApply => 'Applica';

  @override
  String get mailboxAppliedByRule => 'Applicata da una regola';

  @override
  String get mailboxNoFolders =>
      'Crea una cartella per archiviare le email a mano o con una regola.';

  @override
  String get mailboxNoTags =>
      'Crea un\'etichetta per contrassegnare le email a mano o con una regola.';

  @override
  String mailboxRemoveTag(String name) {
    return 'Rimuovi $name';
  }

  @override
  String get mailboxEmptyFolder => 'Questa cartella è vuota';

  @override
  String get mailboxEmptyTag => 'Nessuna email ha questa etichetta';

  @override
  String get mailboxSettingsTitle => 'Cartelle ed etichette';

  @override
  String mailboxUnreadCount(int count) {
    return '$count da leggere';
  }

  @override
  String mailboxPendingSenders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mittenti in attesa',
      one: '$count mittente in attesa',
    );
    return '$_temp0';
  }

  @override
  String get senderAccept => 'Accetta mittente';

  @override
  String get senderBlock => 'Blocca mittente';

  @override
  String get senderUnblock => 'Sblocca mittente';

  @override
  String get senderVerdictFailed => 'Impossibile aggiornare il mittente';

  @override
  String get requestsAccept => 'Accetta';

  @override
  String get requestsBlock => 'Blocca';

  @override
  String requestsEmailCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count email',
      one: '$count email',
    );
    return '$_temp0';
  }

  @override
  String get requestsAcceptAll => 'Accetta tutti';

  @override
  String get requestsAcceptAllTitle => 'Accettare tutti i mittenti?';

  @override
  String requestsAcceptAllMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tutti i $count mittenti in Richieste verranno accettati e le loro email spostate in Posta in arrivo.',
      one:
          'Il mittente in Richieste verrà accettato e le sue email spostate in Posta in arrivo.',
    );
    return '$_temp0';
  }

  @override
  String get emailRequestBanner =>
      'Accetta questo mittente per ricevere le sue email in Posta in arrivo.';

  @override
  String get emailBlockedBanner => 'Hai bloccato questo mittente.';

  @override
  String pendingSendersBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuovi mittenti sono in attesa in Richieste',
      one: '$count nuovo mittente è in attesa in Richieste',
    );
    return '$_temp0';
  }

  @override
  String get pendingSendersBannerReview => 'Esamina';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Versione $version disponibile';
  }

  @override
  String get settingsUpdateInstall => 'Aggiorna';

  @override
  String get settingsUpdateReload => 'Ricarica';

  @override
  String get leftRailSettingsUpdateAvailable =>
      'Impostazioni, aggiornamento disponibile';

  @override
  String get inboxMenuUpdateAvailable => 'Menu, aggiornamento disponibile';

  @override
  String get settingsBackup => 'Backup';

  @override
  String get backupIntro =>
      'Un backup è un file con le tue email, cartelle, bozze, impostazioni e contatti. Le email restano cifrate al suo interno: solo la tua chiave può aprirle. Conservalo in un posto sicuro per recuperare la posta se un server la perde.';

  @override
  String get backupExport => 'Esporta un backup';

  @override
  String get backupExportSubtitle => 'Salva tutta la tua casella in un file';

  @override
  String get backupRestore => 'Ripristina un backup';

  @override
  String get backupRestoreSubtitle =>
      'Recupera le email di un backup di questo account';

  @override
  String backupExportSaved(String path) {
    return 'Backup salvato: $path';
  }

  @override
  String backupExportMissingBlobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Non è stato possibile includere $count email grandi: il loro contenuto non è disponibile',
      one:
          'Non è stato possibile includere 1 email grande: il suo contenuto non è disponibile',
    );
    return '$_temp0';
  }

  @override
  String backupExportFailed(String error) {
    return 'Esportazione del backup non riuscita: $error';
  }

  @override
  String get backupRestored => 'Backup ripristinato';

  @override
  String backupRestoreRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi non validi sono stati ignorati',
      one: '1 elemento non valido è stato ignorato',
    );
    return '$_temp0';
  }

  @override
  String get backupRestoreWrongAccount =>
      'Questo backup appartiene a un altro account. Passa a quell\'account, poi ripristinalo.';

  @override
  String get backupRestoreInvalidFile => 'Questo file non è un backup di Nmail';

  @override
  String backupRestoreFailed(String error) {
    return 'Ripristino del backup non riuscito: $error';
  }

  @override
  String get backupMailTitle => 'Altre app di posta';

  @override
  String get backupMailDescription =>
      'Un file mbox per cartella, che Thunderbird, Apple Mail e la maggior parte delle app di posta possono importare. Le tue email non sono cifrate al suo interno.';

  @override
  String get backupExportMail => 'Esporta le email';

  @override
  String backupExportMailSaved(String path) {
    return 'Email esportate: $path';
  }

  @override
  String backupExportMailMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Non è stato possibile includere $count email: il loro contenuto non è disponibile',
      one:
          'Non è stato possibile includere 1 email: il suo contenuto non è disponibile',
    );
    return '$_temp0';
  }

  @override
  String backupExportMailFailed(String error) {
    return 'Esportazione delle email non riuscita: $error';
  }

  @override
  String get settingsStorage => 'Archiviazione';

  @override
  String get storageIntro =>
      'Nmail conserva su questo dispositivo le tue email e gli eventi Nostr che le hanno portate, così funziona offline e può ricostruire la casella senza rete.';

  @override
  String get storageOnDevice => 'Su questo dispositivo';

  @override
  String get storageMail => 'Email';

  @override
  String get storageMailSubtitle => 'Le tue email decifrate, pronte da leggere';

  @override
  String get storageNostrEvents => 'Eventi Nostr';

  @override
  String get storageNostrEventsSubtitle =>
      'Gli eventi ricevuti dai tuoi relay, così come sono arrivati';

  @override
  String get storageLargeEmails => 'Email grandi';

  @override
  String get storageLargeEmailsSubtitle =>
      'Troppo pesanti per un evento Nostr, conservate cifrate';

  @override
  String get storageAttachments => 'Allegati';

  @override
  String get storageAttachmentsSubtitle =>
      'Copie estratte dalle tue email, ricreate quando servono';

  @override
  String get storageCleanUp => 'Pulizia';

  @override
  String get storageCleanUpDescription =>
      'Elimina le copie degli allegati: Nmail le ricrea dalla loro email quando li apri. Compatta anche i database. Le tue email restano su questo dispositivo.';

  @override
  String get storageFreeSpace => 'Libera spazio';

  @override
  String storageFreeSpaceSubtitle(String size) {
    return '$size da liberare senza perdere nulla';
  }

  @override
  String get storageNothingToFree => 'Niente da liberare per ora';

  @override
  String storageFreeSpaceFailed(String error) {
    return 'Impossibile liberare spazio: $error';
  }

  @override
  String get emailNotDownloaded => 'Email non scaricata';

  @override
  String emailNotDownloadedSized(String size) {
    return 'Email non scaricata ($size)';
  }

  @override
  String get emailNotDownloadedDescription =>
      'Questa email supera il limite di download automatico impostato per il suo mittente.';

  @override
  String emailDownloadSized(String size) {
    return 'Scarica ($size)';
  }

  @override
  String get emailDownloadFailed => 'Impossibile scaricare questa email';

  @override
  String get settingsAutoDownload => 'Download automatico';

  @override
  String get settingsAutoDownloadDescription =>
      'Un\'email oltre la dimensione scelta resta in attesa finché non la scarichi. Dai mittenti bloccati vengono scaricate solo le email piccole.';

  @override
  String get settingsAutoDownloadAccepted => 'Mittenti accettati';

  @override
  String get settingsAutoDownloadOthers => 'Mittenti in Richieste';

  @override
  String get settingsAutoDownloadSmallOnly => 'Solo email piccole';

  @override
  String get settingsAutoDownloadAlways => 'Sempre';

  @override
  String settingsAutoDownloadUpTo(String size) {
    return 'Fino a $size';
  }

  @override
  String signerRequestsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count richieste in attesa del tuo firmatario',
      one: '$count richiesta in attesa del tuo firmatario',
    );
    return '$_temp0';
  }

  @override
  String get signerRequestsTitle => 'In attesa del tuo firmatario';

  @override
  String signerRequestsHint(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'browserExtension': 'Da approvare nella tua estensione del browser.',
      'signerApp': 'Da approvare nella tua app di firma.',
      'bunker': 'Da approvare nel tuo firmatario remoto.',
      'other': 'Da approvare nel tuo firmatario.',
    });
    return '$_temp0';
  }

  @override
  String signerRequestsSign(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count firme',
      one: '$count firma',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsEncrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cifrature',
      one: '$count cifratura',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsDecrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count decifrature',
      one: '$count decifratura',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsConnect(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count richieste di connessione',
      one: '$count richiesta di connessione',
    );
    return '$_temp0';
  }

  @override
  String get getTheApp => 'Scarica l\'app';

  @override
  String getAppDownloadFor(String platform) {
    return 'Scarica per $platform';
  }

  @override
  String get getAppTitle => 'Nmail su tutti i tuoi dispositivi';

  @override
  String get getAppBody =>
      'Accedi con lo stesso account per ritrovare tutta la tua posta.';

  @override
  String get getAppInstallZapstore => 'Installa con Zapstore';

  @override
  String get getAppDownloadApk => 'Scarica l\'APK';

  @override
  String get getAppAllDownloads => 'Tutti i download su GitHub';

  @override
  String get menuAbout => 'Informazioni su Nmail';

  @override
  String get menuHide => 'Nascondi Nmail';

  @override
  String get menuHideOthers => 'Nascondi altre';

  @override
  String get menuShowAll => 'Mostra tutte';

  @override
  String get menuQuit => 'Esci da Nmail';

  @override
  String get menuEdit => 'Modifica';

  @override
  String get menuRedo => 'Ripristina';

  @override
  String get menuView => 'Vista';

  @override
  String get menuWindow => 'Finestra';

  @override
  String get menuMinimize => 'Contrai';

  @override
  String get menuZoom => 'Ridimensiona';

  @override
  String get menuBringAllToFront => 'Porta tutto in primo piano';

  @override
  String get menuHelp => 'Aiuto';
}
