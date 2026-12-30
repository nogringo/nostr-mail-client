// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionSave => 'Guardar';

  @override
  String get actionDelete => 'Eliminar';

  @override
  String get actionAdd => 'Adicionar';

  @override
  String get actionClear => 'Limpar';

  @override
  String get actionContinue => 'Continuar';

  @override
  String get actionCopy => 'Copiar';

  @override
  String get actionOpen => 'Abrir';

  @override
  String get actionReset => 'Repor';

  @override
  String get actionUndo => 'Desfazer';

  @override
  String get actionRemove => 'Remover';

  @override
  String get actionRename => 'Mudar o nome';

  @override
  String get actionDiscard => 'Descartar';

  @override
  String get actionKeepEditing => 'Continuar a editar';

  @override
  String get actionFinish => 'Concluir';

  @override
  String get discardChangesTitle => 'Descartar alterações?';

  @override
  String get discardChangesMessage =>
      'Você tem alterações não salvas. Terminar sessão agora irá descartá-las.';

  @override
  String get stateLoadingEllipsis => 'A carregar...';

  @override
  String get stateResetting => 'A repor...';

  @override
  String get settingsTitle => 'Definições';

  @override
  String get settingsAppearance => 'Aparência';

  @override
  String get settingsBackground => 'Fundo';

  @override
  String get settingsDynamicTheme => 'Tema dinâmico';

  @override
  String get settingsDynamicThemeSubtitle =>
      'Gerar cores a partir da imagem de fundo';

  @override
  String get settingsThemeColor => 'Cor do tema';

  @override
  String get settingsPaletteStyle => 'Estilo da paleta';

  @override
  String settingsPaletteStyleName(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'tonalSpot': 'Tonal',
      'fidelity': 'Fidelidade',
      'monochrome': 'Monocromático',
      'neutral': 'Neutro',
      'vibrant': 'Vibrante',
      'expressive': 'Expressivo',
      'content': 'Conteúdo',
      'rainbow': 'Arco-íris',
      'fruitSalad': 'Salada de frutas',
      'other': 'Tonal',
    });
    return '$_temp0';
  }

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Predefinição do sistema';

  @override
  String get settingsLanguageDialogTitle => 'Escolher um idioma';

  @override
  String get settingsNotifications => 'Notificações';

  @override
  String get settingsMessages => 'Mensagens';

  @override
  String get settingsEnableNotifications => 'Ativar notificações';

  @override
  String get settingsEnableNotificationsSubtitle =>
      'Seja notificado quando um novo email chegar.';

  @override
  String get notificationChannelName => 'Emails';

  @override
  String get notificationChannelDescription => 'Notificações de novos emails';

  @override
  String get notificationNewEmail => 'Novo email';

  @override
  String get settingsUnifiedPushDistributorMissingTitle =>
      'Notificações push indisponíveis';

  @override
  String get settingsUnifiedPushDistributorMissingSubtitle =>
      'Instale um distribuidor UnifiedPush como o Sunup para receber notificações em segundo plano.';

  @override
  String get settingsUnifiedPushDistributorInstallSunup => 'Instalar Sunup';

  @override
  String get settingsAlwaysLoadImages => 'Sempre carregar imagens';

  @override
  String get settingsAlwaysLoadImagesSubtitle =>
      'Imagens são bloqueadas por padrão para privacidade';

  @override
  String get settingsScreenSecurity => 'Segurança do ecrã';

  @override
  String get settingsScreenSecuritySubtitle =>
      'Bloqueia capturas de ecrã e oculta o conteúdo nas apps recentes';

  @override
  String get settingsPreferNostr => 'Receber por Nostr';

  @override
  String get settingsPreferNostrSubtitle =>
      'Desativado, os emails enviados para os seus endereços NIP-05 passam por SMTP';

  @override
  String get settingsPreferNostrSaveFailed =>
      'Não foi possível guardar. Tente novamente.';

  @override
  String get settingsIdentities => 'Identidades';

  @override
  String get settingsEmailSignatureDefault => 'Enviado com o Nmail';

  @override
  String get signaturesTitle => 'Assinaturas';

  @override
  String get signaturesListHeader => 'As suas assinaturas';

  @override
  String signaturesEmptyDescription(String text) {
    return 'Até criar uma, os e-mails terminam com \"$text\".';
  }

  @override
  String get signaturesLegacyName => 'Assinatura';

  @override
  String get signaturesNew => 'Nova assinatura';

  @override
  String get signaturesEdit => 'Editar assinatura';

  @override
  String get signaturesDefaultHeader => 'Predefinida';

  @override
  String get signaturesDefaultDescription =>
      'Para os endereços sem escolha própria.';

  @override
  String get signatureUseNew => 'Novos e-mails';

  @override
  String get signatureUseReply => 'Respostas e reencaminhamentos';

  @override
  String get signatureNone => 'Sem assinatura';

  @override
  String signatureInheritDefault(String name) {
    return 'Predefinida ($name)';
  }

  @override
  String get signatureName => 'Nome';

  @override
  String get signatureNameHint => 'Por exemplo: Trabalho, Pessoal';

  @override
  String get signatureNameTaken => 'Outra assinatura já tem este nome';

  @override
  String get signatureContent => 'Conteúdo';

  @override
  String get signatureContentHint => 'O seu nome, cargo, ligações...';

  @override
  String get signatureAddImage => 'Adicionar uma imagem';

  @override
  String get signatureImageFailed => 'Não foi possível adicionar a imagem.';

  @override
  String get signatureSaveFailed =>
      'Não foi possível guardar. Tente novamente.';

  @override
  String signatureDeleteTitle(String name) {
    return 'Eliminar \"$name\"?';
  }

  @override
  String get signatureDeleteMessage =>
      'Os endereços que a utilizam enviarão sem assinatura.';

  @override
  String get composeSignatureImagesFailed =>
      'Não foi possível carregar as imagens da assinatura. O e-mail segue sem elas.';

  @override
  String get settingsDohServer => 'Servidor DNS-over-HTTPS';

  @override
  String get settingsDohServerDescription =>
      'Verifica se um endereço Nostr também recebe emails.';

  @override
  String get settingsDohServerHelper =>
      'Deixe em branco para usar o servidor predefinido.';

  @override
  String get settingsDohServerInvalid => 'Introduza um endereço https://';

  @override
  String get settingsSchedulerDvms => 'Envio agendado';

  @override
  String get settingsSchedulerDvmsDescription =>
      'Estes serviços enviam os seus emails à hora escolhida. Basta que um esteja online.';

  @override
  String get settingsSchedulerDvmAdd => 'Adicionar um serviço';

  @override
  String get settingsSchedulerDvmDefault => 'Serviço predefinido';

  @override
  String get settingsSchedulerDvmSilent => 'Não responde';

  @override
  String get settingsSchedulerDvmHelper =>
      'Introduza um npub, ou um nprofile para indicar também os seus relays.';

  @override
  String get settingsSchedulerDvmInvalid => 'Introduza um npub ou um nprofile';

  @override
  String get settingsSchedulerDvmSaveFailed =>
      'Não foi possível guardar. Tente novamente.';

  @override
  String get settingsHosting => 'Hospedagem';

  @override
  String get settingsDebugTools => 'Ferramentas de depuração';

  @override
  String get aboutDebugToolsUnlocked =>
      'As ferramentas de depuração estão agora disponíveis nas Definições';

  @override
  String get settingsCopySyncCode => 'Copiar código de sincronização';

  @override
  String get settingsSyncCodeCopied => 'Código de sincronização copiado';

  @override
  String get settingsSyncCodeAuthReason =>
      'Qualquer pessoa com o seu código de sincronização pode aceder à sua conta.';

  @override
  String get settingsSyncCodeAuthMacosReason =>
      'copiar o seu código de sincronização';

  @override
  String get deviceAuthTitle => 'Confirme a sua identidade';

  @override
  String get settingsLogOut => 'Terminar sessão';

  @override
  String get actionLogOut => 'Terminar sessão';

  @override
  String get logoutDialogTitle => 'Terminar sessão nesta conta?';

  @override
  String get logoutDialogMessage =>
      'Esta conta e os seus dados locais são removidos deste dispositivo. As suas mensagens ficam nos seus relays e voltam quando iniciar sessão novamente.';

  @override
  String get settingsResetApplication => 'Repor aplicação';

  @override
  String get settingsResetConfirmMessage =>
      'Isto eliminará todos os dados locais, incluindo definições e imagens de fundo, e terminará a sessão.\n\nEsta ação não pode ser anulada.';

  @override
  String get settingsResetApplicationFailed =>
      'Não foi possível repor a aplicação';

  @override
  String get settingsDeleteAccount => 'Eliminar conta';

  @override
  String get settingsDeleteAccountTitle => 'Eliminar esta conta?';

  @override
  String get settingsDeleteAccountMessage =>
      'É pedido aos seus relays que apaguem as suas mensagens e o seu perfil, e a conta é removida deste dispositivo.';

  @override
  String get settingsDeleteAccountWarning =>
      'Esta ação não pode ser anulada. Nada do que for apagado pode ser recuperado.';

  @override
  String get settingsDeleteAccountConfirmWord => 'ELIMINAR';

  @override
  String settingsDeleteAccountConfirmLabel(String word) {
    return 'Escreva $word para confirmar';
  }

  @override
  String get settingsDeleteAccountSignFailed =>
      'O pedido não foi assinado. Nada foi eliminado.';

  @override
  String get accountDeletedTitle => 'Conta eliminada deste dispositivo';

  @override
  String accountDeletedRelayCount(int erased, int total) {
    return '$erased de $total relays apagaram os seus dados';
  }

  @override
  String get accountDeletedRelayErased => 'Apagado';

  @override
  String get accountDeletedRelayNotErased => 'Por apagar';

  @override
  String get accountDeletedRelayPending => 'A enviar';

  @override
  String get accountDeletedPendingNote =>
      'Os restantes relays são contactados de novo na próxima vez que abrir a aplicação.';

  @override
  String get settingsAbout => 'Sobre';

  @override
  String get settingsDeveloper => 'Programador';

  @override
  String get settingsLicense => 'Licença';

  @override
  String get settingsSourceCode => 'Código-fonte';

  @override
  String get settingsSourceCodeSubtitle => 'Ver no GitHub';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidade';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Detalhes de privacidade para a Apple App Store';

  @override
  String get settingsEarlyAccess => 'Acesso antecipado';

  @override
  String get settingsEarlyAccessMessage =>
      'O Nmail e o protocolo por trás dele ainda são muito recentes. Tudo é feito para funcionar da melhor forma possível, mas podem ocorrer erros e algumas coisas podem parecer lentas ou em falta. Obrigado por ser um dos primeiros utilizadores.';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Escuro';

  @override
  String get settingsCommunityThemes => 'Temas da comunidade';

  @override
  String get communityThemesFilterAll => 'Todos';

  @override
  String get communityThemesSearchHint => 'Pesquisar temas';

  @override
  String get communityThemesWithImage => 'Com imagem';

  @override
  String get communityThemesWithoutImage => 'Sem imagem';

  @override
  String get communityThemesEmpty => 'Nenhum tema encontrado';

  @override
  String get communityThemesRetry => 'Tentar novamente';

  @override
  String get communityThemesImageError =>
      'Não foi possível transferir a imagem de fundo deste tema';

  @override
  String get communityThemesAllColors => 'Todas as cores';

  @override
  String get communityThemesNoMatch =>
      'Nenhum tema corresponde a estes filtros';

  @override
  String get communityThemesSensitive => 'Conteúdo sensível';

  @override
  String get communityThemesUnfollowedImage => 'Imagem de alguém que não segue';

  @override
  String get communityThemesUnfollowedNotice =>
      'As imagens de pessoas que não segue estão ocultas.';

  @override
  String get communityThemesShowAll => 'Mostrar tudo';

  @override
  String get communityThemesShowImage => 'Mostrar imagem';

  @override
  String get communityThemesUnfollowedShownNotice =>
      'As imagens de pessoas que não segue estão visíveis.';

  @override
  String get communityThemesHideAll => 'Ocultar tudo';

  @override
  String get communityThemesHideImage => 'Ocultar imagem';

  @override
  String get communityThemesShow => 'Mostrar';

  @override
  String get communityThemesShare => 'Partilhar o meu tema';

  @override
  String get communityThemesShareName => 'Nome do tema';

  @override
  String get communityThemesSharePublic =>
      'Todos poderão ver e aplicar este tema.';

  @override
  String get communityThemesSharePublicWithImage =>
      'Todos poderão ver e aplicar este tema, incluindo a imagem de fundo.';

  @override
  String get communityThemesShareNsfw => 'Conteúdo NSFW';

  @override
  String get communityThemesShareAction => 'Partilhar';

  @override
  String get communityThemesShareError =>
      'Não foi possível partilhar o seu tema';

  @override
  String communityThemesShareCopy(String title) {
    return 'A sua aparência já é o tema publicado \"$title\". Altere-a para partilhar um novo tema.';
  }

  @override
  String get communityThemesShareCopyUnnamed =>
      'A sua aparência já é um tema publicado. Altere-a para partilhar um novo tema.';

  @override
  String get communityThemeApply => 'Aplicar';

  @override
  String get communityThemeCurrent => 'Tema atual';

  @override
  String get communityThemeCopyLink => 'Copiar link';

  @override
  String communityThemeByAuthor(String name) {
    return 'Por $name';
  }

  @override
  String get communityThemeNotFound => 'Tema não encontrado';

  @override
  String get communityThemeMuteAuthor => 'Silenciar autor';

  @override
  String communityThemeMuteTitle(String name) {
    return 'Silenciar $name?';
  }

  @override
  String get communityThemeMuteMessage =>
      'Deixará de ver os temas desta pessoa.';

  @override
  String get communityThemeMuteAction => 'Silenciar';

  @override
  String get communityThemeMuteError => 'Não foi possível silenciar este autor';

  @override
  String get communityThemeReport => 'Denunciar tema';

  @override
  String get communityThemeReportTitle => 'Denunciar este tema';

  @override
  String get communityThemeReportNudity => 'Nudez ou conteúdo sexual';

  @override
  String get communityThemeReportProfanity => 'Conteúdo ofensivo ou de ódio';

  @override
  String get communityThemeReportIllegal => 'Conteúdo ilegal';

  @override
  String get communityThemeReportSpam => 'Spam';

  @override
  String get communityThemeReportOther => 'Outro';

  @override
  String get communityThemeReportAuthor => 'Denunciar também o autor';

  @override
  String get communityThemeReportAuthorHint =>
      'Abrange todo o conteúdo desta pessoa, não só os temas.';

  @override
  String get communityThemeReportPublic => 'Todos poderão ver a sua denúncia.';

  @override
  String get communityThemeReportAction => 'Denunciar';

  @override
  String get communityThemeReportError => 'Não foi possível enviar a denúncia';

  @override
  String get settingsBackgroundDefaultLabel => 'Cor do sistema';

  @override
  String get settingsBackgroundSelectLabel => 'Selecionar imagem de fundo';

  @override
  String get settingsBackgroundDeleteLabel => 'Eliminar imagem de fundo';

  @override
  String get settingsBackgroundAddLabel => 'Adicionar imagem de fundo';

  @override
  String get settingsBackgroundDeleteTitle => 'Eliminar fundo';

  @override
  String get settingsBackgroundDeleteMessage =>
      'Remover esta imagem dos seus fundos guardados?';

  @override
  String get settingsBackgroundDeleteFailed => 'Falha ao eliminar a imagem';

  @override
  String get settingsBackgroundDialogTitle => 'Fundo';

  @override
  String get settingsBackgroundSelectFile => 'Selecionar ficheiro';

  @override
  String get settingsBackgroundPasteUrl => 'Colar URL';

  @override
  String get settingsBackgroundUrlTitle => 'URL do fundo';

  @override
  String get settingsBackgroundUrlHint => 'https://exemplo.com/imagem.jpg';

  @override
  String get settingsBackgroundCopyFailed => 'Falha ao copiar a imagem';

  @override
  String get settingsBackgroundUrlError =>
      'Imagem inacessível (erro de CORS ou rede)';

  @override
  String get settingsBackgroundDownloadFailed => 'Falha ao transferir a imagem';

  @override
  String get hostingRecommended => 'Recomendados:';

  @override
  String hostingWillBeAddedAs(String url) {
    return 'Será adicionado como: $url';
  }

  @override
  String get relayAddTitle => 'Adicionar relay';

  @override
  String get relayUrlLabel => 'URL do relay';

  @override
  String get relayUrlHint => 'wss://relay.exemplo.com';

  @override
  String get relayInvalidUrl => 'URL de relay inválida';

  @override
  String get relayDirection => 'Direção';

  @override
  String get relayReadWrite => 'Leitura e escrita';

  @override
  String get relayRead => 'Leitura';

  @override
  String get relayWrite => 'Escrita';

  @override
  String get relayReadWriteDescription => 'Ambas em simultâneo';

  @override
  String get relayReadDescription => 'Recebe o que se destina a si';

  @override
  String get relayWriteDescription => 'Publica a partir da sua conta';

  @override
  String get relayMarkerReadWrite => 'leitura/escrita';

  @override
  String get relayMarkerRead => 'leitura';

  @override
  String get relayMarkerWrite => 'escrita';

  @override
  String get relayInboxOutboxTitle => 'Relays de entrada/saída';

  @override
  String get relayInboxOutboxDescription =>
      'Relays onde a sua conta publica e lê.';

  @override
  String get relayAdd => 'Adicionar relay';

  @override
  String get relayRemoveTooltip => 'Remover relay';

  @override
  String get relayKeepOneTooltip =>
      'A sua lista de relés precisa de pelo menos um relé';

  @override
  String get relayInboxOutboxEmpty =>
      'Nenhum relay de entrada/saída configurado';

  @override
  String get dmRelayAddTitle => 'Adicionar relay DM';

  @override
  String get dmRelaySectionTitle => 'Relays DM';

  @override
  String get dmRelayDescription =>
      'Relays que recebem as suas mensagens cifradas.';

  @override
  String get dmRelayAdd => 'Adicionar relay DM';

  @override
  String get dmRelayEmpty => 'Nenhum relay DM configurado';

  @override
  String get privateRelayAddTitle => 'Adicionar relay privado';

  @override
  String get privateRelaySectionTitle => 'Relays privados';

  @override
  String get privateRelayDescription =>
      'Relays que guardam os seus dados privados, como os rascunhos.';

  @override
  String get privateRelayAdd => 'Adicionar relay privado';

  @override
  String get privateRelayEmpty => 'Nenhum relay privado configurado';

  @override
  String get privateRelayLoadFailed =>
      'Não foi possível ler os seus relays privados. Volte a abrir esta página para tentar novamente.';

  @override
  String get bridgeAddTitle => 'Adicionar bridge';

  @override
  String get bridgeDomainLabel => 'Domínio do bridge';

  @override
  String get bridgeDomainHint => 'bridge.exemplo.com';

  @override
  String get bridgeInvalidDomain => 'Domínio inválido';

  @override
  String get bridgeSectionTitle => 'Bridges';

  @override
  String get bridgeDescription =>
      'Domínios que lhe dão um endereço de email normal.';

  @override
  String get bridgeAdd => 'Adicionar bridge';

  @override
  String get bridgeEmpty => 'Nenhum bridge configurado';

  @override
  String get bridgeDefault => 'Bridge padrão';

  @override
  String get blossomAddTitle => 'Adicionar servidor Blossom';

  @override
  String get blossomServerUrlLabel => 'URL do servidor';

  @override
  String get blossomServerUrlHint => 'https://blossom.exemplo.com';

  @override
  String get blossomInvalidUrl => 'URL de servidor inválida';

  @override
  String get blossomSectionTitle => 'Hospedagem de ficheiros';

  @override
  String get blossomDescription =>
      'Servidores que guardam os seus anexos e imagens.';

  @override
  String get blossomAdd => 'Adicionar servidor';

  @override
  String get blossomRemoveTooltip => 'Remover servidor';

  @override
  String get blossomEmpty => 'Nenhum servidor Blossom configurado';

  @override
  String get blossomInboxSectionTitle => 'Servidores de receção';

  @override
  String get blossomInboxDescription =>
      'Servidores que recebem os emails grandes que lhe enviam.';

  @override
  String get blossomInboxEmpty =>
      'Nenhum servidor de receção, os remetentes usam a sua hospedagem de ficheiros';

  @override
  String get connectivitySectionTitle => 'Conexão em tempo real';

  @override
  String connectivityConnectedCount(int connected, int total) {
    return '$connected de $total relays ligados';
  }

  @override
  String get connectivityConnected => 'Ligado';

  @override
  String get connectivityDisconnected => 'Sem ligação';

  @override
  String get connectivityDeviceOffline => 'Sem ligação de rede';

  @override
  String get syncStatusSectionTitle => 'Status de sincronização';

  @override
  String get syncStatusEmpty => 'Nenhum dado de sincronização disponível';

  @override
  String get syncStatusResync => 'Ressincronizar';

  @override
  String get syncStatusResyncSubtitle =>
      'Se a sua caixa de entrada parecer incompleta, transfira tudo novamente dos seus relays.';

  @override
  String get syncStatusBeginningOfTime => 'Início dos tempos';

  @override
  String get identitiesTitle => 'Identidades';

  @override
  String get identitiesEmptyTitle => 'Ainda não há identidades';

  @override
  String get identitiesEmptyMessage =>
      'Crie uma para enviar emails a partir de um endereço personalizado.';

  @override
  String get identitiesCreate => 'Criar identidade';

  @override
  String get accountsTitle => 'Contas';

  @override
  String get accountsRemove => 'Remover conta';

  @override
  String get accountsRemoveTitle => 'Remover esta conta?';

  @override
  String accountsRemoveMessage(String name) {
    return '$name será removida deste dispositivo e os seus dados locais serão apagados: e-mails, contactos e configurações. Nada é eliminado dos relays.';
  }

  @override
  String get accountsRemoveKeyWarning =>
      'Guarde primeiro o código de sincronização desta conta. Sem ele não poderá iniciar sessão novamente.';

  @override
  String get accountsRemoveLastWarning =>
      'Esta é a sua última conta, por isso a sessão será terminada.';

  @override
  String get accountsRemoveFailed => 'Não foi possível remover esta conta';

  @override
  String get accountSignerPrivateKey => 'Código de sincronização';

  @override
  String get accountSignerExtension => 'Extensão do navegador';

  @override
  String get accountSignerApp => 'Aplicação de assinatura';

  @override
  String get accountSignerBunker => 'Assinante remoto';

  @override
  String get accountSignerExternal => 'Assinante externo';

  @override
  String get debugToolsEmailTesting => 'Teste de emails';

  @override
  String get debugToolsCreateOldTrashed => 'Criar email antigo no lixo';

  @override
  String get debugToolsCreateOldTrashedDescription =>
      'Cria um email de teste no lixo com 31 dias. Use para testar a funcionalidade \"Eliminar emails antigos\".';

  @override
  String get debugToolsTriggerNotification => 'Acionar notificação de teste';

  @override
  String get debugToolsTriggerNotificationDescription =>
      'Mostra uma notificação local como se tivesse chegado um novo email, para testar a apresentação da notificação e o processamento do toque.';

  @override
  String get debugToolsSync => 'Sincronização';

  @override
  String get debugToolsClearSyncCoverage =>
      'Limpar a cobertura de sincronização';

  @override
  String get debugToolsClearSyncCoverageDescription =>
      'Esquece os períodos já obtidos de cada relay, para que o motor de sincronização volte a obter todo o histórico. Nenhuma mensagem é eliminada.';

  @override
  String get debugToolsHide => 'Ocultar as ferramentas de depuração';

  @override
  String get debugToolsHideDescription =>
      'Remove as ferramentas de depuração das Definições. Para as mostrar novamente, toque 7 vezes no cartão Nmail em \"Sobre\".';

  @override
  String get debugNotificationPermissionDenied =>
      'Permissão de notificações recusada.';

  @override
  String get folderInbox => 'Caixa de entrada';

  @override
  String get folderSent => 'Enviados';

  @override
  String get folderTrash => 'Lixo';

  @override
  String get folderArchive => 'Arquivo';

  @override
  String get folderRequests => 'Pedidos';

  @override
  String get folderSpam => 'Spam';

  @override
  String get folderScheduled => 'Agendados';

  @override
  String get folderDrafts => 'Rascunhos';

  @override
  String get inboxEmptyInbox => 'Ainda não há emails';

  @override
  String get inboxEmptySent => 'Nenhum email enviado';

  @override
  String get inboxEmptyTrash => 'O lixo está vazio';

  @override
  String get inboxEmptyArchive => 'O arquivo está vazio';

  @override
  String get inboxEmptyRequests => 'Sem pedidos';

  @override
  String get inboxEmptyRequestsHint =>
      'Os emails de novos remetentes chegam aqui. Aceite um remetente para receber os emails dele na caixa de entrada.';

  @override
  String get inboxEmptySpam => 'Sem spam';

  @override
  String get inboxSyncFromRelays => 'Atualizar';

  @override
  String get inboxSearch => 'Pesquisar';

  @override
  String get inboxSync => 'Atualizar';

  @override
  String get inboxMenu => 'Menu';

  @override
  String get inboxClearSelection => 'Limpar seleção';

  @override
  String inboxSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selecionados',
      one: '$count selecionado',
    );
    return '$_temp0';
  }

  @override
  String get inboxCopyNpub => 'Copiar npub';

  @override
  String get inboxCopyEmail => 'Copiar endereço de email';

  @override
  String get inboxAddAccount => 'Adicionar conta';

  @override
  String get inboxLogout => 'Terminar sessão';

  @override
  String get inboxAccount => 'Conta';

  @override
  String get inboxCompose => 'Escrever';

  @override
  String get inboxEditProfile => 'Editar perfil';

  @override
  String get inboxSettings => 'Definições';

  @override
  String get inboxDeleteOldEmailsTitle => 'Eliminar emails antigos';

  @override
  String inboxDeleteOldEmailsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emails',
      one: '$count email',
    );
    return 'Isto eliminará permanentemente $_temp0 com mais de 30 dias.\n\nEsta ação não pode ser anulada.';
  }

  @override
  String get inboxDeleteFailed => 'Falha ao eliminar';

  @override
  String inboxDeleteFailedDescription(String error) {
    return 'Falha ao eliminar emails: $error';
  }

  @override
  String inboxTrashCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emails no lixo',
      one: '$count email no lixo',
    );
    return '$_temp0';
  }

  @override
  String get inboxDeleteOlderThan30Days => 'Eliminar os com mais de 30 dias';

  @override
  String get inboxEmptyTrashAction => 'Esvaziar lixo';

  @override
  String get inboxEmptyTrashTitle => 'Esvaziar lixo?';

  @override
  String inboxEmptyTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'todos os $count emails',
      one: '$count email',
    );
    return 'Isto eliminará permanentemente $_temp0 do lixo.\n\nEsta ação não pode ser anulada.';
  }

  @override
  String inboxSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emails no spam',
      one: '$count email no spam',
    );
    return '$_temp0';
  }

  @override
  String get inboxEmptySpamAction => 'Esvaziar spam';

  @override
  String get inboxEmptySpamTitle => 'Esvaziar spam?';

  @override
  String inboxEmptySpamMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'todos os $count emails',
      one: '$count email',
    );
    return 'Isto eliminará permanentemente $_temp0 do spam.\n\nEsta ação não pode ser anulada.';
  }

  @override
  String inboxDeleteSelectedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emails',
      one: '$count email',
    );
    return 'Isto eliminará permanentemente $_temp0.\n\nEsta ação não pode ser anulada.';
  }

  @override
  String get inboxSearchHint => 'Pesquisar em todos os emails';

  @override
  String get inboxCloseSearch => 'Fechar pesquisa';

  @override
  String get inboxShowReadingPane => 'Mostrar painel de leitura';

  @override
  String get inboxHideReadingPane => 'Ocultar painel de leitura';

  @override
  String get inboxReadingPaneEmpty => 'Selecione um email';

  @override
  String get inboxSelectAll => 'Selecionar tudo';

  @override
  String get inboxMoreActions => 'Mais ações';

  @override
  String get emailReply => 'Responder';

  @override
  String get emailForward => 'Encaminhar';

  @override
  String get emailArchive => 'Arquivar';

  @override
  String get emailUnarchive => 'Desarquivar';

  @override
  String get emailMarkAsRead => 'Marcar como lido';

  @override
  String get emailMarkAsUnread => 'Marcar como não lido';

  @override
  String get emailMoveToTrash => 'Mover para o lixo';

  @override
  String get emailRestore => 'Restaurar';

  @override
  String get emailDeletePermanently => 'Eliminar permanentemente';

  @override
  String get emailNoSubject => '(Sem assunto)';

  @override
  String emailExtraRecipients(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mais $count destinatários',
      one: 'mais $count destinatário',
    );
    return '$_temp0';
  }

  @override
  String get emailUnread => 'Não lida';

  @override
  String emailAttachmentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anexos',
      one: '$count anexo',
    );
    return '$_temp0';
  }

  @override
  String get emailSelectRow => 'Selecionar';

  @override
  String get emailNotFound => 'Email não encontrado';

  @override
  String get emailPrevious => 'Email anterior';

  @override
  String get emailNext => 'Email seguinte';

  @override
  String emailSenderNpub(String npub) {
    return 'npub do remetente: $npub';
  }

  @override
  String get emailDeletePermanentlyTitle => 'Eliminar permanentemente?';

  @override
  String get emailDeletePermanentlyMessage => 'Esta ação não pode ser anulada.';

  @override
  String get emailDefaultFilename => 'email';

  @override
  String get emailAttachmentDefaultFilename => 'anexo';

  @override
  String emailSaved(String path) {
    return 'Email guardado: $path';
  }

  @override
  String emailSaveFailed(String error) {
    return 'Falha ao guardar o email: $error';
  }

  @override
  String get emailRawContentUnavailable =>
      'Não foi possível carregar o conteúdo do email';

  @override
  String get emailRepostFailedEvent => 'Falha ao obter evento para republicar';

  @override
  String get emailRepostSuccess => 'Email republicado com sucesso';

  @override
  String emailRepostFailed(String error) {
    return 'Falha ao republicar o email: $error';
  }

  @override
  String get emailAttachmentLoadFailed => 'Falha ao carregar o anexo';

  @override
  String get emailFileSaved => 'Anexo guardado em Transferências';

  @override
  String emailFileSaveFailed(String error) {
    return 'Falha ao guardar o ficheiro: $error';
  }

  @override
  String get emailShare => 'Partilhar';

  @override
  String emailFileShareFailed(String error) {
    return 'Falha ao partilhar o ficheiro: $error';
  }

  @override
  String emailDownloadedAllSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ficheiros transferidos com sucesso',
      one: '$count ficheiro transferido com sucesso',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedAllFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Falha ao transferir $count ficheiros',
      one: 'Falha ao transferir $count ficheiro',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedMixed(int success, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      success,
      locale: localeName,
      other: '$success ficheiros transferidos',
      one: '$success ficheiro transferido',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed falharam',
      one: '$failed falhou',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get emailDownload => 'Transferir';

  @override
  String get emailImageLoadFailed => 'Falha ao carregar a imagem';

  @override
  String get emailCopyImage => 'Copiar imagem';

  @override
  String get emailCopyImageFailed => 'Falha ao copiar a imagem';

  @override
  String get emailPdfLoadFailed => 'Falha ao carregar o PDF';

  @override
  String get emailActionReply => 'Responder';

  @override
  String get emailActionReplyAll => 'Responder a todos';

  @override
  String get emailActionForward => 'Encaminhar';

  @override
  String get emailActionArchive => 'Arquivar';

  @override
  String get emailActionUnarchive => 'Desarquivar';

  @override
  String get emailActionMarkRead => 'Marcar lido';

  @override
  String get emailActionMarkUnread => 'Marcar não lido';

  @override
  String get emailActionNip59 => 'Eventos NIP-59';

  @override
  String get emailActionRepost => 'Repostar';

  @override
  String get emailActionDownload => 'Transferir email';

  @override
  String get emailActionViewSource => 'Mostrar fonte';

  @override
  String get emailMoreActions => 'Mais ações';

  @override
  String get emailMoreOptions => 'Mais opções';

  @override
  String get emailShowRecipients => 'Mostrar destinatários';

  @override
  String get emailImagesHidden => 'Imagens ocultas por privacidade';

  @override
  String get emailLoadImages => 'Carregar imagens';

  @override
  String get emailRecipientTo => 'Para';

  @override
  String get emailRecipientCc => 'Cc';

  @override
  String get emailRecipientBcc => 'Cco';

  @override
  String get emailAttachmentsTitle => 'Anexos';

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
  String get emailDownloadAll => 'Transferir todos';

  @override
  String get emailDeliverySending => 'A enviar';

  @override
  String get emailDeliveryWaitingForNetwork => 'A aguardar ligação de rede';

  @override
  String emailDeliveryNotDeliveredTo(String names) {
    return 'Não entregue a $names';
  }

  @override
  String get emailDeliveryDetails => 'Detalhes';

  @override
  String get emailDeliveryRetry => 'Tentar novamente';

  @override
  String get emailDeliveryTitle => 'Estado do envio';

  @override
  String get emailDeliveryDelivered => 'Entregue';

  @override
  String get emailDeliveryNotDelivered => 'Não entregue';

  @override
  String get emailDeliveryHandedToBridge => 'Entregue à ponte';

  @override
  String get emailDeliveryAccepted => 'Aceite';

  @override
  String get emailDeliveryWaiting => 'Pendente';

  @override
  String get emailDeliveryRefused => 'Recusado';

  @override
  String get emailDeliveryBlob => 'Conteúdo encriptado';

  @override
  String get emailDeliverySelfCopy =>
      'A sua cópia, para os seus outros dispositivos';

  @override
  String get emailDeliveryNoRelayList =>
      'Sem lista de relés para receber emails';

  @override
  String get emailNip59Dismiss => 'Fechar';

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
  String get emailNip59NotAvailable => 'Não disponível';

  @override
  String get authHeaderTitle => 'Iniciar sessão no Nmail';

  @override
  String get authSyncCodeLabel => 'Código de sincronização';

  @override
  String get authInvalidSyncCode => 'Código de sincronização inválido';

  @override
  String get authShowSyncCode => 'Mostrar código de sincronização';

  @override
  String get authHideSyncCode => 'Ocultar código de sincronização';

  @override
  String get authLogIn => 'Iniciar sessão';

  @override
  String get authPasswordLabel => 'Palavra-passe';

  @override
  String get authWrongPassword => 'Palavra-passe incorreta';

  @override
  String get authBunkerConnectionFailed => 'Não foi possível ligar ao bunker';

  @override
  String get authBunkerApprovalRequired =>
      'Aprove este início de sessão no seu bunker';

  @override
  String get authBunkerOpenApproval => 'Abrir';

  @override
  String get authCreateAccount => 'Criar uma conta';

  @override
  String get authMoreOptions => 'Mais opções';

  @override
  String get authLogInWithExtension =>
      'Iniciar sessão com uma extensão do navegador';

  @override
  String get authInstallExtension => 'Instalar uma extensão do navegador';

  @override
  String get authLogInWithSignerApp =>
      'Iniciar sessão com uma aplicação de assinatura';

  @override
  String get authLogInWithNostrConnect => 'Iniciar sessão com Nostr Connect';

  @override
  String get authNostrConnectTitle =>
      'Digitalize com a sua aplicação de assinatura';

  @override
  String get authNostrConnectHint =>
      'Digitalize este código com a sua aplicação de assinatura Nostr, ou copie a ligação e cole-a lá.';

  @override
  String get authNostrConnectFailed =>
      'Não foi possível ligar à sua aplicação de assinatura. Feche esta janela e tente novamente.';

  @override
  String get authCopyLink => 'Copiar ligação';

  @override
  String get authRegisterPrompt => 'O que os outros devem ver?';

  @override
  String get authDisplayNameLabel => 'Nome de exibição';

  @override
  String get authDisplayNameHint => 'ex. Alice';

  @override
  String get authDisplayNamePublicHelper =>
      'Qualquer pessoa pode ver este nome, não apenas as pessoas a quem escreve.';

  @override
  String get authShareLanguage => 'Mostrar publicamente o meu idioma';

  @override
  String authShareLanguageBenefit(String language) {
    return '$language. Quem lhe escrever saberá que idioma usar.';
  }

  @override
  String get authBackToLogin => 'Voltar ao início de sessão';

  @override
  String get authUnableRetrieveCode =>
      'Não foi possível recuperar o código de sincronização';

  @override
  String get authYourSyncCode => 'Seu código de sincronização';

  @override
  String get authSyncCodeIntro =>
      'Este código é a chave da sua conta. Dá-lhe controlo total e permite-lhe:';

  @override
  String get authSyncCodeFeatureRestore =>
      'Restaurar a sua conta em qualquer dispositivo';

  @override
  String get authSyncCodeFeatureLogin =>
      'Iniciar sessão noutras aplicações Nostr';

  @override
  String get authSyncCodeWarning =>
      'Nunca partilhe este código com ninguém. Guarde-o num local seguro. Pode sempre encontrá-lo mais tarde em Definições.';

  @override
  String get authCopied => 'Copiado!';

  @override
  String get authCopySyncCode => 'Copiar código de sincronização';

  @override
  String get authContinueToInbox => 'Ir para a caixa de entrada';

  @override
  String get composeTitle => 'Nova mensagem';

  @override
  String get composeTo => 'Para';

  @override
  String get composeAddMore => 'Adicionar mais';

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
    return 'Enviar por SMTP para $address';
  }

  @override
  String get composeRecipientSendViaNostr => 'Enviar por Nostr';

  @override
  String composeRecipientMoveTo(String field) {
    return 'Mover para $field';
  }

  @override
  String get composeRecipientEdit => 'Editar';

  @override
  String composeRecipientNostrNotFound(String address) {
    return 'Nenhuma chave Nostr encontrada para $address';
  }

  @override
  String composeRecipientNostrUnreachable(String domain) {
    return '$domain não respondeu';
  }

  @override
  String get composeSubject => 'Assunto';

  @override
  String get composeAttachFile => 'Anexar ficheiro';

  @override
  String get composePlaceholder => 'Escreva o seu email';

  @override
  String get composeFrom => 'De';

  @override
  String get composeSendAs => 'Enviar como';

  @override
  String get composeFromNostrOnly => 'Apenas Nostr';

  @override
  String get composeCreateNewIdentity => 'Criar nova identidade';

  @override
  String get composeRemoveAttachment => 'Remover anexo';

  @override
  String get composeRenameAttachment => 'Mudar o nome do anexo';

  @override
  String get composeAttachmentFilename => 'Nome do ficheiro';

  @override
  String get composeSend => 'Enviar';

  @override
  String get composeMoreSendOptions => 'Mais opções de envio';

  @override
  String get composeSendAsDeniable => 'Enviar como privado negável';

  @override
  String get composeSendAsSigned => 'Enviar como privado assinado';

  @override
  String get composeSendAsPublic => 'Enviar como público';

  @override
  String get composeScheduleAsDeniable => 'Agendar como privado negável';

  @override
  String get composeScheduleAsSigned => 'Agendar como privado assinado';

  @override
  String get composeScheduleAsPublic => 'Agendar como público';

  @override
  String get composeModePrivateDeniableDescription =>
      'Email encriptado. Sem assinatura, por isso negável se necessário.';

  @override
  String get composeModePrivateSignedDescription =>
      'Email encriptado. A assinatura prova que é o autor.';

  @override
  String get composeModePublicDescription =>
      'Evento público que qualquer pessoa pode ler. Sem encriptação.';

  @override
  String get composePublicSendTitle => 'Tornar esta mensagem pública?';

  @override
  String get composePublicSendMessage =>
      'Não será encriptada. Qualquer pessoa a poderá ler, não apenas os destinatários.';

  @override
  String get composeResolvingNip05 => 'Resolvendo NIP-05...';

  @override
  String get contactSourceAddressBook => 'Livro de endereços';

  @override
  String get contactSourceEmailHistory => 'Histórico de emails';

  @override
  String get contactSourceFollowing => 'Seguindo';

  @override
  String get contactSourceCachedProfile => 'Perfil em cache';

  @override
  String get contactSourceNip05Verified => 'Verificado NIP-05';

  @override
  String get contactsTitle => 'Contactos';

  @override
  String get contactsAdd => 'Adicionar contacto';

  @override
  String get contactsAddButton => 'Adicionar';

  @override
  String get contactsAddToContacts => 'Adicionar aos contactos';

  @override
  String get personCardCompose => 'Escrever um email';

  @override
  String get personCardViewContact => 'Ver contacto';

  @override
  String get personCardCopyEmail => 'Copiar endereço de email';

  @override
  String personCardViaBridge(String bridge) {
    return 'Via $bridge';
  }

  @override
  String get contactsSync => 'Sincronizar contactos';

  @override
  String get contactsRetry => 'Tentar novamente atualizações pendentes';

  @override
  String get contactsSearchHint => 'Pesquisar contactos';

  @override
  String get contactsEmpty => 'Ainda não há contactos';

  @override
  String get contactsSearchEmpty => 'Nenhum contacto correspondente';

  @override
  String get contactsSelectPrompt => 'Selecione um contacto';

  @override
  String get contactsCreateTitle => 'Novo contacto';

  @override
  String get contactsEditTitle => 'Editar contacto';

  @override
  String get contactsNameLabel => 'Nome';

  @override
  String get contactsEmailsLabel => 'Endereços de email';

  @override
  String get contactsAddEmailHint => 'Adicionar endereço de email';

  @override
  String get contactsPhonesLabel => 'Números de telefone';

  @override
  String get contactsAddPhoneHint => 'Adicionar número de telefone';

  @override
  String get contactsMoreFields => 'Mais campos';

  @override
  String get contactsOrganizationLabel => 'Empresa';

  @override
  String get contactsJobTitleLabel => 'Cargo';

  @override
  String get contactsBirthdayLabel => 'Aniversário';

  @override
  String get contactsBirthdayAdd => 'Adicionar aniversário';

  @override
  String get contactsBirthdayDayLabel => 'Dia';

  @override
  String get contactsBirthdayMonthLabel => 'Mês';

  @override
  String get contactsBirthdayYearLabel => 'Ano';

  @override
  String get contactsNostrLabel => 'Identidades Nostr';

  @override
  String get contactsAddNostrHint =>
      'Adicionar npub, nprofile, chave pública hex ou NIP-05';

  @override
  String get contactsNoteLabel => 'Notas';

  @override
  String get contactsCancel => 'Cancelar';

  @override
  String get contactsSave => 'Guardar';

  @override
  String get contactsNameRequired => 'O nome é obrigatório';

  @override
  String contactsInvalidEmail(String value) {
    return 'Endereço de email inválido: $value';
  }

  @override
  String contactsInvalidPhone(String value) {
    return 'Número de telefone inválido: $value';
  }

  @override
  String contactsInvalidNostrIdentifier(String value) {
    return 'Identidade Nostr inválida: $value';
  }

  @override
  String get contactsEdit => 'Editar contacto';

  @override
  String get contactsCopyVCard => 'Copiar vCard';

  @override
  String get contactsVCardCopied => 'vCard copiado';

  @override
  String get contactsDelete => 'Eliminar';

  @override
  String get contactsDeleteTitle => 'Eliminar contacto?';

  @override
  String get contactsDeleteBody =>
      'Isto remove o contacto do seu livro de endereços privado.';

  @override
  String get contactsEmailsTitle => 'Email';

  @override
  String get contactsPhonesTitle => 'Telefone';

  @override
  String get contactsBirthdayTitle => 'Aniversário';

  @override
  String get contactsNostrTitle => 'Nostr';

  @override
  String get contactsNoteTitle => 'Notas';

  @override
  String get contactsCall => 'Ligar';

  @override
  String get contactsSendSms => 'Enviar SMS';

  @override
  String get contactsImport => 'Importar contactos';

  @override
  String get contactsExport => 'Exportar contactos';

  @override
  String get contactsExportEmpty => 'Não há contactos para exportar';

  @override
  String contactsExportSaved(String path) {
    return 'Contactos exportados: $path';
  }

  @override
  String contactsExportFailed(String error) {
    return 'Falha ao exportar os contactos: $error';
  }

  @override
  String get contactsExportFilename => 'contactos';

  @override
  String get contactsImportEmpty => 'Nenhum contacto encontrado no ficheiro';

  @override
  String contactsImportFailed(String error) {
    return 'Falha ao importar os contactos: $error';
  }

  @override
  String contactsImportSummary(int imported, int skipped) {
    return '$imported importados, $skipped ignorados';
  }

  @override
  String get contactsImportConflictTitle => 'Contactos já existentes';

  @override
  String contactsImportConflictBody(int count) {
    return '$count dos contactos importados já existem. Como tratá-los?';
  }

  @override
  String get contactsImportMergeAll => 'Unir tudo';

  @override
  String get contactsImportReplaceAll => 'Substituir tudo';

  @override
  String get contactsImportSkip => 'Ignorar duplicados';

  @override
  String get profileEditTitle => 'Editar perfil';

  @override
  String get profileShareTitle => 'Perfil';

  @override
  String get profileDisplayNameLabel => 'Nome de exibição';

  @override
  String get profileDisplayNameHint => 'O seu nome completo ou alcunha';

  @override
  String get profileUsernameLabel => 'Nome de utilizador';

  @override
  String get profileUsernameHint => 'identificador';

  @override
  String get profileAboutLabel => 'Sobre';

  @override
  String get profileAboutHint => 'Uma breve biografia sobre si';

  @override
  String get profileAdvanced => 'Avançado';

  @override
  String get profilePictureUrlLabel => 'URL da imagem';

  @override
  String get profilePictureUrlHint => 'https://exemplo.com/avatar.png';

  @override
  String get profileChangePicture => 'Alterar fotografia de perfil';

  @override
  String get profileLanguagesTitle => 'Idiomas';

  @override
  String get profileLanguagesDescription =>
      'Por ordem de preferência. O primeiro é o seu idioma principal.';

  @override
  String get profileLanguagesEmpty => 'Nenhum idioma definido';

  @override
  String get profileLanguageAdd => 'Adicionar idioma';

  @override
  String get profileLanguageAddTitle => 'Adicionar um idioma';

  @override
  String get profileLanguageSearchHint => 'Nome ou código, por exemplo es-AR';

  @override
  String get profileLanguageNoMatch => 'Nenhum idioma encontrado';

  @override
  String get profileLanguageRemoveTooltip => 'Remover idioma';

  @override
  String get profileLanguagesSuggested => 'Sugestões:';

  @override
  String get onboardingPage1Title => 'Bem-vindo ao Nmail';

  @override
  String get onboardingPage1Body =>
      'Descubra uma experiência de email descentralizada que o coloca no controlo. Uma nova forma de comunicar, centrada em si.';

  @override
  String get onboardingPage2Title => 'Uma rede sem donos';

  @override
  String get onboardingPage2Body =>
      'As suas mensagens passam pelo Nostr, uma rede global de servidores independentes. Nenhuma empresa é dona da sua caixa de entrada.';

  @override
  String get onboardingPage3Title => 'Liberdade de escolha';

  @override
  String get onboardingPage3Body =>
      'Nunca fica preso a um único fornecedor. Troque de bridges ou relays a qualquer momento sem perder a sua identidade ou contactos.';

  @override
  String get onboardingPage4Title => 'Uma identidade para tudo';

  @override
  String get onboardingPage4Body =>
      'Use a sua conta para enviar emails, seguir perfis ou usar outras aplicações. Uma identidade permanente que funciona em muitas aplicações diferentes.';

  @override
  String get onboardingAppUsageEmail => 'Email';

  @override
  String get onboardingAppUsageSocial => 'Rede social';

  @override
  String get onboardingAppUsageArticles => 'Artigos';

  @override
  String get onboardingAppUsageShortVideos => 'Vídeos curtos';

  @override
  String get onboardingAppUsageMusic => 'Música';

  @override
  String get onboardingAppUsageMessaging => 'Mensagens';

  @override
  String get onboardingAppUsageVideoCalls => 'Videochamadas';

  @override
  String get onboardingAppUsageAppStore => 'Loja de apps';

  @override
  String get onboardingAppUsageLiveStreaming => 'Diretos';

  @override
  String get onboardingAppUsageCommunities => 'Comunidades';

  @override
  String get onboardingAppUsagePayments => 'Pagamentos';

  @override
  String get onboardingPage5Title => 'Feito para o futuro';

  @override
  String get onboardingPage5Body =>
      'Tire partido de uma arquitetura moderna concebida para privacidade. O Nmail ajuda-o a fazer uma transição suave para uma forma mais segura e resiliente de comunicar.';

  @override
  String get onboardingPage6Title => 'Acesso antecipado';

  @override
  String get onboardingPage6Body =>
      'O Nmail e o protocolo por trás dele ainda são muito recentes. Tudo é feito para funcionar da melhor forma possível, mas podem ocorrer erros e algumas coisas podem parecer lentas ou em falta. Obrigado por ser um dos primeiros utilizadores. A sua paciência ajuda a moldar o que vem a seguir.';

  @override
  String get onboardingSkip => 'Ignorar';

  @override
  String get onboardingNext => 'Seguinte';

  @override
  String get onboardingDone => 'Concluído';

  @override
  String get createIdentityTitle => 'Criar identidade';

  @override
  String get createIdentityAddress => 'Endereço';

  @override
  String get createIdentityCustomUsername => 'Nome de utilizador personalizado';

  @override
  String get createIdentityBridge => 'Bridge';

  @override
  String get createIdentityNoBridges => 'Nenhum bridge disponível';

  @override
  String get createIdentityBridgeHint => 'bridge.com';

  @override
  String get createIdentityPreview => 'Pré-visualização';

  @override
  String get createIdentityPreviewEmpty =>
      'Introduza um endereço e selecione uma bridge para ver a pré-visualização';

  @override
  String get createIdentityAlreadyExists => 'Esta identidade já existe';

  @override
  String get leftRailSettings => 'Definições';

  @override
  String get linkOpenTitle => 'Abrir link?';

  @override
  String get linkCopied => 'Link copiado';

  @override
  String get debugNotAuthenticated => 'Não autenticado';

  @override
  String get debugTestEmailCreated =>
      'Email de teste criado e movido para o lixo (31 dias)';

  @override
  String get debugTestEmailPartial =>
      'Email criado e movido para o lixo, mas não foi possível atualizar o carimbo de data/hora';

  @override
  String get debugSyncCoverageCleared => 'Cobertura de sincronização limpa';

  @override
  String debugError(String error) {
    return 'Erro: $error';
  }

  @override
  String get composeSelectAttachments => 'Selecionar anexos';

  @override
  String composePickFilesFailed(String error) {
    return 'Falha ao selecionar ficheiros: $error';
  }

  @override
  String get composeFilePickerMissingTitle =>
      'Seletor de ficheiros indisponível';

  @override
  String get composeFilePickerMissingDescription =>
      'Ative a app de sistema Ficheiros ou instale um gestor de ficheiros.';

  @override
  String composeAttachmentsTooLarge(String files, String limit) {
    return 'Não foi possível anexar $files: os anexos estão limitados a $limit por email';
  }

  @override
  String get composePasteAsPlainText => 'Colar sem formatação';

  @override
  String get composePasteFailed =>
      'Não foi possível ler a área de transferência';

  @override
  String get composeForwardPartsFailed =>
      'Não foi possível carregar algumas imagens ou anexos';

  @override
  String get composeOriginalMessage => 'Mensagem original';

  @override
  String get composeRemoveQuote => 'Remover';

  @override
  String composeQuoteAttribution(String date, String time, String sender) {
    return 'A $date, às $time, $sender escreveu:';
  }

  @override
  String get composeForwardedMessage =>
      '---------- Mensagem reencaminhada ----------';

  @override
  String composeForwardFrom(String sender) {
    return 'De: $sender';
  }

  @override
  String composeForwardDate(String date, String time) {
    return 'Data: $date, às $time';
  }

  @override
  String composeForwardSubject(String subject) {
    return 'Assunto: $subject';
  }

  @override
  String composeForwardTo(String recipients) {
    return 'Para: $recipients';
  }

  @override
  String composeForwardCc(String recipients) {
    return 'Cc: $recipients';
  }

  @override
  String get composeInvalidRecipient => 'Formato de destinatário inválido';

  @override
  String get composeAddRecipient => 'Adicione pelo menos um destinatário';

  @override
  String get composeSendFailed => 'Falha ao enviar o email';

  @override
  String composeRecipientLanguages(String name, String languages) {
    return 'Idiomas de $name: $languages';
  }

  @override
  String composeRecipientsUnreachable(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names não têm lista de relés e não podem receber emails',
      one: '$names não tem lista de relés e não pode receber emails',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUnchecked(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Não foi possível verificar se $names podem receber emails. Verifique a sua ligação.',
      one:
          'Não foi possível verificar se $names pode receber emails. Verifique a sua ligação.',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUncheckedQueued(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ainda não foi possível verificar se $names podem receber emails. O seu email será enviado assim que voltar a estar online.',
      one:
          'Ainda não foi possível verificar se $names pode receber emails. O seu email será enviado assim que voltar a estar online.',
    );
    return '$_temp0';
  }

  @override
  String get composeSenderUnreachable =>
      'A sua conta não tem lista de relés. Adicione uma nas definições para enviar emails.';

  @override
  String get composeScheduleSend => 'Agendar envio';

  @override
  String get composeScheduleClear => 'Remover agendamento';

  @override
  String get composeScheduleTimePast => 'Escolha uma hora no futuro';

  @override
  String get composeScheduleFailed => 'Falha ao agendar o email';

  @override
  String get scheduledEmpty => 'Não há emails agendados';

  @override
  String scheduledSendsAt(String time) {
    return 'Envio $time';
  }

  @override
  String get scheduledCancel => 'Cancelar envio';

  @override
  String get scheduledCancelFailed => 'Falha ao cancelar o email agendado';

  @override
  String get scheduledStatusPending => 'A aguardar confirmação';

  @override
  String get scheduledStatusScheduled => 'Agendado';

  @override
  String get scheduledStatusSending => 'A enviar';

  @override
  String get scheduledStatusOverdue => 'Atrasado';

  @override
  String get scheduledStatusFailed => 'Falhou';

  @override
  String get scheduledStatusError => 'Rejeitado';

  @override
  String get draftsEmpty => 'Sem rascunhos';

  @override
  String get draftsNoRecipients => 'Sem destinatários';

  @override
  String get draftsDeleteFailed => 'Falha ao eliminar o rascunho';

  @override
  String get draftOpenFailed => 'Falha ao abrir o rascunho';

  @override
  String get draftSaveFailed => 'Falha ao guardar o rascunho';

  @override
  String get composeDiscardDraft => 'Descartar rascunho';

  @override
  String get composeDiscardDraftTitle => 'Descartar este rascunho?';

  @override
  String get composeDiscardDraftMessage =>
      'Será eliminado de todos os seus dispositivos.';

  @override
  String get profileLoadFailed => 'Falha ao carregar dados do perfil';

  @override
  String get profileSelectPicture => 'Selecionar fotografia de perfil';

  @override
  String get profileUploadError => 'Ocorreu um erro durante o envio';

  @override
  String get profileUpdateFailed => 'Falha ao atualizar o perfil';

  @override
  String get authEnterUsername => 'Introduza um nome de utilizador';

  @override
  String createIdentityFailed(String error) {
    return 'Falha ao criar identidade: $error';
  }

  @override
  String get dateYesterday => 'Ontem';

  @override
  String get notFoundTitle => 'Página não encontrada';

  @override
  String get notFoundBackToInbox => 'Voltar à caixa de entrada';

  @override
  String get startupErrorTitle => 'O Nmail não conseguiu iniciar';

  @override
  String get startupErrorBody =>
      'Falhou o carregamento dos dados locais. Copie os detalhes abaixo e comunique-os no GitHub para que o problema possa ser corrigido.';

  @override
  String get startupErrorWebHint =>
      'As causas habituais são o armazenamento do site bloqueado, uma janela privada ou uma extensão do navegador. Tente recarregar a página ou permita que este site guarde dados.';

  @override
  String get startupErrorDetails => 'Detalhes do erro';

  @override
  String get startupErrorCopyDetails => 'Copiar detalhes';

  @override
  String get startupErrorReport => 'Comunicar no GitHub';

  @override
  String get backgroundPresetAnimatedWaves => 'Ondas animadas';

  @override
  String get backgroundPresetSoftGradient => 'Gradiente suave';

  @override
  String get backgroundPresetBloomImage => 'Floração';

  @override
  String get relaySetupSearching => 'A procurar a sua lista de relés...';

  @override
  String get relaySetupUnreachableTitle => 'Nenhum relé acessível';

  @override
  String get relaySetupUnreachableDescription =>
      'Enquanto nenhum relé responder, não é possível saber se a sua lista existe. Verifique a ligação e tente novamente.';

  @override
  String get relaySetupRetry => 'Tentar novamente';

  @override
  String get relaySetupMissingTitle => 'Não encontrámos a sua lista de relés';

  @override
  String get relaySetupMissingDescription =>
      'A sua lista de relés diz às aplicações onde vive a sua conta. Se tiver uma, diga-nos onde procurar. Caso contrário, pode criar uma agora.';

  @override
  String get relaySetupHintLabel => 'Onde devemos procurar?';

  @override
  String get relaySetupHintHelper =>
      'Um relé, um endereço Nostr ou um nprofile. Pode ser o de outra pessoa.';

  @override
  String get relaySetupHintHint => 'wss://relay.example.com';

  @override
  String get relaySetupHintErrorEmpty =>
      'Introduza um relé, um endereço Nostr ou um nprofile';

  @override
  String get relaySetupHintErrorNpub =>
      'Um npub não contém qualquer relé. Use um nprofile, um endereço Nostr ou um URL de relé.';

  @override
  String get relaySetupHintErrorMalformed =>
      'Isto não é um relé, nem um endereço Nostr, nem um nprofile';

  @override
  String get relaySetupSearch => 'Procurar';

  @override
  String get relaySetupHintNotFound =>
      'Aí não existe nenhuma lista de relés para a sua conta';

  @override
  String get relaySetupHintUnreachable =>
      'Não foi possível contactar esse relé';

  @override
  String get relaySetupHintNip05NotFound =>
      'Esse endereço Nostr não indica qualquer relé';

  @override
  String get relaySetupHintNip05Unreachable =>
      'Não foi possível resolver esse endereço Nostr';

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
  String get relaySetupSearchAgain => 'Procurar noutro sítio';

  @override
  String get relaySetupOr => 'ou';

  @override
  String get relaySetupCreate => 'Criar uma nova lista de relés';

  @override
  String get relaySetupCreateDescription =>
      'Pode alterá-la a qualquer momento nas definições.';

  @override
  String get mailboxFolders => 'Pastas';

  @override
  String get mailboxTags => 'Etiquetas';

  @override
  String get mailboxNewFolder => 'Nova pasta';

  @override
  String get mailboxNewTag => 'Nova etiqueta';

  @override
  String get mailboxEditFolder => 'Editar pasta';

  @override
  String get mailboxEditTag => 'Editar etiqueta';

  @override
  String get mailboxEdit => 'Editar';

  @override
  String get mailboxName => 'Nome';

  @override
  String get mailboxNameTaken => 'Este nome já está a ser utilizado';

  @override
  String get mailboxColor => 'Cor';

  @override
  String get mailboxColorAuto => 'Cor automática';

  @override
  String colorName(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'red': 'Vermelho',
      'pink': 'Rosa',
      'orange': 'Laranja',
      'yellow': 'Amarelo',
      'green': 'Verde',
      'darkGreen': 'Verde-escuro',
      'lightBlue': 'Azul-claro',
      'cyan': 'Ciano',
      'blue': 'Azul',
      'lavender': 'Lavanda',
      'purple': 'Roxo',
      'gray': 'Cinzento',
      'brown': 'Castanho',
      'other': 'Cor',
    });
    return '$_temp0';
  }

  @override
  String get mailboxColorCustom => 'Cor personalizada';

  @override
  String get mailboxColorHue => 'Matiz';

  @override
  String get mailboxColorHex => 'Código hexadecimal';

  @override
  String get mailboxRules => 'Regras';

  @override
  String get mailboxRulesFolderHelp =>
      'Os emails que cumprem todas as condições preenchidas vão para esta pasta.';

  @override
  String get mailboxRulesTagHelp =>
      'Os emails que cumprem todas as condições preenchidas recebem esta etiqueta.';

  @override
  String get mailboxRuleFrom => 'De';

  @override
  String get mailboxRuleFromHint => 'github.com, alice@example.com';

  @override
  String get mailboxRuleListHelper => 'Separe vários valores com vírgulas';

  @override
  String get mailboxRuleSubject => 'O assunto contém';

  @override
  String get mailboxRuleAttachment => 'Anexos';

  @override
  String get mailboxRuleAnyAttachment => 'Qualquer';

  @override
  String get mailboxRuleWithAttachment => 'Com';

  @override
  String get mailboxRuleWithoutAttachment => 'Sem';

  @override
  String mailboxRuleSummaryFrom(String values) {
    return 'De $values';
  }

  @override
  String mailboxRuleSummarySubject(String values) {
    return 'O assunto contém $values';
  }

  @override
  String get mailboxRuleSummaryWithAttachment => 'Com anexos';

  @override
  String get mailboxRuleSummaryWithoutAttachment => 'Sem anexos';

  @override
  String get mailboxSaveFailed => 'Não foi possível guardar. Tente novamente.';

  @override
  String mailboxDeleteTitle(String name) {
    return 'Eliminar \"$name\"?';
  }

  @override
  String mailboxDeleteFolderMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Os seus $count emails voltam para a caixa de entrada ou para Enviados.',
      one: 'O seu email volta para a caixa de entrada ou para Enviados.',
      zero: 'A pasta está vazia.',
    );
    return '$_temp0';
  }

  @override
  String mailboxDeleteTagMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A etiqueta é retirada de $count emails.',
      one: 'A etiqueta é retirada de 1 email.',
      zero: 'Nenhum email tem esta etiqueta.',
    );
    return '$_temp0';
  }

  @override
  String get mailboxMoveTo => 'Mover para';

  @override
  String get mailboxApply => 'Aplicar';

  @override
  String get mailboxAppliedByRule => 'Aplicada por uma regra';

  @override
  String get mailboxNoFolders =>
      'Crie uma pasta para arrumar os emails à mão ou com uma regra.';

  @override
  String get mailboxNoTags =>
      'Crie uma etiqueta para marcar os emails à mão ou com uma regra.';

  @override
  String mailboxRemoveTag(String name) {
    return 'Remover $name';
  }

  @override
  String get mailboxEmptyFolder => 'Esta pasta está vazia';

  @override
  String get mailboxEmptyTag => 'Nenhum email tem esta etiqueta';

  @override
  String get mailboxSettingsTitle => 'Pastas e etiquetas';

  @override
  String mailboxUnreadCount(int count) {
    return '$count por ler';
  }

  @override
  String mailboxPendingSenders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count remetentes em espera',
      one: '$count remetente em espera',
    );
    return '$_temp0';
  }

  @override
  String get senderAccept => 'Aceitar remetente';

  @override
  String get senderBlock => 'Bloquear remetente';

  @override
  String get senderUnblock => 'Desbloquear remetente';

  @override
  String get senderVerdictFailed => 'Não foi possível atualizar o remetente';

  @override
  String get requestsAccept => 'Aceitar';

  @override
  String get requestsBlock => 'Bloquear';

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
  String get requestsAcceptAll => 'Aceitar todos';

  @override
  String get requestsAcceptAllTitle => 'Aceitar todos os remetentes?';

  @override
  String requestsAcceptAllMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Os $count remetentes em Pedidos serão aceites e os emails deles movidos para a caixa de entrada.',
      one:
          'O remetente em Pedidos será aceite e os emails dele movidos para a caixa de entrada.',
    );
    return '$_temp0';
  }

  @override
  String get emailRequestBanner =>
      'Aceite este remetente para receber os emails dele na caixa de entrada.';

  @override
  String get emailBlockedBanner => 'Bloqueou este remetente.';

  @override
  String pendingSendersBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count novos remetentes aguardam em Pedidos',
      one: '$count novo remetente aguarda em Pedidos',
    );
    return '$_temp0';
  }

  @override
  String get pendingSendersBannerReview => 'Rever';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Versão $version disponível';
  }

  @override
  String get settingsUpdateInstall => 'Atualizar';

  @override
  String get settingsUpdateReload => 'Recarregar';

  @override
  String get leftRailSettingsUpdateAvailable =>
      'Definições, atualização disponível';

  @override
  String get inboxMenuUpdateAvailable => 'Menu, atualização disponível';

  @override
  String get settingsBackup => 'Cópia de segurança';

  @override
  String get backupIntro =>
      'Uma cópia de segurança é um ficheiro com os seus emails, pastas, rascunhos, definições e contactos. Os seus emails continuam cifrados no ficheiro: só a sua chave os pode abrir. Guarde-a num local seguro para recuperar o seu correio se um servidor o perder.';

  @override
  String get backupExport => 'Exportar uma cópia de segurança';

  @override
  String get backupExportSubtitle =>
      'Guarde toda a sua caixa de correio num ficheiro';

  @override
  String get backupRestore => 'Restaurar uma cópia de segurança';

  @override
  String get backupRestoreSubtitle =>
      'Recupere os emails de uma cópia de segurança desta conta';

  @override
  String backupExportSaved(String path) {
    return 'Cópia de segurança guardada: $path';
  }

  @override
  String backupExportMissingBlobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Não foi possível incluir $count emails grandes: o seu conteúdo não está disponível',
      one:
          'Não foi possível incluir 1 email grande: o seu conteúdo não está disponível',
    );
    return '$_temp0';
  }

  @override
  String backupExportFailed(String error) {
    return 'Falha ao exportar a cópia de segurança: $error';
  }

  @override
  String get backupRestored => 'Cópia de segurança restaurada';

  @override
  String backupRestoreRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos inválidos foram ignorados',
      one: '1 elemento inválido foi ignorado',
    );
    return '$_temp0';
  }

  @override
  String get backupRestoreWrongAccount =>
      'Esta cópia de segurança pertence a outra conta. Mude para essa conta e restaure-a novamente.';

  @override
  String get backupRestoreInvalidFile =>
      'Este ficheiro não é uma cópia de segurança do Nmail';

  @override
  String backupRestoreFailed(String error) {
    return 'Falha ao restaurar a cópia de segurança: $error';
  }

  @override
  String get backupMailTitle => 'Outras apps de email';

  @override
  String get backupMailDescription =>
      'Um ficheiro mbox por pasta, que o Thunderbird, o Apple Mail e a maioria das apps de email conseguem importar. Os seus emails não estão cifrados no ficheiro.';

  @override
  String get backupExportMail => 'Exportar emails';

  @override
  String backupExportMailSaved(String path) {
    return 'Emails exportados: $path';
  }

  @override
  String backupExportMailMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Não foi possível incluir $count emails: o seu conteúdo não está disponível',
      one:
          'Não foi possível incluir 1 email: o seu conteúdo não está disponível',
    );
    return '$_temp0';
  }

  @override
  String backupExportMailFailed(String error) {
    return 'Falha ao exportar os emails: $error';
  }

  @override
  String get settingsStorage => 'Armazenamento';

  @override
  String get storageIntro =>
      'O Nmail guarda neste dispositivo os seus emails e os eventos Nostr que os trouxeram, para funcionar offline e reconstruir a sua caixa sem rede.';

  @override
  String get storageOnDevice => 'Neste dispositivo';

  @override
  String get storageMail => 'Emails';

  @override
  String get storageMailSubtitle => 'Os seus emails decifrados, prontos a ler';

  @override
  String get storageNostrEvents => 'Eventos Nostr';

  @override
  String get storageNostrEventsSubtitle =>
      'Os eventos recebidos dos seus relays, tal como chegaram';

  @override
  String get storageLargeEmails => 'Emails grandes';

  @override
  String get storageLargeEmailsSubtitle =>
      'Demasiado pesados para um evento Nostr, guardados cifrados';

  @override
  String get storageAttachments => 'Anexos';

  @override
  String get storageAttachmentsSubtitle =>
      'Cópias extraídas dos seus emails, recriadas quando necessário';

  @override
  String get storageCleanUp => 'Limpeza';

  @override
  String get storageCleanUpDescription =>
      'Remove as cópias dos anexos: o Nmail recria-as a partir do respetivo email quando os abre. Também compacta as bases de dados. Os seus emails ficam neste dispositivo.';

  @override
  String get storageFreeSpace => 'Libertar espaço';

  @override
  String storageFreeSpaceSubtitle(String size) {
    return '$size a libertar sem perder nada';
  }

  @override
  String get storageNothingToFree => 'Nada a libertar por agora';

  @override
  String storageFreeSpaceFailed(String error) {
    return 'Não foi possível libertar espaço: $error';
  }

  @override
  String get emailNotDownloaded => 'Email não transferido';

  @override
  String emailNotDownloadedSized(String size) {
    return 'Email não transferido ($size)';
  }

  @override
  String get emailNotDownloadedDescription =>
      'Este email excede o limite de transferência automática do respetivo remetente.';

  @override
  String emailDownloadSized(String size) {
    return 'Transferir ($size)';
  }

  @override
  String get emailDownloadFailed => 'Não foi possível transferir este email';

  @override
  String get settingsAutoDownload => 'Transferência automática';

  @override
  String get settingsAutoDownloadDescription =>
      'Um email acima do tamanho escolhido aguarda até o transferir. Dos remetentes bloqueados, só são transferidos os emails pequenos.';

  @override
  String get settingsAutoDownloadAccepted => 'Remetentes aceites';

  @override
  String get settingsAutoDownloadOthers => 'Remetentes em Pedidos';

  @override
  String get settingsAutoDownloadSmallOnly => 'Apenas emails pequenos';

  @override
  String get settingsAutoDownloadAlways => 'Sempre';

  @override
  String settingsAutoDownloadUpTo(String size) {
    return 'Até $size';
  }

  @override
  String signerRequestsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pedidos à espera do seu assinante',
      one: '$count pedido à espera do seu assinante',
    );
    return '$_temp0';
  }

  @override
  String get signerRequestsTitle => 'À espera do seu assinante';

  @override
  String signerRequestsHint(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'browserExtension': 'Aprove na sua extensão do navegador.',
      'signerApp': 'Aprove na sua aplicação de assinatura.',
      'bunker': 'Aprove no seu assinante remoto.',
      'other': 'Aprove no seu assinante.',
    });
    return '$_temp0';
  }

  @override
  String signerRequestsSign(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count assinaturas',
      one: '$count assinatura',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsEncrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count encriptações',
      one: '$count encriptação',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsDecrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count desencriptações',
      one: '$count desencriptação',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsConnect(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pedidos de ligação',
      one: '$count pedido de ligação',
    );
    return '$_temp0';
  }

  @override
  String get getTheApp => 'Transferir a app';

  @override
  String getAppDownloadFor(String platform) {
    return 'Transferir para $platform';
  }

  @override
  String get getAppTitle => 'O Nmail em todos os seus dispositivos';

  @override
  String get getAppBody =>
      'Inicie sessão com a mesma conta para encontrar todos os seus emails.';

  @override
  String get getAppInstallZapstore => 'Instalar com o Zapstore';

  @override
  String get getAppDownloadApk => 'Transferir o APK';

  @override
  String get getAppAllDownloads => 'Todas as transferências no GitHub';

  @override
  String get menuAbout => 'Acerca do Nmail';

  @override
  String get menuHide => 'Ocultar Nmail';

  @override
  String get menuHideOthers => 'Ocultar outras';

  @override
  String get menuShowAll => 'Mostrar tudo';

  @override
  String get menuQuit => 'Sair do Nmail';

  @override
  String get menuEdit => 'Edição';

  @override
  String get menuRedo => 'Refazer';

  @override
  String get menuView => 'Visualização';

  @override
  String get menuWindow => 'Janela';

  @override
  String get menuMinimize => 'Minimizar';

  @override
  String get menuZoom => 'Zoom';

  @override
  String get menuBringAllToFront => 'Passar tudo para a frente';

  @override
  String get menuHelp => 'Ajuda';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionSave => 'Salvar';

  @override
  String get actionDelete => 'Excluir';

  @override
  String get actionAdd => 'Adicionar';

  @override
  String get actionClear => 'Limpar';

  @override
  String get actionContinue => 'Continuar';

  @override
  String get actionCopy => 'Copiar';

  @override
  String get actionOpen => 'Abrir';

  @override
  String get actionReset => 'Redefinir';

  @override
  String get actionUndo => 'Desfazer';

  @override
  String get actionRemove => 'Remover';

  @override
  String get actionRename => 'Renomear';

  @override
  String get actionDiscard => 'Descartar';

  @override
  String get actionKeepEditing => 'Continuar editando';

  @override
  String get actionFinish => 'Concluir';

  @override
  String get discardChangesTitle => 'Descartar alterações?';

  @override
  String get discardChangesMessage =>
      'Você tem alterações não salvas. Sair agora irá descartá-las.';

  @override
  String get stateLoadingEllipsis => 'Carregando...';

  @override
  String get stateResetting => 'Redefinindo...';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsAppearance => 'Aparência';

  @override
  String get settingsBackground => 'Fundo';

  @override
  String get settingsDynamicTheme => 'Tema dinâmico';

  @override
  String get settingsDynamicThemeSubtitle =>
      'Gerar cores a partir da imagem de fundo';

  @override
  String get settingsThemeColor => 'Cor do tema';

  @override
  String get settingsPaletteStyle => 'Estilo da paleta';

  @override
  String settingsPaletteStyleName(String style) {
    String _temp0 = intl.Intl.selectLogic(style, {
      'tonalSpot': 'Tonal',
      'fidelity': 'Fidelidade',
      'monochrome': 'Monocromático',
      'neutral': 'Neutro',
      'vibrant': 'Vibrante',
      'expressive': 'Expressivo',
      'content': 'Conteúdo',
      'rainbow': 'Arco-íris',
      'fruitSalad': 'Salada de frutas',
      'other': 'Tonal',
    });
    return '$_temp0';
  }

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Padrão do sistema';

  @override
  String get settingsLanguageDialogTitle => 'Escolher um idioma';

  @override
  String get settingsNotifications => 'Notificações';

  @override
  String get settingsMessages => 'Mensagens';

  @override
  String get settingsEnableNotifications => 'Ativar notificações';

  @override
  String get settingsEnableNotificationsSubtitle =>
      'Seja notificado quando um novo e-mail chegar.';

  @override
  String get notificationChannelName => 'E-mails';

  @override
  String get notificationChannelDescription => 'Notificações de novos e-mails';

  @override
  String get notificationNewEmail => 'Novo e-mail';

  @override
  String get settingsUnifiedPushDistributorMissingTitle =>
      'Notificações push indisponíveis';

  @override
  String get settingsUnifiedPushDistributorMissingSubtitle =>
      'Instale um distribuidor UnifiedPush como o Sunup para receber notificações em segundo plano.';

  @override
  String get settingsUnifiedPushDistributorInstallSunup => 'Instalar Sunup';

  @override
  String get settingsAlwaysLoadImages => 'Sempre carregar imagens';

  @override
  String get settingsAlwaysLoadImagesSubtitle =>
      'Imagens são bloqueadas por padrão para privacidade';

  @override
  String get settingsScreenSecurity => 'Segurança da tela';

  @override
  String get settingsScreenSecuritySubtitle =>
      'Bloqueia capturas de tela e oculta o conteúdo nos apps recentes';

  @override
  String get settingsPreferNostr => 'Receber por Nostr';

  @override
  String get settingsPreferNostrSubtitle =>
      'Desativado, os e-mails enviados aos seus endereços NIP-05 passam por SMTP';

  @override
  String get settingsPreferNostrSaveFailed =>
      'Não foi possível salvar. Tente de novo.';

  @override
  String get settingsIdentities => 'Identidades';

  @override
  String get settingsEmailSignatureDefault => 'Enviado com Nmail';

  @override
  String get signaturesTitle => 'Assinaturas';

  @override
  String get signaturesListHeader => 'Suas assinaturas';

  @override
  String signaturesEmptyDescription(String text) {
    return 'Até você criar uma, os e-mails terminam com \"$text\".';
  }

  @override
  String get signaturesLegacyName => 'Assinatura';

  @override
  String get signaturesNew => 'Nova assinatura';

  @override
  String get signaturesEdit => 'Editar assinatura';

  @override
  String get signaturesDefaultHeader => 'Padrão';

  @override
  String get signaturesDefaultDescription =>
      'Para os endereços sem escolha própria.';

  @override
  String get signatureUseNew => 'Novos e-mails';

  @override
  String get signatureUseReply => 'Respostas e encaminhamentos';

  @override
  String get signatureNone => 'Sem assinatura';

  @override
  String signatureInheritDefault(String name) {
    return 'Padrão ($name)';
  }

  @override
  String get signatureName => 'Nome';

  @override
  String get signatureNameHint => 'Por exemplo: Trabalho, Pessoal';

  @override
  String get signatureNameTaken => 'Outra assinatura já tem este nome';

  @override
  String get signatureContent => 'Conteúdo';

  @override
  String get signatureContentHint => 'Seu nome, cargo, links...';

  @override
  String get signatureAddImage => 'Adicionar uma imagem';

  @override
  String get signatureImageFailed => 'Não foi possível adicionar a imagem.';

  @override
  String get signatureSaveFailed => 'Não foi possível salvar. Tente de novo.';

  @override
  String signatureDeleteTitle(String name) {
    return 'Excluir \"$name\"?';
  }

  @override
  String get signatureDeleteMessage =>
      'Os endereços que a usam enviarão sem assinatura.';

  @override
  String get composeSignatureImagesFailed =>
      'Não foi possível carregar as imagens da assinatura. O e-mail vai sem elas.';

  @override
  String get settingsDohServer => 'Servidor DNS-over-HTTPS';

  @override
  String get settingsDohServerDescription =>
      'Verifica se um endereço Nostr também recebe e-mails.';

  @override
  String get settingsDohServerHelper =>
      'Deixe em branco para usar o servidor padrão.';

  @override
  String get settingsDohServerInvalid => 'Digite um endereço https://';

  @override
  String get settingsSchedulerDvms => 'Envio agendado';

  @override
  String get settingsSchedulerDvmsDescription =>
      'Estes serviços enviam seus e-mails no horário escolhido. Basta que um esteja online.';

  @override
  String get settingsSchedulerDvmAdd => 'Adicionar um serviço';

  @override
  String get settingsSchedulerDvmDefault => 'Serviço padrão';

  @override
  String get settingsSchedulerDvmSilent => 'Não responde';

  @override
  String get settingsSchedulerDvmHelper =>
      'Digite um npub, ou um nprofile para indicar também os relays dele.';

  @override
  String get settingsSchedulerDvmInvalid => 'Digite um npub ou um nprofile';

  @override
  String get settingsSchedulerDvmSaveFailed =>
      'Não foi possível salvar. Tente de novo.';

  @override
  String get settingsHosting => 'Hospedagem';

  @override
  String get settingsDebugTools => 'Ferramentas de depuração';

  @override
  String get aboutDebugToolsUnlocked =>
      'As ferramentas de depuração agora estão disponíveis em Configurações';

  @override
  String get settingsCopySyncCode => 'Copiar código de sincronização';

  @override
  String get settingsSyncCodeCopied => 'Código de sincronização copiado';

  @override
  String get settingsSyncCodeAuthReason =>
      'Qualquer pessoa com seu código de sincronização pode acessar sua conta.';

  @override
  String get settingsSyncCodeAuthMacosReason =>
      'copiar seu código de sincronização';

  @override
  String get deviceAuthTitle => 'Confirme sua identidade';

  @override
  String get settingsLogOut => 'Sair';

  @override
  String get actionLogOut => 'Sair';

  @override
  String get logoutDialogTitle => 'Sair desta conta?';

  @override
  String get logoutDialogMessage =>
      'Esta conta e seus dados locais são removidos deste dispositivo. Suas mensagens continuam nos seus relays e voltam quando você entrar novamente.';

  @override
  String get settingsResetApplication => 'Redefinir aplicativo';

  @override
  String get settingsResetConfirmMessage =>
      'Isso excluirá todos os dados locais, incluindo configurações e imagens de fundo, e fará logout.\n\nEsta ação não pode ser desfeita.';

  @override
  String get settingsResetApplicationFailed =>
      'Não foi possível redefinir o aplicativo';

  @override
  String get settingsDeleteAccount => 'Excluir conta';

  @override
  String get settingsDeleteAccountTitle => 'Excluir esta conta?';

  @override
  String get settingsDeleteAccountMessage =>
      'Seus relays são solicitados a apagar suas mensagens e seu perfil, e a conta é removida deste dispositivo.';

  @override
  String get settingsDeleteAccountWarning =>
      'Esta ação não pode ser desfeita. Nada do que for apagado pode ser recuperado.';

  @override
  String get settingsDeleteAccountConfirmWord => 'EXCLUIR';

  @override
  String settingsDeleteAccountConfirmLabel(String word) {
    return 'Digite $word para confirmar';
  }

  @override
  String get settingsDeleteAccountSignFailed =>
      'A solicitação não foi assinada. Nada foi excluído.';

  @override
  String get accountDeletedTitle => 'Conta excluída deste dispositivo';

  @override
  String accountDeletedRelayCount(int erased, int total) {
    return '$erased de $total relays apagaram seus dados';
  }

  @override
  String get accountDeletedRelayErased => 'Apagado';

  @override
  String get accountDeletedRelayNotErased => 'Não apagado';

  @override
  String get accountDeletedRelayPending => 'Enviando';

  @override
  String get accountDeletedPendingNote =>
      'Os relays restantes serão contatados novamente na próxima vez que você abrir o app.';

  @override
  String get settingsAbout => 'Sobre';

  @override
  String get settingsDeveloper => 'Desenvolvedor';

  @override
  String get settingsLicense => 'Licença';

  @override
  String get settingsSourceCode => 'Código-fonte';

  @override
  String get settingsSourceCodeSubtitle => 'Ver no GitHub';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidade';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Detalhes de privacidade para a Apple App Store';

  @override
  String get settingsEarlyAccess => 'Acesso antecipado';

  @override
  String get settingsEarlyAccessMessage =>
      'O Nmail e o protocolo por trás dele ainda são muito jovens. Tudo é feito para funcionar da melhor forma possível, mas podem ocorrer bugs e algumas coisas podem parecer lentas ou ausentes. Obrigado por ser um dos primeiros usuários.';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Escuro';

  @override
  String get settingsCommunityThemes => 'Temas da comunidade';

  @override
  String get communityThemesFilterAll => 'Todos';

  @override
  String get communityThemesSearchHint => 'Pesquisar temas';

  @override
  String get communityThemesWithImage => 'Com imagem';

  @override
  String get communityThemesWithoutImage => 'Sem imagem';

  @override
  String get communityThemesEmpty => 'Nenhum tema encontrado';

  @override
  String get communityThemesRetry => 'Tentar novamente';

  @override
  String get communityThemesImageError =>
      'Não foi possível baixar a imagem de fundo deste tema';

  @override
  String get communityThemesAllColors => 'Todas as cores';

  @override
  String get communityThemesNoMatch =>
      'Nenhum tema corresponde a esses filtros';

  @override
  String get communityThemesSensitive => 'Conteúdo sensível';

  @override
  String get communityThemesUnfollowedImage =>
      'Imagem de alguém que você não segue';

  @override
  String get communityThemesUnfollowedNotice =>
      'As imagens de pessoas que você não segue estão ocultas.';

  @override
  String get communityThemesShowAll => 'Mostrar tudo';

  @override
  String get communityThemesShowImage => 'Mostrar imagem';

  @override
  String get communityThemesUnfollowedShownNotice =>
      'As imagens de pessoas que você não segue estão visíveis.';

  @override
  String get communityThemesHideAll => 'Ocultar tudo';

  @override
  String get communityThemesHideImage => 'Ocultar imagem';

  @override
  String get communityThemesShow => 'Mostrar';

  @override
  String get communityThemesShare => 'Compartilhar meu tema';

  @override
  String get communityThemesShareName => 'Nome do tema';

  @override
  String get communityThemesSharePublic =>
      'Todos poderão ver e aplicar este tema.';

  @override
  String get communityThemesSharePublicWithImage =>
      'Todos poderão ver e aplicar este tema, incluindo a imagem de fundo.';

  @override
  String get communityThemesShareNsfw => 'Conteúdo NSFW';

  @override
  String get communityThemesShareAction => 'Compartilhar';

  @override
  String get communityThemesShareError =>
      'Não foi possível compartilhar seu tema';

  @override
  String communityThemesShareCopy(String title) {
    return 'Sua aparência já é o tema publicado \"$title\". Altere-a para compartilhar um novo tema.';
  }

  @override
  String get communityThemesShareCopyUnnamed =>
      'Sua aparência já é um tema publicado. Altere-a para compartilhar um novo tema.';

  @override
  String get communityThemeApply => 'Aplicar';

  @override
  String get communityThemeCurrent => 'Tema atual';

  @override
  String get communityThemeCopyLink => 'Copiar link';

  @override
  String communityThemeByAuthor(String name) {
    return 'Por $name';
  }

  @override
  String get communityThemeNotFound => 'Tema não encontrado';

  @override
  String get communityThemeMuteAuthor => 'Silenciar autor';

  @override
  String communityThemeMuteTitle(String name) {
    return 'Silenciar $name?';
  }

  @override
  String get communityThemeMuteMessage =>
      'Você não verá mais os temas dessa pessoa.';

  @override
  String get communityThemeMuteAction => 'Silenciar';

  @override
  String get communityThemeMuteError => 'Não foi possível silenciar este autor';

  @override
  String get communityThemeReport => 'Denunciar tema';

  @override
  String get communityThemeReportTitle => 'Denunciar este tema';

  @override
  String get communityThemeReportNudity => 'Nudez ou conteúdo sexual';

  @override
  String get communityThemeReportProfanity => 'Conteúdo ofensivo ou de ódio';

  @override
  String get communityThemeReportIllegal => 'Conteúdo ilegal';

  @override
  String get communityThemeReportSpam => 'Spam';

  @override
  String get communityThemeReportOther => 'Outro';

  @override
  String get communityThemeReportAuthor => 'Denunciar também o autor';

  @override
  String get communityThemeReportAuthorHint =>
      'Abrange todo o conteúdo dessa pessoa, não só os temas.';

  @override
  String get communityThemeReportPublic => 'Todos poderão ver sua denúncia.';

  @override
  String get communityThemeReportAction => 'Denunciar';

  @override
  String get communityThemeReportError => 'Não foi possível enviar a denúncia';

  @override
  String get settingsBackgroundDefaultLabel => 'Cor do sistema';

  @override
  String get settingsBackgroundSelectLabel => 'Selecionar imagem de fundo';

  @override
  String get settingsBackgroundDeleteLabel => 'Excluir imagem de fundo';

  @override
  String get settingsBackgroundAddLabel => 'Adicionar imagem de fundo';

  @override
  String get settingsBackgroundDeleteTitle => 'Excluir fundo';

  @override
  String get settingsBackgroundDeleteMessage =>
      'Remover esta imagem dos seus fundos salvos?';

  @override
  String get settingsBackgroundDeleteFailed => 'Falha ao excluir a imagem';

  @override
  String get settingsBackgroundDialogTitle => 'Fundo';

  @override
  String get settingsBackgroundSelectFile => 'Selecionar arquivo';

  @override
  String get settingsBackgroundPasteUrl => 'Colar URL';

  @override
  String get settingsBackgroundUrlTitle => 'URL do fundo';

  @override
  String get settingsBackgroundUrlHint => 'https://exemplo.com/imagem.jpg';

  @override
  String get settingsBackgroundCopyFailed => 'Falha ao copiar a imagem';

  @override
  String get settingsBackgroundUrlError =>
      'Imagem inacessível (erro de CORS ou rede)';

  @override
  String get settingsBackgroundDownloadFailed => 'Falha ao baixar a imagem';

  @override
  String get hostingRecommended => 'Recomendados:';

  @override
  String hostingWillBeAddedAs(String url) {
    return 'Será adicionado como: $url';
  }

  @override
  String get relayAddTitle => 'Adicionar relay';

  @override
  String get relayUrlLabel => 'URL do relay';

  @override
  String get relayUrlHint => 'wss://relay.exemplo.com';

  @override
  String get relayInvalidUrl => 'URL de relay inválida';

  @override
  String get relayDirection => 'Direção';

  @override
  String get relayReadWrite => 'Leitura e escrita';

  @override
  String get relayRead => 'Leitura';

  @override
  String get relayWrite => 'Escrita';

  @override
  String get relayReadWriteDescription => 'Ambas ao mesmo tempo';

  @override
  String get relayReadDescription => 'Recebe o que é destinado a você';

  @override
  String get relayWriteDescription => 'Publica da sua conta';

  @override
  String get relayMarkerReadWrite => 'leitura/escrita';

  @override
  String get relayMarkerRead => 'leitura';

  @override
  String get relayMarkerWrite => 'escrita';

  @override
  String get relayInboxOutboxTitle => 'Relays de entrada e saída';

  @override
  String get relayInboxOutboxDescription =>
      'Relays onde sua conta publica e lê.';

  @override
  String get relayAdd => 'Adicionar relay';

  @override
  String get relayRemoveTooltip => 'Remover relay';

  @override
  String get relayKeepOneTooltip =>
      'Sua lista de relays precisa de pelo menos um relay';

  @override
  String get relayInboxOutboxEmpty =>
      'Nenhum relay de entrada/saída configurado';

  @override
  String get dmRelayAddTitle => 'Adicionar relay DM';

  @override
  String get dmRelaySectionTitle => 'Relays DM';

  @override
  String get dmRelayDescription =>
      'Relays que recebem suas mensagens criptografadas.';

  @override
  String get dmRelayAdd => 'Adicionar relay DM';

  @override
  String get dmRelayEmpty => 'Nenhum relay DM configurado';

  @override
  String get privateRelayAddTitle => 'Adicionar relay privado';

  @override
  String get privateRelaySectionTitle => 'Relays privados';

  @override
  String get privateRelayDescription =>
      'Relays que armazenam seus dados privados, como rascunhos.';

  @override
  String get privateRelayAdd => 'Adicionar relay privado';

  @override
  String get privateRelayEmpty => 'Nenhum relay privado configurado';

  @override
  String get privateRelayLoadFailed =>
      'Não foi possível ler seus relays privados. Abra esta página de novo para tentar novamente.';

  @override
  String get bridgeAddTitle => 'Adicionar bridge';

  @override
  String get bridgeDomainLabel => 'Domínio do bridge';

  @override
  String get bridgeDomainHint => 'bridge.exemplo.com';

  @override
  String get bridgeInvalidDomain => 'Domínio inválido';

  @override
  String get bridgeSectionTitle => 'Bridges';

  @override
  String get bridgeDescription =>
      'Domínios que dão a você um endereço de e-mail comum.';

  @override
  String get bridgeAdd => 'Adicionar bridge';

  @override
  String get bridgeEmpty => 'Nenhum bridge configurado';

  @override
  String get bridgeDefault => 'Bridge padrão';

  @override
  String get blossomAddTitle => 'Adicionar servidor Blossom';

  @override
  String get blossomServerUrlLabel => 'URL do servidor';

  @override
  String get blossomServerUrlHint => 'https://blossom.exemplo.com';

  @override
  String get blossomInvalidUrl => 'URL de servidor inválida';

  @override
  String get blossomSectionTitle => 'Hospedagem de arquivos';

  @override
  String get blossomDescription =>
      'Servidores que guardam seus anexos e imagens.';

  @override
  String get blossomAdd => 'Adicionar servidor';

  @override
  String get blossomRemoveTooltip => 'Remover servidor';

  @override
  String get blossomEmpty => 'Nenhum servidor Blossom configurado';

  @override
  String get blossomInboxSectionTitle => 'Servidores de recebimento';

  @override
  String get blossomInboxDescription =>
      'Servidores que recebem os e-mails grandes enviados para você.';

  @override
  String get blossomInboxEmpty =>
      'Nenhum servidor de recebimento, os remetentes usam sua hospedagem de arquivos';

  @override
  String get connectivitySectionTitle => 'Conexão em tempo real';

  @override
  String connectivityConnectedCount(int connected, int total) {
    return '$connected de $total relays conectados';
  }

  @override
  String get connectivityConnected => 'Conectado';

  @override
  String get connectivityDisconnected => 'Sem conexão';

  @override
  String get connectivityDeviceOffline => 'Sem conexão de rede';

  @override
  String get syncStatusSectionTitle => 'Status de sincronização';

  @override
  String get syncStatusEmpty => 'Nenhum dado de sincronização disponível';

  @override
  String get syncStatusResync => 'Ressincronizar';

  @override
  String get syncStatusResyncSubtitle =>
      'Se sua caixa de entrada parecer incompleta, baixe tudo novamente dos seus relays.';

  @override
  String get syncStatusBeginningOfTime => 'Início dos tempos';

  @override
  String get identitiesTitle => 'Identidades';

  @override
  String get identitiesEmptyTitle => 'Nenhuma identidade ainda';

  @override
  String get identitiesEmptyMessage =>
      'Crie uma para enviar e-mails a partir de um endereço personalizado.';

  @override
  String get identitiesCreate => 'Criar identidade';

  @override
  String get accountsTitle => 'Contas';

  @override
  String get accountsRemove => 'Remover conta';

  @override
  String get accountsRemoveTitle => 'Remover esta conta?';

  @override
  String accountsRemoveMessage(String name) {
    return '$name será removida deste dispositivo e seus dados locais serão apagados: e-mails, contatos e configurações. Nada é excluído dos relays.';
  }

  @override
  String get accountsRemoveKeyWarning =>
      'Salve primeiro o código de sincronização desta conta. Sem ele você não conseguirá entrar novamente.';

  @override
  String get accountsRemoveLastWarning =>
      'Esta é sua última conta, então você será desconectado.';

  @override
  String get accountsRemoveFailed => 'Não foi possível remover esta conta';

  @override
  String get accountSignerPrivateKey => 'Código de sincronização';

  @override
  String get accountSignerExtension => 'Extensão do navegador';

  @override
  String get accountSignerApp => 'App de assinatura';

  @override
  String get accountSignerBunker => 'Assinante remoto';

  @override
  String get accountSignerExternal => 'Assinante externo';

  @override
  String get debugToolsEmailTesting => 'Teste de e-mails';

  @override
  String get debugToolsCreateOldTrashed => 'Criar e-mail antigo na lixeira';

  @override
  String get debugToolsCreateOldTrashedDescription =>
      'Cria um e-mail de teste na lixeira com 31 dias. Use para testar o recurso \"Excluir e-mails antigos\".';

  @override
  String get debugToolsTriggerNotification => 'Disparar notificação de teste';

  @override
  String get debugToolsTriggerNotificationDescription =>
      'Mostra uma notificação local como se um novo e-mail tivesse chegado, para testar a exibição da notificação e o tratamento do toque.';

  @override
  String get debugToolsSync => 'Sincronização';

  @override
  String get debugToolsClearSyncCoverage => 'Limpar cobertura de sincronização';

  @override
  String get debugToolsClearSyncCoverageDescription =>
      'Esquece quais períodos já foram buscados de cada relay, para que o mecanismo de sincronização busque todo o histórico novamente. Nenhuma mensagem é excluída.';

  @override
  String get debugToolsHide => 'Ocultar ferramentas de depuração';

  @override
  String get debugToolsHideDescription =>
      'Remove as ferramentas de depuração de Configurações. Para exibi-las novamente, toque 7 vezes no cartão do Nmail em \"Sobre\".';

  @override
  String get debugNotificationPermissionDenied =>
      'Permissão de notificações negada.';

  @override
  String get folderInbox => 'Caixa de entrada';

  @override
  String get folderSent => 'Enviados';

  @override
  String get folderTrash => 'Lixeira';

  @override
  String get folderArchive => 'Arquivo';

  @override
  String get folderRequests => 'Solicitações';

  @override
  String get folderSpam => 'Spam';

  @override
  String get folderScheduled => 'Agendados';

  @override
  String get folderDrafts => 'Rascunhos';

  @override
  String get inboxEmptyInbox => 'Nenhum e-mail ainda';

  @override
  String get inboxEmptySent => 'Nenhum e-mail enviado';

  @override
  String get inboxEmptyTrash => 'A lixeira está vazia';

  @override
  String get inboxEmptyArchive => 'O arquivo está vazio';

  @override
  String get inboxEmptyRequests => 'Nenhuma solicitação';

  @override
  String get inboxEmptyRequestsHint =>
      'Os e-mails de novos remetentes chegam aqui. Aceite um remetente para receber os e-mails dele na caixa de entrada.';

  @override
  String get inboxEmptySpam => 'Nenhum spam';

  @override
  String get inboxSyncFromRelays => 'Atualizar';

  @override
  String get inboxSearch => 'Pesquisar';

  @override
  String get inboxSync => 'Atualizar';

  @override
  String get inboxMenu => 'Menu';

  @override
  String get inboxClearSelection => 'Limpar seleção';

  @override
  String inboxSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selecionados',
      one: '$count selecionado',
    );
    return '$_temp0';
  }

  @override
  String get inboxCopyNpub => 'Copiar npub';

  @override
  String get inboxCopyEmail => 'Copiar endereço de e-mail';

  @override
  String get inboxAddAccount => 'Adicionar conta';

  @override
  String get inboxLogout => 'Sair';

  @override
  String get inboxAccount => 'Conta';

  @override
  String get inboxCompose => 'Escrever';

  @override
  String get inboxEditProfile => 'Editar perfil';

  @override
  String get inboxSettings => 'Configurações';

  @override
  String get inboxDeleteOldEmailsTitle => 'Excluir e-mails antigos';

  @override
  String inboxDeleteOldEmailsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count e-mails',
      one: '$count e-mail',
    );
    return 'Isso excluirá permanentemente $_temp0 com mais de 30 dias.\n\nEsta ação não pode ser desfeita.';
  }

  @override
  String get inboxDeleteFailed => 'Falha na exclusão';

  @override
  String inboxDeleteFailedDescription(String error) {
    return 'Falha ao excluir e-mails: $error';
  }

  @override
  String inboxTrashCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count e-mails na lixeira',
      one: '$count e-mail na lixeira',
    );
    return '$_temp0';
  }

  @override
  String get inboxDeleteOlderThan30Days => 'Excluir os com mais de 30 dias';

  @override
  String get inboxEmptyTrashAction => 'Esvaziar lixeira';

  @override
  String get inboxEmptyTrashTitle => 'Esvaziar lixeira?';

  @override
  String inboxEmptyTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'todos os $count e-mails',
      one: '$count e-mail',
    );
    return 'Isso excluirá permanentemente $_temp0 da lixeira.\n\nEsta ação não pode ser desfeita.';
  }

  @override
  String inboxSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count e-mails no spam',
      one: '$count e-mail no spam',
    );
    return '$_temp0';
  }

  @override
  String get inboxEmptySpamAction => 'Esvaziar spam';

  @override
  String get inboxEmptySpamTitle => 'Esvaziar spam?';

  @override
  String inboxEmptySpamMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'todos os $count e-mails',
      one: '$count e-mail',
    );
    return 'Isso excluirá permanentemente $_temp0 do spam.\n\nEsta ação não pode ser desfeita.';
  }

  @override
  String inboxDeleteSelectedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count e-mails',
      one: '$count e-mail',
    );
    return 'Isso excluirá permanentemente $_temp0.\n\nEsta ação não pode ser desfeita.';
  }

  @override
  String get inboxSearchHint => 'Pesquisar em todos os e-mails';

  @override
  String get inboxCloseSearch => 'Fechar pesquisa';

  @override
  String get inboxShowReadingPane => 'Mostrar painel de leitura';

  @override
  String get inboxHideReadingPane => 'Ocultar painel de leitura';

  @override
  String get inboxReadingPaneEmpty => 'Selecione um e-mail';

  @override
  String get inboxSelectAll => 'Selecionar tudo';

  @override
  String get inboxMoreActions => 'Mais ações';

  @override
  String get emailReply => 'Responder';

  @override
  String get emailForward => 'Encaminhar';

  @override
  String get emailArchive => 'Arquivar';

  @override
  String get emailUnarchive => 'Desarquivar';

  @override
  String get emailMarkAsRead => 'Marcar como lido';

  @override
  String get emailMarkAsUnread => 'Marcar como não lido';

  @override
  String get emailMoveToTrash => 'Mover para lixeira';

  @override
  String get emailRestore => 'Restaurar';

  @override
  String get emailDeletePermanently => 'Excluir permanentemente';

  @override
  String get emailNoSubject => '(Sem assunto)';

  @override
  String emailExtraRecipients(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mais $count destinatários',
      one: 'mais $count destinatário',
    );
    return '$_temp0';
  }

  @override
  String get emailUnread => 'Não lida';

  @override
  String emailAttachmentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anexos',
      one: '$count anexo',
    );
    return '$_temp0';
  }

  @override
  String get emailSelectRow => 'Selecionar';

  @override
  String get emailNotFound => 'E-mail não encontrado';

  @override
  String get emailPrevious => 'E-mail anterior';

  @override
  String get emailNext => 'Próximo e-mail';

  @override
  String emailSenderNpub(String npub) {
    return 'npub do remetente: $npub';
  }

  @override
  String get emailDeletePermanentlyTitle => 'Excluir permanentemente?';

  @override
  String get emailDeletePermanentlyMessage =>
      'Esta ação não pode ser desfeita.';

  @override
  String get emailDefaultFilename => 'email';

  @override
  String get emailAttachmentDefaultFilename => 'anexo';

  @override
  String emailSaved(String path) {
    return 'E-mail salvo: $path';
  }

  @override
  String emailSaveFailed(String error) {
    return 'Falha ao salvar o e-mail: $error';
  }

  @override
  String get emailRawContentUnavailable =>
      'Não foi possível carregar o conteúdo do e-mail';

  @override
  String get emailRepostFailedEvent => 'Falha ao obter evento para repostar';

  @override
  String get emailRepostSuccess => 'E-mail repostado com sucesso';

  @override
  String emailRepostFailed(String error) {
    return 'Falha ao repostar o e-mail: $error';
  }

  @override
  String get emailAttachmentLoadFailed => 'Falha ao carregar o anexo';

  @override
  String get emailFileSaved => 'Anexo salvo em Downloads';

  @override
  String emailFileSaveFailed(String error) {
    return 'Falha ao salvar o arquivo: $error';
  }

  @override
  String get emailShare => 'Compartilhar';

  @override
  String emailFileShareFailed(String error) {
    return 'Falha ao compartilhar o arquivo: $error';
  }

  @override
  String emailDownloadedAllSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos baixados com sucesso',
      one: '$count arquivo baixado com sucesso',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedAllFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Falha ao baixar $count arquivos',
      one: 'Falha ao baixar $count arquivo',
    );
    return '$_temp0';
  }

  @override
  String emailDownloadedMixed(int success, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      success,
      locale: localeName,
      other: '$success arquivos baixados',
      one: '$success arquivo baixado',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed falharam',
      one: '$failed falhou',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get emailDownload => 'Baixar';

  @override
  String get emailImageLoadFailed => 'Falha ao carregar a imagem';

  @override
  String get emailCopyImage => 'Copiar imagem';

  @override
  String get emailCopyImageFailed => 'Falha ao copiar a imagem';

  @override
  String get emailPdfLoadFailed => 'Falha ao carregar o PDF';

  @override
  String get emailActionReply => 'Responder';

  @override
  String get emailActionReplyAll => 'Responder a todos';

  @override
  String get emailActionForward => 'Encaminhar';

  @override
  String get emailActionArchive => 'Arquivar';

  @override
  String get emailActionUnarchive => 'Desarquivar';

  @override
  String get emailActionMarkRead => 'Marcar lido';

  @override
  String get emailActionMarkUnread => 'Marcar não lido';

  @override
  String get emailActionNip59 => 'Eventos NIP-59';

  @override
  String get emailActionRepost => 'Repostar';

  @override
  String get emailActionDownload => 'Baixar e-mail';

  @override
  String get emailActionViewSource => 'Mostrar fonte';

  @override
  String get emailMoreActions => 'Mais ações';

  @override
  String get emailMoreOptions => 'Mais opções';

  @override
  String get emailShowRecipients => 'Mostrar destinatários';

  @override
  String get emailImagesHidden => 'Imagens ocultas por privacidade';

  @override
  String get emailLoadImages => 'Carregar imagens';

  @override
  String get emailRecipientTo => 'Para';

  @override
  String get emailRecipientCc => 'Cc';

  @override
  String get emailRecipientBcc => 'Cco';

  @override
  String get emailAttachmentsTitle => 'Anexos';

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
  String get emailDownloadAll => 'Baixar todos';

  @override
  String get emailDeliverySending => 'Enviando';

  @override
  String get emailDeliveryWaitingForNetwork => 'Aguardando conexão de rede';

  @override
  String emailDeliveryNotDeliveredTo(String names) {
    return 'Não entregue a $names';
  }

  @override
  String get emailDeliveryDetails => 'Detalhes';

  @override
  String get emailDeliveryRetry => 'Tentar novamente';

  @override
  String get emailDeliveryTitle => 'Status do envio';

  @override
  String get emailDeliveryDelivered => 'Entregue';

  @override
  String get emailDeliveryNotDelivered => 'Não entregue';

  @override
  String get emailDeliveryHandedToBridge => 'Entregue à ponte';

  @override
  String get emailDeliveryAccepted => 'Aceito';

  @override
  String get emailDeliveryWaiting => 'Pendente';

  @override
  String get emailDeliveryRefused => 'Recusado';

  @override
  String get emailDeliveryBlob => 'Conteúdo criptografado';

  @override
  String get emailDeliverySelfCopy =>
      'Sua cópia, para seus outros dispositivos';

  @override
  String get emailDeliveryNoRelayList =>
      'Sem lista de relays para receber e-mails';

  @override
  String get emailNip59Dismiss => 'Fechar';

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
  String get emailNip59NotAvailable => 'Não disponível';

  @override
  String get authHeaderTitle => 'Entrar no Nmail';

  @override
  String get authSyncCodeLabel => 'Código de sincronização';

  @override
  String get authInvalidSyncCode => 'Código de sincronização inválido';

  @override
  String get authShowSyncCode => 'Mostrar código de sincronização';

  @override
  String get authHideSyncCode => 'Ocultar código de sincronização';

  @override
  String get authLogIn => 'Entrar';

  @override
  String get authPasswordLabel => 'Senha';

  @override
  String get authWrongPassword => 'Senha incorreta';

  @override
  String get authBunkerConnectionFailed =>
      'Não foi possível conectar ao bunker';

  @override
  String get authBunkerApprovalRequired => 'Aprove este login no seu bunker';

  @override
  String get authBunkerOpenApproval => 'Abrir';

  @override
  String get authCreateAccount => 'Criar uma conta';

  @override
  String get authMoreOptions => 'Mais opções';

  @override
  String get authLogInWithExtension => 'Entrar com uma extensão do navegador';

  @override
  String get authInstallExtension => 'Instalar uma extensão do navegador';

  @override
  String get authLogInWithSignerApp => 'Entrar com um app de assinatura';

  @override
  String get authLogInWithNostrConnect => 'Entrar com Nostr Connect';

  @override
  String get authNostrConnectTitle => 'Escaneie com seu app de assinatura';

  @override
  String get authNostrConnectHint =>
      'Escaneie este código com seu app de assinatura Nostr, ou copie o link e cole nele.';

  @override
  String get authNostrConnectFailed =>
      'Não foi possível conectar ao seu app de assinatura. Feche esta janela e tente novamente.';

  @override
  String get authCopyLink => 'Copiar link';

  @override
  String get authRegisterPrompt => 'O que os outros devem ver?';

  @override
  String get authDisplayNameLabel => 'Nome de exibição';

  @override
  String get authDisplayNameHint => 'ex. Alice';

  @override
  String get authDisplayNamePublicHelper =>
      'Qualquer pessoa pode ver este nome, não só as pessoas para quem você escreve.';

  @override
  String get authShareLanguage => 'Mostrar meu idioma publicamente';

  @override
  String authShareLanguageBenefit(String language) {
    return '$language. Quem escrever para você saberá qual idioma usar.';
  }

  @override
  String get authBackToLogin => 'Voltar para login';

  @override
  String get authUnableRetrieveCode =>
      'Não foi possível recuperar o código de sincronização';

  @override
  String get authYourSyncCode => 'Seu código de sincronização';

  @override
  String get authSyncCodeIntro =>
      'Este código é a chave da sua conta. Ele dá controle total e permite que você:';

  @override
  String get authSyncCodeFeatureRestore =>
      'Restaure sua conta em qualquer dispositivo';

  @override
  String get authSyncCodeFeatureLogin => 'Entre em outros aplicativos Nostr';

  @override
  String get authSyncCodeWarning =>
      'Nunca compartilhe este código com ninguém. Guarde-o em um lugar seguro. Você sempre poderá encontrá-lo depois em Configurações.';

  @override
  String get authCopied => 'Copiado!';

  @override
  String get authCopySyncCode => 'Copiar código de sincronização';

  @override
  String get authContinueToInbox => 'Ir para a caixa de entrada';

  @override
  String get composeTitle => 'Nova mensagem';

  @override
  String get composeTo => 'Para';

  @override
  String get composeAddMore => 'Adicionar mais';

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
    return 'Enviar por SMTP para $address';
  }

  @override
  String get composeRecipientSendViaNostr => 'Enviar por Nostr';

  @override
  String composeRecipientMoveTo(String field) {
    return 'Mover para $field';
  }

  @override
  String get composeRecipientEdit => 'Editar';

  @override
  String composeRecipientNostrNotFound(String address) {
    return 'Nenhuma chave Nostr encontrada para $address';
  }

  @override
  String composeRecipientNostrUnreachable(String domain) {
    return '$domain não respondeu';
  }

  @override
  String get composeSubject => 'Assunto';

  @override
  String get composeAttachFile => 'Anexar arquivo';

  @override
  String get composePlaceholder => 'Escreva seu e-mail';

  @override
  String get composeFrom => 'De';

  @override
  String get composeSendAs => 'Enviar como';

  @override
  String get composeFromNostrOnly => 'Apenas Nostr';

  @override
  String get composeCreateNewIdentity => 'Criar nova identidade';

  @override
  String get composeRemoveAttachment => 'Remover anexo';

  @override
  String get composeRenameAttachment => 'Renomear anexo';

  @override
  String get composeAttachmentFilename => 'Nome do arquivo';

  @override
  String get composeSend => 'Enviar';

  @override
  String get composeMoreSendOptions => 'Mais opções de envio';

  @override
  String get composeSendAsDeniable => 'Enviar como privado negável';

  @override
  String get composeSendAsSigned => 'Enviar como privado assinado';

  @override
  String get composeSendAsPublic => 'Enviar como público';

  @override
  String get composeScheduleAsDeniable => 'Agendar como privado negável';

  @override
  String get composeScheduleAsSigned => 'Agendar como privado assinado';

  @override
  String get composeScheduleAsPublic => 'Agendar como público';

  @override
  String get composeModePrivateDeniableDescription =>
      'E-mail criptografado. Sem assinatura, então negável se necessário.';

  @override
  String get composeModePrivateSignedDescription =>
      'E-mail criptografado. A assinatura prova que você é o autor.';

  @override
  String get composeModePublicDescription =>
      'Evento público que qualquer pessoa pode ler. Sem criptografia.';

  @override
  String get composePublicSendTitle => 'Tornar esta mensagem pública?';

  @override
  String get composePublicSendMessage =>
      'Ela não será criptografada. Qualquer pessoa poderá lê-la, não apenas os destinatários.';

  @override
  String get composeResolvingNip05 => 'Resolvendo NIP-05...';

  @override
  String get contactSourceAddressBook => 'Catálogo de endereços';

  @override
  String get contactSourceEmailHistory => 'Histórico de e-mails';

  @override
  String get contactSourceFollowing => 'Seguindo';

  @override
  String get contactSourceCachedProfile => 'Perfil em cache';

  @override
  String get contactSourceNip05Verified => 'Verificado NIP-05';

  @override
  String get contactsTitle => 'Contatos';

  @override
  String get contactsAdd => 'Adicionar contato';

  @override
  String get contactsAddButton => 'Adicionar';

  @override
  String get contactsAddToContacts => 'Adicionar aos contatos';

  @override
  String get personCardCompose => 'Escrever um e-mail';

  @override
  String get personCardViewContact => 'Ver contato';

  @override
  String get personCardCopyEmail => 'Copiar endereço de e-mail';

  @override
  String personCardViaBridge(String bridge) {
    return 'Via $bridge';
  }

  @override
  String get contactsSync => 'Sincronizar contatos';

  @override
  String get contactsRetry => 'Tentar novamente atualizações pendentes';

  @override
  String get contactsSearchHint => 'Pesquisar contatos';

  @override
  String get contactsEmpty => 'Ainda não há contatos';

  @override
  String get contactsSearchEmpty => 'Nenhum contato correspondente';

  @override
  String get contactsSelectPrompt => 'Selecione um contato';

  @override
  String get contactsCreateTitle => 'Novo contato';

  @override
  String get contactsEditTitle => 'Editar contato';

  @override
  String get contactsNameLabel => 'Nome';

  @override
  String get contactsEmailsLabel => 'Endereços de e-mail';

  @override
  String get contactsAddEmailHint => 'Adicionar endereço de e-mail';

  @override
  String get contactsPhonesLabel => 'Números de telefone';

  @override
  String get contactsAddPhoneHint => 'Adicionar número de telefone';

  @override
  String get contactsMoreFields => 'Mais campos';

  @override
  String get contactsOrganizationLabel => 'Empresa';

  @override
  String get contactsJobTitleLabel => 'Cargo';

  @override
  String get contactsBirthdayLabel => 'Aniversário';

  @override
  String get contactsBirthdayAdd => 'Adicionar aniversário';

  @override
  String get contactsBirthdayDayLabel => 'Dia';

  @override
  String get contactsBirthdayMonthLabel => 'Mês';

  @override
  String get contactsBirthdayYearLabel => 'Ano';

  @override
  String get contactsNostrLabel => 'Identidades Nostr';

  @override
  String get contactsAddNostrHint =>
      'Adicionar npub, nprofile, chave pública hex ou NIP-05';

  @override
  String get contactsNoteLabel => 'Notas';

  @override
  String get contactsCancel => 'Cancelar';

  @override
  String get contactsSave => 'Salvar';

  @override
  String get contactsNameRequired => 'O nome é obrigatório';

  @override
  String contactsInvalidEmail(String value) {
    return 'Endereço de e-mail inválido: $value';
  }

  @override
  String contactsInvalidPhone(String value) {
    return 'Número de telefone inválido: $value';
  }

  @override
  String contactsInvalidNostrIdentifier(String value) {
    return 'Identidade Nostr inválida: $value';
  }

  @override
  String get contactsEdit => 'Editar contato';

  @override
  String get contactsCopyVCard => 'Copiar vCard';

  @override
  String get contactsVCardCopied => 'vCard copiado';

  @override
  String get contactsDelete => 'Excluir';

  @override
  String get contactsDeleteTitle => 'Excluir contato?';

  @override
  String get contactsDeleteBody =>
      'Isso remove o contato do seu catálogo de endereços privado.';

  @override
  String get contactsEmailsTitle => 'E-mail';

  @override
  String get contactsPhonesTitle => 'Telefone';

  @override
  String get contactsBirthdayTitle => 'Aniversário';

  @override
  String get contactsNostrTitle => 'Nostr';

  @override
  String get contactsNoteTitle => 'Notas';

  @override
  String get contactsCall => 'Ligar';

  @override
  String get contactsSendSms => 'Enviar SMS';

  @override
  String get contactsImport => 'Importar contatos';

  @override
  String get contactsExport => 'Exportar contatos';

  @override
  String get contactsExportEmpty => 'Não há contatos para exportar';

  @override
  String contactsExportSaved(String path) {
    return 'Contatos exportados: $path';
  }

  @override
  String contactsExportFailed(String error) {
    return 'Falha ao exportar os contatos: $error';
  }

  @override
  String get contactsExportFilename => 'contatos';

  @override
  String get contactsImportEmpty => 'Nenhum contato encontrado no arquivo';

  @override
  String contactsImportFailed(String error) {
    return 'Falha ao importar os contatos: $error';
  }

  @override
  String contactsImportSummary(int imported, int skipped) {
    return '$imported importados, $skipped ignorados';
  }

  @override
  String get contactsImportConflictTitle => 'Contatos já existentes';

  @override
  String contactsImportConflictBody(int count) {
    return '$count dos contatos importados já existem. Como tratá-los?';
  }

  @override
  String get contactsImportMergeAll => 'Mesclar tudo';

  @override
  String get contactsImportReplaceAll => 'Substituir tudo';

  @override
  String get contactsImportSkip => 'Ignorar duplicados';

  @override
  String get profileEditTitle => 'Editar perfil';

  @override
  String get profileShareTitle => 'Perfil';

  @override
  String get profileDisplayNameLabel => 'Nome de exibição';

  @override
  String get profileDisplayNameHint => 'Seu nome completo ou apelido';

  @override
  String get profileUsernameLabel => 'Nome de usuário';

  @override
  String get profileUsernameHint => 'identificador';

  @override
  String get profileAboutLabel => 'Sobre';

  @override
  String get profileAboutHint => 'Uma breve biografia sobre você';

  @override
  String get profileAdvanced => 'Avançado';

  @override
  String get profilePictureUrlLabel => 'URL da imagem';

  @override
  String get profilePictureUrlHint => 'https://exemplo.com/avatar.png';

  @override
  String get profileChangePicture => 'Alterar foto de perfil';

  @override
  String get profileLanguagesTitle => 'Idiomas';

  @override
  String get profileLanguagesDescription =>
      'Por ordem de preferência. O primeiro é o seu idioma principal.';

  @override
  String get profileLanguagesEmpty => 'Nenhum idioma definido';

  @override
  String get profileLanguageAdd => 'Adicionar idioma';

  @override
  String get profileLanguageAddTitle => 'Adicionar um idioma';

  @override
  String get profileLanguageSearchHint => 'Nome ou código, por exemplo es-AR';

  @override
  String get profileLanguageNoMatch => 'Nenhum idioma encontrado';

  @override
  String get profileLanguageRemoveTooltip => 'Remover idioma';

  @override
  String get profileLanguagesSuggested => 'Sugestões:';

  @override
  String get onboardingPage1Title => 'Bem-vindo ao Nmail';

  @override
  String get onboardingPage1Body =>
      'Descubra uma experiência de e-mail descentralizada que coloca você no controle. Uma nova forma de comunicar, centrada em você.';

  @override
  String get onboardingPage2Title => 'Uma rede sem donos';

  @override
  String get onboardingPage2Body =>
      'Suas mensagens passam pelo Nostr, uma rede global de servidores independentes. Nenhuma empresa é dona da sua caixa de entrada.';

  @override
  String get onboardingPage3Title => 'Liberdade de escolha';

  @override
  String get onboardingPage3Body =>
      'Você nunca fica preso a um único provedor. Troque de bridges ou relays a qualquer momento sem perder sua identidade ou contatos.';

  @override
  String get onboardingPage4Title => 'Uma identidade para tudo';

  @override
  String get onboardingPage4Body =>
      'Use sua conta para enviar e-mails, seguir perfis ou usar outros aplicativos. Uma identidade permanente que funciona em muitos aplicativos diferentes.';

  @override
  String get onboardingAppUsageEmail => 'E-mail';

  @override
  String get onboardingAppUsageSocial => 'Rede social';

  @override
  String get onboardingAppUsageArticles => 'Artigos';

  @override
  String get onboardingAppUsageShortVideos => 'Vídeos curtos';

  @override
  String get onboardingAppUsageMusic => 'Música';

  @override
  String get onboardingAppUsageMessaging => 'Mensagens';

  @override
  String get onboardingAppUsageVideoCalls => 'Videochamadas';

  @override
  String get onboardingAppUsageAppStore => 'Loja de apps';

  @override
  String get onboardingAppUsageLiveStreaming => 'Transmissões ao vivo';

  @override
  String get onboardingAppUsageCommunities => 'Comunidades';

  @override
  String get onboardingAppUsagePayments => 'Pagamentos';

  @override
  String get onboardingPage5Title => 'Feito para o futuro';

  @override
  String get onboardingPage5Body =>
      'Aproveite uma arquitetura moderna projetada para privacidade. O Nmail ajuda você a fazer uma transição suave para uma forma mais segura e resiliente de comunicar.';

  @override
  String get onboardingPage6Title => 'Acesso antecipado';

  @override
  String get onboardingPage6Body =>
      'O Nmail e o protocolo por trás dele ainda são muito jovens. Tudo é feito para funcionar da melhor forma possível, mas podem ocorrer bugs e algumas coisas podem parecer lentas ou ausentes. Obrigado por ser um dos primeiros usuários. Sua paciência ajuda a moldar o que vem a seguir.';

  @override
  String get onboardingSkip => 'Pular';

  @override
  String get onboardingNext => 'Próximo';

  @override
  String get onboardingDone => 'Concluído';

  @override
  String get createIdentityTitle => 'Criar identidade';

  @override
  String get createIdentityAddress => 'Endereço';

  @override
  String get createIdentityCustomUsername => 'Nome de usuário personalizado';

  @override
  String get createIdentityBridge => 'Bridge';

  @override
  String get createIdentityNoBridges => 'Nenhum bridge disponível';

  @override
  String get createIdentityBridgeHint => 'bridge.com';

  @override
  String get createIdentityPreview => 'Visualização';

  @override
  String get createIdentityPreviewEmpty =>
      'Digite um endereço e selecione um bridge para ver a visualização';

  @override
  String get createIdentityAlreadyExists => 'Esta identidade já existe';

  @override
  String get leftRailSettings => 'Configurações';

  @override
  String get linkOpenTitle => 'Abrir link?';

  @override
  String get linkCopied => 'Link copiado';

  @override
  String get debugNotAuthenticated => 'Não autenticado';

  @override
  String get debugTestEmailCreated =>
      'E-mail de teste criado e movido para a lixeira (31 dias)';

  @override
  String get debugTestEmailPartial =>
      'E-mail criado e movido para a lixeira, mas não foi possível atualizar o carimbo de data/hora';

  @override
  String get debugSyncCoverageCleared => 'Cobertura de sincronização limpa';

  @override
  String debugError(String error) {
    return 'Erro: $error';
  }

  @override
  String get composeSelectAttachments => 'Selecionar anexos';

  @override
  String composePickFilesFailed(String error) {
    return 'Falha ao selecionar arquivos: $error';
  }

  @override
  String get composeFilePickerMissingTitle =>
      'Seletor de arquivos indisponível';

  @override
  String get composeFilePickerMissingDescription =>
      'Ative o app do sistema Arquivos ou instale um gerenciador de arquivos.';

  @override
  String composeAttachmentsTooLarge(String files, String limit) {
    return 'Não foi possível anexar $files: os anexos são limitados a $limit por e-mail';
  }

  @override
  String get composePasteAsPlainText => 'Colar sem formatação';

  @override
  String get composePasteFailed =>
      'Não foi possível ler a área de transferência';

  @override
  String get composeForwardPartsFailed =>
      'Não foi possível carregar algumas imagens ou anexos';

  @override
  String get composeOriginalMessage => 'Mensagem original';

  @override
  String get composeRemoveQuote => 'Remover';

  @override
  String composeQuoteAttribution(String date, String time, String sender) {
    return 'Em $date às $time, $sender escreveu:';
  }

  @override
  String get composeForwardedMessage =>
      '---------- Mensagem encaminhada ----------';

  @override
  String composeForwardFrom(String sender) {
    return 'De: $sender';
  }

  @override
  String composeForwardDate(String date, String time) {
    return 'Data: $date às $time';
  }

  @override
  String composeForwardSubject(String subject) {
    return 'Assunto: $subject';
  }

  @override
  String composeForwardTo(String recipients) {
    return 'Para: $recipients';
  }

  @override
  String composeForwardCc(String recipients) {
    return 'Cc: $recipients';
  }

  @override
  String get composeInvalidRecipient => 'Formato de destinatário inválido';

  @override
  String get composeAddRecipient => 'Adicione pelo menos um destinatário';

  @override
  String get composeSendFailed => 'Falha ao enviar o e-mail';

  @override
  String composeRecipientLanguages(String name, String languages) {
    return 'Idiomas de $name: $languages';
  }

  @override
  String composeRecipientsUnreachable(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names não têm lista de relays e não podem receber e-mails',
      one: '$names não tem lista de relays e não pode receber e-mails',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUnchecked(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Não foi possível verificar se $names podem receber e-mails. Verifique sua conexão.',
      one:
          'Não foi possível verificar se $names pode receber e-mails. Verifique sua conexão.',
    );
    return '$_temp0';
  }

  @override
  String composeRecipientsUncheckedQueued(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ainda não foi possível verificar se $names podem receber e-mails. Seu e-mail será enviado assim que você voltar a ficar online.',
      one:
          'Ainda não foi possível verificar se $names pode receber e-mails. Seu e-mail será enviado assim que você voltar a ficar online.',
    );
    return '$_temp0';
  }

  @override
  String get composeSenderUnreachable =>
      'Sua conta não tem lista de relays. Adicione uma nas configurações para enviar e-mails.';

  @override
  String get composeScheduleSend => 'Agendar envio';

  @override
  String get composeScheduleClear => 'Remover agendamento';

  @override
  String get composeScheduleTimePast => 'Escolha um horário no futuro';

  @override
  String get composeScheduleFailed => 'Falha ao agendar o e-mail';

  @override
  String get scheduledEmpty => 'Nenhum e-mail agendado';

  @override
  String scheduledSendsAt(String time) {
    return 'Envio $time';
  }

  @override
  String get scheduledCancel => 'Cancelar envio';

  @override
  String get scheduledCancelFailed => 'Falha ao cancelar o e-mail agendado';

  @override
  String get scheduledStatusPending => 'Aguardando confirmação';

  @override
  String get scheduledStatusScheduled => 'Agendado';

  @override
  String get scheduledStatusSending => 'Enviando';

  @override
  String get scheduledStatusOverdue => 'Atrasado';

  @override
  String get scheduledStatusFailed => 'Falhou';

  @override
  String get scheduledStatusError => 'Rejeitado';

  @override
  String get draftsEmpty => 'Nenhum rascunho';

  @override
  String get draftsNoRecipients => 'Sem destinatários';

  @override
  String get draftsDeleteFailed => 'Falha ao excluir o rascunho';

  @override
  String get draftOpenFailed => 'Falha ao abrir o rascunho';

  @override
  String get draftSaveFailed => 'Falha ao salvar o rascunho';

  @override
  String get composeDiscardDraft => 'Descartar rascunho';

  @override
  String get composeDiscardDraftTitle => 'Descartar este rascunho?';

  @override
  String get composeDiscardDraftMessage =>
      'Ele será excluído de todos os seus dispositivos.';

  @override
  String get profileLoadFailed => 'Falha ao carregar dados do perfil';

  @override
  String get profileSelectPicture => 'Selecionar foto de perfil';

  @override
  String get profileUploadError => 'Ocorreu um erro durante o envio';

  @override
  String get profileUpdateFailed => 'Falha ao atualizar o perfil';

  @override
  String get authEnterUsername => 'Por favor, insira um nome de usuário';

  @override
  String createIdentityFailed(String error) {
    return 'Falha ao criar identidade: $error';
  }

  @override
  String get dateYesterday => 'Ontem';

  @override
  String get notFoundTitle => 'Página não encontrada';

  @override
  String get notFoundBackToInbox => 'Voltar para a caixa de entrada';

  @override
  String get startupErrorTitle => 'O Nmail não conseguiu iniciar';

  @override
  String get startupErrorBody =>
      'Não foi possível carregar os dados locais. Copie os detalhes abaixo e relate no GitHub para que o problema possa ser corrigido.';

  @override
  String get startupErrorWebHint =>
      'As causas mais comuns são o armazenamento do site bloqueado, uma janela anônima ou uma extensão do navegador. Tente recarregar a página ou permita que este site armazene dados.';

  @override
  String get startupErrorDetails => 'Detalhes do erro';

  @override
  String get startupErrorCopyDetails => 'Copiar detalhes';

  @override
  String get startupErrorReport => 'Relatar no GitHub';

  @override
  String get backgroundPresetAnimatedWaves => 'Ondas animadas';

  @override
  String get backgroundPresetSoftGradient => 'Gradiente suave';

  @override
  String get backgroundPresetBloomImage => 'Floração';

  @override
  String get relaySetupSearching => 'Procurando sua lista de relays...';

  @override
  String get relaySetupUnreachableTitle => 'Nenhum relay acessível';

  @override
  String get relaySetupUnreachableDescription =>
      'Enquanto nenhum relay responder, não dá para saber se sua lista existe. Verifique sua conexão e tente novamente.';

  @override
  String get relaySetupRetry => 'Tentar novamente';

  @override
  String get relaySetupMissingTitle => 'Não encontramos sua lista de relays';

  @override
  String get relaySetupMissingDescription =>
      'Sua lista de relays diz aos aplicativos onde sua conta vive. Se você tem uma, diga onde procurar. Se não, pode criar uma agora.';

  @override
  String get relaySetupHintLabel => 'Onde devemos procurar?';

  @override
  String get relaySetupHintHelper =>
      'Um relay, um endereço Nostr ou um nprofile. Pode ser o de outra pessoa.';

  @override
  String get relaySetupHintHint => 'wss://relay.example.com';

  @override
  String get relaySetupHintErrorEmpty =>
      'Digite um relay, um endereço Nostr ou um nprofile';

  @override
  String get relaySetupHintErrorNpub =>
      'Um npub não contém nenhum relay. Use um nprofile, um endereço Nostr ou uma URL de relay.';

  @override
  String get relaySetupHintErrorMalformed =>
      'Isso não é um relay, nem um endereço Nostr, nem um nprofile';

  @override
  String get relaySetupSearch => 'Procurar';

  @override
  String get relaySetupHintNotFound =>
      'Ali não há nenhuma lista de relays para sua conta';

  @override
  String get relaySetupHintUnreachable =>
      'Não foi possível alcançar esse relay';

  @override
  String get relaySetupHintNip05NotFound =>
      'Esse endereço Nostr não indica nenhum relay';

  @override
  String get relaySetupHintNip05Unreachable =>
      'Não foi possível resolver esse endereço Nostr';

  @override
  String get relaySetupFoundTitle => 'Lista de relays encontrada';

  @override
  String relaySetupFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relays',
      one: '$count relay',
    );
    return '$_temp0';
  }

  @override
  String get relaySetupUseFoundList => 'Usar esta lista';

  @override
  String get relaySetupSearchAgain => 'Procurar em outro lugar';

  @override
  String get relaySetupOr => 'ou';

  @override
  String get relaySetupCreate => 'Criar uma nova lista de relays';

  @override
  String get relaySetupCreateDescription =>
      'Você pode alterá-la a qualquer momento nas configurações.';

  @override
  String get mailboxFolders => 'Pastas';

  @override
  String get mailboxTags => 'Marcadores';

  @override
  String get mailboxNewFolder => 'Nova pasta';

  @override
  String get mailboxNewTag => 'Novo marcador';

  @override
  String get mailboxEditFolder => 'Editar pasta';

  @override
  String get mailboxEditTag => 'Editar marcador';

  @override
  String get mailboxEdit => 'Editar';

  @override
  String get mailboxName => 'Nome';

  @override
  String get mailboxNameTaken => 'Este nome já está em uso';

  @override
  String get mailboxColor => 'Cor';

  @override
  String get mailboxColorAuto => 'Cor automática';

  @override
  String colorName(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'red': 'Vermelho',
      'pink': 'Rosa',
      'orange': 'Laranja',
      'yellow': 'Amarelo',
      'green': 'Verde',
      'darkGreen': 'Verde-escuro',
      'lightBlue': 'Azul-claro',
      'cyan': 'Ciano',
      'blue': 'Azul',
      'lavender': 'Lavanda',
      'purple': 'Roxo',
      'gray': 'Cinza',
      'brown': 'Marrom',
      'other': 'Cor',
    });
    return '$_temp0';
  }

  @override
  String get mailboxColorCustom => 'Cor personalizada';

  @override
  String get mailboxColorHue => 'Matiz';

  @override
  String get mailboxColorHex => 'Código hexadecimal';

  @override
  String get mailboxRules => 'Regras';

  @override
  String get mailboxRulesFolderHelp =>
      'Os e-mails que atendem a todas as condições preenchidas vão para esta pasta.';

  @override
  String get mailboxRulesTagHelp =>
      'Os e-mails que atendem a todas as condições preenchidas recebem este marcador.';

  @override
  String get mailboxRuleFrom => 'De';

  @override
  String get mailboxRuleFromHint => 'github.com, alice@example.com';

  @override
  String get mailboxRuleListHelper => 'Separe vários valores com vírgulas';

  @override
  String get mailboxRuleSubject => 'O assunto contém';

  @override
  String get mailboxRuleAttachment => 'Anexos';

  @override
  String get mailboxRuleAnyAttachment => 'Qualquer';

  @override
  String get mailboxRuleWithAttachment => 'Com';

  @override
  String get mailboxRuleWithoutAttachment => 'Sem';

  @override
  String mailboxRuleSummaryFrom(String values) {
    return 'De $values';
  }

  @override
  String mailboxRuleSummarySubject(String values) {
    return 'O assunto contém $values';
  }

  @override
  String get mailboxRuleSummaryWithAttachment => 'Com anexos';

  @override
  String get mailboxRuleSummaryWithoutAttachment => 'Sem anexos';

  @override
  String get mailboxSaveFailed => 'Não foi possível salvar. Tente de novo.';

  @override
  String mailboxDeleteTitle(String name) {
    return 'Excluir \"$name\"?';
  }

  @override
  String mailboxDeleteFolderMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Os $count e-mails dela voltam para a caixa de entrada ou para Enviados.',
      one: 'O e-mail dela volta para a caixa de entrada ou para Enviados.',
      zero: 'A pasta está vazia.',
    );
    return '$_temp0';
  }

  @override
  String mailboxDeleteTagMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'O marcador é removido de $count e-mails.',
      one: 'O marcador é removido de 1 e-mail.',
      zero: 'Nenhum e-mail tem este marcador.',
    );
    return '$_temp0';
  }

  @override
  String get mailboxMoveTo => 'Mover para';

  @override
  String get mailboxApply => 'Aplicar';

  @override
  String get mailboxAppliedByRule => 'Aplicado por uma regra';

  @override
  String get mailboxNoFolders =>
      'Crie uma pasta para organizar seus e-mails manualmente ou com uma regra.';

  @override
  String get mailboxNoTags =>
      'Crie um marcador para identificar seus e-mails manualmente ou com uma regra.';

  @override
  String mailboxRemoveTag(String name) {
    return 'Remover $name';
  }

  @override
  String get mailboxEmptyFolder => 'Esta pasta está vazia';

  @override
  String get mailboxEmptyTag => 'Nenhum e-mail tem este marcador';

  @override
  String get mailboxSettingsTitle => 'Pastas e marcadores';

  @override
  String mailboxUnreadCount(int count) {
    return '$count não lidos';
  }

  @override
  String mailboxPendingSenders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count remetentes aguardando',
      one: '$count remetente aguardando',
    );
    return '$_temp0';
  }

  @override
  String get senderAccept => 'Aceitar remetente';

  @override
  String get senderBlock => 'Bloquear remetente';

  @override
  String get senderUnblock => 'Desbloquear remetente';

  @override
  String get senderVerdictFailed => 'Não foi possível atualizar o remetente';

  @override
  String get requestsAccept => 'Aceitar';

  @override
  String get requestsBlock => 'Bloquear';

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
  String get requestsAcceptAll => 'Aceitar todos';

  @override
  String get requestsAcceptAllTitle => 'Aceitar todos os remetentes?';

  @override
  String requestsAcceptAllMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Os $count remetentes em Solicitações serão aceitos e os e-mails deles movidos para a caixa de entrada.',
      one:
          'O remetente em Solicitações será aceito e os e-mails dele movidos para a caixa de entrada.',
    );
    return '$_temp0';
  }

  @override
  String get emailRequestBanner =>
      'Aceite este remetente para receber os e-mails dele na caixa de entrada.';

  @override
  String get emailBlockedBanner => 'Você bloqueou este remetente.';

  @override
  String pendingSendersBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count novos remetentes aguardam em Solicitações',
      one: '$count novo remetente aguarda em Solicitações',
    );
    return '$_temp0';
  }

  @override
  String get pendingSendersBannerReview => 'Revisar';

  @override
  String settingsUpdateAvailable(String version) {
    return 'Versão $version disponível';
  }

  @override
  String get settingsUpdateInstall => 'Atualizar';

  @override
  String get settingsUpdateReload => 'Recarregar';

  @override
  String get leftRailSettingsUpdateAvailable =>
      'Configurações, atualização disponível';

  @override
  String get inboxMenuUpdateAvailable => 'Menu, atualização disponível';

  @override
  String get settingsBackup => 'Backup';

  @override
  String get backupIntro =>
      'Um backup é um arquivo com seus e-mails, pastas, rascunhos, configurações e contatos. Seus e-mails continuam criptografados nele: só a sua chave pode abri-los. Guarde-o em um lugar seguro para recuperar seus e-mails se um servidor perdê-los.';

  @override
  String get backupExport => 'Exportar um backup';

  @override
  String get backupExportSubtitle =>
      'Salve toda a sua caixa de correio em um arquivo';

  @override
  String get backupRestore => 'Restaurar um backup';

  @override
  String get backupRestoreSubtitle =>
      'Recupere os e-mails de um backup desta conta';

  @override
  String backupExportSaved(String path) {
    return 'Backup salvo: $path';
  }

  @override
  String backupExportMissingBlobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Não foi possível incluir $count e-mails grandes: o conteúdo deles não está disponível',
      one:
          'Não foi possível incluir 1 e-mail grande: o conteúdo dele não está disponível',
    );
    return '$_temp0';
  }

  @override
  String backupExportFailed(String error) {
    return 'Falha ao exportar o backup: $error';
  }

  @override
  String get backupRestored => 'Backup restaurado';

  @override
  String backupRestoreRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens inválidos foram ignorados',
      one: '1 item inválido foi ignorado',
    );
    return '$_temp0';
  }

  @override
  String get backupRestoreWrongAccount =>
      'Este backup pertence a outra conta. Mude para essa conta e restaure-o novamente.';

  @override
  String get backupRestoreInvalidFile =>
      'Este arquivo não é um backup do Nmail';

  @override
  String backupRestoreFailed(String error) {
    return 'Falha ao restaurar o backup: $error';
  }

  @override
  String get backupMailTitle => 'Outros apps de e-mail';

  @override
  String get backupMailDescription =>
      'Um arquivo mbox por pasta, que o Thunderbird, o Apple Mail e a maioria dos apps de e-mail conseguem importar. Seus e-mails não ficam criptografados nele.';

  @override
  String get backupExportMail => 'Exportar e-mails';

  @override
  String backupExportMailSaved(String path) {
    return 'E-mails exportados: $path';
  }

  @override
  String backupExportMailMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Não foi possível incluir $count e-mails: o conteúdo deles não está disponível',
      one:
          'Não foi possível incluir 1 e-mail: o conteúdo dele não está disponível',
    );
    return '$_temp0';
  }

  @override
  String backupExportMailFailed(String error) {
    return 'Falha ao exportar os e-mails: $error';
  }

  @override
  String get settingsStorage => 'Armazenamento';

  @override
  String get storageIntro =>
      'O Nmail guarda neste dispositivo seus e-mails e os eventos Nostr que os trouxeram, para funcionar offline e reconstruir sua caixa sem rede.';

  @override
  String get storageOnDevice => 'Neste dispositivo';

  @override
  String get storageMail => 'E-mails';

  @override
  String get storageMailSubtitle =>
      'Seus e-mails descriptografados, prontos para ler';

  @override
  String get storageNostrEvents => 'Eventos Nostr';

  @override
  String get storageNostrEventsSubtitle =>
      'Os eventos recebidos dos seus relays, do jeito que chegaram';

  @override
  String get storageLargeEmails => 'E-mails grandes';

  @override
  String get storageLargeEmailsSubtitle =>
      'Pesados demais para um evento Nostr, guardados criptografados';

  @override
  String get storageAttachments => 'Anexos';

  @override
  String get storageAttachmentsSubtitle =>
      'Cópias extraídas dos seus e-mails, recriadas quando necessário';

  @override
  String get storageCleanUp => 'Limpeza';

  @override
  String get storageCleanUpDescription =>
      'Remove as cópias dos anexos: o Nmail as recria a partir do e-mail quando você os abre. Também compacta os bancos de dados. Seus e-mails continuam neste dispositivo.';

  @override
  String get storageFreeSpace => 'Liberar espaço';

  @override
  String storageFreeSpaceSubtitle(String size) {
    return '$size para liberar sem perder nada';
  }

  @override
  String get storageNothingToFree => 'Nada para liberar por enquanto';

  @override
  String storageFreeSpaceFailed(String error) {
    return 'Não foi possível liberar espaço: $error';
  }

  @override
  String get emailNotDownloaded => 'E-mail não baixado';

  @override
  String emailNotDownloadedSized(String size) {
    return 'E-mail não baixado ($size)';
  }

  @override
  String get emailNotDownloadedDescription =>
      'Este e-mail excede o limite de download automático do remetente.';

  @override
  String emailDownloadSized(String size) {
    return 'Baixar ($size)';
  }

  @override
  String get emailDownloadFailed => 'Não foi possível baixar este e-mail';

  @override
  String get settingsAutoDownload => 'Download automático';

  @override
  String get settingsAutoDownloadDescription =>
      'Um e-mail acima do tamanho escolhido aguarda até você baixá-lo. De remetentes bloqueados, só e-mails pequenos são baixados.';

  @override
  String get settingsAutoDownloadAccepted => 'Remetentes aceitos';

  @override
  String get settingsAutoDownloadOthers => 'Remetentes em Solicitações';

  @override
  String get settingsAutoDownloadSmallOnly => 'Apenas e-mails pequenos';

  @override
  String get settingsAutoDownloadAlways => 'Sempre';

  @override
  String settingsAutoDownloadUpTo(String size) {
    return 'Até $size';
  }

  @override
  String signerRequestsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count solicitações aguardando seu assinante',
      one: '$count solicitação aguardando seu assinante',
    );
    return '$_temp0';
  }

  @override
  String get signerRequestsTitle => 'Aguardando seu assinante';

  @override
  String signerRequestsHint(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'browserExtension': 'Aprove na sua extensão do navegador.',
      'signerApp': 'Aprove no seu app de assinatura.',
      'bunker': 'Aprove no seu assinante remoto.',
      'other': 'Aprove no seu assinante.',
    });
    return '$_temp0';
  }

  @override
  String signerRequestsSign(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count assinaturas',
      one: '$count assinatura',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsEncrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count criptografias',
      one: '$count criptografia',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsDecrypt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count descriptografias',
      one: '$count descriptografia',
    );
    return '$_temp0';
  }

  @override
  String signerRequestsConnect(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count solicitações de conexão',
      one: '$count solicitação de conexão',
    );
    return '$_temp0';
  }

  @override
  String get getTheApp => 'Baixar o app';

  @override
  String getAppDownloadFor(String platform) {
    return 'Baixar para $platform';
  }

  @override
  String get getAppTitle => 'Nmail em todos os seus dispositivos';

  @override
  String get getAppBody =>
      'Entre com a mesma conta para encontrar todos os seus e-mails.';

  @override
  String get getAppInstallZapstore => 'Instalar com o Zapstore';

  @override
  String get getAppDownloadApk => 'Baixar o APK';

  @override
  String get getAppAllDownloads => 'Todos os downloads no GitHub';

  @override
  String get menuAbout => 'Sobre o Nmail';

  @override
  String get menuHide => 'Ocultar Nmail';

  @override
  String get menuHideOthers => 'Ocultar Outros';

  @override
  String get menuShowAll => 'Mostrar Tudo';

  @override
  String get menuQuit => 'Encerrar Nmail';

  @override
  String get menuEdit => 'Editar';

  @override
  String get menuRedo => 'Refazer';

  @override
  String get menuView => 'Visualizar';

  @override
  String get menuWindow => 'Janela';

  @override
  String get menuMinimize => 'Minimizar';

  @override
  String get menuZoom => 'Zoom';

  @override
  String get menuBringAllToFront => 'Trazer Tudo para a Frente';

  @override
  String get menuHelp => 'Ajuda';
}
