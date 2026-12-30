// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get actionCancel => 'Отмена';

  @override
  String get actionSave => 'Сохранить';

  @override
  String get actionDelete => 'Удалить';

  @override
  String get actionAdd => 'Добавить';

  @override
  String get actionClear => 'Очистить';

  @override
  String get actionContinue => 'Продолжить';

  @override
  String get actionCopy => 'Копировать';

  @override
  String get actionOpen => 'Открыть';

  @override
  String get actionReset => 'Сбросить';

  @override
  String get actionUndo => 'Отменить';

  @override
  String get actionRemove => 'Удалить';

  @override
  String get actionRename => 'Переименовать';

  @override
  String get actionDiscard => 'Отбросить';

  @override
  String get actionKeepEditing => 'Продолжить редактирование';

  @override
  String get actionFinish => 'Готово';

  @override
  String get discardChangesTitle => 'Отбросить изменения?';

  @override
  String get discardChangesMessage =>
      'У вас есть несохранённые изменения. Если выйти сейчас, они будут потеряны.';

  @override
  String get stateLoadingEllipsis => 'Загрузка...';

  @override
  String get stateResetting => 'Сброс...';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsAppearance => 'Внешний вид';

  @override
  String get settingsBackground => 'Фон';

  @override
  String get settingsDynamicTheme => 'Динамическая тема';

  @override
  String get settingsDynamicThemeSubtitle =>
      'Создавать цвета из фонового изображения';

  @override
  String get settingsThemeColor => 'Цвет темы';

  @override
  String get settingsPaletteStyle => 'Стиль палитры';

  @override
  String settingsPaletteStyleName(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'tonalSpot': 'Тональный',
      'fidelity': 'Точный',
      'monochrome': 'Монохромный',
      'neutral': 'Нейтральный',
      'vibrant': 'Яркий',
      'expressive': 'Выразительный',
      'content': 'Контент',
      'rainbow': 'Радуга',
      'fruitSalad': 'Фруктовый салат',
      'other': 'Тональный',
    });
    return '$_temp0';
  }

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsLanguageSystem => 'Язык системы';

  @override
  String get settingsLanguageDialogTitle => 'Выберите язык';

  @override
  String get settingsNotifications => 'Уведомления';

  @override
  String get settingsMessages => 'Сообщения';

  @override
  String get settingsEnableNotifications => 'Включить уведомления';

  @override
  String get settingsEnableNotificationsSubtitle =>
      'Получайте уведомления о новых письмах.';

  @override
  String get notificationChannelName => 'Письма';

  @override
  String get notificationChannelDescription => 'Уведомления о новых письмах';

  @override
  String get notificationNewEmail => 'Новое письмо';

  @override
  String get settingsUnifiedPushDistributorMissingTitle =>
      'Push-уведомления недоступны';

  @override
  String get settingsUnifiedPushDistributorMissingSubtitle =>
      'Установите дистрибьютор UnifiedPush, например Sunup, чтобы получать уведомления в фоновом режиме.';

  @override
  String get settingsUnifiedPushDistributorInstallSunup => 'Установить Sunup';

  @override
  String get settingsAlwaysLoadImages => 'Всегда загружать изображения';

  @override
  String get settingsAlwaysLoadImagesSubtitle =>
      'По умолчанию изображения блокируются для приватности';

  @override
  String get settingsScreenSecurity => 'Защита экрана';

  @override
  String get settingsScreenSecuritySubtitle =>
      'Запрещает снимки экрана и скрывает содержимое в списке недавних приложений';

  @override
  String get settingsPreferNostr => 'Получать через Nostr';

  @override
  String get settingsPreferNostrSubtitle =>
      'Если выключено, письма на ваши адреса NIP-05 идут через SMTP';

  @override
  String get settingsPreferNostrSaveFailed =>
      'Не удалось сохранить. Попробуйте ещё раз.';

  @override
  String get settingsIdentities => 'Идентичности';

  @override
  String get settingsEmailSignatureDefault => 'Отправлено через Nmail';

  @override
  String get signaturesTitle => 'Подписи';

  @override
  String get signaturesListHeader => 'Ваши подписи';

  @override
  String signaturesEmptyDescription(String text) {
    return 'Пока вы не создадите подпись, письма заканчиваются строкой «$text».';
  }

  @override
  String get signaturesLegacyName => 'Подпись';

  @override
  String get signaturesNew => 'Новая подпись';

  @override
  String get signaturesEdit => 'Изменить подпись';

  @override
  String get signaturesDefaultHeader => 'По умолчанию';

  @override
  String get signaturesDefaultDescription =>
      'Для адресов без собственного выбора.';

  @override
  String get signatureUseNew => 'Новые письма';

  @override
  String get signatureUseReply => 'Ответы и пересылки';

  @override
  String get signatureNone => 'Без подписи';

  @override
  String signatureInheritDefault(String name) {
    return 'По умолчанию ($name)';
  }

  @override
  String get signatureName => 'Название';

  @override
  String get signatureNameHint => 'Например: Работа, Личное';

  @override
  String get signatureNameTaken => 'Подпись с таким названием уже есть';

  @override
  String get signatureContent => 'Содержимое';

  @override
  String get signatureContentHint => 'Ваше имя, должность, ссылки...';

  @override
  String get signatureAddImage => 'Добавить изображение';

  @override
  String get signatureImageFailed => 'Не удалось добавить изображение.';

  @override
  String get signatureSaveFailed => 'Не удалось сохранить. Попробуйте ещё раз.';

  @override
  String signatureDeleteTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get signatureDeleteMessage =>
      'Адреса, которые её используют, будут отправлять письма без подписи.';

  @override
  String get composeSignatureImagesFailed =>
      'Не удалось загрузить изображения подписи. Письмо уйдёт без них.';

  @override
  String get settingsDohServer => 'Сервер DNS-over-HTTPS';

  @override
  String get settingsDohServerDescription =>
      'Проверяет, принимает ли адрес Nostr также электронную почту.';

  @override
  String get settingsDohServerHelper =>
      'Оставьте пустым для сервера по умолчанию.';

  @override
  String get settingsDohServerInvalid => 'Введите адрес https://';

  @override
  String get settingsSchedulerDvms => 'Отложенная отправка';

  @override
  String get settingsSchedulerDvmsDescription =>
      'Эти сервисы отправляют ваши письма в выбранное время. Достаточно, чтобы один был в сети.';

  @override
  String get settingsSchedulerDvmAdd => 'Добавить сервис';

  @override
  String get settingsSchedulerDvmDefault => 'Сервис по умолчанию';

  @override
  String get settingsSchedulerDvmSilent => 'Не отвечает';

  @override
  String get settingsSchedulerDvmHelper =>
      'Введите npub или nprofile, чтобы указать и его реле.';

  @override
  String get settingsSchedulerDvmInvalid => 'Введите npub или nprofile';

  @override
  String get settingsSchedulerDvmSaveFailed =>
      'Не удалось сохранить. Попробуйте ещё раз.';

  @override
  String get settingsHosting => 'Хостинг';

  @override
  String get settingsDebugTools => 'Инструменты отладки';

  @override
  String get aboutDebugToolsUnlocked =>
      'Инструменты отладки теперь доступны в настройках';

  @override
  String get settingsCopySyncCode => 'Скопировать код синхронизации';

  @override
  String get settingsSyncCodeCopied => 'Код синхронизации скопирован';

  @override
  String get settingsSyncCodeAuthReason =>
      'Любой, у кого есть ваш код синхронизации, может получить доступ к вашему аккаунту.';

  @override
  String get settingsSyncCodeAuthMacosReason =>
      'скопировать ваш код синхронизации';

  @override
  String get deviceAuthTitle => 'Подтвердите, что это вы';

  @override
  String get settingsLogOut => 'Выйти';

  @override
  String get actionLogOut => 'Выйти';

  @override
  String get logoutDialogTitle => 'Выйти из этого аккаунта?';

  @override
  String get logoutDialogMessage =>
      'Этот аккаунт и его локальные данные будут удалены с этого устройства. Ваши сообщения останутся на ваших реле и вернутся при следующем входе.';

  @override
  String get settingsResetApplication => 'Сбросить приложение';

  @override
  String get settingsResetConfirmMessage =>
      'Все локальные данные, включая настройки и фоновые изображения, будут удалены, и вы выйдете из аккаунта.\n\nЭто действие нельзя отменить.';

  @override
  String get settingsResetApplicationFailed => 'Не удалось сбросить приложение';

  @override
  String get settingsDeleteAccount => 'Удалить аккаунт';

  @override
  String get settingsDeleteAccountTitle => 'Удалить этот аккаунт?';

  @override
  String get settingsDeleteAccountMessage =>
      'Реле получат запрос удалить ваши сообщения и профиль, а аккаунт будет удалён с этого устройства.';

  @override
  String get settingsDeleteAccountWarning =>
      'Это действие нельзя отменить. Удалённое восстановить не получится.';

  @override
  String get settingsDeleteAccountConfirmWord => 'УДАЛИТЬ';

  @override
  String settingsDeleteAccountConfirmLabel(String word) {
    return 'Введите $word для подтверждения';
  }

  @override
  String get settingsDeleteAccountSignFailed =>
      'Запрос не был подписан. Ничего не удалено.';

  @override
  String get accountDeletedTitle => 'Аккаунт удалён с этого устройства';

  @override
  String accountDeletedRelayCount(int erased, int total) {
    return 'Данные удалили реле: $erased из $total';
  }

  @override
  String get accountDeletedRelayErased => 'Удалено';

  @override
  String get accountDeletedRelayNotErased => 'Не удалено';

  @override
  String get accountDeletedRelayPending => 'Отправка';

  @override
  String get accountDeletedPendingNote =>
      'К остальным реле приложение обратится снова при следующем запуске.';

  @override
  String get settingsAbout => 'О приложении';

  @override
  String get settingsDeveloper => 'Разработчик';

  @override
  String get settingsLicense => 'Лицензия';

  @override
  String get settingsSourceCode => 'Исходный код';

  @override
  String get settingsSourceCodeSubtitle => 'Посмотреть на GitHub';

  @override
  String get settingsPrivacyPolicy => 'Политика конфиденциальности';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Сведения о конфиденциальности для Apple App Store';

  @override
  String get settingsEarlyAccess => 'Ранний доступ';

  @override
  String get settingsEarlyAccessMessage =>
      'Nmail и протокол, лежащий в его основе, ещё очень молоды. Всё сделано, чтобы работать как можно лучше, но могут возникать ошибки, а что-то может казаться медленным или отсутствующим. Спасибо, что вы один из первых пользователей.';

  @override
  String get settingsTheme => 'Тема';

  @override
  String get settingsThemeAuto => 'Авто';

  @override
  String get settingsThemeLight => 'Светлая';

  @override
  String get settingsThemeDark => 'Тёмная';

  @override
  String get settingsCommunityThemes => 'Темы сообщества';

  @override
  String get communityThemesFilterAll => 'Все';

  @override
  String get communityThemesSearchHint => 'Поиск тем';

  @override
  String get communityThemesWithImage => 'С изображением';

  @override
  String get communityThemesWithoutImage => 'Без изображения';

  @override
  String get communityThemesEmpty => 'Темы не найдены';

  @override
  String get communityThemesRetry => 'Повторить';

  @override
  String get communityThemesImageError =>
      'Не удалось загрузить фоновое изображение этой темы';

  @override
  String get communityThemesAllColors => 'Все цвета';

  @override
  String get communityThemesNoMatch => 'Нет тем, подходящих под эти фильтры';

  @override
  String get communityThemesSensitive => 'Деликатный контент';

  @override
  String get communityThemesUnfollowedImage =>
      'Изображение автора вне ваших подписок';

  @override
  String get communityThemesUnfollowedNotice =>
      'Изображения авторов, на которых вы не подписаны, скрыты.';

  @override
  String get communityThemesShowAll => 'Показать все';

  @override
  String get communityThemesShowImage => 'Показать изображение';

  @override
  String get communityThemesUnfollowedShownNotice =>
      'Изображения авторов, на которых вы не подписаны, показаны.';

  @override
  String get communityThemesHideAll => 'Скрыть все';

  @override
  String get communityThemesHideImage => 'Скрыть изображение';

  @override
  String get communityThemesShow => 'Показать';

  @override
  String get communityThemesShare => 'Поделиться своей темой';

  @override
  String get communityThemesShareName => 'Название темы';

  @override
  String get communityThemesSharePublic =>
      'Все смогут увидеть и применить эту тему.';

  @override
  String get communityThemesSharePublicWithImage =>
      'Все смогут увидеть и применить эту тему вместе с фоновым изображением.';

  @override
  String get communityThemesShareNsfw => 'NSFW-контент';

  @override
  String get communityThemesShareAction => 'Поделиться';

  @override
  String get communityThemesShareError => 'Не удалось поделиться темой';

  @override
  String communityThemesShareCopy(String title) {
    return 'Ваше оформление уже является опубликованной темой «$title». Измените его, чтобы поделиться новой темой.';
  }

  @override
  String get communityThemesShareCopyUnnamed =>
      'Ваше оформление уже является опубликованной темой. Измените его, чтобы поделиться новой темой.';

  @override
  String get communityThemeApply => 'Применить';

  @override
  String get communityThemeCurrent => 'Текущая тема';

  @override
  String get communityThemeCopyLink => 'Скопировать ссылку';

  @override
  String communityThemeByAuthor(String name) {
    return 'Автор: $name';
  }

  @override
  String get communityThemeNotFound => 'Тема не найдена';

  @override
  String get communityThemeMuteAuthor => 'Игнорировать автора';

  @override
  String communityThemeMuteTitle(String name) {
    return 'Игнорировать $name?';
  }

  @override
  String get communityThemeMuteMessage =>
      'Вы больше не увидите темы этого автора.';

  @override
  String get communityThemeMuteAction => 'Игнорировать';

  @override
  String get communityThemeMuteError =>
      'Не удалось добавить автора в игнорируемые';

  @override
  String get communityThemeReport => 'Пожаловаться на тему';

  @override
  String get communityThemeReportTitle => 'Пожаловаться на эту тему';

  @override
  String get communityThemeReportNudity => 'Нагота или сексуальный контент';

  @override
  String get communityThemeReportProfanity =>
      'Оскорбительный или ненавистнический контент';

  @override
  String get communityThemeReportIllegal => 'Незаконный контент';

  @override
  String get communityThemeReportSpam => 'Спам';

  @override
  String get communityThemeReportOther => 'Другое';

  @override
  String get communityThemeReportAuthor => 'Пожаловаться и на автора';

  @override
  String get communityThemeReportAuthorHint =>
      'Касается всех публикаций автора, а не только тем.';

  @override
  String get communityThemeReportPublic => 'Вашу жалобу смогут увидеть все.';

  @override
  String get communityThemeReportAction => 'Пожаловаться';

  @override
  String get communityThemeReportError => 'Не удалось отправить жалобу';

  @override
  String get settingsBackgroundDefaultLabel => 'Цвет системы';

  @override
  String get settingsBackgroundSelectLabel => 'Выбрать фоновое изображение';

  @override
  String get settingsBackgroundDeleteLabel => 'Удалить фоновое изображение';

  @override
  String get settingsBackgroundAddLabel => 'Добавить фоновое изображение';

  @override
  String get settingsBackgroundDeleteTitle => 'Удалить фон';

  @override
  String get settingsBackgroundDeleteMessage =>
      'Убрать это изображение из сохранённых фонов?';

  @override
  String get settingsBackgroundDeleteFailed => 'Не удалось удалить изображение';

  @override
  String get settingsBackgroundDialogTitle => 'Фон';

  @override
  String get settingsBackgroundSelectFile => 'Выбрать файл';

  @override
  String get settingsBackgroundPasteUrl => 'Вставить URL';

  @override
  String get settingsBackgroundUrlTitle => 'URL фона';

  @override
  String get settingsBackgroundUrlHint => 'https://example.com/image.jpg';

  @override
  String get settingsBackgroundCopyFailed =>
      'Не удалось скопировать изображение';

  @override
  String get settingsBackgroundUrlError =>
      'Изображение недоступно (ошибка CORS или сети)';

  @override
  String get settingsBackgroundDownloadFailed =>
      'Не удалось скачать изображение';

  @override
  String get hostingRecommended => 'Рекомендуемые:';

  @override
  String hostingWillBeAddedAs(String url) {
    return 'Будет добавлено как: $url';
  }

  @override
  String get relayAddTitle => 'Добавить реле';

  @override
  String get relayUrlLabel => 'URL реле';

  @override
  String get relayUrlHint => 'wss://relay.example.com';

  @override
  String get relayInvalidUrl => 'Недействительный URL реле';

  @override
  String get relayDirection => 'Направление';

  @override
  String get relayReadWrite => 'Чтение и запись';

  @override
  String get relayRead => 'Чтение';

  @override
  String get relayWrite => 'Запись';

  @override
  String get relayReadWriteDescription => 'И то и другое';

  @override
  String get relayReadDescription => 'Получает то, что адресовано вам';

  @override
  String get relayWriteDescription => 'Публикует от вашего аккаунта';

  @override
  String get relayMarkerReadWrite => 'чтение/запись';

  @override
  String get relayMarkerRead => 'чтение';

  @override
  String get relayMarkerWrite => 'запись';

  @override
  String get relayInboxOutboxTitle => 'Реле входящих/исходящих';

  @override
  String get relayInboxOutboxDescription =>
      'Реле, куда ваш аккаунт публикует и откуда читает.';

  @override
  String get relayAdd => 'Добавить реле';

  @override
  String get relayRemoveTooltip => 'Удалить реле';

  @override
  String get relayKeepOneTooltip =>
      'В списке реле должно быть хотя бы одно реле';

  @override
  String get relayInboxOutboxEmpty => 'Реле входящих/исходящих не настроены';

  @override
  String get dmRelayAddTitle => 'Добавить DM-реле';

  @override
  String get dmRelaySectionTitle => 'DM-реле';

  @override
  String get dmRelayDescription =>
      'Реле, которые принимают ваши зашифрованные сообщения.';

  @override
  String get dmRelayAdd => 'Добавить DM-реле';

  @override
  String get dmRelayEmpty => 'DM-реле не настроены';

  @override
  String get privateRelayAddTitle => 'Добавить приватное реле';

  @override
  String get privateRelaySectionTitle => 'Приватные реле';

  @override
  String get privateRelayDescription =>
      'Реле, которые хранят ваши личные данные, например черновики.';

  @override
  String get privateRelayAdd => 'Добавить приватное реле';

  @override
  String get privateRelayEmpty => 'Приватные реле не настроены';

  @override
  String get privateRelayLoadFailed =>
      'Не удалось прочитать ваши приватные реле. Откройте эту страницу снова, чтобы повторить попытку.';

  @override
  String get bridgeAddTitle => 'Добавить мост';

  @override
  String get bridgeDomainLabel => 'Домен моста';

  @override
  String get bridgeDomainHint => 'bridge.example.com';

  @override
  String get bridgeInvalidDomain => 'Недействительный домен';

  @override
  String get bridgeSectionTitle => 'Мосты';

  @override
  String get bridgeDescription =>
      'Домены, которые дают вам обычный адрес электронной почты.';

  @override
  String get bridgeAdd => 'Добавить мост';

  @override
  String get bridgeEmpty => 'Мосты не настроены';

  @override
  String get bridgeDefault => 'Мост по умолчанию';

  @override
  String get blossomAddTitle => 'Добавить сервер Blossom';

  @override
  String get blossomServerUrlLabel => 'URL сервера';

  @override
  String get blossomServerUrlHint => 'https://blossom.example.com';

  @override
  String get blossomInvalidUrl => 'Недействительный URL сервера';

  @override
  String get blossomSectionTitle => 'Хостинг файлов';

  @override
  String get blossomDescription =>
      'Серверы, где хранятся ваши вложения и изображения.';

  @override
  String get blossomAdd => 'Добавить сервер';

  @override
  String get blossomRemoveTooltip => 'Удалить сервер';

  @override
  String get blossomEmpty => 'Серверы Blossom не настроены';

  @override
  String get blossomInboxSectionTitle => 'Серверы входящих';

  @override
  String get blossomInboxDescription =>
      'Серверы, которые принимают отправленные вам большие письма.';

  @override
  String get blossomInboxEmpty =>
      'Серверов входящих нет, отправители используют ваш хостинг файлов';

  @override
  String get connectivitySectionTitle => 'Подключение в реальном времени';

  @override
  String connectivityConnectedCount(int connected, int total) {
    return 'Подключено реле: $connected из $total';
  }

  @override
  String get connectivityConnected => 'Подключено';

  @override
  String get connectivityDisconnected => 'Нет подключения';

  @override
  String get connectivityDeviceOffline => 'Нет сетевого подключения';

  @override
  String get syncStatusSectionTitle => 'Статус синхронизации';

  @override
  String get syncStatusEmpty => 'Нет данных о синхронизации';

  @override
  String get syncStatusResync => 'Пересинхронизировать';

  @override
  String get syncStatusResyncSubtitle =>
      'Если входящие выглядят неполными, загрузите всё заново с ваших реле.';

  @override
  String get syncStatusBeginningOfTime => 'Начало времён';

  @override
  String get identitiesTitle => 'Идентичности';

  @override
  String get identitiesEmptyTitle => 'Идентичностей пока нет';

  @override
  String get identitiesEmptyMessage =>
      'Создайте одну, чтобы отправлять письма с собственного адреса.';

  @override
  String get identitiesCreate => 'Создать идентичность';

  @override
  String get accountsTitle => 'Аккаунты';

  @override
  String get accountsRemove => 'Удалить аккаунт';

  @override
  String get accountsRemoveTitle => 'Удалить этот аккаунт?';

  @override
  String accountsRemoveMessage(String name) {
    return '$name будет удалён с этого устройства, а его локальные данные стёрты: письма, контакты и настройки. На реле ничего не удаляется.';
  }

  @override
  String get accountsRemoveKeyWarning =>
      'Сначала сохраните код синхронизации этого аккаунта. Без него войти снова не получится.';

  @override
  String get accountsRemoveLastWarning =>
      'Это ваш последний аккаунт, поэтому вы выйдете из приложения.';

  @override
  String get accountsRemoveFailed => 'Не удалось удалить этот аккаунт';

  @override
  String get accountSignerPrivateKey => 'Код синхронизации';

  @override
  String get accountSignerExtension => 'Расширение браузера';

  @override
  String get accountSignerApp => 'Приложение для подписи';

  @override
  String get accountSignerBunker => 'Удалённая подпись';

  @override
  String get accountSignerExternal => 'Внешняя подпись';

  @override
  String get debugToolsEmailTesting => 'Тестирование писем';

  @override
  String get debugToolsCreateOldTrashed => 'Создать старое письмо в корзине';

  @override
  String get debugToolsCreateOldTrashedDescription =>
      'Создаёт тестовое письмо в корзине возрастом 31 день. Используйте, чтобы протестировать функцию «Удалить старые письма».';

  @override
  String get debugToolsTriggerNotification => 'Показать тестовое уведомление';

  @override
  String get debugToolsTriggerNotificationDescription =>
      'Показывает локальное уведомление, как будто пришло новое письмо, чтобы проверить отображение уведомления и обработку нажатия.';

  @override
  String get debugToolsSync => 'Синхронизация';

  @override
  String get debugToolsClearSyncCoverage => 'Очистить покрытие синхронизации';

  @override
  String get debugToolsClearSyncCoverageDescription =>
      'Забывает, какие периоды уже получены с каждого реле, чтобы движок синхронизации заново загрузил всю историю. Сообщения не удаляются.';

  @override
  String get debugToolsHide => 'Скрыть инструменты отладки';

  @override
  String get debugToolsHideDescription =>
      'Убирает инструменты отладки из настроек. Чтобы снова их показать, нажмите 7 раз на плитку Nmail в разделе «О приложении».';

  @override
  String get debugNotificationPermissionDenied =>
      'Разрешение на уведомления отклонено.';

  @override
  String get folderInbox => 'Входящие';

  @override
  String get folderSent => 'Отправленные';

  @override
  String get folderTrash => 'Корзина';

  @override
  String get folderArchive => 'Архив';

  @override
  String get folderRequests => 'Запросы';

  @override
  String get folderSpam => 'Спам';

  @override
  String get folderScheduled => 'Запланированные';

  @override
  String get folderDrafts => 'Черновики';

  @override
  String get inboxEmptyInbox => 'Писем пока нет';

  @override
  String get inboxEmptySent => 'Нет отправленных писем';

  @override
  String get inboxEmptyTrash => 'Корзина пуста';

  @override
  String get inboxEmptyArchive => 'Архив пуст';

  @override
  String get inboxEmptyRequests => 'Запросов нет';

  @override
  String get inboxEmptyRequestsHint =>
      'Сюда приходят письма от новых отправителей. Примите отправителя, чтобы получать его письма во Входящие.';

  @override
  String get inboxEmptySpam => 'Спама нет';

  @override
  String get inboxSyncFromRelays => 'Обновить';

  @override
  String get inboxSearch => 'Поиск';

  @override
  String get inboxSync => 'Обновить';

  @override
  String get inboxMenu => 'Меню';

  @override
  String get inboxClearSelection => 'Снять выделение';

  @override
  String inboxSelectedCount(int count) {
    return 'Выбрано: $count';
  }

  @override
  String get inboxCopyNpub => 'Скопировать npub';

  @override
  String get inboxCopyEmail => 'Скопировать адрес почты';

  @override
  String get inboxAddAccount => 'Добавить аккаунт';

  @override
  String get inboxLogout => 'Выйти';

  @override
  String get inboxAccount => 'Аккаунт';

  @override
  String get inboxCompose => 'Написать';

  @override
  String get inboxEditProfile => 'Редактировать профиль';

  @override
  String get inboxSettings => 'Настройки';

  @override
  String get inboxDeleteOldEmailsTitle => 'Удалить старые письма';

  @override
  String inboxDeleteOldEmailsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count письма',
      many: '$count писем',
      few: '$count письма',
      one: '$count письмо',
    );
    return 'Это навсегда удалит $_temp0 старше 30 дней.\n\nЭто действие нельзя отменить.';
  }

  @override
  String get inboxDeleteFailed => 'Ошибка удаления';

  @override
  String inboxDeleteFailedDescription(String error) {
    return 'Не удалось удалить письма: $error';
  }

  @override
  String inboxTrashCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count письма в корзине',
      many: '$count писем в корзине',
      few: '$count письма в корзине',
      one: '$count письмо в корзине',
    );
    return '$_temp0';
  }

  @override
  String get inboxDeleteOlderThan30Days => 'Удалить старше 30 дней';

  @override
  String get inboxEmptyTrashAction => 'Очистить корзину';

  @override
  String get inboxEmptyTrashTitle => 'Очистить корзину?';

  @override
  String inboxEmptyTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'все $count письма',
      many: 'все $count писем',
      few: 'все $count письма',
      one: '$count письмо',
    );
    return 'Это навсегда удалит $_temp0 из корзины.\n\nЭто действие нельзя отменить.';
  }

  @override
  String inboxSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count письма в спаме',
      many: '$count писем в спаме',
      few: '$count письма в спаме',
      one: '$count письмо в спаме',
    );
    return '$_temp0';
  }

  @override
  String get inboxEmptySpamAction => 'Очистить спам';

  @override
  String get inboxEmptySpamTitle => 'Очистить спам?';

  @override
  String inboxEmptySpamMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'все $count письма',
      many: 'все $count писем',
      few: 'все $count письма',
      one: '$count письмо',
    );
    return 'Это навсегда удалит $_temp0 из спама.\n\nЭто действие нельзя отменить.';
  }

  @override
  String inboxDeleteSelectedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count письма',
      many: '$count писем',
      few: '$count письма',
      one: '$count письмо',
    );
    return 'Это навсегда удалит $_temp0.\n\nЭто действие нельзя отменить.';
  }

  @override
  String get inboxSearchHint => 'Поиск по всем письмам';

  @override
  String get inboxCloseSearch => 'Закрыть поиск';

  @override
  String get inboxShowReadingPane => 'Показать область чтения';

  @override
  String get inboxHideReadingPane => 'Скрыть область чтения';

  @override
  String get inboxReadingPaneEmpty => 'Выберите письмо';

  @override
  String get inboxSelectAll => 'Выделить всё';

  @override
  String get inboxMoreActions => 'Больше действий';

  @override
  String get emailReply => 'Ответить';

  @override
  String get emailForward => 'Переслать';

  @override
  String get emailArchive => 'В архив';

  @override
  String get emailUnarchive => 'Из архива';

  @override
  String get emailMarkAsRead => 'Отметить как прочитанное';

  @override
  String get emailMarkAsUnread => 'Отметить как непрочитанное';

  @override
  String get emailMoveToTrash => 'В корзину';

  @override
  String get emailRestore => 'Восстановить';

  @override
  String get emailDeletePermanently => 'Удалить навсегда';

  @override
  String get emailNoSubject => '(Без темы)';

  @override
  String emailExtraRecipients(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ещё $count получателя',
      many: 'ещё $count получателей',
      few: 'ещё $count получателя',
      one: 'ещё $count получатель',
    );
    return '$_temp0';
  }

  @override
  String get emailUnread => 'Непрочитанное';

  @override
  String emailAttachmentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count вложения',
      many: '$count вложений',
      few: '$count вложения',
      one: '$count вложение',
    );
    return '$_temp0';
  }

  @override
  String get emailSelectRow => 'Выбрать';

  @override
  String get emailNotFound => 'Письмо не найдено';

  @override
  String get emailPrevious => 'Предыдущее письмо';

  @override
  String get emailNext => 'Следующее письмо';

  @override
  String emailSenderNpub(String npub) {
    return 'npub отправителя: $npub';
  }

  @override
  String get emailDeletePermanentlyTitle => 'Удалить навсегда?';

  @override
  String get emailDeletePermanentlyMessage => 'Это действие нельзя отменить.';

  @override
  String get emailDefaultFilename => 'email';

  @override
  String get emailAttachmentDefaultFilename => 'вложение';

  @override
  String emailSaved(String path) {
    return 'Письмо сохранено: $path';
  }

  @override
  String emailSaveFailed(String error) {
    return 'Не удалось сохранить письмо: $error';
  }

  @override
  String get emailRawContentUnavailable =>
      'Не удалось загрузить содержимое письма';

  @override
  String get emailRepostFailedEvent =>
      'Не удалось получить событие для репоста';

  @override
  String get emailRepostSuccess => 'Письмо успешно репостнуто';

  @override
  String emailRepostFailed(String error) {
    return 'Не удалось репостнуть письмо: $error';
  }

  @override
  String get emailAttachmentLoadFailed => 'Не удалось загрузить вложение';

  @override
  String get emailFileSaved => 'Вложение сохранено в «Загрузки»';

  @override
  String emailFileSaveFailed(String error) {
    return 'Не удалось сохранить файл: $error';
  }

  @override
  String get emailShare => 'Поделиться';

  @override
  String emailFileShareFailed(String error) {
    return 'Не удалось поделиться файлом: $error';
  }

  @override
  String emailDownloadedAllSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скачано $count файла',
      many: 'Скачано $count файлов',
      few: 'Скачано $count файла',
      one: 'Скачан $count файл',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedAllFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось скачать $count файла',
      many: 'Не удалось скачать $count файлов',
      few: 'Не удалось скачать $count файла',
      one: 'Не удалось скачать $count файл',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedMixed(int success, int failed) {
    return 'Скачано: $success, с ошибкой: $failed';
  }

  @override
  String get emailDownload => 'Скачать';

  @override
  String get emailImageLoadFailed => 'Не удалось загрузить изображение';

  @override
  String get emailCopyImage => 'Копировать изображение';

  @override
  String get emailCopyImageFailed => 'Не удалось скопировать изображение';

  @override
  String get emailPdfLoadFailed => 'Не удалось загрузить PDF';

  @override
  String get emailActionReply => 'Ответить';

  @override
  String get emailActionReplyAll => 'Ответить всем';

  @override
  String get emailActionForward => 'Переслать';

  @override
  String get emailActionArchive => 'В архив';

  @override
  String get emailActionUnarchive => 'Из архива';

  @override
  String get emailActionMarkRead => 'Прочитано';

  @override
  String get emailActionMarkUnread => 'Непрочитано';

  @override
  String get emailActionNip59 => 'События NIP-59';

  @override
  String get emailActionRepost => 'Репост';

  @override
  String get emailActionDownload => 'Скачать письмо';

  @override
  String get emailActionViewSource => 'Показать исходный код';

  @override
  String get emailMoreActions => 'Больше действий';

  @override
  String get emailMoreOptions => 'Больше опций';

  @override
  String get emailShowRecipients => 'Показать получателей';

  @override
  String get emailImagesHidden => 'Изображения скрыты для приватности';

  @override
  String get emailLoadImages => 'Загрузить изображения';

  @override
  String get emailRecipientTo => 'Кому';

  @override
  String get emailRecipientCc => 'Копия';

  @override
  String get emailRecipientBcc => 'Скрытая копия';

  @override
  String get emailAttachmentsTitle => 'Вложения';

  @override
  String fileSizeBytes(String size) {
    return '$size Б';
  }

  @override
  String fileSizeKilobytes(String size) {
    return '$size КБ';
  }

  @override
  String fileSizeMegabytes(String size) {
    return '$size МБ';
  }

  @override
  String fileSizeGigabytes(String size) {
    return '$size ГБ';
  }

  @override
  String fileSizeUnder(String size) {
    return '< $size';
  }

  @override
  String get emailDownloadAll => 'Скачать всё';

  @override
  String get emailDeliverySending => 'Отправляется';

  @override
  String get emailDeliveryWaitingForNetwork => 'Ожидание сети';

  @override
  String emailDeliveryNotDeliveredTo(String names) {
    return 'Не доставлено: $names';
  }

  @override
  String get emailDeliveryDetails => 'Подробнее';

  @override
  String get emailDeliveryRetry => 'Повторить';

  @override
  String get emailDeliveryTitle => 'Статус доставки';

  @override
  String get emailDeliveryDelivered => 'Доставлено';

  @override
  String get emailDeliveryNotDelivered => 'Не доставлено';

  @override
  String get emailDeliveryHandedToBridge => 'Передано мосту';

  @override
  String get emailDeliveryAccepted => 'Принято';

  @override
  String get emailDeliveryWaiting => 'Ожидание';

  @override
  String get emailDeliveryRefused => 'Отклонено';

  @override
  String get emailDeliveryBlob => 'Зашифрованное содержимое';

  @override
  String get emailDeliverySelfCopy => 'Ваша копия для других устройств';

  @override
  String get emailDeliveryNoRelayList => 'Нет списка реле для получения писем';

  @override
  String get emailNip59Dismiss => 'Закрыть';

  @override
  String get emailNip59Title => 'События NIP-59';

  @override
  String get emailNip59GiftWrap => 'Gift Wrap';

  @override
  String get emailNip59Seal => 'Seal';

  @override
  String get emailNip59Rumor => 'Rumor';

  @override
  String get emailNip59CopyJson => 'Скопировать JSON';

  @override
  String emailNip59Kind(int kind) {
    return 'Kind $kind';
  }

  @override
  String get emailNip59NotAvailable => 'Недоступно';

  @override
  String get authHeaderTitle => 'Вход в Nmail';

  @override
  String get authSyncCodeLabel => 'Код синхронизации';

  @override
  String get authInvalidSyncCode => 'Недействительный код синхронизации';

  @override
  String get authShowSyncCode => 'Показать код синхронизации';

  @override
  String get authHideSyncCode => 'Скрыть код синхронизации';

  @override
  String get authLogIn => 'Войти';

  @override
  String get authPasswordLabel => 'Пароль';

  @override
  String get authWrongPassword => 'Неверный пароль';

  @override
  String get authBunkerConnectionFailed => 'Не удалось подключиться к bunker';

  @override
  String get authBunkerApprovalRequired =>
      'Подтвердите этот вход в вашем bunker';

  @override
  String get authBunkerOpenApproval => 'Открыть';

  @override
  String get authCreateAccount => 'Создать аккаунт';

  @override
  String get authMoreOptions => 'Больше опций';

  @override
  String get authLogInWithExtension => 'Войти через расширение браузера';

  @override
  String get authInstallExtension => 'Установить расширение браузера';

  @override
  String get authLogInWithSignerApp => 'Войти через приложение для подписи';

  @override
  String get authLogInWithNostrConnect => 'Войти через Nostr Connect';

  @override
  String get authNostrConnectTitle => 'Отсканируйте в приложении для подписи';

  @override
  String get authNostrConnectHint =>
      'Отсканируйте этот код в приложении для подписи Nostr или скопируйте ссылку и вставьте её туда.';

  @override
  String get authNostrConnectFailed =>
      'Не удалось подключиться к приложению для подписи. Закройте это окно и попробуйте снова.';

  @override
  String get authCopyLink => 'Копировать ссылку';

  @override
  String get authRegisterPrompt => 'Что увидят другие?';

  @override
  String get authDisplayNameLabel => 'Отображаемое имя';

  @override
  String get authDisplayNameHint => 'например, Алиса';

  @override
  String get authDisplayNamePublicHelper =>
      'Это имя видно всем, а не только тем, кому вы пишете.';

  @override
  String get authShareLanguage => 'Показывать мой язык всем';

  @override
  String authShareLanguageBenefit(String language) {
    return '$language. Те, кто вам пишет, будут знать, на каком языке писать.';
  }

  @override
  String get authBackToLogin => 'Назад ко входу';

  @override
  String get authUnableRetrieveCode => 'Не удалось получить код синхронизации';

  @override
  String get authYourSyncCode => 'Ваш код синхронизации';

  @override
  String get authSyncCodeIntro =>
      'Этот код — ключ к вашему аккаунту. Он даёт полный контроль и позволяет:';

  @override
  String get authSyncCodeFeatureRestore =>
      'Восстанавливать аккаунт на любом устройстве';

  @override
  String get authSyncCodeFeatureLogin => 'Входить в другие приложения Nostr';

  @override
  String get authSyncCodeWarning =>
      'Никогда не делитесь этим кодом. Храните его в надёжном месте. Вы всегда сможете найти его в Настройках.';

  @override
  String get authCopied => 'Скопировано!';

  @override
  String get authCopySyncCode => 'Скопировать код синхронизации';

  @override
  String get authContinueToInbox => 'Перейти ко входящим';

  @override
  String get composeTitle => 'Новое сообщение';

  @override
  String get composeTo => 'Кому';

  @override
  String get composeAddMore => 'Добавить ещё';

  @override
  String get composeHideExpanded => 'Скрыть Копия/СК/От';

  @override
  String get composeShowExpanded => 'Показать Копия/СК/От';

  @override
  String get composeExpandedFieldsButtonLabel => 'Копия, От';

  @override
  String get composeCc => 'Копия';

  @override
  String get composeBcc => 'Скрытая копия';

  @override
  String composeRecipientSendViaSmtp(String address) {
    return 'Отправить через SMTP на $address';
  }

  @override
  String get composeRecipientSendViaNostr => 'Отправить через Nostr';

  @override
  String composeRecipientMoveTo(String field) {
    return 'Переместить в «$field»';
  }

  @override
  String get composeRecipientEdit => 'Изменить';

  @override
  String composeRecipientNostrNotFound(String address) {
    return 'Ключ Nostr для $address не найден';
  }

  @override
  String composeRecipientNostrUnreachable(String domain) {
    return '$domain не отвечает';
  }

  @override
  String get composeSubject => 'Тема';

  @override
  String get composeAttachFile => 'Прикрепить файл';

  @override
  String get composePlaceholder => 'Напишите письмо';

  @override
  String get composeFrom => 'От';

  @override
  String get composeSendAs => 'Отправить от';

  @override
  String get composeFromNostrOnly => 'Только Nostr';

  @override
  String get composeCreateNewIdentity => 'Создать новую идентичность';

  @override
  String get composeRemoveAttachment => 'Удалить вложение';

  @override
  String get composeRenameAttachment => 'Переименовать вложение';

  @override
  String get composeAttachmentFilename => 'Имя файла';

  @override
  String get composeSend => 'Отправить';

  @override
  String get composeMoreSendOptions => 'Больше опций отправки';

  @override
  String get composeSendAsDeniable => 'Отправить приватно (отрицаемо)';

  @override
  String get composeSendAsSigned => 'Отправить приватно (с подписью)';

  @override
  String get composeSendAsPublic => 'Отправить публично';

  @override
  String get composeScheduleAsDeniable => 'Запланировать приватно (отрицаемо)';

  @override
  String get composeScheduleAsSigned => 'Запланировать приватно (с подписью)';

  @override
  String get composeScheduleAsPublic => 'Запланировать публично';

  @override
  String get composeModePrivateDeniableDescription =>
      'Зашифрованное письмо. Без подписи, поэтому при необходимости авторство можно отрицать.';

  @override
  String get composeModePrivateSignedDescription =>
      'Зашифрованное письмо. Подпись подтверждает авторство.';

  @override
  String get composeModePublicDescription =>
      'Публичное событие, которое может прочитать каждый. Без шифрования.';

  @override
  String get composePublicSendTitle => 'Сделать это сообщение публичным?';

  @override
  String get composePublicSendMessage =>
      'Оно не будет зашифровано. Его сможет прочитать любой, а не только получатели.';

  @override
  String get composeResolvingNip05 => 'Разрешение NIP-05...';

  @override
  String get contactSourceAddressBook => 'Адресная книга';

  @override
  String get contactSourceEmailHistory => 'История писем';

  @override
  String get contactSourceFollowing => 'Подписки';

  @override
  String get contactSourceCachedProfile => 'Профиль из кеша';

  @override
  String get contactSourceNip05Verified => 'Подтверждён NIP-05';

  @override
  String get contactsTitle => 'Контакты';

  @override
  String get contactsAdd => 'Добавить контакт';

  @override
  String get contactsAddButton => 'Добавить';

  @override
  String get contactsAddToContacts => 'Добавить в контакты';

  @override
  String get personCardCompose => 'Написать письмо';

  @override
  String get personCardViewContact => 'Открыть контакт';

  @override
  String get personCardCopyEmail => 'Скопировать адрес почты';

  @override
  String personCardViaBridge(String bridge) {
    return 'Через $bridge';
  }

  @override
  String get contactsSync => 'Синхронизировать контакты';

  @override
  String get contactsRetry => 'Повторить ожидающие обновления контактов';

  @override
  String get contactsSearchHint => 'Поиск контактов';

  @override
  String get contactsEmpty => 'Контактов пока нет';

  @override
  String get contactsSearchEmpty => 'Подходящих контактов нет';

  @override
  String get contactsSelectPrompt => 'Выберите контакт';

  @override
  String get contactsCreateTitle => 'Новый контакт';

  @override
  String get contactsEditTitle => 'Редактировать контакт';

  @override
  String get contactsNameLabel => 'Имя';

  @override
  String get contactsEmailsLabel => 'Адреса электронной почты';

  @override
  String get contactsAddEmailHint => 'Добавить адрес электронной почты';

  @override
  String get contactsPhonesLabel => 'Номера телефонов';

  @override
  String get contactsAddPhoneHint => 'Добавить номер телефона';

  @override
  String get contactsMoreFields => 'Другие поля';

  @override
  String get contactsOrganizationLabel => 'Компания';

  @override
  String get contactsJobTitleLabel => 'Должность';

  @override
  String get contactsBirthdayLabel => 'День рождения';

  @override
  String get contactsBirthdayAdd => 'Добавить день рождения';

  @override
  String get contactsBirthdayDayLabel => 'День';

  @override
  String get contactsBirthdayMonthLabel => 'Месяц';

  @override
  String get contactsBirthdayYearLabel => 'Год';

  @override
  String get contactsNostrLabel => 'Идентификаторы Nostr';

  @override
  String get contactsAddNostrHint =>
      'Добавить npub, nprofile, hex-публичный ключ или NIP-05';

  @override
  String get contactsNoteLabel => 'Заметки';

  @override
  String get contactsCancel => 'Отмена';

  @override
  String get contactsSave => 'Сохранить';

  @override
  String get contactsNameRequired => 'Укажите имя';

  @override
  String contactsInvalidEmail(String value) {
    return 'Неверный адрес электронной почты: $value';
  }

  @override
  String contactsInvalidPhone(String value) {
    return 'Неверный номер телефона: $value';
  }

  @override
  String contactsInvalidNostrIdentifier(String value) {
    return 'Неверный идентификатор Nostr: $value';
  }

  @override
  String get contactsEdit => 'Редактировать контакт';

  @override
  String get contactsCopyVCard => 'Копировать vCard';

  @override
  String get contactsVCardCopied => 'vCard скопирована';

  @override
  String get contactsDelete => 'Удалить';

  @override
  String get contactsDeleteTitle => 'Удалить контакт?';

  @override
  String get contactsDeleteBody =>
      'Контакт будет удален из вашей приватной адресной книги.';

  @override
  String get contactsEmailsTitle => 'Почта';

  @override
  String get contactsPhonesTitle => 'Телефон';

  @override
  String get contactsBirthdayTitle => 'День рождения';

  @override
  String get contactsNostrTitle => 'Nostr';

  @override
  String get contactsNoteTitle => 'Заметки';

  @override
  String get contactsCall => 'Позвонить';

  @override
  String get contactsSendSms => 'Отправить SMS';

  @override
  String get contactsImport => 'Импортировать контакты';

  @override
  String get contactsExport => 'Экспортировать контакты';

  @override
  String get contactsExportEmpty => 'Нет контактов для экспорта';

  @override
  String contactsExportSaved(String path) {
    return 'Контакты экспортированы: $path';
  }

  @override
  String contactsExportFailed(String error) {
    return 'Не удалось экспортировать контакты: $error';
  }

  @override
  String get contactsExportFilename => 'контакты';

  @override
  String get contactsImportEmpty => 'В файле не найдено контактов';

  @override
  String contactsImportFailed(String error) {
    return 'Не удалось импортировать контакты: $error';
  }

  @override
  String contactsImportSummary(int imported, int skipped) {
    return 'Импортировано: $imported, пропущено: $skipped';
  }

  @override
  String get contactsImportConflictTitle => 'Контакты уже существуют';

  @override
  String contactsImportConflictBody(int count) {
    return '$count из импортируемых контактов уже существуют. Что с ними делать?';
  }

  @override
  String get contactsImportMergeAll => 'Объединить все';

  @override
  String get contactsImportReplaceAll => 'Заменить все';

  @override
  String get contactsImportSkip => 'Пропустить дубликаты';

  @override
  String get profileEditTitle => 'Редактирование профиля';

  @override
  String get profileShareTitle => 'Профиль';

  @override
  String get profileDisplayNameLabel => 'Отображаемое имя';

  @override
  String get profileDisplayNameHint => 'Ваше полное имя или псевдоним';

  @override
  String get profileUsernameLabel => 'Имя пользователя';

  @override
  String get profileUsernameHint => 'идентификатор';

  @override
  String get profileAboutLabel => 'О себе';

  @override
  String get profileAboutHint => 'Короткая биография';

  @override
  String get profileAdvanced => 'Дополнительно';

  @override
  String get profilePictureUrlLabel => 'URL изображения';

  @override
  String get profilePictureUrlHint => 'https://example.com/avatar.png';

  @override
  String get profileChangePicture => 'Изменить фото профиля';

  @override
  String get profileLanguagesTitle => 'Языки';

  @override
  String get profileLanguagesDescription =>
      'В порядке предпочтения. Первый из них ваш основной язык.';

  @override
  String get profileLanguagesEmpty => 'Языки не указаны';

  @override
  String get profileLanguageAdd => 'Добавить язык';

  @override
  String get profileLanguageAddTitle => 'Добавить язык';

  @override
  String get profileLanguageSearchHint => 'Название или код, например es-AR';

  @override
  String get profileLanguageNoMatch => 'Язык не найден';

  @override
  String get profileLanguageRemoveTooltip => 'Удалить язык';

  @override
  String get profileLanguagesSuggested => 'Предложения:';

  @override
  String get onboardingPage1Title => 'Добро пожаловать в Nmail';

  @override
  String get onboardingPage1Body =>
      'Откройте для себя децентрализованную почту, где контроль в ваших руках. Новый способ общения, сосредоточенный на вас.';

  @override
  String get onboardingPage2Title => 'Сеть без хозяев';

  @override
  String get onboardingPage2Body =>
      'Ваши сообщения проходят через Nostr, глобальную сеть независимых серверов. Ни одна компания не владеет вашей почтой.';

  @override
  String get onboardingPage3Title => 'Свобода выбора';

  @override
  String get onboardingPage3Body =>
      'Вы никогда не привязаны к одному провайдеру. Меняйте мосты или реле в любой момент, не теряя идентичность или контакты.';

  @override
  String get onboardingPage4Title => 'Одна идентичность для всего';

  @override
  String get onboardingPage4Body =>
      'Используйте свой аккаунт для писем, подписок на профили или других приложений. Постоянная идентичность работает во многих приложениях.';

  @override
  String get onboardingAppUsageEmail => 'Почта';

  @override
  String get onboardingAppUsageSocial => 'Соцсеть';

  @override
  String get onboardingAppUsageArticles => 'Статьи';

  @override
  String get onboardingAppUsageShortVideos => 'Короткие видео';

  @override
  String get onboardingAppUsageMusic => 'Музыка';

  @override
  String get onboardingAppUsageMessaging => 'Мессенджер';

  @override
  String get onboardingAppUsageVideoCalls => 'Видеозвонки';

  @override
  String get onboardingAppUsageAppStore => 'Магазин приложений';

  @override
  String get onboardingAppUsageLiveStreaming => 'Прямые эфиры';

  @override
  String get onboardingAppUsageCommunities => 'Сообщества';

  @override
  String get onboardingAppUsagePayments => 'Платежи';

  @override
  String get onboardingPage5Title => 'Построено для будущего';

  @override
  String get onboardingPage5Body =>
      'Воспользуйтесь современной архитектурой, ориентированной на приватность. Nmail помогает плавно перейти к более безопасному и устойчивому общению.';

  @override
  String get onboardingPage6Title => 'Ранний доступ';

  @override
  String get onboardingPage6Body =>
      'Nmail и протокол, лежащий в его основе, ещё очень молоды. Всё сделано, чтобы работать как можно лучше, но могут возникать ошибки, а что-то может казаться медленным или отсутствующим. Спасибо, что вы один из первых пользователей. Ваше терпение помогает формировать дальнейшее развитие.';

  @override
  String get onboardingSkip => 'Пропустить';

  @override
  String get onboardingNext => 'Далее';

  @override
  String get onboardingDone => 'Готово';

  @override
  String get createIdentityTitle => 'Создать идентичность';

  @override
  String get createIdentityAddress => 'Адрес';

  @override
  String get createIdentityCustomUsername => 'Собственное имя пользователя';

  @override
  String get createIdentityBridge => 'Мост';

  @override
  String get createIdentityNoBridges => 'Мосты недоступны';

  @override
  String get createIdentityBridgeHint => 'bridge.com';

  @override
  String get createIdentityPreview => 'Предпросмотр';

  @override
  String get createIdentityPreviewEmpty =>
      'Введите адрес и выберите мост, чтобы увидеть предпросмотр';

  @override
  String get createIdentityAlreadyExists => 'Эта идентичность уже существует';

  @override
  String get leftRailSettings => 'Настройки';

  @override
  String get linkOpenTitle => 'Открыть ссылку?';

  @override
  String get linkCopied => 'Ссылка скопирована';

  @override
  String get debugNotAuthenticated => 'Не авторизовано';

  @override
  String get debugTestEmailCreated =>
      'Тестовое письмо создано и перемещено в корзину (31 день)';

  @override
  String get debugTestEmailPartial =>
      'Письмо создано и перемещено в корзину, но не удалось обновить отметку времени';

  @override
  String get debugSyncCoverageCleared => 'Покрытие синхронизации очищено';

  @override
  String debugError(String error) {
    return 'Ошибка: $error';
  }

  @override
  String get composeSelectAttachments => 'Выбрать вложения';

  @override
  String composePickFilesFailed(String error) {
    return 'Не удалось выбрать файлы: $error';
  }

  @override
  String get composeFilePickerMissingTitle => 'Выбор файлов недоступен';

  @override
  String get composeFilePickerMissingDescription =>
      'Включите системное приложение Файлы или установите файловый менеджер.';

  @override
  String composeAttachmentsTooLarge(String files, String limit) {
    return 'Не удалось прикрепить $files: вложения ограничены $limit на письмо';
  }

  @override
  String get composePasteAsPlainText => 'Вставить без форматирования';

  @override
  String get composePasteFailed => 'Не удалось прочитать буфер обмена';

  @override
  String get composeForwardPartsFailed =>
      'Не удалось загрузить некоторые изображения или вложения';

  @override
  String get composeOriginalMessage => 'Исходное сообщение';

  @override
  String get composeRemoveQuote => 'Убрать';

  @override
  String composeQuoteAttribution(String date, String time, String sender) {
    return '$date в $time, $sender пишет:';
  }

  @override
  String get composeForwardedMessage =>
      '---------- Пересылаемое сообщение ----------';

  @override
  String composeForwardFrom(String sender) {
    return 'От: $sender';
  }

  @override
  String composeForwardDate(String date, String time) {
    return 'Дата: $date в $time';
  }

  @override
  String composeForwardSubject(String subject) {
    return 'Тема: $subject';
  }

  @override
  String composeForwardTo(String recipients) {
    return 'Кому: $recipients';
  }

  @override
  String composeForwardCc(String recipients) {
    return 'Копия: $recipients';
  }

  @override
  String get composeInvalidRecipient => 'Неверный формат получателя';

  @override
  String get composeAddRecipient => 'Добавьте хотя бы одного получателя';

  @override
  String get composeSendFailed => 'Не удалось отправить письмо';

  @override
  String composeRecipientLanguages(String name, String languages) {
    return 'Языки, на которых говорит $name: $languages';
  }

  @override
  String composeRecipientsUnreachable(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names: нет списка реле, получение писем невозможно',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUnchecked(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Не удалось проверить, могут ли $names получать письма. Проверьте подключение.',
      one:
          'Не удалось проверить, может ли $names получать письма. Проверьте подключение.',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUncheckedQueued(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Пока не удалось проверить, могут ли $names получать письма. Письмо уйдёт, как только вы снова будете в сети.',
      one:
          'Пока не удалось проверить, может ли $names получать письма. Письмо уйдёт, как только вы снова будете в сети.',
    );
    return '$_temp0';
  }

  @override
  String get composeSenderUnreachable =>
      'У вашего аккаунта нет списка реле. Добавьте его в настройках, чтобы отправлять письма.';

  @override
  String get composeScheduleSend => 'Запланировать отправку';

  @override
  String get composeScheduleClear => 'Убрать запланированную отправку';

  @override
  String get composeScheduleTimePast => 'Выберите время в будущем';

  @override
  String get composeScheduleFailed => 'Не удалось запланировать письмо';

  @override
  String get scheduledEmpty => 'Нет запланированных писем';

  @override
  String scheduledSendsAt(String time) {
    return 'Отправка $time';
  }

  @override
  String get scheduledCancel => 'Отменить отправку';

  @override
  String get scheduledCancelFailed =>
      'Не удалось отменить запланированное письмо';

  @override
  String get scheduledStatusPending => 'Ожидает подтверждения';

  @override
  String get scheduledStatusScheduled => 'Запланировано';

  @override
  String get scheduledStatusSending => 'Отправляется';

  @override
  String get scheduledStatusOverdue => 'Просрочено';

  @override
  String get scheduledStatusFailed => 'Не удалось';

  @override
  String get scheduledStatusError => 'Отклонено';

  @override
  String get draftsEmpty => 'Нет черновиков';

  @override
  String get draftsNoRecipients => 'Нет получателей';

  @override
  String get draftsDeleteFailed => 'Не удалось удалить черновик';

  @override
  String get draftOpenFailed => 'Не удалось открыть черновик';

  @override
  String get draftSaveFailed => 'Не удалось сохранить черновик';

  @override
  String get composeDiscardDraft => 'Удалить черновик';

  @override
  String get composeDiscardDraftTitle => 'Удалить этот черновик?';

  @override
  String get composeDiscardDraftMessage =>
      'Он будет удалён со всех ваших устройств.';

  @override
  String get profileLoadFailed => 'Не удалось загрузить данные профиля';

  @override
  String get profileSelectPicture => 'Выбрать фото профиля';

  @override
  String get profileUploadError => 'Во время загрузки произошла ошибка';

  @override
  String get profileUpdateFailed => 'Не удалось обновить профиль';

  @override
  String get authEnterUsername => 'Введите имя пользователя';

  @override
  String createIdentityFailed(String error) {
    return 'Не удалось создать идентичность: $error';
  }

  @override
  String get dateYesterday => 'Вчера';

  @override
  String get notFoundTitle => 'Страница не найдена';

  @override
  String get notFoundBackToInbox => 'Вернуться во входящие';

  @override
  String get startupErrorTitle => 'Не удалось запустить Nmail';

  @override
  String get startupErrorBody =>
      'Не удалось загрузить локальные данные. Скопируйте подробности ниже и сообщите о них на GitHub, чтобы проблему исправили.';

  @override
  String get startupErrorWebHint =>
      'Обычные причины: заблокированное хранилище сайта, приватное окно или расширение браузера. Попробуйте перезагрузить страницу или разрешите сайту хранить данные.';

  @override
  String get startupErrorDetails => 'Подробности ошибки';

  @override
  String get startupErrorCopyDetails => 'Скопировать подробности';

  @override
  String get startupErrorReport => 'Сообщить на GitHub';

  @override
  String get backgroundPresetAnimatedWaves => 'Анимированные волны';

  @override
  String get backgroundPresetSoftGradient => 'Мягкий градиент';

  @override
  String get backgroundPresetBloomImage => 'Цветение';

  @override
  String get relaySetupSearching => 'Поиск вашего списка реле...';

  @override
  String get relaySetupUnreachableTitle => 'Ни одно реле недоступно';

  @override
  String get relaySetupUnreachableDescription =>
      'Пока ни одно реле не ответило, невозможно понять, существует ли ваш список. Проверьте подключение и попробуйте снова.';

  @override
  String get relaySetupRetry => 'Повторить';

  @override
  String get relaySetupMissingTitle => 'Не удалось найти ваш список реле';

  @override
  String get relaySetupMissingDescription =>
      'Список реле подсказывает приложениям, где живёт ваша учётная запись. Если он у вас есть, укажите, где искать. Если нет, вы можете создать его сейчас.';

  @override
  String get relaySetupHintLabel => 'Где искать?';

  @override
  String get relaySetupHintHelper =>
      'Реле, адрес Nostr или nprofile. Может быть и чужой.';

  @override
  String get relaySetupHintHint => 'wss://relay.example.com';

  @override
  String get relaySetupHintErrorEmpty =>
      'Введите реле, адрес Nostr или nprofile';

  @override
  String get relaySetupHintErrorNpub =>
      'npub не содержит реле. Используйте nprofile, адрес Nostr или URL реле.';

  @override
  String get relaySetupHintErrorMalformed =>
      'Это не реле, не адрес Nostr и не nprofile';

  @override
  String get relaySetupSearch => 'Искать';

  @override
  String get relaySetupHintNotFound =>
      'Там нет списка реле для вашей учётной записи';

  @override
  String get relaySetupHintUnreachable =>
      'Не удалось подключиться к этому реле';

  @override
  String get relaySetupHintNip05NotFound =>
      'Этот адрес Nostr не указывает ни одного реле';

  @override
  String get relaySetupHintNip05Unreachable =>
      'Не удалось разрешить этот адрес Nostr';

  @override
  String get relaySetupFoundTitle => 'Список реле найден';

  @override
  String relaySetupFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count реле',
      many: '$count реле',
      few: '$count реле',
      one: '$count реле',
    );
    return '$_temp0';
  }

  @override
  String get relaySetupUseFoundList => 'Использовать этот список';

  @override
  String get relaySetupSearchAgain => 'Искать в другом месте';

  @override
  String get relaySetupOr => 'или';

  @override
  String get relaySetupCreate => 'Создать новый список реле';

  @override
  String get relaySetupCreateDescription =>
      'Вы сможете изменить его в любой момент в настройках.';

  @override
  String get mailboxFolders => 'Папки';

  @override
  String get mailboxTags => 'Метки';

  @override
  String get mailboxNewFolder => 'Новая папка';

  @override
  String get mailboxNewTag => 'Новая метка';

  @override
  String get mailboxEditFolder => 'Изменить папку';

  @override
  String get mailboxEditTag => 'Изменить метку';

  @override
  String get mailboxEdit => 'Изменить';

  @override
  String get mailboxName => 'Название';

  @override
  String get mailboxNameTaken => 'Это название уже занято';

  @override
  String get mailboxColor => 'Цвет';

  @override
  String get mailboxColorAuto => 'Автоматический цвет';

  @override
  String colorName(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'red': 'Красный',
      'pink': 'Розовый',
      'orange': 'Оранжевый',
      'yellow': 'Жёлтый',
      'green': 'Зелёный',
      'darkGreen': 'Тёмно-зелёный',
      'lightBlue': 'Голубой',
      'cyan': 'Бирюзовый',
      'blue': 'Синий',
      'lavender': 'Лавандовый',
      'purple': 'Фиолетовый',
      'gray': 'Серый',
      'brown': 'Коричневый',
      'other': 'Цвет',
    });
    return '$_temp0';
  }

  @override
  String get mailboxColorCustom => 'Свой цвет';

  @override
  String get mailboxColorHue => 'Оттенок';

  @override
  String get mailboxColorHex => 'HEX-код';

  @override
  String get mailboxRules => 'Правила';

  @override
  String get mailboxRulesFolderHelp =>
      'Письма, которые отвечают всем заполненным условиям, попадают в эту папку.';

  @override
  String get mailboxRulesTagHelp =>
      'Письма, которые отвечают всем заполненным условиям, получают эту метку.';

  @override
  String get mailboxRuleFrom => 'От';

  @override
  String get mailboxRuleFromHint => 'github.com, alice@example.com';

  @override
  String get mailboxRuleListHelper => 'Разделяйте несколько значений запятыми';

  @override
  String get mailboxRuleSubject => 'Тема содержит';

  @override
  String get mailboxRuleAttachment => 'Вложения';

  @override
  String get mailboxRuleAnyAttachment => 'Любые';

  @override
  String get mailboxRuleWithAttachment => 'С вложениями';

  @override
  String get mailboxRuleWithoutAttachment => 'Без вложений';

  @override
  String mailboxRuleSummaryFrom(String values) {
    return 'От $values';
  }

  @override
  String mailboxRuleSummarySubject(String values) {
    return 'Тема содержит $values';
  }

  @override
  String get mailboxRuleSummaryWithAttachment => 'С вложениями';

  @override
  String get mailboxRuleSummaryWithoutAttachment => 'Без вложений';

  @override
  String get mailboxSaveFailed => 'Не удалось сохранить. Попробуйте ещё раз.';

  @override
  String mailboxDeleteTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String mailboxDeleteFolderMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Её $count письма вернутся во «Входящие» или «Отправленные».',
      many: 'Её $count писем вернутся во «Входящие» или «Отправленные».',
      few: 'Её $count письма вернутся во «Входящие» или «Отправленные».',
      one: 'Её $count письмо вернётся во «Входящие» или «Отправленные».',
      zero: 'Папка пуста.',
    );
    return '$_temp0';
  }

  @override
  String mailboxDeleteTagMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Метка будет снята с $count письма.',
      many: 'Метка будет снята с $count писем.',
      few: 'Метка будет снята с $count писем.',
      one: 'Метка будет снята с $count письма.',
      zero: 'Ни у одного письма нет этой метки.',
    );
    return '$_temp0';
  }

  @override
  String get mailboxMoveTo => 'Переместить в';

  @override
  String get mailboxApply => 'Применить';

  @override
  String get mailboxAppliedByRule => 'Добавлена правилом';

  @override
  String get mailboxNoFolders =>
      'Создайте папку, чтобы раскладывать письма вручную или по правилу.';

  @override
  String get mailboxNoTags =>
      'Создайте метку, чтобы отмечать письма вручную или по правилу.';

  @override
  String mailboxRemoveTag(String name) {
    return 'Снять метку $name';
  }

  @override
  String get mailboxEmptyFolder => 'Эта папка пуста';

  @override
  String get mailboxEmptyTag => 'Ни у одного письма нет этой метки';

  @override
  String get mailboxSettingsTitle => 'Папки и метки';

  @override
  String mailboxUnreadCount(int count) {
    return 'Непрочитанных: $count';
  }

  @override
  String mailboxPendingSenders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отправителя ждут',
      many: '$count отправителей ждут',
      few: '$count отправителя ждут',
      one: '$count отправитель ждёт',
    );
    return '$_temp0';
  }

  @override
  String get senderAccept => 'Принять отправителя';

  @override
  String get senderBlock => 'Заблокировать отправителя';

  @override
  String get senderUnblock => 'Разблокировать отправителя';

  @override
  String get senderVerdictFailed => 'Не удалось обновить отправителя';

  @override
  String get requestsAccept => 'Принять';

  @override
  String get requestsBlock => 'Заблокировать';

  @override
  String requestsEmailCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count письма',
      many: '$count писем',
      few: '$count письма',
      one: '$count письмо',
    );
    return '$_temp0';
  }

  @override
  String get requestsAcceptAll => 'Принять всех';

  @override
  String get requestsAcceptAllTitle => 'Принять всех отправителей?';

  @override
  String requestsAcceptAllMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count отправителя из Запросов будут приняты, а их письма перемещены во Входящие.',
      many:
          '$count отправителей из Запросов будут приняты, а их письма перемещены во Входящие.',
      few:
          '$count отправителя из Запросов будут приняты, а их письма перемещены во Входящие.',
      one:
          '$count отправитель из Запросов будет принят, а его письма перемещены во Входящие.',
    );
    return '$_temp0';
  }

  @override
  String get emailRequestBanner =>
      'Примите этого отправителя, чтобы получать его письма во Входящие.';

  @override
  String get emailBlockedBanner => 'Вы заблокировали этого отправителя.';

  @override
  String pendingSendersBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count новых отправителя ждут в Запросах',
      many: '$count новых отправителей ждут в Запросах',
      few: '$count новых отправителя ждут в Запросах',
      one: '$count новый отправитель ждёт в Запросах',
    );
    return '$_temp0';
  }

  @override
  String get pendingSendersBannerReview => 'Просмотреть';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Доступна версия $version';
  }

  @override
  String get settingsUpdateInstall => 'Обновить';

  @override
  String get settingsUpdateReload => 'Перезагрузить';

  @override
  String get leftRailSettingsUpdateAvailable =>
      'Настройки, доступно обновление';

  @override
  String get inboxMenuUpdateAvailable => 'Меню, доступно обновление';

  @override
  String get settingsBackup => 'Резервная копия';

  @override
  String get backupIntro =>
      'В резервной копии хранятся ваши письма, папки, черновики, настройки и контакты. Письма остаются в ней зашифрованными: открыть их может только ваш ключ. Храните её в надёжном месте, чтобы вернуть почту, если сервер её потеряет.';

  @override
  String get backupExport => 'Экспортировать резервную копию';

  @override
  String get backupExportSubtitle => 'Сохраните весь почтовый ящик в файл';

  @override
  String get backupRestore => 'Восстановить резервную копию';

  @override
  String get backupRestoreSubtitle =>
      'Верните письма из резервной копии этого аккаунта';

  @override
  String backupExportSaved(String path) {
    return 'Резервная копия сохранена: $path';
  }

  @override
  String backupExportMissingBlobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Не удалось включить $count больших письма: их содержимое недоступно',
      many:
          'Не удалось включить $count больших писем: их содержимое недоступно',
      few:
          'Не удалось включить $count больших письма: их содержимое недоступно',
      one:
          'Не удалось включить $count большое письмо: его содержимое недоступно',
    );
    return '$_temp0';
  }

  @override
  String backupExportFailed(String error) {
    return 'Не удалось экспортировать резервную копию: $error';
  }

  @override
  String get backupRestored => 'Резервная копия восстановлена';

  @override
  String backupRestoreRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Пропущено $count недопустимых элемента',
      many: 'Пропущено $count недопустимых элементов',
      few: 'Пропущено $count недопустимых элемента',
      one: 'Пропущен $count недопустимый элемент',
    );
    return '$_temp0';
  }

  @override
  String get backupRestoreWrongAccount =>
      'Эта резервная копия принадлежит другому аккаунту. Переключитесь на него, затем восстановите её.';

  @override
  String get backupRestoreInvalidFile =>
      'Этот файл не является резервной копией Nmail';

  @override
  String backupRestoreFailed(String error) {
    return 'Не удалось восстановить резервную копию: $error';
  }

  @override
  String get backupMailTitle => 'Другие почтовые приложения';

  @override
  String get backupMailDescription =>
      'Один файл mbox на папку. Его умеют импортировать Thunderbird, Apple Mail и большинство почтовых приложений. Письма в нём не зашифрованы.';

  @override
  String get backupExportMail => 'Экспортировать письма';

  @override
  String backupExportMailSaved(String path) {
    return 'Письма экспортированы: $path';
  }

  @override
  String backupExportMailMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось включить $count письма: их содержимое недоступно',
      many: 'Не удалось включить $count писем: их содержимое недоступно',
      few: 'Не удалось включить $count письма: их содержимое недоступно',
      one: 'Не удалось включить $count письмо: его содержимое недоступно',
    );
    return '$_temp0';
  }

  @override
  String backupExportMailFailed(String error) {
    return 'Не удалось экспортировать письма: $error';
  }

  @override
  String get settingsStorage => 'Хранилище';

  @override
  String get storageIntro =>
      'Nmail хранит на этом устройстве ваши письма и события Nostr, в которых они пришли: так он работает офлайн и может восстановить почту без сети.';

  @override
  String get storageOnDevice => 'На этом устройстве';

  @override
  String get storageMail => 'Письма';

  @override
  String get storageMailSubtitle =>
      'Ваши расшифрованные письма, готовые к чтению';

  @override
  String get storageNostrEvents => 'События Nostr';

  @override
  String get storageNostrEventsSubtitle =>
      'События от ваших реле в том виде, в каком они пришли';

  @override
  String get storageLargeEmails => 'Большие письма';

  @override
  String get storageLargeEmailsSubtitle =>
      'Слишком велики для события Nostr, хранятся зашифрованными';

  @override
  String get storageAttachments => 'Вложения';

  @override
  String get storageAttachmentsSubtitle =>
      'Копии из ваших писем, создаются заново при необходимости';

  @override
  String get storageCleanUp => 'Очистка';

  @override
  String get storageCleanUpDescription =>
      'Удаляет копии вложений: Nmail создаст их заново из письма, когда вы их откроете. Также сжимает базы данных. Ваши письма остаются на этом устройстве.';

  @override
  String get storageFreeSpace => 'Освободить место';

  @override
  String storageFreeSpaceSubtitle(String size) {
    return 'Можно освободить $size без потерь';
  }

  @override
  String get storageNothingToFree => 'Пока освобождать нечего';

  @override
  String storageFreeSpaceFailed(String error) {
    return 'Не удалось освободить место: $error';
  }

  @override
  String get emailNotDownloaded => 'Письмо не загружено';

  @override
  String emailNotDownloadedSized(String size) {
    return 'Письмо не загружено ($size)';
  }

  @override
  String get emailNotDownloadedDescription =>
      'Это письмо превышает лимит автоматической загрузки для его отправителя.';

  @override
  String emailDownloadSized(String size) {
    return 'Скачать ($size)';
  }

  @override
  String get emailDownloadFailed => 'Не удалось скачать это письмо';

  @override
  String get settingsAutoDownload => 'Автоматическая загрузка';

  @override
  String get settingsAutoDownloadDescription =>
      'Письмо больше выбранного размера ждёт, пока вы его скачаете. От заблокированных отправителей загружаются только небольшие письма.';

  @override
  String get settingsAutoDownloadAccepted => 'Принятые отправители';

  @override
  String get settingsAutoDownloadOthers => 'Отправители в Запросах';

  @override
  String get settingsAutoDownloadSmallOnly => 'Только небольшие письма';

  @override
  String get settingsAutoDownloadAlways => 'Всегда';

  @override
  String settingsAutoDownloadUpTo(String size) {
    return 'До $size';
  }

  @override
  String signerRequestsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запроса ждут подтверждения',
      many: '$count запросов ждут подтверждения',
      few: '$count запроса ждут подтверждения',
      one: '$count запрос ждёт подтверждения',
    );
    return '$_temp0';
  }

  @override
  String get signerRequestsTitle => 'Ожидание подтверждения';

  @override
  String signerRequestsHint(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'browserExtension': 'Подтвердите в расширении браузера.',
      'signerApp': 'Подтвердите в приложении для подписи.',
      'bunker': 'Подтвердите в удалённом подписанте.',
      'other': 'Подтвердите в вашем подписанте.',
    });
    return '$_temp0';
  }

  @override
  String signerRequestsSign(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подписи',
      many: '$count подписей',
      few: '$count подписи',
      one: '$count подпись',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsEncrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count шифрования',
      many: '$count шифрований',
      few: '$count шифрования',
      one: '$count шифрование',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsDecrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count расшифровки',
      many: '$count расшифровок',
      few: '$count расшифровки',
      one: '$count расшифровка',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsConnect(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запроса на подключение',
      many: '$count запросов на подключение',
      few: '$count запроса на подключение',
      one: '$count запрос на подключение',
    );
    return '$_temp0';
  }

  @override
  String get getTheApp => 'Скачать приложение';

  @override
  String getAppDownloadFor(String platform) {
    return 'Скачать для $platform';
  }

  @override
  String get getAppTitle => 'Nmail на всех ваших устройствах';

  @override
  String get getAppBody =>
      'Войдите в тот же аккаунт, чтобы увидеть всю свою почту.';

  @override
  String get getAppInstallZapstore => 'Установить через Zapstore';

  @override
  String get getAppDownloadApk => 'Скачать APK';

  @override
  String get getAppAllDownloads => 'Все загрузки на GitHub';

  @override
  String get menuAbout => 'О программе Nmail';

  @override
  String get menuHide => 'Скрыть Nmail';

  @override
  String get menuHideOthers => 'Скрыть остальные';

  @override
  String get menuShowAll => 'Показать все';

  @override
  String get menuQuit => 'Завершить Nmail';

  @override
  String get menuEdit => 'Правка';

  @override
  String get menuRedo => 'Повторить';

  @override
  String get menuView => 'Вид';

  @override
  String get menuWindow => 'Окно';

  @override
  String get menuMinimize => 'Свернуть';

  @override
  String get menuZoom => 'Изменить масштаб';

  @override
  String get menuBringAllToFront => 'Все окна на передний план';

  @override
  String get menuHelp => 'Справка';
}
