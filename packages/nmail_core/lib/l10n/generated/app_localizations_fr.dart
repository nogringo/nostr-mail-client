// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionSave => 'Enregistrer';

  @override
  String get actionDelete => 'Supprimer';

  @override
  String get actionAdd => 'Ajouter';

  @override
  String get actionClear => 'Effacer';

  @override
  String get actionContinue => 'Continuer';

  @override
  String get actionCopy => 'Copier';

  @override
  String get actionOpen => 'Ouvrir';

  @override
  String get actionReset => 'Réinitialiser';

  @override
  String get actionUndo => 'Annuler';

  @override
  String get actionRemove => 'Supprimer';

  @override
  String get actionRename => 'Renommer';

  @override
  String get actionDiscard => 'Abandonner';

  @override
  String get actionKeepEditing => 'Continuer à modifier';

  @override
  String get actionFinish => 'Terminer';

  @override
  String get discardChangesTitle => 'Abandonner les modifications ?';

  @override
  String get discardChangesMessage =>
      'Vous avez des modifications non enregistrées. Quitter maintenant les supprimera.';

  @override
  String get stateLoadingEllipsis => 'Chargement...';

  @override
  String get stateResetting => 'Réinitialisation...';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get settingsBackground => 'Fond';

  @override
  String get settingsDynamicTheme => 'Thème dynamique';

  @override
  String get settingsDynamicThemeSubtitle =>
      'Générer les couleurs à partir de l\'image de fond';

  @override
  String get settingsThemeColor => 'Couleur du thème';

  @override
  String get settingsPaletteStyle => 'Style de palette';

  @override
  String settingsPaletteStyleName(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'tonalSpot': 'Tonal',
      'fidelity': 'Fidélité',
      'monochrome': 'Monochrome',
      'neutral': 'Neutre',
      'vibrant': 'Vif',
      'expressive': 'Expressif',
      'content': 'Contenu',
      'rainbow': 'Arc-en-ciel',
      'fruitSalad': 'Salade de fruits',
      'other': 'Tonal',
    });
    return '$_temp0';
  }

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Langue du système';

  @override
  String get settingsLanguageDialogTitle => 'Choisir une langue';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsMessages => 'Messages';

  @override
  String get settingsEnableNotifications => 'Activer les notifications';

  @override
  String get settingsEnableNotificationsSubtitle =>
      'Être notifié à l\'arrivée d\'un nouvel e-mail.';

  @override
  String get notificationChannelName => 'E-mails';

  @override
  String get notificationChannelDescription =>
      'Notifications des nouveaux e-mails';

  @override
  String get notificationNewEmail => 'Nouvel e-mail';

  @override
  String get settingsUnifiedPushDistributorMissingTitle =>
      'Notifications push indisponibles';

  @override
  String get settingsUnifiedPushDistributorMissingSubtitle =>
      'Installez un distributeur UnifiedPush comme Sunup pour recevoir les notifications en arrière-plan.';

  @override
  String get settingsUnifiedPushDistributorInstallSunup => 'Installer Sunup';

  @override
  String get settingsAlwaysLoadImages => 'Toujours charger les images';

  @override
  String get settingsAlwaysLoadImagesSubtitle =>
      'Les images sont bloquées par défaut pour la confidentialité';

  @override
  String get settingsScreenSecurity => 'Sécurité de l\'écran';

  @override
  String get settingsScreenSecuritySubtitle =>
      'Bloque les captures d\'écran et masque le contenu dans les applications récentes';

  @override
  String get settingsPreferNostr => 'Recevoir via Nostr';

  @override
  String get settingsPreferNostrSubtitle =>
      'Désactivé, les e-mails envoyés à vos adresses NIP-05 passent par SMTP';

  @override
  String get settingsPreferNostrSaveFailed =>
      'Impossible d\'enregistrer. Réessayez.';

  @override
  String get settingsIdentities => 'Identités';

  @override
  String get settingsEmailSignatureDefault => 'Envoyé avec Nmail';

  @override
  String get signaturesTitle => 'Signatures';

  @override
  String get signaturesListHeader => 'Vos signatures';

  @override
  String signaturesEmptyDescription(String text) {
    return 'Tant que vous n\'en créez pas, vos e-mails se terminent par « $text ».';
  }

  @override
  String get signaturesLegacyName => 'Signature';

  @override
  String get signaturesNew => 'Nouvelle signature';

  @override
  String get signaturesEdit => 'Modifier la signature';

  @override
  String get signaturesDefaultHeader => 'Par défaut';

  @override
  String get signaturesDefaultDescription =>
      'Pour les adresses sans choix propre.';

  @override
  String get signatureUseNew => 'Nouveaux e-mails';

  @override
  String get signatureUseReply => 'Réponses et transferts';

  @override
  String get signatureNone => 'Aucune signature';

  @override
  String signatureInheritDefault(String name) {
    return 'Par défaut ($name)';
  }

  @override
  String get signatureName => 'Nom';

  @override
  String get signatureNameHint => 'Par exemple : Travail, Perso';

  @override
  String get signatureNameTaken => 'Une autre signature porte ce nom';

  @override
  String get signatureContent => 'Contenu';

  @override
  String get signatureContentHint => 'Votre nom, votre poste, vos liens...';

  @override
  String get signatureAddImage => 'Ajouter une image';

  @override
  String get signatureImageFailed => 'Impossible d\'ajouter l\'image.';

  @override
  String get signatureSaveFailed => 'Impossible d\'enregistrer. Réessayez.';

  @override
  String signatureDeleteTitle(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get signatureDeleteMessage =>
      'Les adresses qui l\'utilisent enverront sans signature.';

  @override
  String get composeSignatureImagesFailed =>
      'Les images de la signature n\'ont pas pu être chargées. L\'e-mail part sans elles.';

  @override
  String get settingsDohServer => 'Serveur DNS-over-HTTPS';

  @override
  String get settingsDohServerDescription =>
      'Vérifie si une adresse Nostr reçoit aussi des e-mails.';

  @override
  String get settingsDohServerHelper =>
      'Laissez vide pour le serveur par défaut.';

  @override
  String get settingsDohServerInvalid => 'Saisissez une adresse https://';

  @override
  String get settingsSchedulerDvms => 'Envoi programmé';

  @override
  String get settingsSchedulerDvmsDescription =>
      'Ces services envoient vos e-mails à l\'heure choisie. Un seul en ligne suffit.';

  @override
  String get settingsSchedulerDvmAdd => 'Ajouter un service';

  @override
  String get settingsSchedulerDvmDefault => 'Service par défaut';

  @override
  String get settingsSchedulerDvmSilent => 'Ne répond pas';

  @override
  String get settingsSchedulerDvmHelper =>
      'Saisissez un npub, ou un nprofile pour indiquer aussi ses relais.';

  @override
  String get settingsSchedulerDvmInvalid => 'Saisissez un npub ou un nprofile';

  @override
  String get settingsSchedulerDvmSaveFailed =>
      'Impossible d\'enregistrer. Réessayez.';

  @override
  String get settingsHosting => 'Hébergement';

  @override
  String get settingsDebugTools => 'Outils de débogage';

  @override
  String get aboutDebugToolsUnlocked =>
      'Les outils de débogage sont maintenant disponibles dans les paramètres';

  @override
  String get settingsCopySyncCode => 'Copier le code de synchronisation';

  @override
  String get settingsSyncCodeCopied => 'Code de synchronisation copié';

  @override
  String get settingsSyncCodeAuthReason =>
      'Toute personne qui a votre code de synchronisation peut accéder à votre compte.';

  @override
  String get settingsSyncCodeAuthMacosReason =>
      'copier votre code de synchronisation';

  @override
  String get deviceAuthTitle => 'Confirmez votre identité';

  @override
  String get settingsLogOut => 'Déconnexion';

  @override
  String get actionLogOut => 'Se déconnecter';

  @override
  String get logoutDialogTitle => 'Se déconnecter de ce compte ?';

  @override
  String get logoutDialogMessage =>
      'Ce compte et ses données locales sont retirés de cet appareil. Vos messages restent sur vos relais et reviennent à votre prochaine connexion.';

  @override
  String get settingsResetApplication => 'Réinitialiser l\'application';

  @override
  String get settingsResetConfirmMessage =>
      'Cela supprimera toutes les données locales, y compris les paramètres et les images de fond, et vous déconnectera.\n\nCette action est irréversible.';

  @override
  String get settingsResetApplicationFailed =>
      'Impossible de réinitialiser l\'application';

  @override
  String get settingsDeleteAccount => 'Supprimer le compte';

  @override
  String get settingsDeleteAccountTitle => 'Supprimer ce compte ?';

  @override
  String get settingsDeleteAccountMessage =>
      'Vos relais sont invités à effacer vos messages et votre profil, et le compte est retiré de cet appareil.';

  @override
  String get settingsDeleteAccountWarning =>
      'Cette action est irréversible. Rien de ce qui est effacé ne peut être récupéré.';

  @override
  String get settingsDeleteAccountConfirmWord => 'SUPPRIMER';

  @override
  String settingsDeleteAccountConfirmLabel(String word) {
    return 'Saisissez $word pour confirmer';
  }

  @override
  String get settingsDeleteAccountSignFailed =>
      'La demande n\'a pas été signée. Rien n\'a été supprimé.';

  @override
  String get accountDeletedTitle => 'Compte supprimé de cet appareil';

  @override
  String accountDeletedRelayCount(int erased, int total) {
    return '$erased relais sur $total ont effacé vos données';
  }

  @override
  String get accountDeletedRelayErased => 'Effacé';

  @override
  String get accountDeletedRelayNotErased => 'Non effacé';

  @override
  String get accountDeletedRelayPending => 'Envoi';

  @override
  String get accountDeletedPendingNote =>
      'Les relais restants seront recontactés à la prochaine ouverture de l\'application.';

  @override
  String get settingsAbout => 'À propos';

  @override
  String get settingsDeveloper => 'Développeur';

  @override
  String get settingsLicense => 'Licence';

  @override
  String get settingsSourceCode => 'Code source';

  @override
  String get settingsSourceCodeSubtitle => 'Voir sur GitHub';

  @override
  String get settingsPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Détails de confidentialité pour l\'Apple App Store';

  @override
  String get settingsEarlyAccess => 'Accès anticipé';

  @override
  String get settingsEarlyAccessMessage =>
      'Nmail et son protocole sont encore très jeunes. Tout est fait pour que ça fonctionne au mieux, mais des bugs peuvent apparaître et certaines choses peuvent sembler lentes ou manquantes. Merci de faire partie des premiers utilisateurs.';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsCommunityThemes => 'Thèmes de la communauté';

  @override
  String get communityThemesFilterAll => 'Tous';

  @override
  String get communityThemesSearchHint => 'Rechercher un thème';

  @override
  String get communityThemesWithImage => 'Avec image';

  @override
  String get communityThemesWithoutImage => 'Sans image';

  @override
  String get communityThemesEmpty => 'Aucun thème trouvé';

  @override
  String get communityThemesRetry => 'Réessayer';

  @override
  String get communityThemesImageError =>
      'Impossible de télécharger l\'image de fond de ce thème';

  @override
  String get communityThemesAllColors => 'Toutes les couleurs';

  @override
  String get communityThemesNoMatch =>
      'Aucun thème ne correspond à ces filtres';

  @override
  String get communityThemesSensitive => 'Contenu sensible';

  @override
  String get communityThemesUnfollowedImage =>
      'Image d\'un compte que vous ne suivez pas';

  @override
  String get communityThemesUnfollowedNotice =>
      'Les images des comptes que vous ne suivez pas sont masquées.';

  @override
  String get communityThemesShowAll => 'Tout afficher';

  @override
  String get communityThemesShowImage => 'Afficher l\'image';

  @override
  String get communityThemesUnfollowedShownNotice =>
      'Les images des comptes que vous ne suivez pas sont affichées.';

  @override
  String get communityThemesHideAll => 'Tout masquer';

  @override
  String get communityThemesHideImage => 'Masquer l\'image';

  @override
  String get communityThemesShow => 'Afficher';

  @override
  String get communityThemesShare => 'Partager mon thème';

  @override
  String get communityThemesShareName => 'Nom du thème';

  @override
  String get communityThemesSharePublic =>
      'Tout le monde pourra voir et appliquer ce thème.';

  @override
  String get communityThemesSharePublicWithImage =>
      'Tout le monde pourra voir et appliquer ce thème, image de fond comprise.';

  @override
  String get communityThemesShareNsfw => 'Contenu NSFW';

  @override
  String get communityThemesShareAction => 'Partager';

  @override
  String get communityThemesShareError => 'Impossible de partager votre thème';

  @override
  String communityThemesShareCopy(String title) {
    return 'Votre apparence est déjà le thème publié « $title ». Modifiez-la pour partager un nouveau thème.';
  }

  @override
  String get communityThemesShareCopyUnnamed =>
      'Votre apparence est déjà un thème publié. Modifiez-la pour partager un nouveau thème.';

  @override
  String get communityThemeApply => 'Appliquer';

  @override
  String get communityThemeCurrent => 'Thème actuel';

  @override
  String get communityThemeCopyLink => 'Copier le lien';

  @override
  String communityThemeByAuthor(String name) {
    return 'Par $name';
  }

  @override
  String get communityThemeNotFound => 'Thème introuvable';

  @override
  String get communityThemeMuteAuthor => 'Masquer l\'auteur';

  @override
  String communityThemeMuteTitle(String name) {
    return 'Masquer $name ?';
  }

  @override
  String get communityThemeMuteMessage => 'Vous ne verrez plus ses thèmes.';

  @override
  String get communityThemeMuteAction => 'Masquer';

  @override
  String get communityThemeMuteError => 'Impossible de masquer cet auteur';

  @override
  String get communityThemeReport => 'Signaler le thème';

  @override
  String get communityThemeReportTitle => 'Signaler ce thème';

  @override
  String get communityThemeReportNudity => 'Nudité ou contenu sexuel';

  @override
  String get communityThemeReportProfanity => 'Contenu offensant ou haineux';

  @override
  String get communityThemeReportIllegal => 'Contenu illégal';

  @override
  String get communityThemeReportSpam => 'Spam';

  @override
  String get communityThemeReportOther => 'Autre';

  @override
  String get communityThemeReportAuthor => 'Signaler aussi l\'auteur';

  @override
  String get communityThemeReportAuthorHint =>
      'Concerne tous ses contenus, pas seulement ses thèmes.';

  @override
  String get communityThemeReportPublic =>
      'Tout le monde pourra voir votre signalement.';

  @override
  String get communityThemeReportAction => 'Signaler';

  @override
  String get communityThemeReportError =>
      'Impossible d\'envoyer le signalement';

  @override
  String get settingsBackgroundDefaultLabel => 'Couleur système';

  @override
  String get settingsBackgroundSelectLabel => 'Sélectionner l\'image de fond';

  @override
  String get settingsBackgroundDeleteLabel => 'Supprimer l\'image de fond';

  @override
  String get settingsBackgroundAddLabel => 'Ajouter une image de fond';

  @override
  String get settingsBackgroundDeleteTitle => 'Supprimer le fond';

  @override
  String get settingsBackgroundDeleteMessage =>
      'Retirer cette image de vos fonds enregistrés ?';

  @override
  String get settingsBackgroundDeleteFailed =>
      'Échec de la suppression de l\'image';

  @override
  String get settingsBackgroundDialogTitle => 'Fond';

  @override
  String get settingsBackgroundSelectFile => 'Sélectionner un fichier';

  @override
  String get settingsBackgroundPasteUrl => 'Coller une URL';

  @override
  String get settingsBackgroundUrlTitle => 'URL du fond';

  @override
  String get settingsBackgroundUrlHint => 'https://exemple.com/image.jpg';

  @override
  String get settingsBackgroundCopyFailed => 'Échec de la copie de l\'image';

  @override
  String get settingsBackgroundUrlError =>
      'Image inaccessible (erreur CORS ou réseau)';

  @override
  String get settingsBackgroundDownloadFailed =>
      'Échec du téléchargement de l\'image';

  @override
  String get hostingRecommended => 'Recommandés :';

  @override
  String hostingWillBeAddedAs(String url) {
    return 'Sera ajouté en tant que : $url';
  }

  @override
  String get relayAddTitle => 'Ajouter un relais';

  @override
  String get relayUrlLabel => 'URL du relais';

  @override
  String get relayUrlHint => 'wss://relais.exemple.com';

  @override
  String get relayInvalidUrl => 'URL de relais invalide';

  @override
  String get relayDirection => 'Direction';

  @override
  String get relayReadWrite => 'Lecture et écriture';

  @override
  String get relayRead => 'Lecture';

  @override
  String get relayWrite => 'Écriture';

  @override
  String get relayReadWriteDescription => 'Les deux à la fois';

  @override
  String get relayReadDescription => 'Reçoit ce qui vous est destiné';

  @override
  String get relayWriteDescription => 'Publie depuis votre compte';

  @override
  String get relayMarkerReadWrite => 'lecture/écriture';

  @override
  String get relayMarkerRead => 'lecture';

  @override
  String get relayMarkerWrite => 'écriture';

  @override
  String get relayInboxOutboxTitle => 'Relais de réception et d\'envoi';

  @override
  String get relayInboxOutboxDescription =>
      'Relais sur lesquels votre compte publie et lit.';

  @override
  String get relayAdd => 'Ajouter un relais';

  @override
  String get relayRemoveTooltip => 'Retirer le relais';

  @override
  String get relayKeepOneTooltip =>
      'Votre liste de relais doit contenir au moins un relais';

  @override
  String get relayInboxOutboxEmpty =>
      'Aucun relais de réception/envoi configuré';

  @override
  String get dmRelayAddTitle => 'Ajouter un relais DM';

  @override
  String get dmRelaySectionTitle => 'Relais DM';

  @override
  String get dmRelayDescription =>
      'Relais qui reçoivent vos messages chiffrés.';

  @override
  String get dmRelayAdd => 'Ajouter un relais DM';

  @override
  String get dmRelayEmpty => 'Aucun relais DM configuré';

  @override
  String get privateRelayAddTitle => 'Ajouter un relais privé';

  @override
  String get privateRelaySectionTitle => 'Relais privés';

  @override
  String get privateRelayDescription =>
      'Relais qui stockent vos données privées, comme les brouillons.';

  @override
  String get privateRelayAdd => 'Ajouter un relais privé';

  @override
  String get privateRelayEmpty => 'Aucun relais privé configuré';

  @override
  String get privateRelayLoadFailed =>
      'Impossible de lire vos relais privés. Rouvrez cette page pour réessayer.';

  @override
  String get bridgeAddTitle => 'Ajouter un bridge';

  @override
  String get bridgeDomainLabel => 'Domaine du bridge';

  @override
  String get bridgeDomainHint => 'bridge.exemple.com';

  @override
  String get bridgeInvalidDomain => 'Domaine invalide';

  @override
  String get bridgeSectionTitle => 'Bridges';

  @override
  String get bridgeDescription =>
      'Domaines qui vous donnent une adresse e-mail classique.';

  @override
  String get bridgeAdd => 'Ajouter un bridge';

  @override
  String get bridgeEmpty => 'Aucun bridge configuré';

  @override
  String get bridgeDefault => 'Bridge par défaut';

  @override
  String get blossomAddTitle => 'Ajouter un serveur Blossom';

  @override
  String get blossomServerUrlLabel => 'URL du serveur';

  @override
  String get blossomServerUrlHint => 'https://blossom.exemple.com';

  @override
  String get blossomInvalidUrl => 'URL de serveur invalide';

  @override
  String get blossomSectionTitle => 'Hébergement de fichiers';

  @override
  String get blossomDescription =>
      'Serveurs qui stockent vos pièces jointes et vos images.';

  @override
  String get blossomAdd => 'Ajouter un serveur';

  @override
  String get blossomRemoveTooltip => 'Retirer le serveur';

  @override
  String get blossomEmpty => 'Aucun serveur Blossom configuré';

  @override
  String get blossomInboxSectionTitle => 'Serveurs de réception';

  @override
  String get blossomInboxDescription =>
      'Serveurs qui reçoivent les gros e-mails qu\'on vous envoie.';

  @override
  String get blossomInboxEmpty =>
      'Aucun serveur de réception, les expéditeurs utilisent votre hébergement de fichiers';

  @override
  String get connectivitySectionTitle => 'Connexion en temps réel';

  @override
  String connectivityConnectedCount(int connected, int total) {
    return '$connected relais connectés sur $total';
  }

  @override
  String get connectivityConnected => 'Connecté';

  @override
  String get connectivityDisconnected => 'Non connecté';

  @override
  String get connectivityDeviceOffline => 'Aucune connexion réseau';

  @override
  String get syncStatusSectionTitle => 'État de synchronisation';

  @override
  String get syncStatusEmpty => 'Aucune donnée de synchronisation';

  @override
  String get syncStatusResync => 'Resynchroniser';

  @override
  String get syncStatusResyncSubtitle =>
      'Si votre boîte de réception semble incomplète, téléchargez tout à nouveau depuis vos relais.';

  @override
  String get syncStatusBeginningOfTime => 'Origine des temps';

  @override
  String get identitiesTitle => 'Identités';

  @override
  String get identitiesEmptyTitle => 'Aucune identité';

  @override
  String get identitiesEmptyMessage =>
      'Créez-en une pour envoyer des e-mails depuis une adresse personnalisée.';

  @override
  String get identitiesCreate => 'Créer une identité';

  @override
  String get accountsTitle => 'Comptes';

  @override
  String get accountsRemove => 'Supprimer le compte';

  @override
  String get accountsRemoveTitle => 'Supprimer ce compte ?';

  @override
  String accountsRemoveMessage(String name) {
    return '$name sera retiré de cet appareil et ses données locales seront effacées : e-mails, contacts et réglages. Rien n\'est supprimé sur les relais.';
  }

  @override
  String get accountsRemoveKeyWarning =>
      'Sauvegardez d\'abord le code de synchronisation de ce compte. Sans lui, vous ne pourrez plus vous connecter.';

  @override
  String get accountsRemoveLastWarning =>
      'C\'est votre dernier compte, vous serez donc déconnecté.';

  @override
  String get accountsRemoveFailed => 'Impossible de supprimer ce compte';

  @override
  String get accountSignerPrivateKey => 'Code de synchronisation';

  @override
  String get accountSignerExtension => 'Extension de navigateur';

  @override
  String get accountSignerApp => 'Application de signature';

  @override
  String get accountSignerBunker => 'Signataire distant';

  @override
  String get accountSignerExternal => 'Signataire externe';

  @override
  String get debugToolsEmailTesting => 'Test d\'e-mails';

  @override
  String get debugToolsCreateOldTrashed =>
      'Créer un e-mail ancien à la corbeille';

  @override
  String get debugToolsCreateOldTrashedDescription =>
      'Crée un e-mail de test dans la corbeille, daté de 31 jours. Utilisez-le pour tester la fonctionnalité « Supprimer les anciens e-mails ».';

  @override
  String get debugToolsTriggerNotification =>
      'Déclencher une notification de test';

  @override
  String get debugToolsTriggerNotificationDescription =>
      'Affiche une notification locale comme si un nouvel e-mail venait d\'arriver, pour tester l\'affichage et le tap.';

  @override
  String get debugToolsSync => 'Synchronisation';

  @override
  String get debugToolsClearSyncCoverage =>
      'Vider la couverture de synchronisation';

  @override
  String get debugToolsClearSyncCoverageDescription =>
      'Oublie les périodes déjà récupérées sur chaque relais, pour que le moteur de synchronisation récupère à nouveau tout l\'historique. Aucun message n\'est supprimé.';

  @override
  String get debugToolsHide => 'Masquer les outils de débogage';

  @override
  String get debugToolsHideDescription =>
      'Retire les outils de débogage des paramètres. Pour les afficher à nouveau, appuyez 7 fois sur la tuile Nmail dans « À propos ».';

  @override
  String get debugNotificationPermissionDenied =>
      'Permission de notification refusée.';

  @override
  String get folderInbox => 'Réception';

  @override
  String get folderSent => 'Envoyés';

  @override
  String get folderTrash => 'Corbeille';

  @override
  String get folderArchive => 'Archives';

  @override
  String get folderRequests => 'À approuver';

  @override
  String get folderSpam => 'Spam';

  @override
  String get folderScheduled => 'Programmés';

  @override
  String get folderDrafts => 'Brouillons';

  @override
  String get inboxEmptyInbox => 'Aucun e-mail';

  @override
  String get inboxEmptySent => 'Aucun e-mail envoyé';

  @override
  String get inboxEmptyTrash => 'La corbeille est vide';

  @override
  String get inboxEmptyArchive => 'Les archives sont vides';

  @override
  String get inboxEmptyRequests => 'Aucun expéditeur à approuver';

  @override
  String get inboxEmptyRequestsHint =>
      'Les e-mails des nouveaux expéditeurs arrivent ici. Acceptez un expéditeur pour recevoir ses e-mails dans la boîte de réception.';

  @override
  String get inboxEmptySpam => 'Aucun spam';

  @override
  String get inboxSyncFromRelays => 'Actualiser';

  @override
  String get inboxSearch => 'Rechercher';

  @override
  String get inboxSync => 'Actualiser';

  @override
  String get inboxMenu => 'Menu';

  @override
  String get inboxClearSelection => 'Effacer la sélection';

  @override
  String inboxSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sélectionnés',
      one: '$count sélectionné',
    );
    return '$_temp0';
  }

  @override
  String get inboxCopyNpub => 'Copier le npub';

  @override
  String get inboxCopyEmail => 'Copier l\'adresse e-mail';

  @override
  String get inboxAddAccount => 'Ajouter un compte';

  @override
  String get inboxLogout => 'Déconnexion';

  @override
  String get inboxAccount => 'Compte';

  @override
  String get inboxCompose => 'Nouveau message';

  @override
  String get inboxEditProfile => 'Modifier le profil';

  @override
  String get inboxSettings => 'Paramètres';

  @override
  String get inboxDeleteOldEmailsTitle => 'Supprimer les anciens e-mails';

  @override
  String inboxDeleteOldEmailsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count e-mails',
      one: '$count e-mail',
    );
    return 'Cela supprimera définitivement $_temp0 de plus de 30 jours.\n\nCette action est irréversible.';
  }

  @override
  String get inboxDeleteFailed => 'Échec de la suppression';

  @override
  String inboxDeleteFailedDescription(String error) {
    return 'Échec de la suppression des e-mails : $error';
  }

  @override
  String inboxTrashCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count e-mails dans la corbeille',
      one: '$count e-mail dans la corbeille',
    );
    return '$_temp0';
  }

  @override
  String get inboxDeleteOlderThan30Days => 'Supprimer ceux de plus de 30 jours';

  @override
  String get inboxEmptyTrashAction => 'Vider la corbeille';

  @override
  String get inboxEmptyTrashTitle => 'Vider la corbeille ?';

  @override
  String inboxEmptyTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'les $count e-mails',
      one: '$count e-mail',
    );
    return 'Cela supprimera définitivement $_temp0 de la corbeille.\n\nCette action est irréversible.';
  }

  @override
  String inboxSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count e-mails dans les spams',
      one: '$count e-mail dans les spams',
    );
    return '$_temp0';
  }

  @override
  String get inboxEmptySpamAction => 'Vider les spams';

  @override
  String get inboxEmptySpamTitle => 'Vider les spams ?';

  @override
  String inboxEmptySpamMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'les $count e-mails',
      one: '$count e-mail',
    );
    return 'Cela supprimera définitivement $_temp0 des spams.\n\nCette action est irréversible.';
  }

  @override
  String inboxDeleteSelectedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count e-mails',
      one: '$count e-mail',
    );
    return 'Cela supprimera définitivement $_temp0.\n\nCette action est irréversible.';
  }

  @override
  String get inboxSearchHint => 'Rechercher dans tous les e-mails';

  @override
  String get inboxCloseSearch => 'Fermer la recherche';

  @override
  String get inboxShowReadingPane => 'Afficher le volet de lecture';

  @override
  String get inboxHideReadingPane => 'Masquer le volet de lecture';

  @override
  String get inboxReadingPaneEmpty => 'Sélectionnez un e-mail';

  @override
  String get inboxSelectAll => 'Tout sélectionner';

  @override
  String get inboxMoreActions => 'Plus d\'actions';

  @override
  String get emailReply => 'Répondre';

  @override
  String get emailForward => 'Transférer';

  @override
  String get emailArchive => 'Archiver';

  @override
  String get emailUnarchive => 'Désarchiver';

  @override
  String get emailMarkAsRead => 'Marquer comme lu';

  @override
  String get emailMarkAsUnread => 'Marquer comme non lu';

  @override
  String get emailMoveToTrash => 'Mettre à la corbeille';

  @override
  String get emailRestore => 'Restaurer';

  @override
  String get emailDeletePermanently => 'Supprimer définitivement';

  @override
  String get emailNoSubject => '(Aucun sujet)';

  @override
  String emailExtraRecipients(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres destinataires',
      one: '$count autre destinataire',
    );
    return '$_temp0';
  }

  @override
  String get emailUnread => 'Non lu';

  @override
  String emailAttachmentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pièces jointes',
      one: '$count pièce jointe',
    );
    return '$_temp0';
  }

  @override
  String get emailSelectRow => 'Sélectionner';

  @override
  String get emailNotFound => 'E-mail introuvable';

  @override
  String get emailPrevious => 'E-mail précédent';

  @override
  String get emailNext => 'E-mail suivant';

  @override
  String emailSenderNpub(String npub) {
    return 'npub de l\'expéditeur : $npub';
  }

  @override
  String get emailDeletePermanentlyTitle => 'Supprimer définitivement ?';

  @override
  String get emailDeletePermanentlyMessage => 'Cette action est irréversible.';

  @override
  String get emailDefaultFilename => 'email';

  @override
  String get emailAttachmentDefaultFilename => 'pièce jointe';

  @override
  String emailSaved(String path) {
    return 'E-mail enregistré : $path';
  }

  @override
  String emailSaveFailed(String error) {
    return 'Échec de l\'enregistrement de l\'e-mail : $error';
  }

  @override
  String get emailRawContentUnavailable =>
      'Impossible de charger le contenu de l\'e-mail';

  @override
  String get emailRepostFailedEvent =>
      'Impossible de récupérer l\'événement pour la rediffusion';

  @override
  String get emailRepostSuccess => 'E-mail rediffusé avec succès';

  @override
  String emailRepostFailed(String error) {
    return 'Échec de la rediffusion de l\'e-mail : $error';
  }

  @override
  String get emailAttachmentLoadFailed =>
      'Échec du chargement de la pièce jointe';

  @override
  String get emailFileSaved => 'Pièce jointe enregistrée dans Téléchargements';

  @override
  String emailFileSaveFailed(String error) {
    return 'Échec de l\'enregistrement du fichier : $error';
  }

  @override
  String get emailShare => 'Partager';

  @override
  String emailFileShareFailed(String error) {
    return 'Échec du partage du fichier : $error';
  }

  @override
  String emailDownloadedAllSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers téléchargés avec succès',
      one: '$count fichier téléchargé avec succès',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedAllFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Échec du téléchargement de $count fichiers',
      one: 'Échec du téléchargement de $count fichier',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedMixed(int success, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      success,
      locale: localeName,
      other: '$success fichiers téléchargés',
      one: '$success fichier téléchargé',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed échecs',
      one: '$failed échec',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get emailDownload => 'Télécharger';

  @override
  String get emailImageLoadFailed => 'Échec du chargement de l\'image';

  @override
  String get emailCopyImage => 'Copier l\'image';

  @override
  String get emailCopyImageFailed => 'Échec de la copie de l\'image';

  @override
  String get emailPdfLoadFailed => 'Échec du chargement du PDF';

  @override
  String get emailActionReply => 'Répondre';

  @override
  String get emailActionReplyAll => 'Répondre à tous';

  @override
  String get emailActionForward => 'Transférer';

  @override
  String get emailActionArchive => 'Archiver';

  @override
  String get emailActionUnarchive => 'Désarchiver';

  @override
  String get emailActionMarkRead => 'Marquer lu';

  @override
  String get emailActionMarkUnread => 'Marquer non lu';

  @override
  String get emailActionNip59 => 'Événements NIP-59';

  @override
  String get emailActionRepost => 'Rediffuser';

  @override
  String get emailActionDownload => 'Télécharger l\'e-mail';

  @override
  String get emailActionViewSource => 'Afficher la source';

  @override
  String get emailMoreActions => 'Plus d\'actions';

  @override
  String get emailMoreOptions => 'Plus d\'options';

  @override
  String get emailShowRecipients => 'Afficher les destinataires';

  @override
  String get emailImagesHidden => 'Images masquées pour la confidentialité';

  @override
  String get emailLoadImages => 'Charger les images';

  @override
  String get emailRecipientTo => 'À';

  @override
  String get emailRecipientCc => 'Cc';

  @override
  String get emailRecipientBcc => 'Cci';

  @override
  String get emailAttachmentsTitle => 'Pièces jointes';

  @override
  String fileSizeBytes(String size) {
    return '$size o';
  }

  @override
  String fileSizeKilobytes(String size) {
    return '$size Ko';
  }

  @override
  String fileSizeMegabytes(String size) {
    return '$size Mo';
  }

  @override
  String fileSizeGigabytes(String size) {
    return '$size Go';
  }

  @override
  String fileSizeUnder(String size) {
    return '< $size';
  }

  @override
  String get emailDownloadAll => 'Tout télécharger';

  @override
  String get emailDeliverySending => 'Envoi en cours';

  @override
  String get emailDeliveryWaitingForNetwork => 'En attente de réseau';

  @override
  String emailDeliveryNotDeliveredTo(String names) {
    return 'Pas remis à $names';
  }

  @override
  String get emailDeliveryDetails => 'Détails';

  @override
  String get emailDeliveryRetry => 'Réessayer';

  @override
  String get emailDeliveryTitle => 'État de l\'envoi';

  @override
  String get emailDeliveryDelivered => 'Remis';

  @override
  String get emailDeliveryNotDelivered => 'Pas remis';

  @override
  String get emailDeliveryHandedToBridge => 'Transmis au pont';

  @override
  String get emailDeliveryAccepted => 'Accepté';

  @override
  String get emailDeliveryWaiting => 'En attente';

  @override
  String get emailDeliveryRefused => 'Refusé';

  @override
  String get emailDeliveryBlob => 'Contenu chiffré';

  @override
  String get emailDeliverySelfCopy => 'Votre copie, pour vos autres appareils';

  @override
  String get emailDeliveryNoRelayList =>
      'Pas de liste de relais pour recevoir des e-mails';

  @override
  String get emailNip59Dismiss => 'Fermer';

  @override
  String get emailNip59Title => 'Événements NIP-59';

  @override
  String get emailNip59GiftWrap => 'Gift Wrap';

  @override
  String get emailNip59Seal => 'Seal';

  @override
  String get emailNip59Rumor => 'Rumor';

  @override
  String get emailNip59CopyJson => 'Copier le JSON';

  @override
  String emailNip59Kind(int kind) {
    return 'Kind $kind';
  }

  @override
  String get emailNip59NotAvailable => 'Non disponible';

  @override
  String get authHeaderTitle => 'Connexion à Nmail';

  @override
  String get authSyncCodeLabel => 'Code de synchronisation';

  @override
  String get authInvalidSyncCode => 'Code de synchronisation invalide';

  @override
  String get authShowSyncCode => 'Afficher le code de synchronisation';

  @override
  String get authHideSyncCode => 'Masquer le code de synchronisation';

  @override
  String get authLogIn => 'Connexion';

  @override
  String get authPasswordLabel => 'Mot de passe';

  @override
  String get authWrongPassword => 'Mot de passe incorrect';

  @override
  String get authBunkerConnectionFailed =>
      'Impossible de se connecter au bunker';

  @override
  String get authBunkerApprovalRequired =>
      'Approuvez cette connexion dans votre bunker';

  @override
  String get authBunkerOpenApproval => 'Ouvrir';

  @override
  String get authCreateAccount => 'Créer un compte';

  @override
  String get authMoreOptions => 'Plus d\'options';

  @override
  String get authLogInWithExtension =>
      'Se connecter avec une extension de navigateur';

  @override
  String get authInstallExtension => 'Installer une extension de navigateur';

  @override
  String get authLogInWithSignerApp =>
      'Se connecter avec une application de signature';

  @override
  String get authLogInWithNostrConnect => 'Se connecter avec Nostr Connect';

  @override
  String get authNostrConnectTitle =>
      'Scannez avec votre application de signature';

  @override
  String get authNostrConnectHint =>
      'Scannez ce code avec votre application de signature Nostr, ou copiez le lien et collez-le dedans.';

  @override
  String get authNostrConnectFailed =>
      'Impossible de se connecter à votre application de signature. Fermez cette fenêtre et réessayez.';

  @override
  String get authCopyLink => 'Copier le lien';

  @override
  String get authRegisterPrompt => 'Que doivent voir les autres ?';

  @override
  String get authDisplayNameLabel => 'Nom d\'affichage';

  @override
  String get authDisplayNameHint => 'ex. Alice';

  @override
  String get authDisplayNamePublicHelper =>
      'Tout le monde peut voir ce nom, pas seulement les personnes à qui vous écrivez.';

  @override
  String get authShareLanguage => 'Afficher publiquement ma langue';

  @override
  String authShareLanguageBenefit(String language) {
    return '$language. Ceux qui vous écrivent sauront quelle langue utiliser.';
  }

  @override
  String get authBackToLogin => 'Retour à la connexion';

  @override
  String get authUnableRetrieveCode =>
      'Impossible de récupérer le code de synchronisation';

  @override
  String get authYourSyncCode => 'Votre code de synchronisation';

  @override
  String get authSyncCodeIntro =>
      'Ce code est la clé de votre compte. Il vous donne un contrôle total et vous permet de :';

  @override
  String get authSyncCodeFeatureRestore =>
      'Restaurer votre compte sur n\'importe quel appareil';

  @override
  String get authSyncCodeFeatureLogin =>
      'Vous connecter à d\'autres applications Nostr';

  @override
  String get authSyncCodeWarning =>
      'Ne partagez jamais ce code. Conservez-le en lieu sûr. Vous pourrez toujours le retrouver dans les Paramètres.';

  @override
  String get authCopied => 'Copié !';

  @override
  String get authCopySyncCode => 'Copier le code de synchronisation';

  @override
  String get authContinueToInbox => 'Aller à la boîte de réception';

  @override
  String get composeTitle => 'Nouveau message';

  @override
  String get composeTo => 'À';

  @override
  String get composeAddMore => 'Ajouter d\'autres';

  @override
  String get composeHideExpanded => 'Masquer Cc/Cci/De';

  @override
  String get composeShowExpanded => 'Afficher Cc/Cci/De';

  @override
  String get composeExpandedFieldsButtonLabel => 'Cc, De';

  @override
  String get composeCc => 'Cc';

  @override
  String get composeBcc => 'Cci';

  @override
  String composeRecipientSendViaSmtp(String address) {
    return 'Envoyer via SMTP à $address';
  }

  @override
  String get composeRecipientSendViaNostr => 'Envoyer via Nostr';

  @override
  String composeRecipientMoveTo(String field) {
    return 'Déplacer vers $field';
  }

  @override
  String get composeRecipientEdit => 'Modifier';

  @override
  String composeRecipientNostrNotFound(String address) {
    return 'Aucune clé Nostr trouvée pour $address';
  }

  @override
  String composeRecipientNostrUnreachable(String domain) {
    return '$domain n\'a pas répondu';
  }

  @override
  String get composeSubject => 'Sujet';

  @override
  String get composeAttachFile => 'Joindre un fichier';

  @override
  String get composePlaceholder => 'Rédigez votre e-mail';

  @override
  String get composeFrom => 'De';

  @override
  String get composeSendAs => 'Envoyer en tant que';

  @override
  String get composeFromNostrOnly => 'Nostr uniquement';

  @override
  String get composeCreateNewIdentity => 'Créer une nouvelle identité';

  @override
  String get composeRemoveAttachment => 'Retirer la pièce jointe';

  @override
  String get composeRenameAttachment => 'Renommer la pièce jointe';

  @override
  String get composeAttachmentFilename => 'Nom du fichier';

  @override
  String get composeSend => 'Envoyer';

  @override
  String get composeMoreSendOptions => 'Plus d\'options d\'envoi';

  @override
  String get composeSendAsDeniable => 'Envoyer en privé déniable';

  @override
  String get composeSendAsSigned => 'Envoyer en privé signé';

  @override
  String get composeSendAsPublic => 'Envoyer en public';

  @override
  String get composeScheduleAsDeniable => 'Programmer en privé déniable';

  @override
  String get composeScheduleAsSigned => 'Programmer en privé signé';

  @override
  String get composeScheduleAsPublic => 'Programmer en public';

  @override
  String get composeModePrivateDeniableDescription =>
      'E-mail chiffré. Sans signature, donc déniable si besoin.';

  @override
  String get composeModePrivateSignedDescription =>
      'E-mail chiffré. La signature prouve que vous en êtes l\'auteur.';

  @override
  String get composeModePublicDescription =>
      'Événement public, lisible par tout le monde. Aucun chiffrement.';

  @override
  String get composePublicSendTitle => 'Rendre ce message public ?';

  @override
  String get composePublicSendMessage =>
      'Il ne sera pas chiffré. Tout le monde pourra le lire, pas seulement ses destinataires.';

  @override
  String get composeResolvingNip05 => 'Résolution NIP-05...';

  @override
  String get contactSourceAddressBook => 'Carnet d\'adresses';

  @override
  String get contactSourceEmailHistory => 'Historique des e-mails';

  @override
  String get contactSourceFollowing => 'Suivi';

  @override
  String get contactSourceCachedProfile => 'Profil en cache';

  @override
  String get contactSourceNip05Verified => 'Vérifié NIP-05';

  @override
  String get contactsTitle => 'Contacts';

  @override
  String get contactsAdd => 'Ajouter un contact';

  @override
  String get contactsAddButton => 'Ajouter';

  @override
  String get contactsAddToContacts => 'Ajouter aux contacts';

  @override
  String get personCardCompose => 'Écrire un e-mail';

  @override
  String get personCardViewContact => 'Voir le contact';

  @override
  String get personCardCopyEmail => 'Copier l\'adresse e-mail';

  @override
  String personCardViaBridge(String bridge) {
    return 'Via $bridge';
  }

  @override
  String get contactsSync => 'Synchroniser les contacts';

  @override
  String get contactsRetry => 'Réessayer les mises à jour en attente';

  @override
  String get contactsSearchHint => 'Rechercher';

  @override
  String get contactsEmpty => 'Aucun contact pour l\'instant';

  @override
  String get contactsSearchEmpty => 'Aucun contact correspondant';

  @override
  String get contactsSelectPrompt => 'Sélectionnez un contact';

  @override
  String get contactsCreateTitle => 'Nouveau contact';

  @override
  String get contactsEditTitle => 'Modifier le contact';

  @override
  String get contactsNameLabel => 'Nom';

  @override
  String get contactsEmailsLabel => 'Adresses e-mail';

  @override
  String get contactsAddEmailHint => 'Ajouter une adresse e-mail';

  @override
  String get contactsPhonesLabel => 'Numéros de téléphone';

  @override
  String get contactsAddPhoneHint => 'Ajouter un numéro de téléphone';

  @override
  String get contactsMoreFields => 'Plus de champs';

  @override
  String get contactsOrganizationLabel => 'Entreprise';

  @override
  String get contactsJobTitleLabel => 'Poste';

  @override
  String get contactsBirthdayLabel => 'Anniversaire';

  @override
  String get contactsBirthdayAdd => 'Ajouter un anniversaire';

  @override
  String get contactsBirthdayDayLabel => 'Jour';

  @override
  String get contactsBirthdayMonthLabel => 'Mois';

  @override
  String get contactsBirthdayYearLabel => 'Année';

  @override
  String get contactsNostrLabel => 'Identités Nostr';

  @override
  String get contactsAddNostrHint =>
      'Ajouter un npub, nprofile, une clé publique hex ou un NIP-05';

  @override
  String get contactsNoteLabel => 'Notes';

  @override
  String get contactsCancel => 'Annuler';

  @override
  String get contactsSave => 'Enregistrer';

  @override
  String get contactsNameRequired => 'Le nom est obligatoire';

  @override
  String contactsInvalidEmail(String value) {
    return 'Adresse e-mail invalide : $value';
  }

  @override
  String contactsInvalidPhone(String value) {
    return 'Numéro de téléphone invalide : $value';
  }

  @override
  String contactsInvalidNostrIdentifier(String value) {
    return 'Identité Nostr invalide : $value';
  }

  @override
  String get contactsEdit => 'Modifier le contact';

  @override
  String get contactsCopyVCard => 'Copier la vCard';

  @override
  String get contactsVCardCopied => 'vCard copiée';

  @override
  String get contactsDelete => 'Supprimer';

  @override
  String get contactsDeleteTitle => 'Supprimer le contact ?';

  @override
  String get contactsDeleteBody =>
      'Cela supprime le contact de votre carnet d\'adresses privé.';

  @override
  String get contactsEmailsTitle => 'E-mail';

  @override
  String get contactsPhonesTitle => 'Téléphone';

  @override
  String get contactsBirthdayTitle => 'Anniversaire';

  @override
  String get contactsNostrTitle => 'Nostr';

  @override
  String get contactsNoteTitle => 'Notes';

  @override
  String get contactsCall => 'Appeler';

  @override
  String get contactsSendSms => 'Envoyer un SMS';

  @override
  String get contactsImport => 'Importer des contacts';

  @override
  String get contactsExport => 'Exporter les contacts';

  @override
  String get contactsExportEmpty => 'Aucun contact à exporter';

  @override
  String contactsExportSaved(String path) {
    return 'Contacts exportés : $path';
  }

  @override
  String contactsExportFailed(String error) {
    return 'Échec de l\'export des contacts : $error';
  }

  @override
  String get contactsExportFilename => 'contacts';

  @override
  String get contactsImportEmpty => 'Aucun contact trouvé dans le fichier';

  @override
  String contactsImportFailed(String error) {
    return 'Échec de l\'import des contacts : $error';
  }

  @override
  String contactsImportSummary(int imported, int skipped) {
    return '$imported importés, $skipped ignorés';
  }

  @override
  String get contactsImportConflictTitle => 'Contacts déjà présents';

  @override
  String contactsImportConflictBody(int count) {
    return '$count des contacts importés existent déjà. Comment les traiter ?';
  }

  @override
  String get contactsImportMergeAll => 'Tout fusionner';

  @override
  String get contactsImportReplaceAll => 'Tout remplacer';

  @override
  String get contactsImportSkip => 'Ignorer les doublons';

  @override
  String get profileEditTitle => 'Modifier le profil';

  @override
  String get profileShareTitle => 'Profil';

  @override
  String get profileDisplayNameLabel => 'Nom d\'affichage';

  @override
  String get profileDisplayNameHint => 'Votre nom complet ou alias';

  @override
  String get profileUsernameLabel => 'Nom d\'utilisateur';

  @override
  String get profileUsernameHint => 'pseudo';

  @override
  String get profileAboutLabel => 'À propos';

  @override
  String get profileAboutHint => 'Une courte biographie';

  @override
  String get profileAdvanced => 'Avancé';

  @override
  String get profilePictureUrlLabel => 'URL de l\'image';

  @override
  String get profilePictureUrlHint => 'https://exemple.com/avatar.png';

  @override
  String get profileChangePicture => 'Changer la photo de profil';

  @override
  String get profileLanguagesTitle => 'Langues';

  @override
  String get profileLanguagesDescription =>
      'Par ordre de préférence. La première est votre langue principale.';

  @override
  String get profileLanguagesEmpty => 'Aucune langue définie';

  @override
  String get profileLanguageAdd => 'Ajouter une langue';

  @override
  String get profileLanguageAddTitle => 'Ajouter une langue';

  @override
  String get profileLanguageSearchHint => 'Nom ou code, par exemple es-AR';

  @override
  String get profileLanguageNoMatch => 'Aucune langue trouvée';

  @override
  String get profileLanguageRemoveTooltip => 'Retirer la langue';

  @override
  String get profileLanguagesSuggested => 'Suggestions :';

  @override
  String get onboardingPage1Title => 'Bienvenue sur Nmail';

  @override
  String get onboardingPage1Body =>
      'Découvrez une expérience d\'e-mail décentralisée qui vous met aux commandes. Une nouvelle façon de communiquer, centrée sur vous.';

  @override
  String get onboardingPage2Title => 'Un réseau qui n\'appartient à personne';

  @override
  String get onboardingPage2Body =>
      'Vos messages transitent par Nostr, un réseau mondial de serveurs indépendants. Aucune entreprise unique ne possède votre boîte de réception.';

  @override
  String get onboardingPage3Title => 'Liberté de choix';

  @override
  String get onboardingPage3Body =>
      'Vous n\'êtes jamais lié à un seul fournisseur. Changez de bridge ou de relais à tout moment sans perdre votre identité ni vos contacts.';

  @override
  String get onboardingPage4Title => 'Une identité pour tout';

  @override
  String get onboardingPage4Body =>
      'Utilisez votre compte pour envoyer des e-mails, suivre des profils ou utiliser d\'autres applications. Une identité permanente qui fonctionne dans de nombreuses applications.';

  @override
  String get onboardingAppUsageEmail => 'E-mail';

  @override
  String get onboardingAppUsageSocial => 'Réseau social';

  @override
  String get onboardingAppUsageArticles => 'Articles';

  @override
  String get onboardingAppUsageShortVideos => 'Vidéos courtes';

  @override
  String get onboardingAppUsageMusic => 'Musique';

  @override
  String get onboardingAppUsageMessaging => 'Messagerie';

  @override
  String get onboardingAppUsageVideoCalls => 'Visioconférence';

  @override
  String get onboardingAppUsageAppStore => 'Magasin d\'applis';

  @override
  String get onboardingAppUsageLiveStreaming => 'Vidéo en direct';

  @override
  String get onboardingAppUsageCommunities => 'Communautés';

  @override
  String get onboardingAppUsagePayments => 'Paiements';

  @override
  String get onboardingPage5Title => 'Conçu pour l\'avenir';

  @override
  String get onboardingPage5Body =>
      'Profitez d\'une architecture moderne conçue pour la confidentialité. Nmail vous aide à passer en douceur à une communication plus sûre et résiliente.';

  @override
  String get onboardingPage6Title => 'Accès anticipé';

  @override
  String get onboardingPage6Body =>
      'Nmail et son protocole sont encore très jeunes. Tout est fait pour que ça fonctionne au mieux, mais des bugs peuvent apparaître et certaines choses peuvent sembler lentes ou manquantes. Merci de faire partie des premiers utilisateurs. Votre patience aide à construire la suite.';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingDone => 'Terminé';

  @override
  String get createIdentityTitle => 'Créer une identité';

  @override
  String get createIdentityAddress => 'Adresse';

  @override
  String get createIdentityCustomUsername => 'Nom d\'utilisateur personnalisé';

  @override
  String get createIdentityBridge => 'Bridge';

  @override
  String get createIdentityNoBridges => 'Aucun bridge disponible';

  @override
  String get createIdentityBridgeHint => 'bridge.com';

  @override
  String get createIdentityPreview => 'Aperçu';

  @override
  String get createIdentityPreviewEmpty =>
      'Saisissez une adresse et sélectionnez un bridge pour voir l\'aperçu';

  @override
  String get createIdentityAlreadyExists => 'Cette identité existe déjà';

  @override
  String get leftRailSettings => 'Paramètres';

  @override
  String get linkOpenTitle => 'Ouvrir le lien ?';

  @override
  String get linkCopied => 'Lien copié';

  @override
  String get debugNotAuthenticated => 'Non authentifié';

  @override
  String get debugTestEmailCreated =>
      'E-mail de test créé et mis à la corbeille (31 jours)';

  @override
  String get debugTestEmailPartial =>
      'E-mail créé et mis à la corbeille, mais l\'horodatage n\'a pas pu être mis à jour';

  @override
  String get debugSyncCoverageCleared => 'Couverture de synchronisation vidée';

  @override
  String debugError(String error) {
    return 'Erreur : $error';
  }

  @override
  String get composeSelectAttachments => 'Sélectionner des pièces jointes';

  @override
  String composePickFilesFailed(String error) {
    return 'Échec de la sélection des fichiers : $error';
  }

  @override
  String get composeFilePickerMissingTitle =>
      'Sélecteur de fichiers indisponible';

  @override
  String get composeFilePickerMissingDescription =>
      'Activez l\'app système Fichiers ou installez un gestionnaire de fichiers.';

  @override
  String composeAttachmentsTooLarge(String files, String limit) {
    return 'Impossible de joindre $files : les pièces jointes sont limitées à $limit par e-mail';
  }

  @override
  String get composePasteAsPlainText => 'Coller sans mise en forme';

  @override
  String get composePasteFailed => 'Impossible de lire le presse-papiers';

  @override
  String get composeForwardPartsFailed =>
      'Certaines images ou pièces jointes n\'ont pas pu être chargées';

  @override
  String get composeOriginalMessage => 'Message d\'origine';

  @override
  String get composeRemoveQuote => 'Retirer';

  @override
  String composeQuoteAttribution(String date, String time, String sender) {
    return 'Le $date à $time, $sender a écrit :';
  }

  @override
  String get composeForwardedMessage =>
      '---------- Message transféré ----------';

  @override
  String composeForwardFrom(String sender) {
    return 'De : $sender';
  }

  @override
  String composeForwardDate(String date, String time) {
    return 'Date : $date à $time';
  }

  @override
  String composeForwardSubject(String subject) {
    return 'Objet : $subject';
  }

  @override
  String composeForwardTo(String recipients) {
    return 'À : $recipients';
  }

  @override
  String composeForwardCc(String recipients) {
    return 'Cc : $recipients';
  }

  @override
  String get composeInvalidRecipient => 'Format de destinataire invalide';

  @override
  String get composeAddRecipient => 'Ajoutez au moins un destinataire';

  @override
  String get composeSendFailed => 'Échec de l\'envoi de l\'e-mail';

  @override
  String composeRecipientLanguages(String name, String languages) {
    return 'Langues parlées par $name : $languages';
  }

  @override
  String composeRecipientsUnreachable(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$names n\'ont pas de liste de relais et ne peuvent pas recevoir d\'e-mails',
      one:
          '$names n\'a pas de liste de relais et ne peut pas recevoir d\'e-mails',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUnchecked(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Impossible de vérifier si $names peuvent recevoir des e-mails. Vérifiez votre connexion.',
      one:
          'Impossible de vérifier si $names peut recevoir des e-mails. Vérifiez votre connexion.',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUncheckedQueued(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Impossible de vérifier pour l\'instant si $names peuvent recevoir des e-mails. Votre e-mail partira dès que vous serez de nouveau en ligne.',
      one:
          'Impossible de vérifier pour l\'instant si $names peut recevoir des e-mails. Votre e-mail partira dès que vous serez de nouveau en ligne.',
    );
    return '$_temp0';
  }

  @override
  String get composeSenderUnreachable =>
      'Votre compte n\'a pas de liste de relais. Ajoutez-en une dans les paramètres pour envoyer des e-mails.';

  @override
  String get composeScheduleSend => 'Programmer l\'envoi';

  @override
  String get composeScheduleClear => 'Retirer la programmation';

  @override
  String get composeScheduleTimePast => 'Choisissez une heure future';

  @override
  String get composeScheduleFailed => 'Échec de la programmation de l\'e-mail';

  @override
  String get scheduledEmpty => 'Aucun e-mail programmé';

  @override
  String scheduledSendsAt(String time) {
    return 'Envoi $time';
  }

  @override
  String get scheduledCancel => 'Annuler l\'envoi';

  @override
  String get scheduledCancelFailed =>
      'Échec de l\'annulation de l\'e-mail programmé';

  @override
  String get scheduledStatusPending => 'En attente de confirmation';

  @override
  String get scheduledStatusScheduled => 'Programmé';

  @override
  String get scheduledStatusSending => 'Envoi en cours';

  @override
  String get scheduledStatusOverdue => 'En retard';

  @override
  String get scheduledStatusFailed => 'Échec';

  @override
  String get scheduledStatusError => 'Rejeté';

  @override
  String get draftsEmpty => 'Aucun brouillon';

  @override
  String get draftsNoRecipients => 'Aucun destinataire';

  @override
  String get draftsDeleteFailed => 'Échec de la suppression du brouillon';

  @override
  String get draftOpenFailed => 'Échec de l\'ouverture du brouillon';

  @override
  String get draftSaveFailed => 'Échec de l\'enregistrement du brouillon';

  @override
  String get composeDiscardDraft => 'Supprimer le brouillon';

  @override
  String get composeDiscardDraftTitle => 'Supprimer ce brouillon ?';

  @override
  String get composeDiscardDraftMessage =>
      'Il sera supprimé de tous vos appareils.';

  @override
  String get profileLoadFailed => 'Échec du chargement du profil';

  @override
  String get profileSelectPicture => 'Sélectionner une photo de profil';

  @override
  String get profileUploadError =>
      'Une erreur s\'est produite lors de l\'envoi';

  @override
  String get profileUpdateFailed => 'Échec de la mise à jour du profil';

  @override
  String get authEnterUsername => 'Veuillez saisir un nom d\'utilisateur';

  @override
  String createIdentityFailed(String error) {
    return 'Échec de la création de l\'identité : $error';
  }

  @override
  String get dateYesterday => 'Hier';

  @override
  String get notFoundTitle => 'Page introuvable';

  @override
  String get notFoundBackToInbox => 'Retour à la boîte de réception';

  @override
  String get startupErrorTitle => 'Nmail n\'a pas pu démarrer';

  @override
  String get startupErrorBody =>
      'Le chargement des données locales a échoué. Copiez les détails ci-dessous et signalez-les sur GitHub pour que le problème soit corrigé.';

  @override
  String get startupErrorWebHint =>
      'Les causes habituelles sont un stockage du site bloqué, une fenêtre de navigation privée ou une extension du navigateur. Essayez de recharger la page, ou autorisez ce site à stocker des données.';

  @override
  String get startupErrorDetails => 'Détails de l\'erreur';

  @override
  String get startupErrorCopyDetails => 'Copier les détails';

  @override
  String get startupErrorReport => 'Signaler sur GitHub';

  @override
  String get backgroundPresetAnimatedWaves => 'Ondes animées';

  @override
  String get backgroundPresetSoftGradient => 'Dégradé doux';

  @override
  String get backgroundPresetBloomImage => 'Floraison';

  @override
  String get relaySetupSearching => 'Recherche de votre liste de relais...';

  @override
  String get relaySetupUnreachableTitle => 'Aucun relais joignable';

  @override
  String get relaySetupUnreachableDescription =>
      'Tant qu\'aucun relais ne répond, impossible de savoir si votre liste existe. Vérifiez votre connexion et réessayez.';

  @override
  String get relaySetupRetry => 'Réessayer';

  @override
  String get relaySetupMissingTitle => 'Liste de relais introuvable';

  @override
  String get relaySetupMissingDescription =>
      'Votre liste de relais indique aux applications où vit votre compte. Si vous en avez une, dites-nous où chercher. Sinon, vous pouvez en créer une maintenant.';

  @override
  String get relaySetupHintLabel => 'Où faut-il chercher ?';

  @override
  String get relaySetupHintHelper =>
      'Un relais, une adresse Nostr ou un nprofile. Il peut être celui de quelqu\'un d\'autre.';

  @override
  String get relaySetupHintHint => 'wss://relay.example.com';

  @override
  String get relaySetupHintErrorEmpty =>
      'Saisissez un relais, une adresse Nostr ou un nprofile';

  @override
  String get relaySetupHintErrorNpub =>
      'Un npub ne contient aucun relais. Utilisez un nprofile, une adresse Nostr ou une URL de relais.';

  @override
  String get relaySetupHintErrorMalformed =>
      'Ce n\'est ni un relais, ni une adresse Nostr, ni un nprofile';

  @override
  String get relaySetupSearch => 'Rechercher';

  @override
  String get relaySetupHintNotFound =>
      'Aucune liste de relais pour votre compte à cet endroit';

  @override
  String get relaySetupHintUnreachable => 'Ce relais est injoignable';

  @override
  String get relaySetupHintNip05NotFound =>
      'Cette adresse Nostr n\'indique aucun relais';

  @override
  String get relaySetupHintNip05Unreachable =>
      'Impossible de résoudre cette adresse Nostr';

  @override
  String get relaySetupFoundTitle => 'Liste de relais trouvée';

  @override
  String relaySetupFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relais',
      one: '$count relais',
    );
    return '$_temp0';
  }

  @override
  String get relaySetupUseFoundList => 'Utiliser cette liste';

  @override
  String get relaySetupSearchAgain => 'Chercher ailleurs';

  @override
  String get relaySetupOr => 'ou';

  @override
  String get relaySetupCreate => 'Créer une nouvelle liste de relais';

  @override
  String get relaySetupCreateDescription =>
      'Vous pourrez la modifier à tout moment dans les paramètres.';

  @override
  String get mailboxFolders => 'Dossiers';

  @override
  String get mailboxTags => 'Étiquettes';

  @override
  String get mailboxNewFolder => 'Nouveau dossier';

  @override
  String get mailboxNewTag => 'Nouvelle étiquette';

  @override
  String get mailboxEditFolder => 'Modifier le dossier';

  @override
  String get mailboxEditTag => 'Modifier l\'étiquette';

  @override
  String get mailboxEdit => 'Modifier';

  @override
  String get mailboxName => 'Nom';

  @override
  String get mailboxNameTaken => 'Ce nom est déjà utilisé';

  @override
  String get mailboxColor => 'Couleur';

  @override
  String get mailboxColorAuto => 'Couleur automatique';

  @override
  String colorName(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'red': 'Rouge',
      'pink': 'Rose',
      'orange': 'Orange',
      'yellow': 'Jaune',
      'green': 'Vert',
      'darkGreen': 'Vert foncé',
      'lightBlue': 'Bleu clair',
      'cyan': 'Cyan',
      'blue': 'Bleu',
      'lavender': 'Lavande',
      'purple': 'Violet',
      'gray': 'Gris',
      'brown': 'Marron',
      'other': 'Couleur',
    });
    return '$_temp0';
  }

  @override
  String get mailboxColorCustom => 'Couleur personnalisée';

  @override
  String get mailboxColorHue => 'Teinte';

  @override
  String get mailboxColorHex => 'Code hexadécimal';

  @override
  String get mailboxRules => 'Règles';

  @override
  String get mailboxRulesFolderHelp =>
      'Les e-mails qui remplissent toutes les conditions renseignées arrivent dans ce dossier.';

  @override
  String get mailboxRulesTagHelp =>
      'Les e-mails qui remplissent toutes les conditions renseignées reçoivent cette étiquette.';

  @override
  String get mailboxRuleFrom => 'De';

  @override
  String get mailboxRuleFromHint => 'github.com, alice@example.com';

  @override
  String get mailboxRuleListHelper =>
      'Séparez plusieurs valeurs par des virgules';

  @override
  String get mailboxRuleSubject => 'Le sujet contient';

  @override
  String get mailboxRuleAttachment => 'Pièces jointes';

  @override
  String get mailboxRuleAnyAttachment => 'Peu importe';

  @override
  String get mailboxRuleWithAttachment => 'Avec';

  @override
  String get mailboxRuleWithoutAttachment => 'Sans';

  @override
  String mailboxRuleSummaryFrom(String values) {
    return 'De $values';
  }

  @override
  String mailboxRuleSummarySubject(String values) {
    return 'Le sujet contient $values';
  }

  @override
  String get mailboxRuleSummaryWithAttachment => 'Avec pièces jointes';

  @override
  String get mailboxRuleSummaryWithoutAttachment => 'Sans pièce jointe';

  @override
  String get mailboxSaveFailed => 'Enregistrement impossible. Réessayez.';

  @override
  String mailboxDeleteTitle(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String mailboxDeleteFolderMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ses $count e-mails retournent dans la boîte de réception ou les envoyés.',
      one: 'Son e-mail retourne dans la boîte de réception ou les envoyés.',
      zero: 'Le dossier est vide.',
    );
    return '$_temp0';
  }

  @override
  String mailboxDeleteTagMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'L\'étiquette est retirée de $count e-mails.',
      one: 'L\'étiquette est retirée d\'1 e-mail.',
      zero: 'Aucun e-mail n\'a cette étiquette.',
    );
    return '$_temp0';
  }

  @override
  String get mailboxMoveTo => 'Déplacer vers';

  @override
  String get mailboxApply => 'Appliquer';

  @override
  String get mailboxAppliedByRule => 'Appliquée par une règle';

  @override
  String get mailboxNoFolders =>
      'Créez un dossier pour classer vos e-mails à la main ou avec une règle.';

  @override
  String get mailboxNoTags =>
      'Créez une étiquette pour marquer vos e-mails à la main ou avec une règle.';

  @override
  String mailboxRemoveTag(String name) {
    return 'Retirer $name';
  }

  @override
  String get mailboxEmptyFolder => 'Ce dossier est vide';

  @override
  String get mailboxEmptyTag => 'Aucun e-mail n\'a cette étiquette';

  @override
  String get mailboxSettingsTitle => 'Dossiers et étiquettes';

  @override
  String mailboxUnreadCount(int count) {
    return '$count non lus';
  }

  @override
  String mailboxPendingSenders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expéditeurs en attente',
      one: '$count expéditeur en attente',
    );
    return '$_temp0';
  }

  @override
  String get senderAccept => 'Accepter l\'expéditeur';

  @override
  String get senderBlock => 'Bloquer l\'expéditeur';

  @override
  String get senderUnblock => 'Débloquer l\'expéditeur';

  @override
  String get senderVerdictFailed => 'Impossible de mettre à jour l\'expéditeur';

  @override
  String get requestsAccept => 'Accepter';

  @override
  String get requestsBlock => 'Bloquer';

  @override
  String requestsEmailCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count e-mails',
      one: '$count e-mail',
    );
    return '$_temp0';
  }

  @override
  String get requestsAcceptAll => 'Tout accepter';

  @override
  String get requestsAcceptAllTitle => 'Accepter tous les expéditeurs ?';

  @override
  String requestsAcceptAllMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Les $count expéditeurs en attente seront acceptés et leurs e-mails déplacés dans la boîte de réception.',
      one:
          'L\'expéditeur en attente sera accepté et ses e-mails déplacés dans la boîte de réception.',
    );
    return '$_temp0';
  }

  @override
  String get emailRequestBanner =>
      'Acceptez cet expéditeur pour recevoir ses e-mails dans la boîte de réception.';

  @override
  String get emailBlockedBanner => 'Vous avez bloqué cet expéditeur.';

  @override
  String pendingSendersBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouveaux expéditeurs attendent votre approbation',
      one: '$count nouvel expéditeur attend votre approbation',
    );
    return '$_temp0';
  }

  @override
  String get pendingSendersBannerReview => 'Voir';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Version $version disponible';
  }

  @override
  String get settingsUpdateInstall => 'Mettre à jour';

  @override
  String get settingsUpdateReload => 'Recharger';

  @override
  String get leftRailSettingsUpdateAvailable =>
      'Paramètres, mise à jour disponible';

  @override
  String get inboxMenuUpdateAvailable => 'Menu, mise à jour disponible';

  @override
  String get settingsBackup => 'Sauvegarde';

  @override
  String get backupIntro =>
      'Une sauvegarde est un fichier qui contient vos e-mails, dossiers, brouillons, paramètres et contacts. Vos e-mails y restent chiffrés : seule votre clé peut les ouvrir. Conservez-la en lieu sûr pour retrouver vos e-mails si un serveur les perd.';

  @override
  String get backupExport => 'Exporter une sauvegarde';

  @override
  String get backupExportSubtitle =>
      'Enregistrez toute votre boîte dans un fichier';

  @override
  String get backupRestore => 'Restaurer une sauvegarde';

  @override
  String get backupRestoreSubtitle =>
      'Récupérez les e-mails d\'une sauvegarde de ce compte';

  @override
  String backupExportSaved(String path) {
    return 'Sauvegarde enregistrée : $path';
  }

  @override
  String backupExportMissingBlobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count gros e-mails n\'ont pas pu être inclus : leur contenu est indisponible',
      one:
          '1 gros e-mail n\'a pas pu être inclus : son contenu est indisponible',
    );
    return '$_temp0';
  }

  @override
  String backupExportFailed(String error) {
    return 'Échec de l\'export de la sauvegarde : $error';
  }

  @override
  String get backupRestored => 'Sauvegarde restaurée';

  @override
  String backupRestoreRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments invalides ont été ignorés',
      one: '1 élément invalide a été ignoré',
    );
    return '$_temp0';
  }

  @override
  String get backupRestoreWrongAccount =>
      'Cette sauvegarde appartient à un autre compte. Passez sur ce compte, puis restaurez-la.';

  @override
  String get backupRestoreInvalidFile =>
      'Ce fichier n\'est pas une sauvegarde Nmail';

  @override
  String backupRestoreFailed(String error) {
    return 'Échec de la restauration de la sauvegarde : $error';
  }

  @override
  String get backupMailTitle => 'Autres applications de messagerie';

  @override
  String get backupMailDescription =>
      'Un fichier mbox par dossier, que Thunderbird, Apple Mail et la plupart des applications de messagerie savent importer. Vos e-mails n\'y sont pas chiffrés.';

  @override
  String get backupExportMail => 'Exporter les e-mails';

  @override
  String backupExportMailSaved(String path) {
    return 'E-mails exportés : $path';
  }

  @override
  String backupExportMailMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count e-mails n\'ont pas pu être inclus : leur contenu est indisponible',
      one: '1 e-mail n\'a pas pu être inclus : son contenu est indisponible',
    );
    return '$_temp0';
  }

  @override
  String backupExportMailFailed(String error) {
    return 'Échec de l\'export des e-mails : $error';
  }

  @override
  String get settingsStorage => 'Stockage';

  @override
  String get storageIntro =>
      'Nmail garde sur cet appareil vos e-mails et les événements Nostr qui les ont apportés : il fonctionne hors ligne et peut reconstruire votre boîte sans réseau.';

  @override
  String get storageOnDevice => 'Sur cet appareil';

  @override
  String get storageMail => 'E-mails';

  @override
  String get storageMailSubtitle => 'Vos e-mails déchiffrés, prêts à lire';

  @override
  String get storageNostrEvents => 'Événements Nostr';

  @override
  String get storageNostrEventsSubtitle =>
      'Les événements reçus de vos relais, tels quels';

  @override
  String get storageLargeEmails => 'Gros e-mails';

  @override
  String get storageLargeEmailsSubtitle =>
      'Trop lourds pour un événement Nostr, gardés chiffrés';

  @override
  String get storageAttachments => 'Pièces jointes';

  @override
  String get storageAttachmentsSubtitle =>
      'Copies extraites de vos e-mails, recréées au besoin';

  @override
  String get storageCleanUp => 'Nettoyage';

  @override
  String get storageCleanUpDescription =>
      'Supprime les copies des pièces jointes : Nmail les recrée depuis leur e-mail quand vous les ouvrez. Compacte aussi les bases de données. Vos e-mails restent sur cet appareil.';

  @override
  String get storageFreeSpace => 'Libérer de l\'espace';

  @override
  String storageFreeSpaceSubtitle(String size) {
    return '$size à libérer sans rien perdre';
  }

  @override
  String get storageNothingToFree => 'Rien à libérer pour l\'instant';

  @override
  String storageFreeSpaceFailed(String error) {
    return 'Impossible de libérer de l\'espace : $error';
  }

  @override
  String get emailNotDownloaded => 'E-mail non téléchargé';

  @override
  String emailNotDownloadedSized(String size) {
    return 'E-mail non téléchargé ($size)';
  }

  @override
  String get emailNotDownloadedDescription =>
      'Cet e-mail dépasse la limite de téléchargement automatique fixée pour son expéditeur.';

  @override
  String emailDownloadSized(String size) {
    return 'Télécharger ($size)';
  }

  @override
  String get emailDownloadFailed => 'Impossible de télécharger cet e-mail';

  @override
  String get settingsAutoDownload => 'Téléchargement automatique';

  @override
  String get settingsAutoDownloadDescription =>
      'Au-delà de la taille choisie, un e-mail attend que vous le téléchargiez. Ceux des expéditeurs bloqués ne sont téléchargés que s\'ils sont petits.';

  @override
  String get settingsAutoDownloadAccepted => 'Expéditeurs acceptés';

  @override
  String get settingsAutoDownloadOthers => 'Expéditeurs à approuver';

  @override
  String get settingsAutoDownloadSmallOnly => 'Petits e-mails seulement';

  @override
  String get settingsAutoDownloadAlways => 'Toujours';

  @override
  String settingsAutoDownloadUpTo(String size) {
    return 'Jusqu\'à $size';
  }

  @override
  String signerRequestsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count demandes en attente de votre signataire',
      one: '$count demande en attente de votre signataire',
    );
    return '$_temp0';
  }

  @override
  String get signerRequestsTitle => 'En attente de votre signataire';

  @override
  String signerRequestsHint(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'browserExtension': 'À valider dans votre extension de navigateur.',
      'signerApp': 'À valider dans votre application de signature.',
      'bunker': 'À valider dans votre signataire distant.',
      'other': 'À valider dans votre signataire.',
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
      other: '$count chiffrements',
      one: '$count chiffrement',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsDecrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count déchiffrements',
      one: '$count déchiffrement',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsConnect(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count demandes de connexion',
      one: '$count demande de connexion',
    );
    return '$_temp0';
  }

  @override
  String get getTheApp => 'Télécharger l\'application';

  @override
  String getAppDownloadFor(String platform) {
    return 'Télécharger pour $platform';
  }

  @override
  String get getAppTitle => 'Nmail sur tous vos appareils';

  @override
  String get getAppBody =>
      'Connectez-vous avec le même compte pour retrouver tous vos messages.';

  @override
  String get getAppInstallZapstore => 'Installer avec Zapstore';

  @override
  String get getAppDownloadApk => 'Télécharger l\'APK';

  @override
  String get getAppAllDownloads => 'Tous les téléchargements sur GitHub';

  @override
  String get menuAbout => 'À propos de Nmail';

  @override
  String get menuHide => 'Masquer Nmail';

  @override
  String get menuHideOthers => 'Masquer les autres';

  @override
  String get menuShowAll => 'Tout afficher';

  @override
  String get menuQuit => 'Quitter Nmail';

  @override
  String get menuEdit => 'Édition';

  @override
  String get menuRedo => 'Rétablir';

  @override
  String get menuView => 'Présentation';

  @override
  String get menuWindow => 'Fenêtre';

  @override
  String get menuMinimize => 'Placer dans le Dock';

  @override
  String get menuZoom => 'Réduire/agrandir';

  @override
  String get menuBringAllToFront => 'Tout ramener au premier plan';

  @override
  String get menuHelp => 'Aide';
}
