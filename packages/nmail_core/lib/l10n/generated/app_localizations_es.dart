// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionSave => 'Guardar';

  @override
  String get actionDelete => 'Eliminar';

  @override
  String get actionAdd => 'Añadir';

  @override
  String get actionClear => 'Borrar';

  @override
  String get actionContinue => 'Continuar';

  @override
  String get actionCopy => 'Copiar';

  @override
  String get actionOpen => 'Abrir';

  @override
  String get actionReset => 'Restablecer';

  @override
  String get actionUndo => 'Deshacer';

  @override
  String get actionRemove => 'Quitar';

  @override
  String get actionRename => 'Cambiar nombre';

  @override
  String get actionDiscard => 'Descartar';

  @override
  String get actionKeepEditing => 'Seguir editando';

  @override
  String get actionFinish => 'Finalizar';

  @override
  String get discardChangesTitle => '¿Descartar cambios?';

  @override
  String get discardChangesMessage =>
      'Tienes cambios sin guardar. Salir ahora los descartará.';

  @override
  String get stateLoadingEllipsis => 'Cargando...';

  @override
  String get stateResetting => 'Restableciendo...';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsAppearance => 'Apariencia';

  @override
  String get settingsBackground => 'Fondo';

  @override
  String get settingsDynamicTheme => 'Tema dinámico';

  @override
  String get settingsDynamicThemeSubtitle =>
      'Generar colores a partir de la imagen de fondo';

  @override
  String get settingsThemeColor => 'Color del tema';

  @override
  String get settingsPaletteStyle => 'Estilo de paleta';

  @override
  String settingsPaletteStyleName(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'tonalSpot': 'Tonal',
      'fidelity': 'Fidelidad',
      'monochrome': 'Monocromo',
      'neutral': 'Neutro',
      'vibrant': 'Vibrante',
      'expressive': 'Expresivo',
      'content': 'Contenido',
      'rainbow': 'Arcoíris',
      'fruitSalad': 'Macedonia',
      'other': 'Tonal',
    });
    return '$_temp0';
  }

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Predeterminado del sistema';

  @override
  String get settingsLanguageDialogTitle => 'Elegir un idioma';

  @override
  String get settingsNotifications => 'Notificaciones';

  @override
  String get settingsMessages => 'Mensajes';

  @override
  String get settingsEnableNotifications => 'Activar notificaciones';

  @override
  String get settingsEnableNotificationsSubtitle =>
      'Recibe un aviso cuando llegue un nuevo correo.';

  @override
  String get notificationChannelName => 'Correos';

  @override
  String get notificationChannelDescription => 'Avisos de correos nuevos';

  @override
  String get notificationNewEmail => 'Correo nuevo';

  @override
  String get settingsUnifiedPushDistributorMissingTitle =>
      'Notificaciones push no disponibles';

  @override
  String get settingsUnifiedPushDistributorMissingSubtitle =>
      'Instala un distribuidor UnifiedPush como Sunup para recibir notificaciones en segundo plano.';

  @override
  String get settingsUnifiedPushDistributorInstallSunup => 'Instalar Sunup';

  @override
  String get settingsAlwaysLoadImages => 'Cargar siempre las imágenes';

  @override
  String get settingsAlwaysLoadImagesSubtitle =>
      'Las imágenes se bloquean por defecto por privacidad';

  @override
  String get settingsScreenSecurity => 'Seguridad de pantalla';

  @override
  String get settingsScreenSecuritySubtitle =>
      'Bloquea las capturas de pantalla y oculta el contenido en las apps recientes';

  @override
  String get settingsPreferNostr => 'Recibir por Nostr';

  @override
  String get settingsPreferNostrSubtitle =>
      'Si está desactivado, los correos enviados a tus direcciones NIP-05 van por SMTP';

  @override
  String get settingsPreferNostrSaveFailed =>
      'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String get settingsIdentities => 'Identidades';

  @override
  String get settingsEmailSignatureDefault => 'Enviado con Nmail';

  @override
  String get signaturesTitle => 'Firmas';

  @override
  String get signaturesListHeader => 'Tus firmas';

  @override
  String signaturesEmptyDescription(String text) {
    return 'Hasta que crees una, los correos terminan con \"$text\".';
  }

  @override
  String get signaturesLegacyName => 'Firma';

  @override
  String get signaturesNew => 'Nueva firma';

  @override
  String get signaturesEdit => 'Editar firma';

  @override
  String get signaturesDefaultHeader => 'Predeterminada';

  @override
  String get signaturesDefaultDescription =>
      'Para las direcciones sin elección propia.';

  @override
  String get signatureUseNew => 'Correos nuevos';

  @override
  String get signatureUseReply => 'Respuestas y reenvíos';

  @override
  String get signatureNone => 'Sin firma';

  @override
  String signatureInheritDefault(String name) {
    return 'Predeterminada ($name)';
  }

  @override
  String get signatureName => 'Nombre';

  @override
  String get signatureNameHint => 'Por ejemplo: Trabajo, Personal';

  @override
  String get signatureNameTaken => 'Otra firma tiene este nombre';

  @override
  String get signatureContent => 'Contenido';

  @override
  String get signatureContentHint => 'Tu nombre, cargo, enlaces...';

  @override
  String get signatureAddImage => 'Añadir una imagen';

  @override
  String get signatureImageFailed => 'No se pudo añadir la imagen.';

  @override
  String get signatureSaveFailed => 'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String signatureDeleteTitle(String name) {
    return '¿Eliminar \"$name\"?';
  }

  @override
  String get signatureDeleteMessage =>
      'Las direcciones que la usan enviarán sin firma.';

  @override
  String get composeSignatureImagesFailed =>
      'No se pudieron cargar las imágenes de la firma. El correo se envía sin ellas.';

  @override
  String get settingsDohServer => 'Servidor DNS-over-HTTPS';

  @override
  String get settingsDohServerDescription =>
      'Comprueba si una dirección Nostr también recibe correos.';

  @override
  String get settingsDohServerHelper =>
      'Déjalo vacío para usar el servidor predeterminado.';

  @override
  String get settingsDohServerInvalid => 'Introduce una dirección https://';

  @override
  String get settingsSchedulerDvms => 'Envío programado';

  @override
  String get settingsSchedulerDvmsDescription =>
      'Estos servicios envían tus correos a la hora elegida. Basta con que uno esté en línea.';

  @override
  String get settingsSchedulerDvmAdd => 'Añadir un servicio';

  @override
  String get settingsSchedulerDvmDefault => 'Servicio predeterminado';

  @override
  String get settingsSchedulerDvmSilent => 'No responde';

  @override
  String get settingsSchedulerDvmHelper =>
      'Introduce un npub, o un nprofile para indicar también sus relays.';

  @override
  String get settingsSchedulerDvmInvalid => 'Introduce un npub o un nprofile';

  @override
  String get settingsSchedulerDvmSaveFailed =>
      'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String get settingsHosting => 'Alojamiento';

  @override
  String get settingsDebugTools => 'Herramientas de depuración';

  @override
  String get aboutDebugToolsUnlocked =>
      'Las herramientas de depuración ya están disponibles en Ajustes';

  @override
  String get settingsCopySyncCode => 'Copiar código de sincronización';

  @override
  String get settingsSyncCodeCopied => 'Código de sincronización copiado';

  @override
  String get settingsSyncCodeAuthReason =>
      'Cualquiera con tu código de sincronización puede acceder a tu cuenta.';

  @override
  String get settingsSyncCodeAuthMacosReason =>
      'copiar tu código de sincronización';

  @override
  String get deviceAuthTitle => 'Confirma que eres tú';

  @override
  String get settingsLogOut => 'Cerrar sesión';

  @override
  String get actionLogOut => 'Cerrar sesión';

  @override
  String get logoutDialogTitle => '¿Cerrar sesión en esta cuenta?';

  @override
  String get logoutDialogMessage =>
      'Esta cuenta y sus datos locales se eliminan de este dispositivo. Tus mensajes permanecen en tus relays y vuelven cuando inicies sesión de nuevo.';

  @override
  String get settingsResetApplication => 'Restablecer la aplicación';

  @override
  String get settingsResetConfirmMessage =>
      'Esto eliminará todos los datos locales, incluidos ajustes e imágenes de fondo, y cerrará la sesión.\n\nEsta acción no se puede deshacer.';

  @override
  String get settingsResetApplicationFailed =>
      'No se pudo restablecer la aplicación';

  @override
  String get settingsDeleteAccount => 'Eliminar cuenta';

  @override
  String get settingsDeleteAccountTitle => '¿Eliminar esta cuenta?';

  @override
  String get settingsDeleteAccountMessage =>
      'Se pide a tus relays que borren tus mensajes y tu perfil, y la cuenta se elimina de este dispositivo.';

  @override
  String get settingsDeleteAccountWarning =>
      'Esta acción no se puede deshacer. Nada de lo que se borre podrá recuperarse.';

  @override
  String get settingsDeleteAccountConfirmWord => 'ELIMINAR';

  @override
  String settingsDeleteAccountConfirmLabel(String word) {
    return 'Escribe $word para confirmar';
  }

  @override
  String get settingsDeleteAccountSignFailed =>
      'La solicitud no se firmó. No se ha eliminado nada.';

  @override
  String get accountDeletedTitle => 'Cuenta eliminada de este dispositivo';

  @override
  String accountDeletedRelayCount(int erased, int total) {
    return '$erased de $total relays borraron tus datos';
  }

  @override
  String get accountDeletedRelayErased => 'Borrado';

  @override
  String get accountDeletedRelayNotErased => 'Sin borrar';

  @override
  String get accountDeletedRelayPending => 'Enviando';

  @override
  String get accountDeletedPendingNote =>
      'Los relays restantes se contactarán de nuevo la próxima vez que abras la app.';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String get settingsDeveloper => 'Desarrollador';

  @override
  String get settingsLicense => 'Licencia';

  @override
  String get settingsSourceCode => 'Código fuente';

  @override
  String get settingsSourceCodeSubtitle => 'Ver en GitHub';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidad';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Detalles de privacidad para Apple App Store';

  @override
  String get settingsEarlyAccess => 'Acceso anticipado';

  @override
  String get settingsEarlyAccessMessage =>
      'Nmail y el protocolo en el que se basa son aún muy jóvenes. Todo está hecho para funcionar lo mejor posible, pero pueden surgir errores y algunas cosas pueden parecer lentas o incompletas. Gracias por ser de los primeros usuarios.';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsCommunityThemes => 'Temas de la comunidad';

  @override
  String get communityThemesFilterAll => 'Todos';

  @override
  String get communityThemesSearchHint => 'Buscar temas';

  @override
  String get communityThemesWithImage => 'Con imagen';

  @override
  String get communityThemesWithoutImage => 'Sin imagen';

  @override
  String get communityThemesEmpty => 'No se encontraron temas';

  @override
  String get communityThemesRetry => 'Reintentar';

  @override
  String get communityThemesImageError =>
      'No se pudo descargar la imagen de fondo de este tema';

  @override
  String get communityThemesAllColors => 'Todos los colores';

  @override
  String get communityThemesNoMatch => 'Ningún tema coincide con estos filtros';

  @override
  String get communityThemesSensitive => 'Contenido sensible';

  @override
  String get communityThemesUnfollowedImage =>
      'Imagen de alguien a quien no sigues';

  @override
  String get communityThemesUnfollowedNotice =>
      'Las imágenes de las personas a las que no sigues están ocultas.';

  @override
  String get communityThemesShowAll => 'Mostrar todo';

  @override
  String get communityThemesShowImage => 'Mostrar imagen';

  @override
  String get communityThemesUnfollowedShownNotice =>
      'Las imágenes de las personas a las que no sigues están visibles.';

  @override
  String get communityThemesHideAll => 'Ocultar todo';

  @override
  String get communityThemesHideImage => 'Ocultar imagen';

  @override
  String get communityThemesShow => 'Mostrar';

  @override
  String get communityThemesShare => 'Compartir mi tema';

  @override
  String get communityThemesShareName => 'Nombre del tema';

  @override
  String get communityThemesSharePublic =>
      'Todos podrán ver y aplicar este tema.';

  @override
  String get communityThemesSharePublicWithImage =>
      'Todos podrán ver y aplicar este tema, incluida la imagen de fondo.';

  @override
  String get communityThemesShareNsfw => 'Contenido NSFW';

  @override
  String get communityThemesShareAction => 'Compartir';

  @override
  String get communityThemesShareError => 'No se pudo compartir tu tema';

  @override
  String communityThemesShareCopy(String title) {
    return 'Tu apariencia ya es el tema publicado \"$title\". Cámbiala para compartir un tema nuevo.';
  }

  @override
  String get communityThemesShareCopyUnnamed =>
      'Tu apariencia ya es un tema publicado. Cámbiala para compartir un tema nuevo.';

  @override
  String get communityThemeApply => 'Aplicar';

  @override
  String get communityThemeCurrent => 'Tema actual';

  @override
  String get communityThemeCopyLink => 'Copiar enlace';

  @override
  String communityThemeByAuthor(String name) {
    return 'Por $name';
  }

  @override
  String get communityThemeNotFound => 'Tema no encontrado';

  @override
  String get communityThemeMuteAuthor => 'Silenciar al autor';

  @override
  String communityThemeMuteTitle(String name) {
    return '¿Silenciar a $name?';
  }

  @override
  String get communityThemeMuteMessage => 'Ya no verás sus temas.';

  @override
  String get communityThemeMuteAction => 'Silenciar';

  @override
  String get communityThemeMuteError => 'No se pudo silenciar a este autor';

  @override
  String get communityThemeReport => 'Denunciar el tema';

  @override
  String get communityThemeReportTitle => 'Denunciar este tema';

  @override
  String get communityThemeReportNudity => 'Desnudos o contenido sexual';

  @override
  String get communityThemeReportProfanity => 'Contenido ofensivo o de odio';

  @override
  String get communityThemeReportIllegal => 'Contenido ilegal';

  @override
  String get communityThemeReportSpam => 'Spam';

  @override
  String get communityThemeReportOther => 'Otro';

  @override
  String get communityThemeReportAuthor => 'Denunciar también al autor';

  @override
  String get communityThemeReportAuthorHint =>
      'Afecta a todo su contenido, no solo a sus temas.';

  @override
  String get communityThemeReportPublic => 'Todos podrán ver tu denuncia.';

  @override
  String get communityThemeReportAction => 'Denunciar';

  @override
  String get communityThemeReportError => 'No se pudo enviar la denuncia';

  @override
  String get settingsBackgroundDefaultLabel => 'Color del sistema';

  @override
  String get settingsBackgroundSelectLabel => 'Seleccionar imagen de fondo';

  @override
  String get settingsBackgroundDeleteLabel => 'Eliminar imagen de fondo';

  @override
  String get settingsBackgroundAddLabel => 'Añadir imagen de fondo';

  @override
  String get settingsBackgroundDeleteTitle => 'Eliminar fondo';

  @override
  String get settingsBackgroundDeleteMessage =>
      '¿Quitar esta imagen de tus fondos guardados?';

  @override
  String get settingsBackgroundDeleteFailed => 'Error al eliminar la imagen';

  @override
  String get settingsBackgroundDialogTitle => 'Fondo';

  @override
  String get settingsBackgroundSelectFile => 'Seleccionar archivo';

  @override
  String get settingsBackgroundPasteUrl => 'Pegar URL';

  @override
  String get settingsBackgroundUrlTitle => 'URL del fondo';

  @override
  String get settingsBackgroundUrlHint => 'https://ejemplo.com/imagen.jpg';

  @override
  String get settingsBackgroundCopyFailed => 'Error al copiar la imagen';

  @override
  String get settingsBackgroundUrlError =>
      'Imagen inaccesible (error de CORS o red)';

  @override
  String get settingsBackgroundDownloadFailed => 'Error al descargar la imagen';

  @override
  String get hostingRecommended => 'Recomendados:';

  @override
  String hostingWillBeAddedAs(String url) {
    return 'Se añadirá como: $url';
  }

  @override
  String get relayAddTitle => 'Añadir relay';

  @override
  String get relayUrlLabel => 'URL del relay';

  @override
  String get relayUrlHint => 'wss://relay.ejemplo.com';

  @override
  String get relayInvalidUrl => 'URL de relay no válida';

  @override
  String get relayDirection => 'Dirección';

  @override
  String get relayReadWrite => 'Lectura y escritura';

  @override
  String get relayRead => 'Lectura';

  @override
  String get relayWrite => 'Escritura';

  @override
  String get relayReadWriteDescription => 'Ambas a la vez';

  @override
  String get relayReadDescription => 'Recibe lo que va dirigido a ti';

  @override
  String get relayWriteDescription => 'Publica desde tu cuenta';

  @override
  String get relayMarkerReadWrite => 'lectura/escritura';

  @override
  String get relayMarkerRead => 'lectura';

  @override
  String get relayMarkerWrite => 'escritura';

  @override
  String get relayInboxOutboxTitle => 'Relays de entrada y salida';

  @override
  String get relayInboxOutboxDescription =>
      'Relays en los que tu cuenta publica y lee.';

  @override
  String get relayAdd => 'Añadir relay';

  @override
  String get relayRemoveTooltip => 'Quitar relay';

  @override
  String get relayKeepOneTooltip =>
      'Tu lista de relés necesita al menos un relé';

  @override
  String get relayInboxOutboxEmpty =>
      'No hay relays de entrada/salida configurados';

  @override
  String get dmRelayAddTitle => 'Añadir relay DM';

  @override
  String get dmRelaySectionTitle => 'Relays DM';

  @override
  String get dmRelayDescription => 'Relays que reciben tus mensajes cifrados.';

  @override
  String get dmRelayAdd => 'Añadir relay DM';

  @override
  String get dmRelayEmpty => 'No hay relays DM configurados';

  @override
  String get privateRelayAddTitle => 'Añadir relay privado';

  @override
  String get privateRelaySectionTitle => 'Relays privados';

  @override
  String get privateRelayDescription =>
      'Relays que guardan tus datos privados, como los borradores.';

  @override
  String get privateRelayAdd => 'Añadir relay privado';

  @override
  String get privateRelayEmpty => 'No hay relays privados configurados';

  @override
  String get privateRelayLoadFailed =>
      'No se pudieron leer tus relays privados. Vuelve a abrir esta página para intentarlo de nuevo.';

  @override
  String get bridgeAddTitle => 'Añadir bridge';

  @override
  String get bridgeDomainLabel => 'Dominio del bridge';

  @override
  String get bridgeDomainHint => 'bridge.ejemplo.com';

  @override
  String get bridgeInvalidDomain => 'Dominio no válido';

  @override
  String get bridgeSectionTitle => 'Bridges';

  @override
  String get bridgeDescription =>
      'Dominios que te dan una dirección de correo estándar.';

  @override
  String get bridgeAdd => 'Añadir bridge';

  @override
  String get bridgeEmpty => 'No hay bridges configurados';

  @override
  String get bridgeDefault => 'Bridge predeterminado';

  @override
  String get blossomAddTitle => 'Añadir servidor Blossom';

  @override
  String get blossomServerUrlLabel => 'URL del servidor';

  @override
  String get blossomServerUrlHint => 'https://blossom.ejemplo.com';

  @override
  String get blossomInvalidUrl => 'URL de servidor no válida';

  @override
  String get blossomSectionTitle => 'Alojamiento de archivos';

  @override
  String get blossomDescription =>
      'Servidores que guardan tus adjuntos e imágenes.';

  @override
  String get blossomAdd => 'Añadir servidor';

  @override
  String get blossomRemoveTooltip => 'Quitar servidor';

  @override
  String get blossomEmpty => 'No hay servidores Blossom configurados';

  @override
  String get blossomInboxSectionTitle => 'Servidores de entrada';

  @override
  String get blossomInboxDescription =>
      'Servidores que reciben los correos grandes que te envían.';

  @override
  String get blossomInboxEmpty =>
      'No hay servidores de entrada, los remitentes usan tu alojamiento de archivos';

  @override
  String get connectivitySectionTitle => 'Conexión en tiempo real';

  @override
  String connectivityConnectedCount(int connected, int total) {
    return '$connected de $total relays conectados';
  }

  @override
  String get connectivityConnected => 'Conectado';

  @override
  String get connectivityDisconnected => 'Sin conexión';

  @override
  String get connectivityDeviceOffline => 'Sin conexión de red';

  @override
  String get syncStatusSectionTitle => 'Estado de sincronización';

  @override
  String get syncStatusEmpty => 'No hay datos de sincronización';

  @override
  String get syncStatusResync => 'Resincronizar';

  @override
  String get syncStatusResyncSubtitle =>
      'Si tu bandeja de entrada parece incompleta, vuelve a descargarlo todo desde tus relays.';

  @override
  String get syncStatusBeginningOfTime => 'Inicio de los tiempos';

  @override
  String get identitiesTitle => 'Identidades';

  @override
  String get identitiesEmptyTitle => 'Aún no hay identidades';

  @override
  String get identitiesEmptyMessage =>
      'Crea una para enviar correos desde una dirección personalizada.';

  @override
  String get identitiesCreate => 'Crear identidad';

  @override
  String get accountsTitle => 'Cuentas';

  @override
  String get accountsRemove => 'Eliminar cuenta';

  @override
  String get accountsRemoveTitle => '¿Eliminar esta cuenta?';

  @override
  String accountsRemoveMessage(String name) {
    return '$name se eliminará de este dispositivo y sus datos locales se borrarán: correos, contactos y ajustes. No se elimina nada de los relays.';
  }

  @override
  String get accountsRemoveKeyWarning =>
      'Guarda primero el código de sincronización de esta cuenta. Sin él no podrás volver a iniciar sesión.';

  @override
  String get accountsRemoveLastWarning =>
      'Es tu última cuenta, así que se cerrará tu sesión.';

  @override
  String get accountsRemoveFailed => 'No se pudo eliminar esta cuenta';

  @override
  String get accountSignerPrivateKey => 'Código de sincronización';

  @override
  String get accountSignerExtension => 'Extensión del navegador';

  @override
  String get accountSignerApp => 'App de firma';

  @override
  String get accountSignerBunker => 'Firmante remoto';

  @override
  String get accountSignerExternal => 'Firmante externo';

  @override
  String get debugToolsEmailTesting => 'Pruebas de correo';

  @override
  String get debugToolsCreateOldTrashed =>
      'Crear correo antiguo en la papelera';

  @override
  String get debugToolsCreateOldTrashedDescription =>
      'Crea un correo de prueba en la papelera con 31 días de antigüedad. Úsalo para probar la función \"Eliminar correos antiguos\".';

  @override
  String get debugToolsTriggerNotification => 'Activar notificación de prueba';

  @override
  String get debugToolsTriggerNotificationDescription =>
      'Muestra una notificación local como si hubiera llegado un correo nuevo, para probar la visualización de la notificación y el manejo del toque.';

  @override
  String get debugToolsSync => 'Sincronización';

  @override
  String get debugToolsClearSyncCoverage =>
      'Borrar la cobertura de sincronización';

  @override
  String get debugToolsClearSyncCoverageDescription =>
      'Olvida qué periodos ya se obtuvieron de cada relay, para que el motor de sincronización vuelva a obtener todo el historial. No se elimina ningún mensaje.';

  @override
  String get debugToolsHide => 'Ocultar las herramientas de depuración';

  @override
  String get debugToolsHideDescription =>
      'Quita las herramientas de depuración de Ajustes. Para volver a mostrarlas, toca 7 veces el recuadro de Nmail en \"Acerca de\".';

  @override
  String get debugNotificationPermissionDenied =>
      'Permiso de notificaciones denegado.';

  @override
  String get folderInbox => 'Bandeja de entrada';

  @override
  String get folderSent => 'Enviados';

  @override
  String get folderTrash => 'Papelera';

  @override
  String get folderArchive => 'Archivados';

  @override
  String get folderRequests => 'Solicitudes';

  @override
  String get folderSpam => 'Spam';

  @override
  String get folderScheduled => 'Programados';

  @override
  String get folderDrafts => 'Borradores';

  @override
  String get inboxEmptyInbox => 'Aún no hay correos';

  @override
  String get inboxEmptySent => 'No hay correos enviados';

  @override
  String get inboxEmptyTrash => 'La papelera está vacía';

  @override
  String get inboxEmptyArchive => 'No hay correos archivados';

  @override
  String get inboxEmptyRequests => 'No hay solicitudes';

  @override
  String get inboxEmptyRequestsHint =>
      'Los correos de remitentes nuevos llegan aquí. Acepta a un remitente para recibir sus correos en la bandeja de entrada.';

  @override
  String get inboxEmptySpam => 'No hay spam';

  @override
  String get inboxSyncFromRelays => 'Actualizar';

  @override
  String get inboxSearch => 'Buscar';

  @override
  String get inboxSync => 'Actualizar';

  @override
  String get inboxMenu => 'Menú';

  @override
  String get inboxClearSelection => 'Borrar selección';

  @override
  String inboxSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seleccionados',
      one: '$count seleccionado',
    );
    return '$_temp0';
  }

  @override
  String get inboxCopyNpub => 'Copiar npub';

  @override
  String get inboxCopyEmail => 'Copiar dirección de correo';

  @override
  String get inboxAddAccount => 'Añadir cuenta';

  @override
  String get inboxLogout => 'Cerrar sesión';

  @override
  String get inboxAccount => 'Cuenta';

  @override
  String get inboxCompose => 'Redactar';

  @override
  String get inboxEditProfile => 'Editar perfil';

  @override
  String get inboxSettings => 'Ajustes';

  @override
  String get inboxDeleteOldEmailsTitle => 'Eliminar correos antiguos';

  @override
  String inboxDeleteOldEmailsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count correos',
      one: '$count correo',
    );
    return 'Esto eliminará permanentemente $_temp0 con más de 30 días.\n\nEsta acción no se puede deshacer.';
  }

  @override
  String get inboxDeleteFailed => 'Error al eliminar';

  @override
  String inboxDeleteFailedDescription(String error) {
    return 'Error al eliminar correos: $error';
  }

  @override
  String inboxTrashCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count correos en la papelera',
      one: '$count correo en la papelera',
    );
    return '$_temp0';
  }

  @override
  String get inboxDeleteOlderThan30Days => 'Eliminar los de más de 30 días';

  @override
  String get inboxEmptyTrashAction => 'Vaciar papelera';

  @override
  String get inboxEmptyTrashTitle => '¿Vaciar papelera?';

  @override
  String inboxEmptyTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'los $count correos',
      one: '$count correo',
    );
    return 'Esto eliminará permanentemente $_temp0 de la papelera.\n\nEsta acción no se puede deshacer.';
  }

  @override
  String inboxSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count correos en spam',
      one: '$count correo en spam',
    );
    return '$_temp0';
  }

  @override
  String get inboxEmptySpamAction => 'Vaciar spam';

  @override
  String get inboxEmptySpamTitle => '¿Vaciar spam?';

  @override
  String inboxEmptySpamMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'los $count correos',
      one: '$count correo',
    );
    return 'Esto eliminará permanentemente $_temp0 de spam.\n\nEsta acción no se puede deshacer.';
  }

  @override
  String inboxDeleteSelectedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count correos',
      one: '$count correo',
    );
    return 'Esto eliminará permanentemente $_temp0.\n\nEsta acción no se puede deshacer.';
  }

  @override
  String get inboxSearchHint => 'Buscar en todos los correos';

  @override
  String get inboxCloseSearch => 'Cerrar búsqueda';

  @override
  String get inboxShowReadingPane => 'Mostrar panel de lectura';

  @override
  String get inboxHideReadingPane => 'Ocultar panel de lectura';

  @override
  String get inboxReadingPaneEmpty => 'Selecciona un correo';

  @override
  String get inboxSelectAll => 'Seleccionar todo';

  @override
  String get inboxMoreActions => 'Más acciones';

  @override
  String get emailReply => 'Responder';

  @override
  String get emailForward => 'Reenviar';

  @override
  String get emailArchive => 'Archivar';

  @override
  String get emailUnarchive => 'Desarchivar';

  @override
  String get emailMarkAsRead => 'Marcar como leído';

  @override
  String get emailMarkAsUnread => 'Marcar como no leído';

  @override
  String get emailMoveToTrash => 'Mover a la papelera';

  @override
  String get emailRestore => 'Restaurar';

  @override
  String get emailDeletePermanently => 'Eliminar permanentemente';

  @override
  String get emailNoSubject => '(Sin asunto)';

  @override
  String emailExtraRecipients(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count destinatarios más',
      one: '$count destinatario más',
    );
    return '$_temp0';
  }

  @override
  String get emailUnread => 'No leído';

  @override
  String emailAttachmentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count adjuntos',
      one: '$count adjunto',
    );
    return '$_temp0';
  }

  @override
  String get emailSelectRow => 'Seleccionar';

  @override
  String get emailNotFound => 'Correo no encontrado';

  @override
  String get emailPrevious => 'Correo anterior';

  @override
  String get emailNext => 'Correo siguiente';

  @override
  String emailSenderNpub(String npub) {
    return 'npub del remitente: $npub';
  }

  @override
  String get emailDeletePermanentlyTitle => '¿Eliminar permanentemente?';

  @override
  String get emailDeletePermanentlyMessage =>
      'Esta acción no se puede deshacer.';

  @override
  String get emailDefaultFilename => 'email';

  @override
  String get emailAttachmentDefaultFilename => 'adjunto';

  @override
  String emailSaved(String path) {
    return 'Correo guardado: $path';
  }

  @override
  String emailSaveFailed(String error) {
    return 'Error al guardar el correo: $error';
  }

  @override
  String get emailRawContentUnavailable =>
      'No se pudo cargar el contenido del correo';

  @override
  String get emailRepostFailedEvent =>
      'Error al obtener el evento para republicar';

  @override
  String get emailRepostSuccess => 'Correo republicado con éxito';

  @override
  String emailRepostFailed(String error) {
    return 'Error al republicar el correo: $error';
  }

  @override
  String get emailAttachmentLoadFailed => 'Error al cargar el adjunto';

  @override
  String get emailFileSaved => 'Adjunto guardado en Descargas';

  @override
  String emailFileSaveFailed(String error) {
    return 'Error al guardar el archivo: $error';
  }

  @override
  String get emailShare => 'Compartir';

  @override
  String emailFileShareFailed(String error) {
    return 'Error al compartir el archivo: $error';
  }

  @override
  String emailDownloadedAllSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos descargados con éxito',
      one: '$count archivo descargado con éxito',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedAllFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Error al descargar $count archivos',
      one: 'Error al descargar $count archivo',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedMixed(int success, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      success,
      locale: localeName,
      other: '$success archivos descargados',
      one: '$success archivo descargado',
    );
    return '$_temp0, $failed con error';
  }

  @override
  String get emailDownload => 'Descargar';

  @override
  String get emailImageLoadFailed => 'Error al cargar la imagen';

  @override
  String get emailCopyImage => 'Copiar imagen';

  @override
  String get emailCopyImageFailed => 'Error al copiar la imagen';

  @override
  String get emailPdfLoadFailed => 'Error al cargar el PDF';

  @override
  String get emailActionReply => 'Responder';

  @override
  String get emailActionReplyAll => 'Responder a todos';

  @override
  String get emailActionForward => 'Reenviar';

  @override
  String get emailActionArchive => 'Archivar';

  @override
  String get emailActionUnarchive => 'Desarchivar';

  @override
  String get emailActionMarkRead => 'Marcar leído';

  @override
  String get emailActionMarkUnread => 'Marcar no leído';

  @override
  String get emailActionNip59 => 'Eventos NIP-59';

  @override
  String get emailActionRepost => 'Republicar';

  @override
  String get emailActionDownload => 'Descargar correo';

  @override
  String get emailActionViewSource => 'Mostrar fuente';

  @override
  String get emailMoreActions => 'Más acciones';

  @override
  String get emailMoreOptions => 'Más opciones';

  @override
  String get emailShowRecipients => 'Mostrar destinatarios';

  @override
  String get emailImagesHidden => 'Imágenes ocultas por privacidad';

  @override
  String get emailLoadImages => 'Cargar imágenes';

  @override
  String get emailRecipientTo => 'Para';

  @override
  String get emailRecipientCc => 'Cc';

  @override
  String get emailRecipientBcc => 'Cco';

  @override
  String get emailAttachmentsTitle => 'Adjuntos';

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
  String get emailDownloadAll => 'Descargar todo';

  @override
  String get emailDeliverySending => 'Enviando';

  @override
  String get emailDeliveryWaitingForNetwork => 'Esperando conexión de red';

  @override
  String emailDeliveryNotDeliveredTo(String names) {
    return 'No entregado a $names';
  }

  @override
  String get emailDeliveryDetails => 'Detalles';

  @override
  String get emailDeliveryRetry => 'Reintentar';

  @override
  String get emailDeliveryTitle => 'Estado del envío';

  @override
  String get emailDeliveryDelivered => 'Entregado';

  @override
  String get emailDeliveryNotDelivered => 'No entregado';

  @override
  String get emailDeliveryHandedToBridge => 'Entregado al puente';

  @override
  String get emailDeliveryAccepted => 'Aceptado';

  @override
  String get emailDeliveryWaiting => 'En espera';

  @override
  String get emailDeliveryRefused => 'Rechazado';

  @override
  String get emailDeliveryBlob => 'Contenido cifrado';

  @override
  String get emailDeliverySelfCopy => 'Tu copia, para tus otros dispositivos';

  @override
  String get emailDeliveryNoRelayList =>
      'Sin lista de relés para recibir correos';

  @override
  String get emailNip59Dismiss => 'Cerrar';

  @override
  String get emailNip59Title => 'Eventos NIP-59';

  @override
  String get emailNip59GiftWrap => 'Gift Wrap';

  @override
  String get emailNip59Seal => 'Seal';

  @override
  String get emailNip59Rumor => 'Rumor';

  @override
  String get emailNip59CopyJson => 'Copiar JSON';

  @override
  String emailNip59Kind(int kind) {
    return 'Kind $kind';
  }

  @override
  String get emailNip59NotAvailable => 'No disponible';

  @override
  String get authHeaderTitle => 'Iniciar sesión en Nmail';

  @override
  String get authSyncCodeLabel => 'Código de sincronización';

  @override
  String get authInvalidSyncCode => 'Código de sincronización no válido';

  @override
  String get authShowSyncCode => 'Mostrar código de sincronización';

  @override
  String get authHideSyncCode => 'Ocultar código de sincronización';

  @override
  String get authLogIn => 'Iniciar sesión';

  @override
  String get authPasswordLabel => 'Contraseña';

  @override
  String get authWrongPassword => 'Contraseña incorrecta';

  @override
  String get authBunkerConnectionFailed => 'No se pudo conectar con el bunker';

  @override
  String get authBunkerApprovalRequired =>
      'Aprueba este inicio de sesión en tu bunker';

  @override
  String get authBunkerOpenApproval => 'Abrir';

  @override
  String get authCreateAccount => 'Crear una cuenta';

  @override
  String get authMoreOptions => 'Más opciones';

  @override
  String get authLogInWithExtension =>
      'Iniciar sesión con una extensión del navegador';

  @override
  String get authInstallExtension => 'Instalar una extensión del navegador';

  @override
  String get authLogInWithSignerApp => 'Iniciar sesión con una app de firma';

  @override
  String get authLogInWithNostrConnect => 'Iniciar sesión con Nostr Connect';

  @override
  String get authNostrConnectTitle => 'Escanea con tu app de firma';

  @override
  String get authNostrConnectHint =>
      'Escanea este código con tu app de firma Nostr, o copia el enlace y pégalo en ella.';

  @override
  String get authNostrConnectFailed =>
      'No se pudo conectar con tu app de firma. Cierra esta ventana e inténtalo de nuevo.';

  @override
  String get authCopyLink => 'Copiar enlace';

  @override
  String get authRegisterPrompt => '¿Qué deben ver los demás?';

  @override
  String get authDisplayNameLabel => 'Nombre para mostrar';

  @override
  String get authDisplayNameHint => 'ej. Alicia';

  @override
  String get authDisplayNamePublicHelper =>
      'Cualquiera puede ver este nombre, no solo las personas a las que escribes.';

  @override
  String get authShareLanguage => 'Mostrar mi idioma públicamente';

  @override
  String authShareLanguageBenefit(String language) {
    return '$language. Quienes te escriban sabrán qué idioma usar.';
  }

  @override
  String get authBackToLogin => 'Volver a iniciar sesión';

  @override
  String get authUnableRetrieveCode =>
      'No se pudo recuperar el código de sincronización';

  @override
  String get authYourSyncCode => 'Tu código de sincronización';

  @override
  String get authSyncCodeIntro =>
      'Este código es la clave de tu cuenta. Te da control total y te permite:';

  @override
  String get authSyncCodeFeatureRestore =>
      'Restaurar tu cuenta en cualquier dispositivo';

  @override
  String get authSyncCodeFeatureLogin =>
      'Iniciar sesión en otras aplicaciones Nostr';

  @override
  String get authSyncCodeWarning =>
      'Nunca compartas este código con nadie. Guárdalo en un lugar seguro. Siempre podrás encontrarlo después en Ajustes.';

  @override
  String get authCopied => '¡Copiado!';

  @override
  String get authCopySyncCode => 'Copiar código de sincronización';

  @override
  String get authContinueToInbox => 'Ir a la bandeja de entrada';

  @override
  String get composeTitle => 'Mensaje nuevo';

  @override
  String get composeTo => 'Para';

  @override
  String get composeAddMore => 'Añadir más';

  @override
  String get composeHideExpanded => 'Ocultar Cc/Cco/De';

  @override
  String get composeShowExpanded => 'Mostrar Cc/Cco/De';

  @override
  String get composeExpandedFieldsButtonLabel => 'Cc, De';

  @override
  String get composeCc => 'Cc';

  @override
  String get composeBcc => 'Cco';

  @override
  String composeRecipientSendViaSmtp(String address) {
    return 'Enviar por SMTP a $address';
  }

  @override
  String get composeRecipientSendViaNostr => 'Enviar por Nostr';

  @override
  String composeRecipientMoveTo(String field) {
    return 'Mover a $field';
  }

  @override
  String get composeRecipientEdit => 'Editar';

  @override
  String composeRecipientNostrNotFound(String address) {
    return 'No se encontró ninguna clave Nostr para $address';
  }

  @override
  String composeRecipientNostrUnreachable(String domain) {
    return '$domain no respondió';
  }

  @override
  String get composeSubject => 'Asunto';

  @override
  String get composeAttachFile => 'Adjuntar archivo';

  @override
  String get composePlaceholder => 'Redacta tu correo';

  @override
  String get composeFrom => 'De';

  @override
  String get composeSendAs => 'Enviar como';

  @override
  String get composeFromNostrOnly => 'Solo Nostr';

  @override
  String get composeCreateNewIdentity => 'Crear nueva identidad';

  @override
  String get composeRemoveAttachment => 'Quitar adjunto';

  @override
  String get composeRenameAttachment => 'Cambiar nombre del adjunto';

  @override
  String get composeAttachmentFilename => 'Nombre del archivo';

  @override
  String get composeSend => 'Enviar';

  @override
  String get composeMoreSendOptions => 'Más opciones de envío';

  @override
  String get composeSendAsDeniable => 'Enviar como privado negable';

  @override
  String get composeSendAsSigned => 'Enviar como privado firmado';

  @override
  String get composeSendAsPublic => 'Enviar como público';

  @override
  String get composeScheduleAsDeniable => 'Programar como privado negable';

  @override
  String get composeScheduleAsSigned => 'Programar como privado firmado';

  @override
  String get composeScheduleAsPublic => 'Programar como público';

  @override
  String get composeModePrivateDeniableDescription =>
      'Correo cifrado. Sin firma, así que es negable si es necesario.';

  @override
  String get composeModePrivateSignedDescription =>
      'Correo cifrado. La firma demuestra que eres el autor.';

  @override
  String get composeModePublicDescription =>
      'Evento público que cualquiera puede leer. Sin cifrado.';

  @override
  String get composePublicSendTitle => '¿Hacer público este mensaje?';

  @override
  String get composePublicSendMessage =>
      'No se cifrará. Cualquiera podrá leerlo, no solo sus destinatarios.';

  @override
  String get composeResolvingNip05 => 'Resolviendo NIP-05...';

  @override
  String get contactSourceAddressBook => 'Libreta de direcciones';

  @override
  String get contactSourceEmailHistory => 'Historial de correos';

  @override
  String get contactSourceFollowing => 'Siguiendo';

  @override
  String get contactSourceCachedProfile => 'Perfil en caché';

  @override
  String get contactSourceNip05Verified => 'Verificado NIP-05';

  @override
  String get contactsTitle => 'Contactos';

  @override
  String get contactsAdd => 'Añadir contacto';

  @override
  String get contactsAddButton => 'Añadir';

  @override
  String get contactsAddToContacts => 'Añadir a contactos';

  @override
  String get personCardCompose => 'Escribir un correo';

  @override
  String get personCardViewContact => 'Ver contacto';

  @override
  String get personCardCopyEmail => 'Copiar dirección de correo';

  @override
  String personCardViaBridge(String bridge) {
    return 'Vía $bridge';
  }

  @override
  String get contactsSync => 'Sincronizar contactos';

  @override
  String get contactsRetry => 'Reintentar actualizaciones pendientes';

  @override
  String get contactsSearchHint => 'Buscar contactos';

  @override
  String get contactsEmpty => 'Aún no hay contactos';

  @override
  String get contactsSearchEmpty => 'No hay contactos coincidentes';

  @override
  String get contactsSelectPrompt => 'Selecciona un contacto';

  @override
  String get contactsCreateTitle => 'Nuevo contacto';

  @override
  String get contactsEditTitle => 'Editar contacto';

  @override
  String get contactsNameLabel => 'Nombre';

  @override
  String get contactsEmailsLabel => 'Direcciones de correo';

  @override
  String get contactsAddEmailHint => 'Añadir dirección de correo';

  @override
  String get contactsPhonesLabel => 'Números de teléfono';

  @override
  String get contactsAddPhoneHint => 'Añadir número de teléfono';

  @override
  String get contactsMoreFields => 'Más campos';

  @override
  String get contactsOrganizationLabel => 'Empresa';

  @override
  String get contactsJobTitleLabel => 'Cargo';

  @override
  String get contactsBirthdayLabel => 'Cumpleaños';

  @override
  String get contactsBirthdayAdd => 'Añadir cumpleaños';

  @override
  String get contactsBirthdayDayLabel => 'Día';

  @override
  String get contactsBirthdayMonthLabel => 'Mes';

  @override
  String get contactsBirthdayYearLabel => 'Año';

  @override
  String get contactsNostrLabel => 'Identidades Nostr';

  @override
  String get contactsAddNostrHint =>
      'Añadir npub, nprofile, clave pública hex o NIP-05';

  @override
  String get contactsNoteLabel => 'Notas';

  @override
  String get contactsCancel => 'Cancelar';

  @override
  String get contactsSave => 'Guardar';

  @override
  String get contactsNameRequired => 'El nombre es obligatorio';

  @override
  String contactsInvalidEmail(String value) {
    return 'Dirección de correo no válida: $value';
  }

  @override
  String contactsInvalidPhone(String value) {
    return 'Número de teléfono no válido: $value';
  }

  @override
  String contactsInvalidNostrIdentifier(String value) {
    return 'Identidad Nostr no válida: $value';
  }

  @override
  String get contactsEdit => 'Editar contacto';

  @override
  String get contactsCopyVCard => 'Copiar vCard';

  @override
  String get contactsVCardCopied => 'vCard copiada';

  @override
  String get contactsDelete => 'Eliminar';

  @override
  String get contactsDeleteTitle => '¿Eliminar contacto?';

  @override
  String get contactsDeleteBody =>
      'Esto elimina el contacto de tu libreta de direcciones privada.';

  @override
  String get contactsEmailsTitle => 'Correo';

  @override
  String get contactsPhonesTitle => 'Teléfono';

  @override
  String get contactsBirthdayTitle => 'Cumpleaños';

  @override
  String get contactsNostrTitle => 'Nostr';

  @override
  String get contactsNoteTitle => 'Notas';

  @override
  String get contactsCall => 'Llamar';

  @override
  String get contactsSendSms => 'Enviar SMS';

  @override
  String get contactsImport => 'Importar contactos';

  @override
  String get contactsExport => 'Exportar contactos';

  @override
  String get contactsExportEmpty => 'No hay contactos para exportar';

  @override
  String contactsExportSaved(String path) {
    return 'Contactos exportados: $path';
  }

  @override
  String contactsExportFailed(String error) {
    return 'Error al exportar los contactos: $error';
  }

  @override
  String get contactsExportFilename => 'contactos';

  @override
  String get contactsImportEmpty => 'No se encontraron contactos en el archivo';

  @override
  String contactsImportFailed(String error) {
    return 'Error al importar los contactos: $error';
  }

  @override
  String contactsImportSummary(int imported, int skipped) {
    return '$imported importados, $skipped omitidos';
  }

  @override
  String get contactsImportConflictTitle => 'Contactos ya existentes';

  @override
  String contactsImportConflictBody(int count) {
    return '$count de los contactos importados ya existen. ¿Cómo deben tratarse?';
  }

  @override
  String get contactsImportMergeAll => 'Combinar todo';

  @override
  String get contactsImportReplaceAll => 'Reemplazar todo';

  @override
  String get contactsImportSkip => 'Omitir duplicados';

  @override
  String get profileEditTitle => 'Editar perfil';

  @override
  String get profileShareTitle => 'Perfil';

  @override
  String get profileDisplayNameLabel => 'Nombre para mostrar';

  @override
  String get profileDisplayNameHint => 'Tu nombre completo o alias';

  @override
  String get profileUsernameLabel => 'Nombre de usuario';

  @override
  String get profileUsernameHint => 'identificador';

  @override
  String get profileAboutLabel => 'Acerca de';

  @override
  String get profileAboutHint => 'Una breve biografía sobre ti';

  @override
  String get profileAdvanced => 'Avanzado';

  @override
  String get profilePictureUrlLabel => 'URL de la imagen';

  @override
  String get profilePictureUrlHint => 'https://ejemplo.com/avatar.png';

  @override
  String get profileChangePicture => 'Cambiar foto de perfil';

  @override
  String get profileLanguagesTitle => 'Idiomas';

  @override
  String get profileLanguagesDescription =>
      'Por orden de preferencia. El primero es tu idioma principal.';

  @override
  String get profileLanguagesEmpty => 'No hay idiomas configurados';

  @override
  String get profileLanguageAdd => 'Añadir idioma';

  @override
  String get profileLanguageAddTitle => 'Añadir un idioma';

  @override
  String get profileLanguageSearchHint => 'Nombre o código, p. ej. es-AR';

  @override
  String get profileLanguageNoMatch => 'No se encontró ningún idioma';

  @override
  String get profileLanguageRemoveTooltip => 'Quitar idioma';

  @override
  String get profileLanguagesSuggested => 'Sugerencias:';

  @override
  String get onboardingPage1Title => 'Bienvenido a Nmail';

  @override
  String get onboardingPage1Body =>
      'Descubre una experiencia de correo descentralizada que te pone al mando. Una nueva forma de comunicar, centrada en ti.';

  @override
  String get onboardingPage2Title => 'Una red sin dueños';

  @override
  String get onboardingPage2Body =>
      'Tus mensajes circulan por Nostr, una red global de servidores independientes. Ninguna empresa es dueña de tu bandeja de entrada.';

  @override
  String get onboardingPage3Title => 'Libertad de elección';

  @override
  String get onboardingPage3Body =>
      'Nunca estás atado a un único proveedor. Cambia de bridges o relays en cualquier momento sin perder tu identidad ni tus contactos.';

  @override
  String get onboardingPage4Title => 'Una identidad para todo';

  @override
  String get onboardingPage4Body =>
      'Usa tu cuenta para enviar correos, seguir perfiles o usar otras aplicaciones. Una identidad permanente que funciona en muchas aplicaciones distintas.';

  @override
  String get onboardingAppUsageEmail => 'Correo';

  @override
  String get onboardingAppUsageSocial => 'Red social';

  @override
  String get onboardingAppUsageArticles => 'Artículos';

  @override
  String get onboardingAppUsageShortVideos => 'Vídeos cortos';

  @override
  String get onboardingAppUsageMusic => 'Música';

  @override
  String get onboardingAppUsageMessaging => 'Mensajería';

  @override
  String get onboardingAppUsageVideoCalls => 'Videollamadas';

  @override
  String get onboardingAppUsageAppStore => 'Tienda de apps';

  @override
  String get onboardingAppUsageLiveStreaming => 'Directos';

  @override
  String get onboardingAppUsageCommunities => 'Comunidades';

  @override
  String get onboardingAppUsagePayments => 'Pagos';

  @override
  String get onboardingPage5Title => 'Diseñado para el futuro';

  @override
  String get onboardingPage5Body =>
      'Disfruta de una arquitectura moderna pensada para la privacidad. Nmail te ayuda a hacer la transición sin problemas a una forma de comunicar más segura y resiliente.';

  @override
  String get onboardingPage6Title => 'Acceso anticipado';

  @override
  String get onboardingPage6Body =>
      'Nmail y el protocolo en el que se basa son aún muy jóvenes. Todo está hecho para funcionar lo mejor posible, pero pueden surgir errores y algunas cosas pueden parecer lentas o incompletas. Gracias por ser de los primeros usuarios. Tu paciencia ayuda a dar forma a lo que viene.';

  @override
  String get onboardingSkip => 'Saltar';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingDone => 'Listo';

  @override
  String get createIdentityTitle => 'Crear identidad';

  @override
  String get createIdentityAddress => 'Dirección';

  @override
  String get createIdentityCustomUsername => 'Nombre de usuario personalizado';

  @override
  String get createIdentityBridge => 'Bridge';

  @override
  String get createIdentityNoBridges => 'No hay bridges disponibles';

  @override
  String get createIdentityBridgeHint => 'bridge.com';

  @override
  String get createIdentityPreview => 'Vista previa';

  @override
  String get createIdentityPreviewEmpty =>
      'Introduce una dirección y selecciona un bridge para ver la vista previa';

  @override
  String get createIdentityAlreadyExists => 'Esta identidad ya existe';

  @override
  String get leftRailSettings => 'Ajustes';

  @override
  String get linkOpenTitle => '¿Abrir enlace?';

  @override
  String get linkCopied => 'Enlace copiado';

  @override
  String get debugNotAuthenticated => 'No autenticado';

  @override
  String get debugTestEmailCreated =>
      'Correo de prueba creado y enviado a la papelera (31 días)';

  @override
  String get debugTestEmailPartial =>
      'Correo creado y enviado a la papelera, pero no se pudo actualizar la marca de tiempo';

  @override
  String get debugSyncCoverageCleared => 'Cobertura de sincronización borrada';

  @override
  String debugError(String error) {
    return 'Error: $error';
  }

  @override
  String get composeSelectAttachments => 'Seleccionar adjuntos';

  @override
  String composePickFilesFailed(String error) {
    return 'Error al seleccionar archivos: $error';
  }

  @override
  String get composeFilePickerMissingTitle =>
      'Selector de archivos no disponible';

  @override
  String get composeFilePickerMissingDescription =>
      'Activa la app del sistema Archivos o instala un gestor de archivos.';

  @override
  String composeAttachmentsTooLarge(String files, String limit) {
    return 'No se pudo adjuntar $files: los adjuntos están limitados a $limit por correo';
  }

  @override
  String get composePasteAsPlainText => 'Pegar sin formato';

  @override
  String get composePasteFailed => 'No se pudo leer el portapapeles';

  @override
  String get composeForwardPartsFailed =>
      'No se pudieron cargar algunas imágenes o archivos adjuntos';

  @override
  String get composeOriginalMessage => 'Mensaje original';

  @override
  String get composeRemoveQuote => 'Quitar';

  @override
  String composeQuoteAttribution(String date, String time, String sender) {
    return 'El $date a las $time, $sender escribió:';
  }

  @override
  String get composeForwardedMessage =>
      '---------- Mensaje reenviado ----------';

  @override
  String composeForwardFrom(String sender) {
    return 'De: $sender';
  }

  @override
  String composeForwardDate(String date, String time) {
    return 'Fecha: $date a las $time';
  }

  @override
  String composeForwardSubject(String subject) {
    return 'Asunto: $subject';
  }

  @override
  String composeForwardTo(String recipients) {
    return 'Para: $recipients';
  }

  @override
  String composeForwardCc(String recipients) {
    return 'CC: $recipients';
  }

  @override
  String get composeInvalidRecipient => 'Formato de destinatario no válido';

  @override
  String get composeAddRecipient => 'Añade al menos un destinatario';

  @override
  String get composeSendFailed => 'Error al enviar el correo';

  @override
  String composeRecipientLanguages(String name, String languages) {
    return 'Idiomas de $name: $languages';
  }

  @override
  String composeRecipientsUnreachable(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names no tienen lista de relés y no pueden recibir correos',
      one: '$names no tiene lista de relés y no puede recibir correos',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUnchecked(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'No se pudo comprobar si $names pueden recibir correos. Revisa tu conexión.',
      one:
          'No se pudo comprobar si $names puede recibir correos. Revisa tu conexión.',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUncheckedQueued(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Aún no se pudo comprobar si $names pueden recibir correos. Tu correo se enviará en cuanto vuelvas a estar en línea.',
      one:
          'Aún no se pudo comprobar si $names puede recibir correos. Tu correo se enviará en cuanto vuelvas a estar en línea.',
    );
    return '$_temp0';
  }

  @override
  String get composeSenderUnreachable =>
      'Tu cuenta no tiene lista de relés. Añade una en Ajustes para enviar correos.';

  @override
  String get composeScheduleSend => 'Programar envío';

  @override
  String get composeScheduleClear => 'Quitar la programación';

  @override
  String get composeScheduleTimePast => 'Elige una hora en el futuro';

  @override
  String get composeScheduleFailed => 'Error al programar el correo';

  @override
  String get scheduledEmpty => 'No hay correos programados';

  @override
  String scheduledSendsAt(String time) {
    return 'Se enviará $time';
  }

  @override
  String get scheduledCancel => 'Cancelar envío';

  @override
  String get scheduledCancelFailed => 'Error al cancelar el correo programado';

  @override
  String get scheduledStatusPending => 'Pendiente de confirmación';

  @override
  String get scheduledStatusScheduled => 'Programado';

  @override
  String get scheduledStatusSending => 'Enviando';

  @override
  String get scheduledStatusOverdue => 'Con retraso';

  @override
  String get scheduledStatusFailed => 'Fallido';

  @override
  String get scheduledStatusError => 'Rechazado';

  @override
  String get draftsEmpty => 'No hay borradores';

  @override
  String get draftsNoRecipients => 'Sin destinatarios';

  @override
  String get draftsDeleteFailed => 'No se pudo eliminar el borrador';

  @override
  String get draftOpenFailed => 'No se pudo abrir el borrador';

  @override
  String get draftSaveFailed => 'No se pudo guardar el borrador';

  @override
  String get composeDiscardDraft => 'Descartar borrador';

  @override
  String get composeDiscardDraftTitle => '¿Descartar este borrador?';

  @override
  String get composeDiscardDraftMessage =>
      'Se eliminará de todos tus dispositivos.';

  @override
  String get profileLoadFailed => 'Error al cargar los datos del perfil';

  @override
  String get profileSelectPicture => 'Seleccionar foto de perfil';

  @override
  String get profileUploadError => 'Se produjo un error durante la subida';

  @override
  String get profileUpdateFailed => 'Error al actualizar el perfil';

  @override
  String get authEnterUsername => 'Introduce un nombre de usuario';

  @override
  String createIdentityFailed(String error) {
    return 'Error al crear la identidad: $error';
  }

  @override
  String get dateYesterday => 'Ayer';

  @override
  String get notFoundTitle => 'Página no encontrada';

  @override
  String get notFoundBackToInbox => 'Volver a la bandeja de entrada';

  @override
  String get startupErrorTitle => 'Nmail no pudo iniciarse';

  @override
  String get startupErrorBody =>
      'No se pudieron cargar los datos locales. Copia los detalles de abajo y comunícalos en GitHub para que el problema pueda corregirse.';

  @override
  String get startupErrorWebHint =>
      'Las causas habituales son el almacenamiento del sitio bloqueado, una ventana privada o una extensión del navegador. Prueba a recargar la página o permite que este sitio almacene datos.';

  @override
  String get startupErrorDetails => 'Detalles del error';

  @override
  String get startupErrorCopyDetails => 'Copiar detalles';

  @override
  String get startupErrorReport => 'Informar en GitHub';

  @override
  String get backgroundPresetAnimatedWaves => 'Ondas animadas';

  @override
  String get backgroundPresetSoftGradient => 'Degradado suave';

  @override
  String get backgroundPresetBloomImage => 'Floración';

  @override
  String get relaySetupSearching => 'Buscando tu lista de relés...';

  @override
  String get relaySetupUnreachableTitle => 'Ningún relé accesible';

  @override
  String get relaySetupUnreachableDescription =>
      'Mientras ningún relé responda, no podemos saber si tu lista existe. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get relaySetupRetry => 'Reintentar';

  @override
  String get relaySetupMissingTitle => 'No encontramos tu lista de relés';

  @override
  String get relaySetupMissingDescription =>
      'Tu lista de relés indica a las aplicaciones dónde vive tu cuenta. Si tienes una, dinos dónde buscar. Si no, puedes crear una ahora.';

  @override
  String get relaySetupHintLabel => '¿Dónde debemos buscar?';

  @override
  String get relaySetupHintHelper =>
      'Un relé, una dirección Nostr o un nprofile. Puede ser el de otra persona.';

  @override
  String get relaySetupHintHint => 'wss://relay.example.com';

  @override
  String get relaySetupHintErrorEmpty =>
      'Escribe un relé, una dirección Nostr o un nprofile';

  @override
  String get relaySetupHintErrorNpub =>
      'Un npub no contiene ningún relé. Usa un nprofile, una dirección Nostr o una URL de relé.';

  @override
  String get relaySetupHintErrorMalformed =>
      'Esto no es un relé, ni una dirección Nostr, ni un nprofile';

  @override
  String get relaySetupSearch => 'Buscar';

  @override
  String get relaySetupHintNotFound =>
      'Ahí no hay ninguna lista de relés para tu cuenta';

  @override
  String get relaySetupHintUnreachable => 'No se pudo conectar con ese relé';

  @override
  String get relaySetupHintNip05NotFound =>
      'Esa dirección Nostr no indica ningún relé';

  @override
  String get relaySetupHintNip05Unreachable =>
      'No se pudo resolver esa dirección Nostr';

  @override
  String get relaySetupFoundTitle => 'Lista de relés encontrada';

  @override
  String relaySetupFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relés',
      one: '$count relé',
    );
    return '$_temp0';
  }

  @override
  String get relaySetupUseFoundList => 'Usar esta lista';

  @override
  String get relaySetupSearchAgain => 'Buscar en otro sitio';

  @override
  String get relaySetupOr => 'o';

  @override
  String get relaySetupCreate => 'Crear una nueva lista de relés';

  @override
  String get relaySetupCreateDescription =>
      'Puedes cambiarla en cualquier momento en Ajustes.';

  @override
  String get mailboxFolders => 'Carpetas';

  @override
  String get mailboxTags => 'Etiquetas';

  @override
  String get mailboxNewFolder => 'Nueva carpeta';

  @override
  String get mailboxNewTag => 'Nueva etiqueta';

  @override
  String get mailboxEditFolder => 'Editar carpeta';

  @override
  String get mailboxEditTag => 'Editar etiqueta';

  @override
  String get mailboxEdit => 'Editar';

  @override
  String get mailboxName => 'Nombre';

  @override
  String get mailboxNameTaken => 'Este nombre ya está en uso';

  @override
  String get mailboxColor => 'Color';

  @override
  String get mailboxColorAuto => 'Color automático';

  @override
  String colorName(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'red': 'Rojo',
      'pink': 'Rosa',
      'orange': 'Naranja',
      'yellow': 'Amarillo',
      'green': 'Verde',
      'darkGreen': 'Verde oscuro',
      'lightBlue': 'Azul claro',
      'cyan': 'Cian',
      'blue': 'Azul',
      'lavender': 'Lavanda',
      'purple': 'Morado',
      'gray': 'Gris',
      'brown': 'Marrón',
      'other': 'Color',
    });
    return '$_temp0';
  }

  @override
  String get mailboxColorCustom => 'Color personalizado';

  @override
  String get mailboxColorHue => 'Tono';

  @override
  String get mailboxColorHex => 'Código hexadecimal';

  @override
  String get mailboxRules => 'Reglas';

  @override
  String get mailboxRulesFolderHelp =>
      'Los correos que cumplan todas las condiciones indicadas llegan a esta carpeta.';

  @override
  String get mailboxRulesTagHelp =>
      'Los correos que cumplan todas las condiciones indicadas reciben esta etiqueta.';

  @override
  String get mailboxRuleFrom => 'De';

  @override
  String get mailboxRuleFromHint => 'github.com, alice@example.com';

  @override
  String get mailboxRuleListHelper => 'Separa varios valores con comas';

  @override
  String get mailboxRuleSubject => 'El asunto contiene';

  @override
  String get mailboxRuleAttachment => 'Adjuntos';

  @override
  String get mailboxRuleAnyAttachment => 'Cualquiera';

  @override
  String get mailboxRuleWithAttachment => 'Con';

  @override
  String get mailboxRuleWithoutAttachment => 'Sin';

  @override
  String mailboxRuleSummaryFrom(String values) {
    return 'De $values';
  }

  @override
  String mailboxRuleSummarySubject(String values) {
    return 'El asunto contiene $values';
  }

  @override
  String get mailboxRuleSummaryWithAttachment => 'Con adjuntos';

  @override
  String get mailboxRuleSummaryWithoutAttachment => 'Sin adjuntos';

  @override
  String get mailboxSaveFailed => 'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String mailboxDeleteTitle(String name) {
    return '¿Eliminar \"$name\"?';
  }

  @override
  String mailboxDeleteFolderMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sus $count correos vuelven a la bandeja de entrada o a Enviados.',
      one: 'Su correo vuelve a la bandeja de entrada o a Enviados.',
      zero: 'La carpeta está vacía.',
    );
    return '$_temp0';
  }

  @override
  String mailboxDeleteTagMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La etiqueta se quita de $count correos.',
      one: 'La etiqueta se quita de 1 correo.',
      zero: 'Ningún correo tiene esta etiqueta.',
    );
    return '$_temp0';
  }

  @override
  String get mailboxMoveTo => 'Mover a';

  @override
  String get mailboxApply => 'Aplicar';

  @override
  String get mailboxAppliedByRule => 'Aplicada por una regla';

  @override
  String get mailboxNoFolders =>
      'Crea una carpeta para clasificar tus correos a mano o con una regla.';

  @override
  String get mailboxNoTags =>
      'Crea una etiqueta para marcar tus correos a mano o con una regla.';

  @override
  String mailboxRemoveTag(String name) {
    return 'Quitar $name';
  }

  @override
  String get mailboxEmptyFolder => 'Esta carpeta está vacía';

  @override
  String get mailboxEmptyTag => 'Ningún correo tiene esta etiqueta';

  @override
  String get mailboxSettingsTitle => 'Carpetas y etiquetas';

  @override
  String mailboxUnreadCount(int count) {
    return '$count sin leer';
  }

  @override
  String mailboxPendingSenders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count remitentes en espera',
      one: '$count remitente en espera',
    );
    return '$_temp0';
  }

  @override
  String get senderAccept => 'Aceptar remitente';

  @override
  String get senderBlock => 'Bloquear remitente';

  @override
  String get senderUnblock => 'Desbloquear remitente';

  @override
  String get senderVerdictFailed => 'No se pudo actualizar el remitente';

  @override
  String get requestsAccept => 'Aceptar';

  @override
  String get requestsBlock => 'Bloquear';

  @override
  String requestsEmailCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count correos',
      one: '$count correo',
    );
    return '$_temp0';
  }

  @override
  String get requestsAcceptAll => 'Aceptar todos';

  @override
  String get requestsAcceptAllTitle => '¿Aceptar todos los remitentes?';

  @override
  String requestsAcceptAllMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Los $count remitentes de Solicitudes serán aceptados y sus correos pasarán a la bandeja de entrada.',
      one:
          'El remitente de Solicitudes será aceptado y sus correos pasarán a la bandeja de entrada.',
    );
    return '$_temp0';
  }

  @override
  String get emailRequestBanner =>
      'Acepta a este remitente para recibir sus correos en la bandeja de entrada.';

  @override
  String get emailBlockedBanner => 'Has bloqueado a este remitente.';

  @override
  String pendingSendersBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count remitentes nuevos esperan en Solicitudes',
      one: '$count remitente nuevo espera en Solicitudes',
    );
    return '$_temp0';
  }

  @override
  String get pendingSendersBannerReview => 'Revisar';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Versión $version disponible';
  }

  @override
  String get settingsUpdateInstall => 'Actualizar';

  @override
  String get settingsUpdateReload => 'Recargar';

  @override
  String get leftRailSettingsUpdateAvailable =>
      'Ajustes, actualización disponible';

  @override
  String get inboxMenuUpdateAvailable => 'Menú, actualización disponible';

  @override
  String get settingsBackup => 'Copia de seguridad';

  @override
  String get backupIntro =>
      'Una copia de seguridad es un archivo con tus correos, carpetas, borradores, ajustes y contactos. Tus correos siguen cifrados en él: solo tu clave puede abrirlos. Guárdala en un lugar seguro para recuperar tu correo si un servidor lo pierde.';

  @override
  String get backupExport => 'Exportar una copia de seguridad';

  @override
  String get backupExportSubtitle => 'Guarda todo tu buzón en un archivo';

  @override
  String get backupRestore => 'Restaurar una copia de seguridad';

  @override
  String get backupRestoreSubtitle =>
      'Recupera los correos de una copia de seguridad de esta cuenta';

  @override
  String backupExportSaved(String path) {
    return 'Copia de seguridad guardada: $path';
  }

  @override
  String backupExportMissingBlobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'No se pudieron incluir $count correos grandes: su contenido no está disponible',
      one:
          'No se pudo incluir 1 correo grande: su contenido no está disponible',
    );
    return '$_temp0';
  }

  @override
  String backupExportFailed(String error) {
    return 'Error al exportar la copia de seguridad: $error';
  }

  @override
  String get backupRestored => 'Copia de seguridad restaurada';

  @override
  String backupRestoreRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se omitieron $count elementos no válidos',
      one: 'Se omitió 1 elemento no válido',
    );
    return '$_temp0';
  }

  @override
  String get backupRestoreWrongAccount =>
      'Esta copia de seguridad pertenece a otra cuenta. Cambia a esa cuenta y vuelve a restaurarla.';

  @override
  String get backupRestoreInvalidFile =>
      'Este archivo no es una copia de seguridad de Nmail';

  @override
  String backupRestoreFailed(String error) {
    return 'Error al restaurar la copia de seguridad: $error';
  }

  @override
  String get backupMailTitle => 'Otras aplicaciones de correo';

  @override
  String get backupMailDescription =>
      'Un archivo mbox por carpeta, que Thunderbird, Apple Mail y la mayoría de las aplicaciones de correo pueden importar. Tus correos no están cifrados en él.';

  @override
  String get backupExportMail => 'Exportar correos';

  @override
  String backupExportMailSaved(String path) {
    return 'Correos exportados: $path';
  }

  @override
  String backupExportMailMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'No se pudieron incluir $count correos: su contenido no está disponible',
      one: 'No se pudo incluir 1 correo: su contenido no está disponible',
    );
    return '$_temp0';
  }

  @override
  String backupExportMailFailed(String error) {
    return 'Error al exportar los correos: $error';
  }

  @override
  String get settingsStorage => 'Almacenamiento';

  @override
  String get storageIntro =>
      'Nmail guarda en este dispositivo tus correos y los eventos de Nostr que los trajeron, así funciona sin conexión y puede reconstruir tu buzón sin red.';

  @override
  String get storageOnDevice => 'En este dispositivo';

  @override
  String get storageMail => 'Correos';

  @override
  String get storageMailSubtitle => 'Tus correos descifrados, listos para leer';

  @override
  String get storageNostrEvents => 'Eventos de Nostr';

  @override
  String get storageNostrEventsSubtitle =>
      'Los eventos recibidos de tus relays, tal como llegaron';

  @override
  String get storageLargeEmails => 'Correos grandes';

  @override
  String get storageLargeEmailsSubtitle =>
      'Demasiado pesados para un evento de Nostr, guardados cifrados';

  @override
  String get storageAttachments => 'Adjuntos';

  @override
  String get storageAttachmentsSubtitle =>
      'Copias extraídas de tus correos, se recrean cuando hace falta';

  @override
  String get storageCleanUp => 'Limpieza';

  @override
  String get storageCleanUpDescription =>
      'Elimina las copias de los adjuntos: Nmail las vuelve a crear a partir de su correo cuando los abres. También compacta las bases de datos. Tus correos se quedan en este dispositivo.';

  @override
  String get storageFreeSpace => 'Liberar espacio';

  @override
  String storageFreeSpaceSubtitle(String size) {
    return '$size para liberar sin perder nada';
  }

  @override
  String get storageNothingToFree => 'Nada que liberar por ahora';

  @override
  String storageFreeSpaceFailed(String error) {
    return 'No se pudo liberar espacio: $error';
  }

  @override
  String get emailNotDownloaded => 'Correo no descargado';

  @override
  String emailNotDownloadedSized(String size) {
    return 'Correo no descargado ($size)';
  }

  @override
  String get emailNotDownloadedDescription =>
      'Este correo supera el límite de descarga automática de su remitente.';

  @override
  String emailDownloadSized(String size) {
    return 'Descargar ($size)';
  }

  @override
  String get emailDownloadFailed => 'No se pudo descargar este correo';

  @override
  String get settingsAutoDownload => 'Descarga automática';

  @override
  String get settingsAutoDownloadDescription =>
      'Un correo que supera el tamaño elegido espera a que lo descargues. De los remitentes bloqueados solo se descargan los correos pequeños.';

  @override
  String get settingsAutoDownloadAccepted => 'Remitentes aceptados';

  @override
  String get settingsAutoDownloadOthers => 'Remitentes en Solicitudes';

  @override
  String get settingsAutoDownloadSmallOnly => 'Solo correos pequeños';

  @override
  String get settingsAutoDownloadAlways => 'Siempre';

  @override
  String settingsAutoDownloadUpTo(String size) {
    return 'Hasta $size';
  }

  @override
  String signerRequestsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count solicitudes esperando a tu firmante',
      one: '$count solicitud esperando a tu firmante',
    );
    return '$_temp0';
  }

  @override
  String get signerRequestsTitle => 'Esperando a tu firmante';

  @override
  String signerRequestsHint(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'browserExtension': 'Aprueba desde tu extensión del navegador.',
      'signerApp': 'Aprueba desde tu app de firma.',
      'bunker': 'Aprueba desde tu firmante remoto.',
      'other': 'Aprueba desde tu firmante.',
    });
    return '$_temp0';
  }

  @override
  String signerRequestsSign(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count firmas',
      one: '$count firma',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsEncrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cifrados',
      one: '$count cifrado',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsDecrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count descifrados',
      one: '$count descifrado',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsConnect(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count solicitudes de conexión',
      one: '$count solicitud de conexión',
    );
    return '$_temp0';
  }

  @override
  String get getTheApp => 'Descargar la app';

  @override
  String getAppDownloadFor(String platform) {
    return 'Descargar para $platform';
  }

  @override
  String get getAppTitle => 'Nmail en todos tus dispositivos';

  @override
  String get getAppBody =>
      'Inicia sesión con la misma cuenta para encontrar todo tu correo.';

  @override
  String get getAppInstallZapstore => 'Instalar con Zapstore';

  @override
  String get getAppDownloadApk => 'Descargar el APK';

  @override
  String get getAppAllDownloads => 'Todas las descargas en GitHub';

  @override
  String get menuAbout => 'Acerca de Nmail';

  @override
  String get menuHide => 'Ocultar Nmail';

  @override
  String get menuHideOthers => 'Ocultar otros';

  @override
  String get menuShowAll => 'Mostrar todo';

  @override
  String get menuQuit => 'Salir de Nmail';

  @override
  String get menuEdit => 'Edición';

  @override
  String get menuRedo => 'Rehacer';

  @override
  String get menuView => 'Visualización';

  @override
  String get menuWindow => 'Ventana';

  @override
  String get menuMinimize => 'Minimizar';

  @override
  String get menuZoom => 'Zoom';

  @override
  String get menuBringAllToFront => 'Traer todo al frente';

  @override
  String get menuHelp => 'Ayuda';
}
