// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get actionCancel => 'Peruuta';

  @override
  String get actionSave => 'Tallenna';

  @override
  String get actionDelete => 'Poista';

  @override
  String get actionAdd => 'Lisää';

  @override
  String get actionClear => 'Tyhjennä';

  @override
  String get actionContinue => 'Jatka';

  @override
  String get actionCopy => 'Kopioi';

  @override
  String get actionOpen => 'Avaa';

  @override
  String get actionReset => 'Nollaa';

  @override
  String get actionUndo => 'Kumoa';

  @override
  String get actionRemove => 'Poista';

  @override
  String get actionRename => 'Nimeä uudelleen';

  @override
  String get actionDiscard => 'Hylkää';

  @override
  String get actionKeepEditing => 'Jatka muokkausta';

  @override
  String get actionFinish => 'Valmis';

  @override
  String get discardChangesTitle => 'Hylkää muutokset?';

  @override
  String get discardChangesMessage =>
      'Muutoksia ei ole tallennettu. Poistuminen hävittää tehdyt muokkaukset.';

  @override
  String get stateLoadingEllipsis => 'Ladataan...';

  @override
  String get stateResetting => 'Nollataan...';

  @override
  String get settingsTitle => 'Asetukset';

  @override
  String get settingsAppearance => 'Ulkoasu';

  @override
  String get settingsBackground => 'Taustakuva';

  @override
  String get settingsDynamicTheme => 'Mukautuva teema';

  @override
  String get settingsDynamicThemeSubtitle => 'Luo värit taustakuvasta';

  @override
  String get settingsThemeColor => 'Teeman väri';

  @override
  String get settingsPaletteStyle => 'Paletin tyyli';

  @override
  String settingsPaletteStyleName(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'tonalSpot': 'Sävy',
      'fidelity': 'Uskollinen',
      'monochrome': 'Yksivärinen',
      'neutral': 'Neutraali',
      'vibrant': 'Eloisa',
      'expressive': 'Ilmeikäs',
      'content': 'Sisältö',
      'rainbow': 'Sateenkaari',
      'fruitSalad': 'Hedelmäsalaatti',
      'other': 'Sävy',
    });
    return '$_temp0';
  }

  @override
  String get settingsLanguage => 'Kieli';

  @override
  String get settingsLanguageSystem => 'Järjestelmän oletus';

  @override
  String get settingsLanguageDialogTitle => 'Valitse kieli';

  @override
  String get settingsNotifications => 'Ilmoitukset';

  @override
  String get settingsMessages => 'Viestit';

  @override
  String get settingsEnableNotifications => 'Ota ilmoitukset käyttöön';

  @override
  String get settingsEnableNotificationsSubtitle =>
      'Saat ilmoituksen, kun uusi sähköposti saapuu.';

  @override
  String get notificationChannelName => 'Sähköpostit';

  @override
  String get notificationChannelDescription =>
      'Ilmoitukset uusista sähköposteista';

  @override
  String get notificationNewEmail => 'Uusi sähköposti';

  @override
  String get settingsUnifiedPushDistributorMissingTitle =>
      'Push-ilmoitukset eivät ole käytettävissä';

  @override
  String get settingsUnifiedPushDistributorMissingSubtitle =>
      'Asenna UnifiedPush-jakelija, kuten Sunup, jotta saat ilmoituksia taustalla.';

  @override
  String get settingsUnifiedPushDistributorInstallSunup => 'Asenna Sunup';

  @override
  String get settingsAlwaysLoadImages => 'Lataa kuvat aina';

  @override
  String get settingsAlwaysLoadImagesSubtitle =>
      'Yksityisyyden suojaamiseksi kuvat estetään oletuksena';

  @override
  String get settingsScreenSecurity => 'Näytön suojaus';

  @override
  String get settingsScreenSecuritySubtitle =>
      'Estää kuvakaappaukset ja piilottaa sisällön viimeisimmissä sovelluksissa';

  @override
  String get settingsPreferNostr => 'Vastaanota Nostrin kautta';

  @override
  String get settingsPreferNostrSubtitle =>
      'Pois päältä NIP-05-osoitteisiisi lähetetyt sähköpostit kulkevat SMTP:n kautta';

  @override
  String get settingsPreferNostrSaveFailed =>
      'Tallennus epäonnistui. Yritä uudelleen.';

  @override
  String get settingsIdentities => 'Henkilöllisyydet';

  @override
  String get settingsEmailSignatureDefault => 'Lähetetty Nmaililla';

  @override
  String get signaturesTitle => 'Allekirjoitukset';

  @override
  String get signaturesListHeader => 'Allekirjoituksesi';

  @override
  String signaturesEmptyDescription(String text) {
    return 'Kunnes luot oman, sähköpostit päättyvät tekstiin \"$text\".';
  }

  @override
  String get signaturesLegacyName => 'Allekirjoitus';

  @override
  String get signaturesNew => 'Uusi allekirjoitus';

  @override
  String get signaturesEdit => 'Muokkaa allekirjoitusta';

  @override
  String get signaturesDefaultHeader => 'Oletus';

  @override
  String get signaturesDefaultDescription =>
      'Osoitteille, joilla ei ole omaa valintaa.';

  @override
  String get signatureUseNew => 'Uudet sähköpostit';

  @override
  String get signatureUseReply => 'Vastaukset ja edelleenlähetykset';

  @override
  String get signatureNone => 'Ei allekirjoitusta';

  @override
  String signatureInheritDefault(String name) {
    return 'Oletus ($name)';
  }

  @override
  String get signatureName => 'Nimi';

  @override
  String get signatureNameHint => 'Esimerkiksi: Työ, Oma';

  @override
  String get signatureNameTaken =>
      'Toisella allekirjoituksella on jo tämä nimi';

  @override
  String get signatureContent => 'Sisältö';

  @override
  String get signatureContentHint => 'Nimesi, tehtävänimikkeesi, linkit...';

  @override
  String get signatureAddImage => 'Lisää kuva';

  @override
  String get signatureImageFailed => 'Kuvan lisääminen epäonnistui.';

  @override
  String get signatureSaveFailed => 'Tallennus epäonnistui. Yritä uudelleen.';

  @override
  String signatureDeleteTitle(String name) {
    return 'Poistetaanko \"$name\"?';
  }

  @override
  String get signatureDeleteMessage =>
      'Sitä käyttävät osoitteet lähettävät ilman allekirjoitusta.';

  @override
  String get composeSignatureImagesFailed =>
      'Allekirjoituksen kuvia ei voitu ladata. Sähköposti lähetetään ilman niitä.';

  @override
  String get settingsDohServer => 'DNS-over-HTTPS-palvelin';

  @override
  String get settingsDohServerDescription =>
      'Tarkistaa, vastaanottaako Nostr-osoite myös sähköpostia.';

  @override
  String get settingsDohServerHelper =>
      'Jätä tyhjäksi käyttääksesi oletuspalvelinta.';

  @override
  String get settingsDohServerInvalid => 'Anna https://-osoite';

  @override
  String get settingsSchedulerDvms => 'Ajastettu lähetys';

  @override
  String get settingsSchedulerDvmsDescription =>
      'Nämä palvelut lähettävät viestisi valittuna aikana. Riittää, että yksi on verkossa.';

  @override
  String get settingsSchedulerDvmAdd => 'Lisää palvelu';

  @override
  String get settingsSchedulerDvmDefault => 'Oletuspalvelu';

  @override
  String get settingsSchedulerDvmSilent => 'Ei vastaa';

  @override
  String get settingsSchedulerDvmHelper =>
      'Anna npub, tai nprofile ilmoittaaksesi myös sen palvelimet.';

  @override
  String get settingsSchedulerDvmInvalid => 'Anna npub tai nprofile';

  @override
  String get settingsSchedulerDvmSaveFailed =>
      'Tallennus epäonnistui. Yritä uudelleen.';

  @override
  String get settingsHosting => 'Palvelimet';

  @override
  String get settingsDebugTools => 'Kehittäjätyökalut';

  @override
  String get aboutDebugToolsUnlocked =>
      'Kehittäjätyökalut ovat nyt käytettävissä asetuksissa';

  @override
  String get settingsCopySyncCode => 'Kopioi synkronointikoodi';

  @override
  String get settingsSyncCodeCopied => 'Synkronointikoodi kopioitu';

  @override
  String get settingsSyncCodeAuthReason =>
      'Kuka tahansa synkronointikoodisi haltija pääsee tiliisi.';

  @override
  String get settingsSyncCodeAuthMacosReason => 'kopioida synkronointikoodisi';

  @override
  String get deviceAuthTitle => 'Vahvista henkilöllisyytesi';

  @override
  String get settingsLogOut => 'Kirjaudu ulos';

  @override
  String get actionLogOut => 'Kirjaudu ulos';

  @override
  String get logoutDialogTitle => 'Kirjaudutaanko ulos tältä tililtä?';

  @override
  String get logoutDialogMessage =>
      'Tämä tili ja sen paikalliset tiedot poistetaan tältä laitteelta. Viestisi pysyvät palvelimillasi ja palaavat, kun kirjaudut uudelleen sisään.';

  @override
  String get settingsResetApplication => 'Palauta sovellus';

  @override
  String get settingsResetConfirmMessage =>
      'Poistaa kaiken paikallisen datan, mukaan lukien asetukset ja taustakuvat, ja kirjautuu ulos.\n\nToimintoa ei voi kumota.';

  @override
  String get settingsResetApplicationFailed =>
      'Sovelluksen palautus epäonnistui';

  @override
  String get settingsDeleteAccount => 'Poista tili';

  @override
  String get settingsDeleteAccountTitle => 'Poistetaanko tämä tili?';

  @override
  String get settingsDeleteAccountMessage =>
      'Palvelimia pyydetään poistamaan viestisi ja profiilisi, ja tili poistetaan tältä laitteelta.';

  @override
  String get settingsDeleteAccountWarning =>
      'Toimintoa ei voi kumota. Poistettua ei voi palauttaa.';

  @override
  String get settingsDeleteAccountConfirmWord => 'POISTA';

  @override
  String settingsDeleteAccountConfirmLabel(String word) {
    return 'Vahvista kirjoittamalla $word';
  }

  @override
  String get settingsDeleteAccountSignFailed =>
      'Pyyntöä ei allekirjoitettu. Mitään ei poistettu.';

  @override
  String get accountDeletedTitle => 'Tili poistettu tältä laitteelta';

  @override
  String accountDeletedRelayCount(int erased, int total) {
    return '$erased/$total palvelinta poisti tietosi';
  }

  @override
  String get accountDeletedRelayErased => 'Poistettu';

  @override
  String get accountDeletedRelayNotErased => 'Ei poistettu';

  @override
  String get accountDeletedRelayPending => 'Lähetetään';

  @override
  String get accountDeletedPendingNote =>
      'Loput palvelimet tavoitetaan uudelleen, kun avaat sovelluksen seuraavan kerran.';

  @override
  String get settingsAbout => 'Tietoja';

  @override
  String get settingsDeveloper => 'Kehittäjä';

  @override
  String get settingsLicense => 'Lisenssi';

  @override
  String get settingsSourceCode => 'Lähdekoodi';

  @override
  String get settingsSourceCodeSubtitle => 'Näytä GitHubissa';

  @override
  String get settingsPrivacyPolicy => 'Tietosuojakäytäntö';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Apple App Storen tietosuojatiedot';

  @override
  String get settingsEarlyAccess => 'Kehitysversio';

  @override
  String get settingsEarlyAccessMessage =>
      'Nmail ja sen taustaprotokolla ovat uusia. Bugeja voi esiintyä ja jotkin sähköpostilta odotetut ominaisuudet saattavat tuntua hitailta tai puuttua vielä kokonaan. Kiitos, kun tuet varhaista kehitystyötä.';

  @override
  String get settingsTheme => 'Teema';

  @override
  String get settingsThemeAuto => 'Automaattinen';

  @override
  String get settingsThemeLight => 'Vaalea';

  @override
  String get settingsThemeDark => 'Tumma';

  @override
  String get settingsCommunityThemes => 'Yhteisön teemat';

  @override
  String get communityThemesFilterAll => 'Kaikki';

  @override
  String get communityThemesSearchHint => 'Hae teemoja';

  @override
  String get communityThemesWithImage => 'Kuvalla';

  @override
  String get communityThemesWithoutImage => 'Ilman kuvaa';

  @override
  String get communityThemesEmpty => 'Teemoja ei löytynyt';

  @override
  String get communityThemesRetry => 'Yritä uudelleen';

  @override
  String get communityThemesImageError => 'Teeman taustakuvaa ei voitu ladata';

  @override
  String get communityThemesAllColors => 'Kaikki värit';

  @override
  String get communityThemesNoMatch =>
      'Mikään teema ei vastaa näitä suodattimia';

  @override
  String get communityThemesSensitive => 'Arkaluonteista sisältöä';

  @override
  String get communityThemesUnfollowedImage =>
      'Kuva henkilöltä, jota et seuraa';

  @override
  String get communityThemesUnfollowedNotice =>
      'Kuvat henkilöiltä, joita et seuraa, on piilotettu.';

  @override
  String get communityThemesShowAll => 'Näytä kaikki';

  @override
  String get communityThemesShowImage => 'Näytä kuva';

  @override
  String get communityThemesUnfollowedShownNotice =>
      'Kuvat henkilöiltä, joita et seuraa, näytetään.';

  @override
  String get communityThemesHideAll => 'Piilota kaikki';

  @override
  String get communityThemesHideImage => 'Piilota kuva';

  @override
  String get communityThemesShow => 'Näytä';

  @override
  String get communityThemesShare => 'Jaa teemani';

  @override
  String get communityThemesShareName => 'Teeman nimi';

  @override
  String get communityThemesSharePublic =>
      'Kaikki voivat nähdä ja ottaa tämän teeman käyttöön.';

  @override
  String get communityThemesSharePublicWithImage =>
      'Kaikki voivat nähdä ja ottaa tämän teeman käyttöön taustakuvineen.';

  @override
  String get communityThemesShareNsfw => 'NSFW-sisältö';

  @override
  String get communityThemesShareAction => 'Jaa';

  @override
  String get communityThemesShareError => 'Teeman jakaminen epäonnistui';

  @override
  String communityThemesShareCopy(String title) {
    return 'Ulkoasusi on jo julkaistu teema \"$title\". Muuta sitä jakaaksesi uuden teeman.';
  }

  @override
  String get communityThemesShareCopyUnnamed =>
      'Ulkoasusi on jo julkaistu teema. Muuta sitä jakaaksesi uuden teeman.';

  @override
  String get communityThemeApply => 'Käytä';

  @override
  String get communityThemeCurrent => 'Nykyinen teema';

  @override
  String get communityThemeCopyLink => 'Kopioi linkki';

  @override
  String communityThemeByAuthor(String name) {
    return 'Tekijä: $name';
  }

  @override
  String get communityThemeNotFound => 'Teemaa ei löytynyt';

  @override
  String get communityThemeMuteAuthor => 'Mykistä tekijä';

  @override
  String communityThemeMuteTitle(String name) {
    return 'Mykistetäänkö $name?';
  }

  @override
  String get communityThemeMuteMessage => 'Et näe enää hänen teemojaan.';

  @override
  String get communityThemeMuteAction => 'Mykistä';

  @override
  String get communityThemeMuteError => 'Tekijän mykistäminen epäonnistui';

  @override
  String get communityThemeReport => 'Ilmoita teemasta';

  @override
  String get communityThemeReportTitle => 'Ilmoita tästä teemasta';

  @override
  String get communityThemeReportNudity =>
      'Alastomuutta tai seksuaalista sisältöä';

  @override
  String get communityThemeReportProfanity =>
      'Loukkaavaa tai vihamielistä sisältöä';

  @override
  String get communityThemeReportIllegal => 'Laitonta sisältöä';

  @override
  String get communityThemeReportSpam => 'Roskapostia';

  @override
  String get communityThemeReportOther => 'Muu';

  @override
  String get communityThemeReportAuthor => 'Ilmoita myös tekijästä';

  @override
  String get communityThemeReportAuthorHint =>
      'Koskee kaikkea hänen sisältöään, ei vain teemoja.';

  @override
  String get communityThemeReportPublic => 'Kaikki voivat nähdä ilmoituksesi.';

  @override
  String get communityThemeReportAction => 'Ilmoita';

  @override
  String get communityThemeReportError =>
      'Ilmoituksen lähettäminen epäonnistui';

  @override
  String get settingsBackgroundDefaultLabel => 'Järjestelmän väri';

  @override
  String get settingsBackgroundSelectLabel => 'Valitse taustakuva';

  @override
  String get settingsBackgroundDeleteLabel => 'Poista taustakuva';

  @override
  String get settingsBackgroundAddLabel => 'Lisää taustakuva';

  @override
  String get settingsBackgroundDeleteTitle => 'Poista taustakuva';

  @override
  String get settingsBackgroundDeleteMessage =>
      'Poista kuvan tallennus taustakuvista?';

  @override
  String get settingsBackgroundDeleteFailed => 'Kuvan poisto epäonnistui';

  @override
  String get settingsBackgroundDialogTitle => 'Taustakuva';

  @override
  String get settingsBackgroundSelectFile => 'Valitse tiedosto';

  @override
  String get settingsBackgroundPasteUrl => 'Liitä URL';

  @override
  String get settingsBackgroundUrlTitle => 'Taustakuvan URL';

  @override
  String get settingsBackgroundUrlHint => 'https://example.com/image.jpg';

  @override
  String get settingsBackgroundCopyFailed => 'Kuvan kopiointi epäonnistui';

  @override
  String get settingsBackgroundUrlError =>
      'Kuva ei saatavilla (CORS tai verkko-ongelma)';

  @override
  String get settingsBackgroundDownloadFailed => 'Kuvan lataaminen epäonnistui';

  @override
  String get hostingRecommended => 'Suositeltu:';

  @override
  String hostingWillBeAddedAs(String url) {
    return 'Lisätään: $url';
  }

  @override
  String get relayAddTitle => 'Lisää palvelin';

  @override
  String get relayUrlLabel => 'Palvelimen URL';

  @override
  String get relayUrlHint => 'wss://relay.example.com';

  @override
  String get relayInvalidUrl => 'Kelvoton palvelimen URL';

  @override
  String get relayDirection => 'Suunta';

  @override
  String get relayReadWrite => 'Lue ja kirjoita';

  @override
  String get relayRead => 'Lue';

  @override
  String get relayWrite => 'Kirjoita';

  @override
  String get relayReadWriteDescription => 'Molemmat samanaikaisesti';

  @override
  String get relayReadDescription => 'Vastaanottaa sinulle tarkoitetun';

  @override
  String get relayWriteDescription => 'Julkaisee tililtäsi';

  @override
  String get relayMarkerReadWrite => 'lue/kirjoita';

  @override
  String get relayMarkerRead => 'lue';

  @override
  String get relayMarkerWrite => 'kirjoita';

  @override
  String get relayInboxOutboxTitle => 'Saapuvien ja lähtevien palvelin';

  @override
  String get relayInboxOutboxDescription =>
      'Palvelimet, joille tilisi julkaisee ja joilta se lukee.';

  @override
  String get relayAdd => 'Lisää palvelin';

  @override
  String get relayRemoveTooltip => 'Poista palvelin';

  @override
  String get relayKeepOneTooltip =>
      'Releluettelossasi on oltava vähintään yksi rele';

  @override
  String get relayInboxOutboxEmpty =>
      'Saapuvien/lähtevien palvelimia ei ole asetettu';

  @override
  String get dmRelayAddTitle => 'Lisää yksityisviestien palvelin';

  @override
  String get dmRelaySectionTitle => 'Yksityisviestien palvelimet';

  @override
  String get dmRelayDescription =>
      'Palvelimet, jotka vastaanottavat salatut viestisi.';

  @override
  String get dmRelayAdd => 'Lisää yksityisviestien palvelin';

  @override
  String get dmRelayEmpty => 'Yksityisviestien palvelimia ei ole asetettu';

  @override
  String get privateRelayAddTitle => 'Lisää yksityinen palvelin';

  @override
  String get privateRelaySectionTitle => 'Yksityiset palvelimet';

  @override
  String get privateRelayDescription =>
      'Palvelimet, jotka tallentavat yksityiset tietosi, kuten luonnokset.';

  @override
  String get privateRelayAdd => 'Lisää yksityinen palvelin';

  @override
  String get privateRelayEmpty => 'Yksityisiä palvelimia ei ole asetettu';

  @override
  String get privateRelayLoadFailed =>
      'Yksityisiä palvelimiasi ei voitu lukea. Avaa tämä sivu uudelleen yrittääksesi uudestaan.';

  @override
  String get bridgeAddTitle => 'Lisää silta';

  @override
  String get bridgeDomainLabel => 'Sillan verkko-osoite';

  @override
  String get bridgeDomainHint => 'bridge.example.com';

  @override
  String get bridgeInvalidDomain => 'Kelvoton verkko-osoite';

  @override
  String get bridgeSectionTitle => 'Sillat';

  @override
  String get bridgeDescription =>
      'Verkkotunnukset, jotka antavat sinulle tavallisen sähköpostiosoitteen.';

  @override
  String get bridgeAdd => 'Lisää silta';

  @override
  String get bridgeEmpty => 'Siltoja ei asetettu';

  @override
  String get bridgeDefault => 'Oletussilta';

  @override
  String get blossomAddTitle => 'Lisää Blossom-palvelimia';

  @override
  String get blossomServerUrlLabel => 'Palvelimen URL';

  @override
  String get blossomServerUrlHint => 'https://blossom.example.com';

  @override
  String get blossomInvalidUrl => 'Kelvoton palvelimen URL';

  @override
  String get blossomSectionTitle => 'Tiedostojen ylläpito';

  @override
  String get blossomDescription =>
      'Palvelimet, joille liitteesi ja kuvasi tallennetaan.';

  @override
  String get blossomAdd => 'Lisää palvelin';

  @override
  String get blossomRemoveTooltip => 'Poista palvelin';

  @override
  String get blossomEmpty => 'Blossom-palvelimia ei asetettu';

  @override
  String get blossomInboxSectionTitle => 'Vastaanottopalvelimet';

  @override
  String get blossomInboxDescription =>
      'Palvelimet, jotka vastaanottavat sinulle lähetetyt suuret viestit.';

  @override
  String get blossomInboxEmpty =>
      'Ei vastaanottopalvelimia, lähettäjät käyttävät tiedostojen ylläpitoasi';

  @override
  String get connectivitySectionTitle => 'Reaaliaikainen yhteys';

  @override
  String connectivityConnectedCount(int connected, int total) {
    return '$connected/$total palvelinta yhdistetty';
  }

  @override
  String get connectivityConnected => 'Yhdistetty';

  @override
  String get connectivityDisconnected => 'Ei yhteyttä';

  @override
  String get connectivityDeviceOffline => 'Ei verkkoyhteyttä';

  @override
  String get syncStatusSectionTitle => 'Synkronoinnin tila';

  @override
  String get syncStatusEmpty => 'Synkronointitietoja ei saatavilla';

  @override
  String get syncStatusResync => 'Synkronoi uudelleen';

  @override
  String get syncStatusResyncSubtitle =>
      'Jos Saapuneet näyttää puutteelliselta, lataa kaikki uudelleen palvelimilta.';

  @override
  String get syncStatusBeginningOfTime => 'Alkuhetkestä';

  @override
  String get identitiesTitle => 'Henkilöllisyydet';

  @override
  String get identitiesEmptyTitle => 'Ei henkilöllisyyksiä';

  @override
  String get identitiesEmptyMessage =>
      'Luo henkilöllisyys lähettääksesi sähköpostia mukautetusta osoitteesta.';

  @override
  String get identitiesCreate => 'Luo henkilöllisyys';

  @override
  String get accountsTitle => 'Tilit';

  @override
  String get accountsRemove => 'Poista tili';

  @override
  String get accountsRemoveTitle => 'Poistetaanko tämä tili?';

  @override
  String accountsRemoveMessage(String name) {
    return '$name poistetaan tältä laitteelta ja sen paikalliset tiedot pyyhitään: sähköpostit, kontaktit ja asetukset. Palvelimilta ei poisteta mitään.';
  }

  @override
  String get accountsRemoveKeyWarning =>
      'Tallenna ensin tämän tilin synkronointikoodi. Ilman sitä et voi kirjautua enää sisään.';

  @override
  String get accountsRemoveLastWarning =>
      'Tämä on viimeinen tilisi, joten sinut kirjataan ulos.';

  @override
  String get accountsRemoveFailed => 'Tilin poistaminen ei onnistunut';

  @override
  String get accountSignerPrivateKey => 'Synkronointikoodi';

  @override
  String get accountSignerExtension => 'Selainlaajennus';

  @override
  String get accountSignerApp => 'Allekirjoitussovellus';

  @override
  String get accountSignerBunker => 'Etäallekirjoittaja';

  @override
  String get accountSignerExternal => 'Ulkoinen allekirjoittaja';

  @override
  String get debugToolsEmailTesting => 'Sähköpostin testaus';

  @override
  String get debugToolsCreateOldTrashed => 'Luo vanha poistettu viesti.';

  @override
  String get debugToolsCreateOldTrashedDescription =>
      'Luo roskakoriin 31 päivää vanhan testiviestin. Käytä \"Poista vanhat viestit\" -ominaisuuden testaukseen.';

  @override
  String get debugToolsTriggerNotification => 'Käynnistä testi-ilmoitus';

  @override
  String get debugToolsTriggerNotificationDescription =>
      'Näyttää paikallisen ilmoituksen ikään kuin uusi sähköposti olisi saapunut, jotta ilmoituksen näyttöä ja napautuksen käsittelyä voi testata.';

  @override
  String get debugToolsSync => 'Synkronointi';

  @override
  String get debugToolsClearSyncCoverage => 'Tyhjennä synkronoinnin kattavuus';

  @override
  String get debugToolsClearSyncCoverageDescription =>
      'Unohtaa, mitkä ajanjaksot on jo haettu kultakin palvelimelta, jolloin synkronointimoottori hakee koko historian uudelleen. Viestejä ei poisteta.';

  @override
  String get debugToolsHide => 'Piilota kehittäjätyökalut';

  @override
  String get debugToolsHideDescription =>
      'Poistaa kehittäjätyökalut asetuksista. Saat ne takaisin napauttamalla Nmail-ruutua 7 kertaa kohdassa \"Tietoja\".';

  @override
  String get debugNotificationPermissionDenied => 'Ilmoituslupa evätty.';

  @override
  String get folderInbox => 'Saapuneet';

  @override
  String get folderSent => 'Lähetetyt';

  @override
  String get folderTrash => 'Roskakori';

  @override
  String get folderArchive => 'Arkisto';

  @override
  String get folderRequests => 'Pyynnöt';

  @override
  String get folderSpam => 'Roskaposti';

  @override
  String get folderScheduled => 'Ajastetut';

  @override
  String get folderDrafts => 'Luonnokset';

  @override
  String get inboxEmptyInbox => 'Ei sähköpostia';

  @override
  String get inboxEmptySent => 'Ei lähetettyjä viestejä';

  @override
  String get inboxEmptyTrash => 'Roskakori on tyhjä';

  @override
  String get inboxEmptyArchive => 'Arkisto on tyhjä';

  @override
  String get inboxEmptyRequests => 'Ei pyyntöjä';

  @override
  String get inboxEmptyRequestsHint =>
      'Uusien lähettäjien viestit tulevat tänne. Hyväksy lähettäjä, niin sen viestit tulevat Saapuneisiin.';

  @override
  String get inboxEmptySpam => 'Ei roskapostia';

  @override
  String get inboxSyncFromRelays => 'Päivitä';

  @override
  String get inboxSearch => 'Hae';

  @override
  String get inboxSync => 'Päivitä';

  @override
  String get inboxMenu => 'Valikko';

  @override
  String get inboxClearSelection => 'Tyhjää valinta';

  @override
  String inboxSelectedCount(int count) {
    return '$count valittu';
  }

  @override
  String get inboxCopyNpub => 'Kopioi npub';

  @override
  String get inboxCopyEmail => 'Kopioi sähköpostiosoite';

  @override
  String get inboxAddAccount => 'Lisää tili';

  @override
  String get inboxLogout => 'Kirjaudu ulos';

  @override
  String get inboxAccount => 'Tili';

  @override
  String get inboxCompose => 'Luo sähköposti';

  @override
  String get inboxEditProfile => 'Muokkaa profiilia';

  @override
  String get inboxSettings => 'Asetukset';

  @override
  String get inboxDeleteOldEmailsTitle => 'Poista vanha posti';

  @override
  String inboxDeleteOldEmailsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yli kuukauden vanhaa viestiä',
      one: '$count yli kuukauden vanha viesti',
    );
    return 'Poistetaan pysyvästi $_temp0.\n\nToimintoa ei voi kumota.';
  }

  @override
  String get inboxDeleteFailed => 'Poisto epäonnistui';

  @override
  String inboxDeleteFailedDescription(String error) {
    return 'Viestien poisto epäonnistui: $error';
  }

  @override
  String inboxTrashCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viestiä roskakorissa',
      one: '$count viesti roskakorissa',
    );
    return '$_temp0';
  }

  @override
  String get inboxDeleteOlderThan30Days => 'Poista yli 30 päivää vanhat';

  @override
  String get inboxEmptyTrashAction => 'Tyhjennä roskakori';

  @override
  String get inboxEmptyTrashTitle => 'Tyhjennetäänkö roskakori?';

  @override
  String inboxEmptyTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'kaikki $count viestiä',
      one: '$count viesti',
    );
    return 'Poistetaan pysyvästi $_temp0 roskakorista.\n\nToimintoa ei voi kumota.';
  }

  @override
  String inboxSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viestiä roskapostissa',
      one: '$count viesti roskapostissa',
    );
    return '$_temp0';
  }

  @override
  String get inboxEmptySpamAction => 'Tyhjennä roskaposti';

  @override
  String get inboxEmptySpamTitle => 'Tyhjennetäänkö roskaposti?';

  @override
  String inboxEmptySpamMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'kaikki $count viestiä',
      one: '$count viesti',
    );
    return 'Poistetaan pysyvästi $_temp0 roskapostista.\n\nToimintoa ei voi kumota.';
  }

  @override
  String inboxDeleteSelectedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viestiä',
      one: '$count viesti',
    );
    return 'Poistetaan pysyvästi $_temp0.\n\nToimintoa ei voi kumota.';
  }

  @override
  String get inboxSearchHint => 'Hae kaikista viesteistä';

  @override
  String get inboxCloseSearch => 'Sulje haku';

  @override
  String get inboxShowReadingPane => 'Näytä lukuruutu';

  @override
  String get inboxHideReadingPane => 'Piilota lukuruutu';

  @override
  String get inboxReadingPaneEmpty => 'Valitse sähköposti';

  @override
  String get inboxSelectAll => 'Valitse kaikki';

  @override
  String get inboxMoreActions => 'Lisää toimintoja';

  @override
  String get emailReply => 'Vastaa';

  @override
  String get emailForward => 'Välitä';

  @override
  String get emailArchive => 'Arkistoi';

  @override
  String get emailUnarchive => 'Palauta arkistosta';

  @override
  String get emailMarkAsRead => 'Merkitse luetuksi';

  @override
  String get emailMarkAsUnread => 'Merkitse lukemattomaksi';

  @override
  String get emailMoveToTrash => 'Siirrä roskakoriin';

  @override
  String get emailRestore => 'Palauta';

  @override
  String get emailDeletePermanently => 'Poista pysyvästi';

  @override
  String get emailNoSubject => '(Ei aihetta)';

  @override
  String emailExtraRecipients(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count muuta vastaanottajaa',
      one: '$count muu vastaanottaja',
    );
    return '$_temp0';
  }

  @override
  String get emailUnread => 'Lukematon';

  @override
  String emailAttachmentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count liitettä',
      one: '$count liite',
    );
    return '$_temp0';
  }

  @override
  String get emailSelectRow => 'Valitse';

  @override
  String get emailNotFound => 'Sähköpostia ei löydy';

  @override
  String get emailPrevious => 'Edellinen sähköposti';

  @override
  String get emailNext => 'Seuraava sähköposti';

  @override
  String emailSenderNpub(String npub) {
    return 'Lähettäjän npub: $npub';
  }

  @override
  String get emailDeletePermanentlyTitle => 'Poista pysyvästi?';

  @override
  String get emailDeletePermanentlyMessage => 'Toimintoa ei voi kumota.';

  @override
  String get emailDefaultFilename => 'sähköposti';

  @override
  String get emailAttachmentDefaultFilename => 'liite';

  @override
  String emailSaved(String path) {
    return 'Sähköposti tallennettu: $path';
  }

  @override
  String emailSaveFailed(String error) {
    return 'Sähköpostin tallennus epäonnistui: $error';
  }

  @override
  String get emailRawContentUnavailable => 'Viestin sisältöä ei voida ladata';

  @override
  String get emailRepostFailedEvent =>
      'Viestin Nostr-tapahtumaa ei voida ladata uudelleenlähetystä varten';

  @override
  String get emailRepostSuccess => 'Viesti lähetetty uudelleen';

  @override
  String emailRepostFailed(String error) {
    return 'Viestin uudelleenlähetys epäonnistui: $error';
  }

  @override
  String get emailAttachmentLoadFailed => 'Liitteen lataaminen epäonnistui';

  @override
  String get emailFileSaved => 'Liite tallennettu Lataukset-kansioon';

  @override
  String emailFileSaveFailed(String error) {
    return 'Tiedoston tallennus epäonnistui: $error';
  }

  @override
  String get emailShare => 'Jaa';

  @override
  String emailFileShareFailed(String error) {
    return 'Tiedoston jakaminen epäonnistui: $error';
  }

  @override
  String emailDownloadedAllSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ladattiin $count tiedostoa',
      one: 'Ladattiin $count tiedosto',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedAllFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tiedoston lataaminen epäonnistui',
      one: '$count tiedoston lataaminen epäonnistui',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedMixed(int success, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      success,
      locale: localeName,
      other: 'Ladattiin $success tiedostoa',
      one: 'Ladattiin $success tiedosto',
    );
    return '$_temp0, $failed epäonnistui';
  }

  @override
  String get emailDownload => 'Lataa';

  @override
  String get emailImageLoadFailed => 'Kuvan lataus epäonnistui';

  @override
  String get emailCopyImage => 'Kopioi kuva';

  @override
  String get emailCopyImageFailed => 'Kuvan kopiointi epäonnistui';

  @override
  String get emailPdfLoadFailed => 'PDF:n lataus epäonnistui';

  @override
  String get emailActionReply => 'Vastaa';

  @override
  String get emailActionReplyAll => 'Vastaa kaikille';

  @override
  String get emailActionForward => 'Välitä';

  @override
  String get emailActionArchive => 'Arkistoi';

  @override
  String get emailActionUnarchive => 'Palauta arkistosta';

  @override
  String get emailActionMarkRead => 'Merkitse luetuksi';

  @override
  String get emailActionMarkUnread => 'Merkitse lukemattomaksi';

  @override
  String get emailActionNip59 => 'NIP-59 tapahtumat';

  @override
  String get emailActionRepost => 'Lähetä uudelleen';

  @override
  String get emailActionDownload => 'Lataa viesti';

  @override
  String get emailActionViewSource => 'Näytä lähdekoodi';

  @override
  String get emailMoreActions => 'Lisää toimintoja';

  @override
  String get emailMoreOptions => 'Lisää vaihtoehtoja';

  @override
  String get emailShowRecipients => 'Näytä vastaanottajat';

  @override
  String get emailImagesHidden => 'Kuvat piilotetaan yksityisyyden vuoksi';

  @override
  String get emailLoadImages => 'Lataa kuvat';

  @override
  String get emailRecipientTo => 'Vastaanottaja';

  @override
  String get emailRecipientCc => 'Kopio';

  @override
  String get emailRecipientBcc => 'Piilokopio';

  @override
  String get emailAttachmentsTitle => 'Liitteet';

  @override
  String fileSizeBytes(String size) {
    return '$size t';
  }

  @override
  String fileSizeKilobytes(String size) {
    return '$size kt';
  }

  @override
  String fileSizeMegabytes(String size) {
    return '$size Mt';
  }

  @override
  String fileSizeGigabytes(String size) {
    return '$size Gt';
  }

  @override
  String fileSizeUnder(String size) {
    return '< $size';
  }

  @override
  String get emailDownloadAll => 'Lataa kaikki';

  @override
  String get emailDeliverySending => 'Lähetetään';

  @override
  String get emailDeliveryWaitingForNetwork => 'Odottaa verkkoyhteyttä';

  @override
  String emailDeliveryNotDeliveredTo(String names) {
    return 'Ei toimitettu: $names';
  }

  @override
  String get emailDeliveryDetails => 'Tiedot';

  @override
  String get emailDeliveryRetry => 'Yritä uudelleen';

  @override
  String get emailDeliveryTitle => 'Toimituksen tila';

  @override
  String get emailDeliveryDelivered => 'Toimitettu';

  @override
  String get emailDeliveryNotDelivered => 'Ei toimitettu';

  @override
  String get emailDeliveryHandedToBridge => 'Välitetty sillalle';

  @override
  String get emailDeliveryAccepted => 'Hyväksytty';

  @override
  String get emailDeliveryWaiting => 'Odottaa';

  @override
  String get emailDeliveryRefused => 'Hylätty';

  @override
  String get emailDeliveryBlob => 'Salattu sisältö';

  @override
  String get emailDeliverySelfCopy => 'Oma kopiosi muille laitteillesi';

  @override
  String get emailDeliveryNoRelayList =>
      'Ei releluetteloa viestien vastaanottamiseen';

  @override
  String get emailNip59Dismiss => 'Unohda';

  @override
  String get emailNip59Title => 'NIP-59 tapahtumat';

  @override
  String get emailNip59GiftWrap => 'Gift Wrap (Nostr-lahjakääre)';

  @override
  String get emailNip59Seal => 'Seal (Nostr-sinetti)';

  @override
  String get emailNip59Rumor => 'Rumor (Nostr-huhu)';

  @override
  String get emailNip59CopyJson => 'Kopioi JSON';

  @override
  String emailNip59Kind(int kind) {
    return 'Kind $kind (Nostr-tyyppi)';
  }

  @override
  String get emailNip59NotAvailable => 'Ei saatavilla';

  @override
  String get authHeaderTitle => 'Kirjaudu Nmailiin';

  @override
  String get authSyncCodeLabel => 'Synkronointikoodi';

  @override
  String get authInvalidSyncCode => 'Kelvoton synkronointikoodi';

  @override
  String get authShowSyncCode => 'Näytä synkronointikoodi';

  @override
  String get authHideSyncCode => 'Piilota synkronointikoodi';

  @override
  String get authLogIn => 'Kirjaudu';

  @override
  String get authPasswordLabel => 'Salasana';

  @override
  String get authWrongPassword => 'Väärä salasana';

  @override
  String get authBunkerConnectionFailed => 'Yhteys bunkeriin epäonnistui';

  @override
  String get authBunkerApprovalRequired =>
      'Hyväksy tämä kirjautuminen bunkerissasi';

  @override
  String get authBunkerOpenApproval => 'Avaa';

  @override
  String get authCreateAccount => 'Luo tili';

  @override
  String get authMoreOptions => 'Lisää vaihtoehtoja';

  @override
  String get authLogInWithExtension => 'Kirjaudu selainlaajennuksella';

  @override
  String get authInstallExtension => 'Asenna selainlaajennus';

  @override
  String get authLogInWithSignerApp => 'Kirjaudu allekirjoitussovelluksella';

  @override
  String get authLogInWithNostrConnect => 'Kirjaudu Nostr Connectilla';

  @override
  String get authNostrConnectTitle => 'Skannaa allekirjoitussovelluksella';

  @override
  String get authNostrConnectHint =>
      'Skannaa tämä koodi Nostr-allekirjoitussovelluksellasi tai kopioi linkki ja liitä se sinne.';

  @override
  String get authNostrConnectFailed =>
      'Yhteys allekirjoitussovellukseen epäonnistui. Sulje tämä ikkuna ja yritä uudelleen.';

  @override
  String get authCopyLink => 'Kopioi linkki';

  @override
  String get authRegisterPrompt => 'Mitä muut näkevät?';

  @override
  String get authDisplayNameLabel => 'Näyttönimi';

  @override
  String get authDisplayNameHint => 'esim. Liisa';

  @override
  String get authDisplayNamePublicHelper =>
      'Kuka tahansa näkee tämän nimen, ei vain ne, joille kirjoitat.';

  @override
  String get authShareLanguage => 'Näytä kieleni julkisesti';

  @override
  String authShareLanguageBenefit(String language) {
    return '$language. Sinulle kirjoittavat näkevät, mitä kieltä puhut.';
  }

  @override
  String get authBackToLogin => 'Palaa kirjautumiseen';

  @override
  String get authUnableRetrieveCode => 'Synkronointikoodia ei voi hakea';

  @override
  String get authYourSyncCode => 'Synkronointikoodisi';

  @override
  String get authSyncCodeIntro =>
      'Koodi on salasanan kaltainen avain tilillesi. Se antaa täydet valtuudet tilillesi. Sillä voi myös:';

  @override
  String get authSyncCodeFeatureRestore =>
      'Palauttaa tilisi millä tahansa laitteella';

  @override
  String get authSyncCodeFeatureLogin => 'Kirjautua muihin Nostr-sovelluksiin';

  @override
  String get authSyncCodeWarning =>
      'Älä koskaan jaa tätä koodia kenenkään kanssa. Talleta se turvallisesti. Koodi löytyy Asetuksista myöhemminkin.';

  @override
  String get authCopied => 'Kopioitu!';

  @override
  String get authCopySyncCode => 'Kopioi synkronointikoodi';

  @override
  String get authContinueToInbox => 'Jatka Saapuneet-kansioon';

  @override
  String get composeTitle => 'Uusi viesti';

  @override
  String get composeTo => 'Vastaanottaja';

  @override
  String get composeAddMore => 'Lisää';

  @override
  String get composeHideExpanded => 'Piilota lisäkentät';

  @override
  String get composeShowExpanded => 'Näytä lisäkentät';

  @override
  String get composeExpandedFieldsButtonLabel => 'Kopio, Lähettäjä';

  @override
  String get composeCc => 'Kopio';

  @override
  String get composeBcc => 'Piilokopio';

  @override
  String composeRecipientSendViaSmtp(String address) {
    return 'Lähetä SMTP:n kautta osoitteeseen $address';
  }

  @override
  String get composeRecipientSendViaNostr => 'Lähetä Nostrin kautta';

  @override
  String composeRecipientMoveTo(String field) {
    return 'Siirrä kenttään $field';
  }

  @override
  String get composeRecipientEdit => 'Muokkaa';

  @override
  String composeRecipientNostrNotFound(String address) {
    return 'Osoitteelle $address ei löytynyt Nostr-avainta';
  }

  @override
  String composeRecipientNostrUnreachable(String domain) {
    return '$domain ei vastannut';
  }

  @override
  String get composeSubject => 'Aihe';

  @override
  String get composeAttachFile => 'Liitä tiedosto';

  @override
  String get composePlaceholder => 'Kirjoita viesti';

  @override
  String get composeFrom => 'Lähettäjä';

  @override
  String get composeSendAs => 'Lähetä henkilöllisyydellä';

  @override
  String get composeFromNostrOnly => 'Vain Nostr';

  @override
  String get composeCreateNewIdentity => 'Luo henkilöllisyys';

  @override
  String get composeRemoveAttachment => 'Poista liite';

  @override
  String get composeRenameAttachment => 'Nimeä liite uudelleen';

  @override
  String get composeAttachmentFilename => 'Tiedostonimi';

  @override
  String get composeSend => 'Lähetä';

  @override
  String get composeMoreSendOptions => 'Lähetysvalinnat';

  @override
  String get composeSendAsDeniable =>
      'Lähetä yksityisenä, alkuperä kiistettävissä';

  @override
  String get composeSendAsSigned => 'Lähetä yksityisenä, allekirjoitettuna';

  @override
  String get composeSendAsPublic => 'Lähetä julkisena';

  @override
  String get composeScheduleAsDeniable =>
      'Ajasta yksityisenä, alkuperä kiistettävissä';

  @override
  String get composeScheduleAsSigned => 'Ajasta yksityisenä, allekirjoitettuna';

  @override
  String get composeScheduleAsPublic => 'Ajasta julkisena';

  @override
  String get composeModePrivateDeniableDescription =>
      'Salattu sähköposti. Allekirjoittamaton eli viestin alkuperä on tarvittaessa kiistettävissä.';

  @override
  String get composeModePrivateSignedDescription =>
      'Salattu sähköposti. Allekirjoitettu eli osoittaa sinut lähettäjäksi.';

  @override
  String get composeModePublicDescription =>
      'Julkinen Nostr-tapahtuma. Salaamaton viesti, jonka kuka tahansa voi lukea.';

  @override
  String get composePublicSendTitle => 'Tehdäänkö viestistä julkinen?';

  @override
  String get composePublicSendMessage =>
      'Viestiä ei salata. Kuka tahansa voi lukea sen, ei vain vastaanottajat.';

  @override
  String get composeResolvingNip05 => 'Selvitetään NIP-05...';

  @override
  String get contactSourceAddressBook => 'Osoitekirja';

  @override
  String get contactSourceEmailHistory => 'Sähköpostihistoria';

  @override
  String get contactSourceFollowing => 'Seurataan';

  @override
  String get contactSourceCachedProfile => 'Välimuistissa oleva profiili';

  @override
  String get contactSourceNip05Verified => 'NIP-05 vahvistettu';

  @override
  String get contactsTitle => 'Yhteystiedot';

  @override
  String get contactsAdd => 'Lisää yhteystieto';

  @override
  String get contactsAddButton => 'Lisää';

  @override
  String get contactsAddToContacts => 'Lisää yhteystietoihin';

  @override
  String get personCardCompose => 'Kirjoita sähköposti';

  @override
  String get personCardViewContact => 'Näytä yhteystieto';

  @override
  String get personCardCopyEmail => 'Kopioi sähköpostiosoite';

  @override
  String personCardViaBridge(String bridge) {
    return 'Välittäjä: $bridge';
  }

  @override
  String get contactsSync => 'Synkronoi yhteystiedot';

  @override
  String get contactsRetry =>
      'Yritä odottavia yhteystietopäivityksiä uudelleen';

  @override
  String get contactsSearchHint => 'Hae yhteystietoja';

  @override
  String get contactsEmpty => 'Ei vielä yhteystietoja';

  @override
  String get contactsSearchEmpty => 'Ei vastaavia yhteystietoja';

  @override
  String get contactsSelectPrompt => 'Valitse yhteystieto';

  @override
  String get contactsCreateTitle => 'Uusi yhteystieto';

  @override
  String get contactsEditTitle => 'Muokkaa yhteystietoa';

  @override
  String get contactsNameLabel => 'Nimi';

  @override
  String get contactsEmailsLabel => 'Sähköpostiosoitteet';

  @override
  String get contactsAddEmailHint => 'Lisää sähköpostiosoite';

  @override
  String get contactsPhonesLabel => 'Puhelinnumerot';

  @override
  String get contactsAddPhoneHint => 'Lisää puhelinnumero';

  @override
  String get contactsMoreFields => 'Lisää kenttiä';

  @override
  String get contactsOrganizationLabel => 'Yritys';

  @override
  String get contactsJobTitleLabel => 'Tehtävänimike';

  @override
  String get contactsBirthdayLabel => 'Syntymäpäivä';

  @override
  String get contactsBirthdayAdd => 'Lisää syntymäpäivä';

  @override
  String get contactsBirthdayDayLabel => 'Päivä';

  @override
  String get contactsBirthdayMonthLabel => 'Kuukausi';

  @override
  String get contactsBirthdayYearLabel => 'Vuosi';

  @override
  String get contactsNostrLabel => 'Nostr-identiteetit';

  @override
  String get contactsAddNostrHint =>
      'Lisää npub, nprofile, hex-julkinen avain tai NIP-05';

  @override
  String get contactsNoteLabel => 'Muistiinpanot';

  @override
  String get contactsCancel => 'Peruuta';

  @override
  String get contactsSave => 'Tallenna';

  @override
  String get contactsNameRequired => 'Nimi on pakollinen';

  @override
  String contactsInvalidEmail(String value) {
    return 'Virheellinen sähköpostiosoite: $value';
  }

  @override
  String contactsInvalidPhone(String value) {
    return 'Virheellinen puhelinnumero: $value';
  }

  @override
  String contactsInvalidNostrIdentifier(String value) {
    return 'Virheellinen Nostr-identiteetti: $value';
  }

  @override
  String get contactsEdit => 'Muokkaa yhteystietoa';

  @override
  String get contactsCopyVCard => 'Kopioi vCard';

  @override
  String get contactsVCardCopied => 'vCard kopioitu';

  @override
  String get contactsDelete => 'Poista';

  @override
  String get contactsDeleteTitle => 'Poistetaanko yhteystieto?';

  @override
  String get contactsDeleteBody =>
      'Tämä poistaa yhteystiedon yksityisestä osoitekirjastasi.';

  @override
  String get contactsEmailsTitle => 'Sähköposti';

  @override
  String get contactsPhonesTitle => 'Puhelin';

  @override
  String get contactsBirthdayTitle => 'Syntymäpäivä';

  @override
  String get contactsNostrTitle => 'Nostr';

  @override
  String get contactsNoteTitle => 'Muistiinpanot';

  @override
  String get contactsCall => 'Soita';

  @override
  String get contactsSendSms => 'Lähetä tekstiviesti';

  @override
  String get contactsImport => 'Tuo yhteystiedot';

  @override
  String get contactsExport => 'Vie yhteystiedot';

  @override
  String get contactsExportEmpty => 'Ei vietäviä yhteystietoja';

  @override
  String contactsExportSaved(String path) {
    return 'Yhteystiedot viety: $path';
  }

  @override
  String contactsExportFailed(String error) {
    return 'Yhteystietojen vienti epäonnistui: $error';
  }

  @override
  String get contactsExportFilename => 'yhteystiedot';

  @override
  String get contactsImportEmpty => 'Tiedostosta ei löytynyt yhteystietoja';

  @override
  String contactsImportFailed(String error) {
    return 'Yhteystietojen tuonti epäonnistui: $error';
  }

  @override
  String contactsImportSummary(int imported, int skipped) {
    return '$imported tuotu, $skipped ohitettu';
  }

  @override
  String get contactsImportConflictTitle => 'Yhteystiedot ovat jo olemassa';

  @override
  String contactsImportConflictBody(int count) {
    return '$count tuotavista yhteystiedoista on jo olemassa. Miten ne käsitellään?';
  }

  @override
  String get contactsImportMergeAll => 'Yhdistä kaikki';

  @override
  String get contactsImportReplaceAll => 'Korvaa kaikki';

  @override
  String get contactsImportSkip => 'Ohita kaksoiskappaleet';

  @override
  String get profileEditTitle => 'Muokkaa profiilia';

  @override
  String get profileShareTitle => 'Profiili';

  @override
  String get profileDisplayNameLabel => 'Näyttönimi';

  @override
  String get profileDisplayNameHint => 'Koko nimesi tai alias';

  @override
  String get profileUsernameLabel => 'Käyttäjänimi';

  @override
  String get profileUsernameHint => 'käyttäjänimi';

  @override
  String get profileAboutLabel => 'Tietoja';

  @override
  String get profileAboutHint => 'Lyhyt esittelyteksti';

  @override
  String get profileAdvanced => 'Edistyneet';

  @override
  String get profilePictureUrlLabel => 'Kuvan URL';

  @override
  String get profilePictureUrlHint => 'https://example.com/avatar.png';

  @override
  String get profileChangePicture => 'Vaihda profiilikuva';

  @override
  String get profileLanguagesTitle => 'Kielet';

  @override
  String get profileLanguagesDescription =>
      'Etusijajärjestyksessä. Ensimmäinen on pääkielesi.';

  @override
  String get profileLanguagesEmpty => 'Kieliä ei asetettu';

  @override
  String get profileLanguageAdd => 'Lisää kieli';

  @override
  String get profileLanguageAddTitle => 'Lisää kieli';

  @override
  String get profileLanguageSearchHint => 'Nimi tai koodi, esim. es-AR';

  @override
  String get profileLanguageNoMatch => 'Kieltä ei löytynyt';

  @override
  String get profileLanguageRemoveTooltip => 'Poista kieli';

  @override
  String get profileLanguagesSuggested => 'Ehdotukset:';

  @override
  String get onboardingPage1Title => 'Tervetuloa Nmailiin';

  @override
  String get onboardingPage1Body =>
      'Hajautettu sähköposti, jossa sinä omistat omat viestisi. Uusi henkilökohtainen tapa viestiä.';

  @override
  String get onboardingPage2Title => 'Verkko, jota kukaan ei omista';

  @override
  String get onboardingPage2Body =>
      'Viestisi liikkuvat Nostrin, maailmanlaajuisen itsenäisten palvelinten verkon, läpi. Mikään yksittäinen yritys ei omista viestejäsi.';

  @override
  String get onboardingPage3Title => 'Valinnanvapaus';

  @override
  String get onboardingPage3Body =>
      'Sinua ei lukita yhteen palveluntarjoajaan. Vaihda siltoja tai välityspalvelimia milloin vain menettämättä tilisi hallintaa tai yhteystietojasi.';

  @override
  String get onboardingPage4Title => 'Yhtenäinen identiteetti joka paikassa';

  @override
  String get onboardingPage4Body =>
      'Käytä tiliäsi sähköpostissa, sosiaalisessa mediassa tai muissa sovelluksissa. Yksi pysyvä identiteetti toimii erilaisissa sovelluksissa.';

  @override
  String get onboardingAppUsageEmail => 'Sähköposti';

  @override
  String get onboardingAppUsageSocial => 'Sosiaalinen media';

  @override
  String get onboardingAppUsageArticles => 'Artikkelit';

  @override
  String get onboardingAppUsageShortVideos => 'Lyhytvideot';

  @override
  String get onboardingAppUsageMusic => 'Musiikki';

  @override
  String get onboardingAppUsageMessaging => 'Pikaviestit';

  @override
  String get onboardingAppUsageVideoCalls => 'Videopuhelut';

  @override
  String get onboardingAppUsageAppStore => 'Sovelluskauppa';

  @override
  String get onboardingAppUsageLiveStreaming => 'Suoratoisto';

  @override
  String get onboardingAppUsageCommunities => 'Yhteisöt';

  @override
  String get onboardingAppUsagePayments => 'Maksut';

  @override
  String get onboardingPage5Title => 'Rakennettu tulevaisuutta varten';

  @override
  String get onboardingPage5Body =>
      'Nykyaikainen yksityinen arkkitehtuuri. Nmail auttaa siirtymään helposti turvallisempaan, joustavampaan ja vähemmän haavoittuvaan viestintään.';

  @override
  String get onboardingPage6Title => 'Varhainen kehitysversio';

  @override
  String get onboardingPage6Body =>
      'Nmail ja sen taustaprotokolla ovat uusia. Kaikki on pyritty rakentamaan toimivaksi, mutta bugeja voi esiintyä. Jotkut sähköpostilta odotetut toiminnot voivat tuntua hitailta tai puuttua vielä kokonaan. Kiitos varhaisen kehityksen tukemisesta. Kärsivällisyytesi auttaa muovaamaan tulevaisuutta.';

  @override
  String get onboardingSkip => 'Ohita';

  @override
  String get onboardingNext => 'Seuraava';

  @override
  String get onboardingDone => 'Valmis';

  @override
  String get createIdentityTitle => 'Luo henkilöllisyys';

  @override
  String get createIdentityAddress => 'Osoite';

  @override
  String get createIdentityCustomUsername => 'Mukautettu käyttäjänimi';

  @override
  String get createIdentityBridge => 'Silta';

  @override
  String get createIdentityNoBridges => 'Siltoja ei saatavilla';

  @override
  String get createIdentityBridgeHint => 'bridge.com';

  @override
  String get createIdentityPreview => 'Esikatselu';

  @override
  String get createIdentityPreviewEmpty =>
      'Valitse osoite ja silta nähdäksesi esikatselun';

  @override
  String get createIdentityAlreadyExists => 'Tämä identiteetti on jo olemassa';

  @override
  String get leftRailSettings => 'Asetukset';

  @override
  String get linkOpenTitle => 'Avaa linkki?';

  @override
  String get linkCopied => 'Linkki kopioitu';

  @override
  String get debugNotAuthenticated => 'Ei todennettu';

  @override
  String get debugTestEmailCreated =>
      'Luotu ja poistettu testiviesti (31 päivää vanha)';

  @override
  String get debugTestEmailPartial =>
      'Viesti luotu ja poistettu, mutta aikaleiman päivitys epäonnistui';

  @override
  String get debugSyncCoverageCleared => 'Synkronoinnin kattavuus tyhjennetty';

  @override
  String debugError(String error) {
    return 'Virhe: $error';
  }

  @override
  String get composeSelectAttachments => 'Valitse liitteet';

  @override
  String composePickFilesFailed(String error) {
    return 'Tiedostojen valinta epäonnistui: $error';
  }

  @override
  String get composeFilePickerMissingTitle =>
      'Tiedostonvalitsin ei ole käytettävissä';

  @override
  String get composeFilePickerMissingDescription =>
      'Ota käyttöön järjestelmän Tiedostot-sovellus tai asenna tiedostonhallintasovellus.';

  @override
  String composeAttachmentsTooLarge(String files, String limit) {
    return 'Tiedostoa $files ei voitu liittää: liitteiden enimmäiskoko on $limit viestiä kohden';
  }

  @override
  String get composePasteAsPlainText => 'Liitä ilman muotoilua';

  @override
  String get composePasteFailed => 'Leikepöydän lukeminen epäonnistui';

  @override
  String get composeForwardPartsFailed =>
      'Joitakin kuvia tai liitteitä ei voitu ladata';

  @override
  String get composeOriginalMessage => 'Alkuperäinen viesti';

  @override
  String get composeRemoveQuote => 'Poista';

  @override
  String composeQuoteAttribution(String date, String time, String sender) {
    return '$date klo $time $sender kirjoitti:';
  }

  @override
  String get composeForwardedMessage =>
      '---------- Välitetty viesti ----------';

  @override
  String composeForwardFrom(String sender) {
    return 'Lähettäjä: $sender';
  }

  @override
  String composeForwardDate(String date, String time) {
    return 'Päivämäärä: $date klo $time';
  }

  @override
  String composeForwardSubject(String subject) {
    return 'Aihe: $subject';
  }

  @override
  String composeForwardTo(String recipients) {
    return 'Vastaanottaja: $recipients';
  }

  @override
  String composeForwardCc(String recipients) {
    return 'Kopio: $recipients';
  }

  @override
  String get composeInvalidRecipient => 'Vastaanottajan osoite ei kelpaa';

  @override
  String get composeAddRecipient => 'Lisää vähintään yksi vastaanottaja';

  @override
  String get composeSendFailed => 'Viestin lähetys epäonnistui';

  @override
  String composeRecipientLanguages(String name, String languages) {
    return 'Kielet, joita $name puhuu: $languages';
  }

  @override
  String composeRecipientsUnreachable(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Käyttäjillä $names ei ole releluetteloa, joten he eivät voi vastaanottaa viestejä',
      one:
          'Käyttäjällä $names ei ole releluetteloa, joten hän ei voi vastaanottaa viestejä',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUnchecked(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ei voitu tarkistaa, voivatko $names vastaanottaa viestejä. Tarkista yhteytesi.',
      one:
          'Ei voitu tarkistaa, voiko $names vastaanottaa viestejä. Tarkista yhteytesi.',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUncheckedQueued(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ei vielä voitu tarkistaa, voivatko $names vastaanottaa viestejä. Viestisi lähtee, kun olet taas verkossa.',
      one:
          'Ei vielä voitu tarkistaa, voiko $names vastaanottaa viestejä. Viestisi lähtee, kun olet taas verkossa.',
    );
    return '$_temp0';
  }

  @override
  String get composeSenderUnreachable =>
      'Tililläsi ei ole releluetteloa. Lisää se asetuksissa, jotta voit lähettää viestejä.';

  @override
  String get composeScheduleSend => 'Ajasta lähetys';

  @override
  String get composeScheduleClear => 'Poista ajastus';

  @override
  String get composeScheduleTimePast => 'Valitse tuleva ajankohta';

  @override
  String get composeScheduleFailed => 'Viestin ajastus epäonnistui';

  @override
  String get scheduledEmpty => 'Ei ajastettuja viestejä';

  @override
  String scheduledSendsAt(String time) {
    return 'Lähetetään $time';
  }

  @override
  String get scheduledCancel => 'Peruuta lähetys';

  @override
  String get scheduledCancelFailed => 'Ajastetun viestin peruutus epäonnistui';

  @override
  String get scheduledStatusPending => 'Odottaa vahvistusta';

  @override
  String get scheduledStatusScheduled => 'Ajastettu';

  @override
  String get scheduledStatusSending => 'Lähetetään';

  @override
  String get scheduledStatusOverdue => 'Myöhässä';

  @override
  String get scheduledStatusFailed => 'Epäonnistui';

  @override
  String get scheduledStatusError => 'Hylätty';

  @override
  String get draftsEmpty => 'Ei luonnoksia';

  @override
  String get draftsNoRecipients => 'Ei vastaanottajia';

  @override
  String get draftsDeleteFailed => 'Luonnoksen poistaminen epäonnistui';

  @override
  String get draftOpenFailed => 'Luonnoksen avaaminen epäonnistui';

  @override
  String get draftSaveFailed => 'Luonnoksen tallentaminen epäonnistui';

  @override
  String get composeDiscardDraft => 'Hylkää luonnos';

  @override
  String get composeDiscardDraftTitle => 'Hylätäänkö tämä luonnos?';

  @override
  String get composeDiscardDraftMessage =>
      'Se poistetaan kaikilta laitteiltasi.';

  @override
  String get profileLoadFailed => 'Profiilitietojen haku epäonnistui';

  @override
  String get profileSelectPicture => 'Valitse profiilikuva';

  @override
  String get profileUploadError =>
      'Palvelimelle tallentamisessa tapahtui virhe';

  @override
  String get profileUpdateFailed => 'Profiilin päivitys epäonnistui';

  @override
  String get authEnterUsername => 'Anna käyttäjänimi';

  @override
  String createIdentityFailed(String error) {
    return 'Henkilöllisyyden luonti epäonnistui: $error';
  }

  @override
  String get dateYesterday => 'Eilen';

  @override
  String get notFoundTitle => 'Sivua ei löydy';

  @override
  String get notFoundBackToInbox => 'Palaa saapuneisiin';

  @override
  String get startupErrorTitle => 'Nmail ei käynnistynyt';

  @override
  String get startupErrorBody =>
      'Paikallisten tietojen lataaminen epäonnistui. Kopioi alla olevat tiedot ja ilmoita ne GitHubissa, jotta ongelma voidaan korjata.';

  @override
  String get startupErrorWebHint =>
      'Yleisimmät syyt ovat estetty sivuston tallennustila, yksityinen ikkuna tai selainlaajennus. Kokeile ladata sivu uudelleen tai salli sivustolle tietojen tallentaminen.';

  @override
  String get startupErrorDetails => 'Virheen tiedot';

  @override
  String get startupErrorCopyDetails => 'Kopioi tiedot';

  @override
  String get startupErrorReport => 'Ilmoita GitHubissa';

  @override
  String get backgroundPresetAnimatedWaves => 'Animoidut aallot';

  @override
  String get backgroundPresetSoftGradient => 'Pehmeä liukuväri';

  @override
  String get backgroundPresetBloomImage => 'Kukinta';

  @override
  String get relaySetupSearching => 'Etsitään releluetteloasi...';

  @override
  String get relaySetupUnreachableTitle => 'Yhtään relettä ei tavoitettu';

  @override
  String get relaySetupUnreachableDescription =>
      'Niin kauan kuin yksikään rele ei vastaa, emme voi tietää onko luettelosi olemassa. Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String get relaySetupRetry => 'Yritä uudelleen';

  @override
  String get relaySetupMissingTitle => 'Releluetteloasi ei löytynyt';

  @override
  String get relaySetupMissingDescription =>
      'Releluettelosi kertoo sovelluksille, missä tilisi asuu. Jos sinulla on sellainen, kerro mistä etsiä. Jos ei, voit luoda sen nyt.';

  @override
  String get relaySetupHintLabel => 'Mistä etsitään?';

  @override
  String get relaySetupHintHelper =>
      'Rele, Nostr-osoite tai nprofile. Se voi olla myös jonkun toisen.';

  @override
  String get relaySetupHintHint => 'wss://relay.example.com';

  @override
  String get relaySetupHintErrorEmpty => 'Anna rele, Nostr-osoite tai nprofile';

  @override
  String get relaySetupHintErrorNpub =>
      'npub ei sisällä yhtään relettä. Käytä nprofilea, Nostr-osoitetta tai releen URL-osoitetta.';

  @override
  String get relaySetupHintErrorMalformed =>
      'Tämä ei ole rele, Nostr-osoite eikä nprofile';

  @override
  String get relaySetupSearch => 'Etsi';

  @override
  String get relaySetupHintNotFound => 'Siellä ei ole releluetteloa tilillesi';

  @override
  String get relaySetupHintUnreachable => 'Relettä ei tavoitettu';

  @override
  String get relaySetupHintNip05NotFound =>
      'Tuo Nostr-osoite ei mainitse yhtään relettä';

  @override
  String get relaySetupHintNip05Unreachable =>
      'Tuota Nostr-osoitetta ei voitu selvittää';

  @override
  String get relaySetupFoundTitle => 'Releluettelo löytyi';

  @override
  String relaySetupFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relettä',
      one: '$count rele',
    );
    return '$_temp0';
  }

  @override
  String get relaySetupUseFoundList => 'Käytä tätä luetteloa';

  @override
  String get relaySetupSearchAgain => 'Etsi muualta';

  @override
  String get relaySetupOr => 'tai';

  @override
  String get relaySetupCreate => 'Luo uusi releluettelo';

  @override
  String get relaySetupCreateDescription =>
      'Voit muuttaa sitä milloin tahansa asetuksissa.';

  @override
  String get mailboxFolders => 'Kansiot';

  @override
  String get mailboxTags => 'Tunnisteet';

  @override
  String get mailboxNewFolder => 'Uusi kansio';

  @override
  String get mailboxNewTag => 'Uusi tunniste';

  @override
  String get mailboxEditFolder => 'Muokkaa kansiota';

  @override
  String get mailboxEditTag => 'Muokkaa tunnistetta';

  @override
  String get mailboxEdit => 'Muokkaa';

  @override
  String get mailboxName => 'Nimi';

  @override
  String get mailboxNameTaken => 'Tämä nimi on jo käytössä';

  @override
  String get mailboxColor => 'Väri';

  @override
  String get mailboxColorAuto => 'Automaattinen väri';

  @override
  String colorName(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'red': 'Punainen',
      'pink': 'Vaaleanpunainen',
      'orange': 'Oranssi',
      'yellow': 'Keltainen',
      'green': 'Vihreä',
      'darkGreen': 'Tummanvihreä',
      'lightBlue': 'Vaaleansininen',
      'cyan': 'Syaani',
      'blue': 'Sininen',
      'lavender': 'Laventeli',
      'purple': 'Violetti',
      'gray': 'Harmaa',
      'brown': 'Ruskea',
      'other': 'Väri',
    });
    return '$_temp0';
  }

  @override
  String get mailboxColorCustom => 'Oma väri';

  @override
  String get mailboxColorHue => 'Sävy';

  @override
  String get mailboxColorHex => 'Heksakoodi';

  @override
  String get mailboxRules => 'Säännöt';

  @override
  String get mailboxRulesFolderHelp =>
      'Sähköpostit, jotka täyttävät kaikki täytetyt ehdot, päätyvät tähän kansioon.';

  @override
  String get mailboxRulesTagHelp =>
      'Sähköpostit, jotka täyttävät kaikki täytetyt ehdot, saavat tämän tunnisteen.';

  @override
  String get mailboxRuleFrom => 'Lähettäjä';

  @override
  String get mailboxRuleFromHint => 'github.com, alice@example.com';

  @override
  String get mailboxRuleListHelper => 'Erota useat arvot pilkuilla';

  @override
  String get mailboxRuleSubject => 'Aihe sisältää';

  @override
  String get mailboxRuleAttachment => 'Liitteet';

  @override
  String get mailboxRuleAnyAttachment => 'Mikä tahansa';

  @override
  String get mailboxRuleWithAttachment => 'Kanssa';

  @override
  String get mailboxRuleWithoutAttachment => 'Ilman';

  @override
  String mailboxRuleSummaryFrom(String values) {
    return 'Lähettäjä $values';
  }

  @override
  String mailboxRuleSummarySubject(String values) {
    return 'Aihe sisältää $values';
  }

  @override
  String get mailboxRuleSummaryWithAttachment => 'Liitteiden kanssa';

  @override
  String get mailboxRuleSummaryWithoutAttachment => 'Ilman liitteitä';

  @override
  String get mailboxSaveFailed => 'Tallennus epäonnistui. Yritä uudelleen.';

  @override
  String mailboxDeleteTitle(String name) {
    return 'Poistetaanko \"$name\"?';
  }

  @override
  String mailboxDeleteFolderMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sen $count sähköpostia palaa Saapuneisiin tai Lähetettyihin.',
      one: 'Sen sähköposti palaa Saapuneisiin tai Lähetettyihin.',
      zero: 'Kansio on tyhjä.',
    );
    return '$_temp0';
  }

  @override
  String mailboxDeleteTagMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tunniste poistetaan $count sähköpostista.',
      one: 'Tunniste poistetaan 1 sähköpostista.',
      zero: 'Millään sähköpostilla ei ole tätä tunnistetta.',
    );
    return '$_temp0';
  }

  @override
  String get mailboxMoveTo => 'Siirrä kansioon';

  @override
  String get mailboxApply => 'Käytä';

  @override
  String get mailboxAppliedByRule => 'Säännön lisäämä';

  @override
  String get mailboxNoFolders =>
      'Luo kansio, jotta voit lajitella sähköpostit käsin tai säännöllä.';

  @override
  String get mailboxNoTags =>
      'Luo tunniste, jotta voit merkitä sähköpostit käsin tai säännöllä.';

  @override
  String mailboxRemoveTag(String name) {
    return 'Poista $name';
  }

  @override
  String get mailboxEmptyFolder => 'Tämä kansio on tyhjä';

  @override
  String get mailboxEmptyTag => 'Millään sähköpostilla ei ole tätä tunnistetta';

  @override
  String get mailboxSettingsTitle => 'Kansiot ja tunnisteet';

  @override
  String mailboxUnreadCount(int count) {
    return '$count lukematonta';
  }

  @override
  String mailboxPendingSenders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lähettäjää odottaa',
      one: '$count lähettäjä odottaa',
    );
    return '$_temp0';
  }

  @override
  String get senderAccept => 'Hyväksy lähettäjä';

  @override
  String get senderBlock => 'Estä lähettäjä';

  @override
  String get senderUnblock => 'Poista lähettäjän esto';

  @override
  String get senderVerdictFailed => 'Lähettäjän päivitys epäonnistui';

  @override
  String get requestsAccept => 'Hyväksy';

  @override
  String get requestsBlock => 'Estä';

  @override
  String requestsEmailCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viestiä',
      one: '$count viesti',
    );
    return '$_temp0';
  }

  @override
  String get requestsAcceptAll => 'Hyväksy kaikki';

  @override
  String get requestsAcceptAllTitle => 'Hyväksytäänkö kaikki lähettäjät?';

  @override
  String requestsAcceptAllMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Kaikki $count Pyyntöjen lähettäjää hyväksytään ja heidän viestinsä siirretään Saapuneisiin.',
      one:
          'Pyyntöjen lähettäjä hyväksytään ja sen viestit siirretään Saapuneisiin.',
    );
    return '$_temp0';
  }

  @override
  String get emailRequestBanner =>
      'Hyväksy lähettäjä, niin sen viestit tulevat Saapuneisiin.';

  @override
  String get emailBlockedBanner => 'Olet estänyt tämän lähettäjän.';

  @override
  String pendingSendersBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uutta lähettäjää odottaa Pyynnöissä',
      one: '$count uusi lähettäjä odottaa Pyynnöissä',
    );
    return '$_temp0';
  }

  @override
  String get pendingSendersBannerReview => 'Tarkista';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Versio $version saatavilla';
  }

  @override
  String get settingsUpdateInstall => 'Päivitä';

  @override
  String get settingsUpdateReload => 'Lataa uudelleen';

  @override
  String get leftRailSettingsUpdateAvailable =>
      'Asetukset, päivitys saatavilla';

  @override
  String get inboxMenuUpdateAvailable => 'Valikko, päivitys saatavilla';

  @override
  String get settingsBackup => 'Varmuuskopio';

  @override
  String get backupIntro =>
      'Varmuuskopio on tiedosto, joka sisältää viestisi, kansiosi, luonnoksesi, asetuksesi ja yhteystietosi. Viestit pysyvät siinä salattuina: vain avaimesi voi avata ne. Säilytä se turvallisessa paikassa, jotta saat viestisi takaisin, jos palvelin kadottaa ne.';

  @override
  String get backupExport => 'Vie varmuuskopio';

  @override
  String get backupExportSubtitle => 'Tallenna koko postilaatikkosi tiedostoon';

  @override
  String get backupRestore => 'Palauta varmuuskopio';

  @override
  String get backupRestoreSubtitle =>
      'Palauta tämän tilin varmuuskopion viestit';

  @override
  String backupExportSaved(String path) {
    return 'Varmuuskopio tallennettu: $path';
  }

  @override
  String backupExportMissingBlobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count suurta viestiä ei voitu sisällyttää: niiden sisältö ei ole saatavilla',
      one:
          '1 suurta viestiä ei voitu sisällyttää: sen sisältö ei ole saatavilla',
    );
    return '$_temp0';
  }

  @override
  String backupExportFailed(String error) {
    return 'Varmuuskopion vienti epäonnistui: $error';
  }

  @override
  String get backupRestored => 'Varmuuskopio palautettu';

  @override
  String backupRestoreRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count virheellistä kohdetta ohitettiin',
      one: '1 virheellinen kohde ohitettiin',
    );
    return '$_temp0';
  }

  @override
  String get backupRestoreWrongAccount =>
      'Tämä varmuuskopio kuuluu toiselle tilille. Vaihda siihen tiliin ja palauta se sitten.';

  @override
  String get backupRestoreInvalidFile =>
      'Tämä tiedosto ei ole Nmail-varmuuskopio';

  @override
  String backupRestoreFailed(String error) {
    return 'Varmuuskopion palautus epäonnistui: $error';
  }

  @override
  String get backupMailTitle => 'Muut sähköpostisovellukset';

  @override
  String get backupMailDescription =>
      'Yksi mbox-tiedosto kansiota kohden, jonka Thunderbird, Apple Mail ja useimmat sähköpostisovellukset osaavat tuoda. Viestisi eivät ole siinä salattuina.';

  @override
  String get backupExportMail => 'Vie viestit';

  @override
  String backupExportMailSaved(String path) {
    return 'Viestit viety: $path';
  }

  @override
  String backupExportMailMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count viestiä ei voitu sisällyttää: niiden sisältö ei ole saatavilla',
      one: '1 viestiä ei voitu sisällyttää: sen sisältö ei ole saatavilla',
    );
    return '$_temp0';
  }

  @override
  String backupExportMailFailed(String error) {
    return 'Viestien vienti epäonnistui: $error';
  }

  @override
  String get settingsStorage => 'Tallennustila';

  @override
  String get storageIntro =>
      'Nmail säilyttää tällä laitteella viestisi ja Nostr-tapahtumat, joissa ne saapuivat. Siksi se toimii offline-tilassa ja voi rakentaa postilaatikkosi uudelleen ilman verkkoa.';

  @override
  String get storageOnDevice => 'Tällä laitteella';

  @override
  String get storageMail => 'Viestit';

  @override
  String get storageMailSubtitle => 'Puretut viestisi, valmiina luettaviksi';

  @override
  String get storageNostrEvents => 'Nostr-tapahtumat';

  @override
  String get storageNostrEventsSubtitle =>
      'Palvelimiltasi saadut tapahtumat sellaisinaan';

  @override
  String get storageLargeEmails => 'Suuret viestit';

  @override
  String get storageLargeEmailsSubtitle =>
      'Liian suuria Nostr-tapahtumaan, säilytetään salattuina';

  @override
  String get storageAttachments => 'Liitteet';

  @override
  String get storageAttachmentsSubtitle =>
      'Viesteistäsi poimitut kopiot, luodaan tarvittaessa uudelleen';

  @override
  String get storageCleanUp => 'Siivous';

  @override
  String get storageCleanUpDescription =>
      'Poistaa liitteiden kopiot: Nmail luo ne viestistä uudelleen, kun avaat ne. Tiivistää myös tietokannat. Viestisi pysyvät tällä laitteella.';

  @override
  String get storageFreeSpace => 'Vapauta tilaa';

  @override
  String storageFreeSpaceSubtitle(String size) {
    return '$size vapautettavissa menettämättä mitään';
  }

  @override
  String get storageNothingToFree => 'Ei vapautettavaa juuri nyt';

  @override
  String storageFreeSpaceFailed(String error) {
    return 'Tilan vapauttaminen epäonnistui: $error';
  }

  @override
  String get emailNotDownloaded => 'Sähköpostia ei ladattu';

  @override
  String emailNotDownloadedSized(String size) {
    return 'Sähköpostia ei ladattu ($size)';
  }

  @override
  String get emailNotDownloadedDescription =>
      'Tämä sähköposti ylittää lähettäjälleen asetetun automaattisen latauksen rajan.';

  @override
  String emailDownloadSized(String size) {
    return 'Lataa ($size)';
  }

  @override
  String get emailDownloadFailed => 'Sähköpostin lataaminen epäonnistui';

  @override
  String get settingsAutoDownload => 'Automaattinen lataus';

  @override
  String get settingsAutoDownloadDescription =>
      'Valitun koon ylittävä sähköposti odottaa, kunnes lataat sen. Estetyiltä lähettäjiltä ladataan vain pienet sähköpostit.';

  @override
  String get settingsAutoDownloadAccepted => 'Hyväksytyt lähettäjät';

  @override
  String get settingsAutoDownloadOthers => 'Pyynnöt-kansion lähettäjät';

  @override
  String get settingsAutoDownloadSmallOnly => 'Vain pienet sähköpostit';

  @override
  String get settingsAutoDownloadAlways => 'Aina';

  @override
  String settingsAutoDownloadUpTo(String size) {
    return 'Enintään $size';
  }

  @override
  String signerRequestsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pyyntöä odottaa allekirjoittajaasi',
      one: '$count pyyntö odottaa allekirjoittajaasi',
    );
    return '$_temp0';
  }

  @override
  String get signerRequestsTitle => 'Odottaa allekirjoittajaasi';

  @override
  String signerRequestsHint(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'browserExtension': 'Hyväksy selainlaajennuksessasi.',
      'signerApp': 'Hyväksy allekirjoitussovelluksessasi.',
      'bunker': 'Hyväksy etäallekirjoittajassasi.',
      'other': 'Hyväksy allekirjoittajassasi.',
    });
    return '$_temp0';
  }

  @override
  String signerRequestsSign(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count allekirjoitusta',
      one: '$count allekirjoitus',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsEncrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count salausta',
      one: '$count salaus',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsDecrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count salauksen purkua',
      one: '$count salauksen purku',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsConnect(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yhteyspyyntöä',
      one: '$count yhteyspyyntö',
    );
    return '$_temp0';
  }

  @override
  String get getTheApp => 'Lataa sovellus';

  @override
  String getAppDownloadFor(String platform) {
    return 'Lataa $platform-versio';
  }

  @override
  String get getAppTitle => 'Nmail kaikilla laitteillasi';

  @override
  String get getAppBody =>
      'Kirjaudu samalla tilillä, niin löydät kaikki viestisi.';

  @override
  String get getAppInstallZapstore => 'Asenna Zapstoren kautta';

  @override
  String get getAppDownloadApk => 'Lataa APK';

  @override
  String get getAppAllDownloads => 'Kaikki lataukset GitHubissa';

  @override
  String get menuAbout => 'Tietoja Nmailista';

  @override
  String get menuHide => 'Kätke Nmail';

  @override
  String get menuHideOthers => 'Kätke muut';

  @override
  String get menuShowAll => 'Näytä kaikki';

  @override
  String get menuQuit => 'Lopeta Nmail';

  @override
  String get menuEdit => 'Muokkaa';

  @override
  String get menuRedo => 'Tee sittenkin';

  @override
  String get menuView => 'Näytä';

  @override
  String get menuWindow => 'Ikkuna';

  @override
  String get menuMinimize => 'Pienennä';

  @override
  String get menuZoom => 'Zoomaa';

  @override
  String get menuBringAllToFront => 'Tuo kaikki eteen';

  @override
  String get menuHelp => 'Ohje';
}
