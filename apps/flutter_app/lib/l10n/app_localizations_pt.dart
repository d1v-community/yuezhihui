// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'Login por e-mail, questionário inicial e registro diário.';

  @override
  String get connecting => 'Conectando...';

  @override
  String get continueAction => 'Continuar';

  @override
  String get login => 'Entrar';

  @override
  String get logout => 'Sair';

  @override
  String get email => 'E-mail';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'Enviar código';

  @override
  String get verificationCode => 'Código de verificação';

  @override
  String get verifyAndLogin => 'Verificar e entrar';

  @override
  String get resendCode => 'Reenviar';

  @override
  String get verifyEmail => 'Verificar e-mail';

  @override
  String get enterEmail => 'Digite seu e-mail';

  @override
  String get editEmail => 'Editar';

  @override
  String get clearEmail => 'Limpar e-mail';

  @override
  String get enterCode => 'Digite o código de verificação';

  @override
  String get codePlaceholder => 'Digite o código de 6 dígitos';

  @override
  String get pasteCode => 'Colar código';

  @override
  String get resendAvailable => 'Você já pode reenviar o código';

  @override
  String resendCountdown(int seconds) {
    return 'Reenviar em $seconds s';
  }

  @override
  String get devCode => 'Código de verificação de desenvolvimento';

  @override
  String get codeCopied => 'Código de verificação copiado';

  @override
  String get copyCode => 'Copiar código';

  @override
  String get fillAndLogin => 'Preencher e entrar';

  @override
  String get browseEncyclopedia => 'Explorar a enciclopédia';

  @override
  String get codeResent => 'Enviamos um novo código de verificação';

  @override
  String get clipboardCodeMissing =>
      'A área de transferência não contém um código de 6 dígitos';

  @override
  String get emailCodeLogin => 'Entrar com código por e-mail';

  @override
  String get codeSentDescription =>
      'Enviamos um código de verificação de 6 dígitos para o seu e-mail.';

  @override
  String get verificationStep => 'Verificar';

  @override
  String get sendCodeFailed =>
      'Não foi possível enviar o código de verificação. Tente novamente.';

  @override
  String get invalidOrExpiredCode =>
      'O código de verificação é inválido ou expirou.';

  @override
  String get loginFailed => 'Não foi possível entrar. Tente novamente.';

  @override
  String get unexpectedError => 'Algo deu errado. Tente novamente.';

  @override
  String get codeSentHint => 'Um código foi enviado para este e-mail.';

  @override
  String get marketingHint => 'Não enviamos e-mails de marketing.';

  @override
  String get invalidEmail => 'Digite um endereço de e-mail válido.';

  @override
  String get invalidCode => 'Digite o código de 6 dígitos.';

  @override
  String get loadFailed => 'Não foi possível carregar. Tente novamente.';

  @override
  String get homeTab => 'Diário';

  @override
  String get analysisTab => 'Análise';

  @override
  String get encyclopediaTab => 'Enciclopédia';

  @override
  String get settingsTab => 'Ajustes';

  @override
  String get homeTitle => 'Registro diário';

  @override
  String get homeSubtitle =>
      'Mantém o layout de cartões leves e o fundo suave do app Taro.';

  @override
  String get openOnboarding => 'Continuar questionário';

  @override
  String get viewAnalysis => 'Ver análise';

  @override
  String get todaySummary => 'Hoje';

  @override
  String get signedInAs => 'Conectada como';

  @override
  String get analysisTitle => 'Análise';

  @override
  String get analysisSubtitle =>
      'Os registros são agrupados em ciclos, com tendências e alertas de risco.';

  @override
  String get startAnalysis => 'Iniciar análise';

  @override
  String get healthScore => 'Pontuação de saúde';

  @override
  String get cycleCount => 'Número de ciclos';

  @override
  String get trend => 'Tendência';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsSubtitle =>
      'Conta, privacidade e preferências de registro.';

  @override
  String get signedInAccount => 'Conta conectada';

  @override
  String get accountSection => 'Conta';

  @override
  String get privacyLanguageSection => 'Privacidade e idioma';

  @override
  String get recordDisplaySection => 'Exibição do registro';

  @override
  String get supportFeedbackSection => 'Suporte e feedback';

  @override
  String get nickname => 'Apelido';

  @override
  String get nicknameSaved => 'Apelido salvo';

  @override
  String get saving => 'Salvando...';

  @override
  String get saveNickname => 'Salvar apelido';

  @override
  String get tamponHabit => 'Uso absorvente interno';

  @override
  String get tamponHabitHint =>
      'Sincroniza com sua conta e define se o registro de absorvente interno aparece na página inicial';

  @override
  String get showTamponRecords => 'Mostrar registro de absorvente interno';

  @override
  String get hideTamponRecords => 'Ocultar registro de absorvente interno';

  @override
  String researchConsent(Object status) {
    return 'Consentimento para pesquisa: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'Status do consentimento para pesquisa: $status';
  }

  @override
  String get consentAgreed => 'Aceito';

  @override
  String get consentDeclined => 'Recusado';

  @override
  String get consentNotSet => 'Não definido';

  @override
  String get consentUnavailable => 'Indisponível';

  @override
  String get editResearchConsent => 'Editar consentimento para pesquisa';

  @override
  String get savingPreferences => 'Salvando preferências...';

  @override
  String get preferencesSaveFailed =>
      'Não foi possível salvar. As configurações anteriores foram restauradas.';

  @override
  String get displaySettingsSaved => 'Configurações de exibição salvas';

  @override
  String get inputModeSaved => 'Método de registro salvo';

  @override
  String get showPadModule => 'Mostrar módulo de absorvente';

  @override
  String get showPadModuleHint =>
      'Afeta apenas a página inicial, não os registros salvos';

  @override
  String get showRealtimeBleeding =>
      'Mostrar volume de sangramento em tempo real';

  @override
  String get showRealtimeBleedingHint =>
      'Oculta apenas o resumo, sem afetar registros ou análises';

  @override
  String get inputMode => 'Modo de registro';

  @override
  String get inputModeHint =>
      'O modo de precisão usa um controle deslizante para ajustar o volume de sangramento. O modo rápido usa botões para adicionar com um toque.';

  @override
  String get padPrecisionMode => 'Modo de precisão para absorvente';

  @override
  String get tamponPrecisionMode => 'Modo de precisão para absorvente interno';

  @override
  String get dragSliderInput => 'Arraste o controle para registrar';

  @override
  String get quickButtonInput => 'Toque em um botão para adicionar rápido';

  @override
  String get padPrecisionPreview =>
      'Prévia do modo de precisão para absorvente';

  @override
  String get tamponPrecisionPreview =>
      'Prévia do modo de precisão para absorvente interno';

  @override
  String get previewSpecifications => 'Ver tipos e prévia do volume';

  @override
  String get previewTamponHeight =>
      'Ver modelos e prévia da altura de absorção';

  @override
  String get previewEnabledEffect => 'Ver como fica ao ativar';

  @override
  String get padPreviewTitle => 'Absorvente · Prévia do modo de precisão';

  @override
  String get tamponPreviewTitle =>
      'Absorvente interno · Prévia do modo de precisão';

  @override
  String get precisionEnabledCaption =>
      'O registro de precisão está ativado. A página inicial usa os mesmos tipos e controles deslizantes.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'O registro de precisão está ativado. A altura de absorção muda conforme o volume de sangramento.';

  @override
  String get quickModeCaption =>
      'O modo rápido está ativo. Ative o modo de precisão para usar o controle deslizante na página inicial.';

  @override
  String get padUnit => 'mL / absorvente';

  @override
  String get tamponUnit => 'mL / absorvente interno';

  @override
  String get padLiner => 'Protetor diário';

  @override
  String get padDay => 'Dia';

  @override
  String get padNight => 'Noite';

  @override
  String get padPants => 'Calcinha absorvente';

  @override
  String get tamponMini => 'Mini';

  @override
  String get tamponRegular => 'Médio';

  @override
  String get tamponLarge => 'Super';

  @override
  String get tamponSuper => 'Super Plus';

  @override
  String get pad => 'Absorvente';

  @override
  String get tampon => 'Absorvente interno';

  @override
  String bleedingVolume(Object volume) {
    return 'Volume $volume';
  }

  @override
  String get volumeLow => 'Baixo';

  @override
  String get volumeMedium => 'Médio';

  @override
  String get volumeHigh => 'Alto';

  @override
  String get preview => 'Prévia';

  @override
  String get done => 'Concluído';

  @override
  String get submitFeedback => 'Enviar feedback';

  @override
  String get deleteAccount => 'Excluir conta';

  @override
  String get deleteAccountDescription =>
      'Ao excluir sua conta, você sai imediatamente. Se você se cadastrar de novo com o mesmo e-mail, será criada uma conta nova e os dados atuais não serão recuperados.';

  @override
  String get confirmCurrentEmail =>
      'Digite seu e-mail atual para confirmar a exclusão:';

  @override
  String get confirmEmail => 'Confirmar e-mail';

  @override
  String get deletingAccountState =>
      'Excluindo sua conta e encerrando a sessão atual...';

  @override
  String get cancel => 'Cancelar';

  @override
  String get deleting => 'Excluindo...';

  @override
  String get confirmDelete => 'Confirmar exclusão';

  @override
  String get confirmDeleteEmailError =>
      'Digite o e-mail da sessão atual para confirmar a exclusão';

  @override
  String get accountDeleted =>
      'Conta excluída. Um novo cadastro criará uma conta nova.';

  @override
  String get guestBanner =>
      'Modo visitante: a enciclopédia está disponível, mas o registro e a análise exigem login.';

  @override
  String get goToLogin => 'Entrar';

  @override
  String get continueAfterLogin => 'Continuar após entrar';

  @override
  String get loginRequired => 'Entre para usar este recurso.';

  @override
  String get loginBenefitDescription =>
      'Entre para salvar seus registros diários, ver a análise e sincronizar seus dados entre dispositivos.';

  @override
  String get loginBenefitRecords => 'Seus registros sempre seguros';

  @override
  String get loginBenefitAnalysis => 'Análise de ciclo automática';

  @override
  String get loginBenefitSync => 'Sincronização entre dispositivos';

  @override
  String get browseFirst => 'Dar uma olhada primeiro';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get languageZh => 'Chinês';

  @override
  String get languageEn => 'Inglês';

  @override
  String get apiBaseUrl => 'URL base da API';

  @override
  String get copyTokenHint =>
      'O cliente Flutter usa autenticação por token Bearer e não depende de cookies.';

  @override
  String get loggedOut => 'Você saiu';

  @override
  String get onboardingTitle => 'Questionário inicial';

  @override
  String get onboardingSubtitle =>
      'O repositório já tem as APIs completas do questionário. O Flutter mantém primeiro uma página provisória e depois pode seguir o fluxo do Taro.';

  @override
  String get goToHome => 'Ir para o início';

  @override
  String get unknown => 'Não definido';

  @override
  String get authenticated => 'Conectada';

  @override
  String get notAuthenticated => 'Desconectada';

  @override
  String get useTampon => 'Ativar módulo de absorvente interno';

  @override
  String get refresh => 'Atualizar';

  @override
  String get loading => 'Carregando...';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get guestGateTitle => 'Login necessário';

  @override
  String get guestGateDescription =>
      'A enciclopédia é pública. Registro, análise e ajustes exigem login.';

  @override
  String get backToEncyclopedia => 'Voltar à enciclopédia';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get feedbackType => 'Tipo de problema';

  @override
  String get feedbackBug => 'Erro';

  @override
  String get feedbackExperience => 'Usabilidade';

  @override
  String get feedbackFeature => 'Sugestão de recurso';

  @override
  String get feedbackContent => 'Conteúdo';

  @override
  String get feedbackOther => 'Outro';

  @override
  String get feedbackSubmitted => 'Enviado';

  @override
  String get feedbackDraftRestored => 'Rascunho anterior restaurado';

  @override
  String get feedbackDraftHint => 'O rascunho é salvo automaticamente';

  @override
  String feedbackDraftSaved(Object time) {
    return 'Rascunho salvo $time';
  }

  @override
  String get feedbackDescription => 'Descrição';

  @override
  String get feedbackDescriptionHint =>
      'Descreva o que você fez, o que esperava e o que aconteceu';

  @override
  String get feedbackSpecificHint =>
      'Detalhes específicos nos ajudam a investigar';

  @override
  String get feedbackMinimumHint => 'Digite pelo menos 5 caracteres';

  @override
  String get feedbackContact => 'Contato (opcional)';

  @override
  String get feedbackContactHint => 'E-mail / WeChat / telefone';

  @override
  String get submitting => 'Enviando...';

  @override
  String get cycleDetail => 'Detalhes do ciclo';

  @override
  String get cycleShareCopied => 'Caminho de compartilhamento do ciclo copiado';

  @override
  String get cycleSummaryCopied => 'Resumo do ciclo copiado';

  @override
  String get copyCycleSummary => 'Copiar resumo do ciclo';

  @override
  String get explanationLinkCopied => 'Link explicativo copiado';

  @override
  String get dailyDetails => 'Detalhes diários';

  @override
  String get noBleedingDays =>
      'Nenhum dia de sangramento registrado neste ciclo.';

  @override
  String get productSettlement => 'Resumo de produtos';

  @override
  String get cycleLoadFailed =>
      'Não foi possível carregar os detalhes do ciclo';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days dias · $volume mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'Cor $color · coágulos $clot · sintomas $symptoms';
  }

  @override
  String get notRecorded => 'Não registrado';

  @override
  String get level => 'Nível';

  @override
  String get distribution => 'Distribuição';

  @override
  String get color => 'Cor';

  @override
  String get clot => 'Coágulos';

  @override
  String get distributionAbnormal => 'Distribuição atípica';

  @override
  String get colorAbnormal => 'Cor atípica';

  @override
  String get clotAbnormal => 'Coágulos atípicos';

  @override
  String get trendStable => 'A tendência geral está estável';

  @override
  String summaryHighlights(Object highlights) {
    return 'Destaques: $highlights';
  }

  @override
  String get encyclopediaTitle => 'Enciclopédia';

  @override
  String get encyclopediaSubtitle =>
      'Entenda o volume, os riscos e as mudanças.';

  @override
  String get encyclopediaNote => 'NOTA DE SAÚDE';

  @override
  String get encyclopediaHeroTitle => 'Entender o volume menstrual';

  @override
  String get encyclopediaHeroBody =>
      'O volume do fluxo pode ser entendido e estimado. É um sinal real de saúde.';

  @override
  String get copiedLink => 'Link copiado';

  @override
  String get collapse => 'Recolher';

  @override
  String get expand => 'Expandir';

  @override
  String get keyPoints => 'Pontos-chave';

  @override
  String get redFlags => 'Sinais de alerta';

  @override
  String get kbVitalTag => 'Acompanhamento';

  @override
  String get kbVitalTitle => 'A menstruação é um sinal vital';

  @override
  String get kbVitalLead =>
      'A duração do ciclo, o volume, a cor, a dor e os padrões de sangramento são sinais do seu corpo.';

  @override
  String get kbVitalBody1 =>
      'Encare cada menstruação como um retrato mensal da sua saúde para identificar mais cedo sangramento intenso, risco de anemia ou dor persistente.';

  @override
  String get kbVitalBody2 =>
      'Registros constantes transformam sintomas vagos em dados comparáveis que você pode discutir com um profissional de saúde.';

  @override
  String get kbVitalBullet1 =>
      'Registre as mudanças para enxergá-las com clareza, sem preocupação';

  @override
  String get kbVitalBullet2 =>
      'Os padrões importam mais do que um único dia fora do comum';

  @override
  String get kbVitalBullet3 =>
      'Descrições claras ajudam a tomar decisões melhores';

  @override
  String get kbNormalTag => 'O básico';

  @override
  String get kbNormalTitle => 'Conheça a faixa habitual para perceber mudanças';

  @override
  String get kbNormalLead =>
      'A menstruação é muito mais do que vir ou não vir.';

  @override
  String get kbNormalBody =>
      'Observe em conjunto a duração do ciclo, os dias de sangramento, o volume, os coágulos, a cor e a dor. Mudanças repentinas merecem atenção.';

  @override
  String get kbNormalBullet1 =>
      'Ciclos de 21-35 dias são comuns; o que importa é o seu próprio padrão';

  @override
  String get kbNormalBullet2 =>
      'A menstruação costuma durar 3-7 dias; sangramento por mais de 8 dias é prolongado e requer atenção';

  @override
  String get kbNormalBullet3 =>
      'De 20 a 80 mL por ciclo é comum; muito mais pode indicar risco';

  @override
  String get kbNormalBullet4 =>
      'Vale registrar coágulos grandes frequentes, cansaço, tontura ou vazamentos durante a noite';

  @override
  String get kbRiskTag => 'Risco';

  @override
  String get kbRiskTitle => 'O sangramento intenso é fácil de ignorar';

  @override
  String get kbRiskLead =>
      'Fluxo intenso não é sinal de mais saúde e não deve ser ignorado.';

  @override
  String get kbRiskBody =>
      'Fique atenta se precisar trocar de produto com frequência, se o sono ou o trabalho forem afetados, ou se surgirem cansaço e tontura.';

  @override
  String get kbRiskFlag1 =>
      'Encharcar um absorvente ou absorvente interno a cada hora, por várias horas seguidas';

  @override
  String get kbRiskFlag2 =>
      'Precisar trocar durante a noite ou combinar vários produtos';

  @override
  String get kbRiskFlag3 =>
      'Sangramento por mais de 7 dias que atrapalha a rotina';

  @override
  String get kbRiskFlag4 => 'Cansaço, tontura, palpitações ou falta de ar';

  @override
  String get kbTrackTag => 'Checklist';

  @override
  String get kbTrackTitle => 'Registre 6 aspectos úteis';

  @override
  String get kbTrackLead => 'Um registro pequeno e constante já basta.';

  @override
  String get kbTrackBody =>
      'Esses aspectos permitem analisar tendências e gerar alertas de risco.';

  @override
  String get kbTrackBullet1 => 'Data de início, data de término e duração';

  @override
  String get kbTrackBullet2 =>
      'Volume diário ou frequência de troca de produto';

  @override
  String get kbTrackBullet3 => 'Cor e coágulos';

  @override
  String get kbTrackBullet4 => 'Intensidade da dor e uso de medicamentos';

  @override
  String get kbTrackBullet5 => 'Sangramento fora da menstruação';

  @override
  String get kbTrackBullet6 => 'Mudanças na energia e no sono';

  @override
  String get homeSubtitleActive =>
      'Registre todos os dias. Os rascunhos são salvos automaticamente.';

  @override
  String get firstDayGuide =>
      'Levamos você à sua data de início mais recente. Registre este dia primeiro.';

  @override
  String get earliestDateReached => 'Você chegou à data mais antiga';

  @override
  String get todayReached => 'Você já está no dia de hoje';

  @override
  String deletedEvent(Object target) {
    return '$target excluído';
  }

  @override
  String get undo => 'Desfazer';

  @override
  String get editEvent => 'Editar evento';

  @override
  String get padType => 'Tipo de absorvente';

  @override
  String get tamponModel => 'Modelo de absorvente interno';

  @override
  String get clotType => 'Tipo de coágulo';

  @override
  String get smallClot => 'Coágulo pequeno';

  @override
  String get largeClot => 'Coágulo grande';

  @override
  String get delete => 'Excluir';

  @override
  String get saveChanges => 'Salvar alterações';

  @override
  String get recordSaved => 'Registro salvo';

  @override
  String get recordSaveFailedDraftKept =>
      'Não foi possível enviar. As alterações continuam no seu rascunho local.';

  @override
  String get recentDays => 'Últimos 14 dias';

  @override
  String get dateStripHint =>
      'Toque em uma data para trocar. Os pontos mostram a cor; os números, o volume.';

  @override
  String get previousDay => 'Dia anterior';

  @override
  String get nextDay => 'Próximo dia';

  @override
  String get today => 'Hoje';

  @override
  String get switching => 'Trocando';

  @override
  String get todayLimit => 'Já é hoje';

  @override
  String get markColorAndClots => 'Marcar cor e coágulos';

  @override
  String get colorAndSymptoms => 'Cor e sintomas';

  @override
  String get addSmallClot => '+ Coágulo pequeno';

  @override
  String get addLargeClot => '+ Coágulo grande';

  @override
  String get recordedItems => 'Itens registrados';

  @override
  String get todayRecords => 'Registros de hoje';

  @override
  String get noRecordsToday => 'Ainda não há registros hoje.';

  @override
  String get saveRecord => 'Salvar registro';

  @override
  String get synced => 'Sincronizado';

  @override
  String symptomEvent(Object name) {
    return 'Sintoma · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'Absorvente · $type · $volume mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'Absorvente interno · $model · $volume mL';
  }

  @override
  String quotedEvent(Object name) {
    return '\"$name\"';
  }

  @override
  String get symptom => 'Sintoma';

  @override
  String get padRecord => 'Registro de absorvente';

  @override
  String get tamponRecord => 'Registro de absorvente interno';

  @override
  String get colorPink => 'Rosa';

  @override
  String get colorRed => 'Vermelho';

  @override
  String get colorRust => 'Vermelho ferrugem';

  @override
  String get colorDark => 'Vermelho escuro';

  @override
  String get colorBrown => 'Marrom';

  @override
  String get draftPending => 'Rascunho pendente';

  @override
  String todayTotal(Object volume) {
    return 'Total de hoje $volume mL';
  }

  @override
  String get realtimeVolumeHidden => 'Volume em tempo real oculto';

  @override
  String get clotEstimate => 'Estimativa de coágulos';

  @override
  String get syncing => 'Sincronizando';

  @override
  String draftSavedAt(Object time) {
    return 'Rascunho salvo $time';
  }

  @override
  String syncedAt(Object time) {
    return 'Sincronizado $time';
  }

  @override
  String get cloudRecord => 'Registro na nuvem';

  @override
  String get quickInput => 'Adicionar rápido';

  @override
  String get additionalInput => 'Adicionar mais';

  @override
  String get precisionInputHint =>
      'Arraste para escolher um valor preciso em mL.';

  @override
  String get quickInputHint =>
      'Toque em um valor predefinido para adicionar rápido.';

  @override
  String addVolume(Object volume) {
    return 'Adicionar $volume mL';
  }

  @override
  String get tapToAdd => 'Toque para adicionar';

  @override
  String get reviewBeforeSubmit => 'Revisar antes de enviar';

  @override
  String get submitAndStart => 'Enviar e começar a registrar';

  @override
  String completedProgress(Object current, Object total) {
    return 'Concluído $current/$total';
  }

  @override
  String get previousQuestion => 'Anterior';

  @override
  String get skip => 'Pular';

  @override
  String get nextQuestion => 'Próxima';

  @override
  String get submittingShort => 'Enviando';

  @override
  String get searchAndSelect => 'Pesquisar e selecionar';

  @override
  String get uncertain => 'Não tenho certeza';

  @override
  String get uncertainOrForgot => 'Não tenho certeza / não lembro';

  @override
  String get preferNotToSay => 'Prefiro não dizer';

  @override
  String get selectDate => 'Selecionar data';

  @override
  String get exactDate => 'Data exata';

  @override
  String get yearMonthOnly => 'Só ano e mês';

  @override
  String get year => 'Ano';

  @override
  String get month => 'Mês';

  @override
  String get analysisSubtitleActive =>
      'Veja os riscos e as mudanças do seu ciclo.';

  @override
  String loadFailedWithError(Object error) {
    return 'Não foi possível carregar: $error';
  }

  @override
  String get priorityRisks => 'Riscos prioritários';

  @override
  String get allCycles => 'Todos os ciclos';

  @override
  String get cycles => 'Ciclos';

  @override
  String get noCycles => 'Ainda não há ciclos disponíveis para análise.';

  @override
  String get moreCycles => 'Mais ciclos';

  @override
  String get riskLinkCopied => 'Link de referência copiado';

  @override
  String get sharing => 'Compartilhando...';

  @override
  String get share => 'Compartilhar';

  @override
  String get scoreUnit => 'pts';

  @override
  String get regularity => 'Regularidade';

  @override
  String get recentCycle => 'Ciclo recente';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days dias · $volume mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · intervalo de $days dias';
  }

  @override
  String get sourceAcogVital => 'ACOG: O ciclo menstrual como sinal vital';

  @override
  String get sourceMayoCycle =>
      'Mayo Clinic: Noções básicas do ciclo menstrual';

  @override
  String get sourceCdcHeavy => 'CDC: Sangramento menstrual intenso';

  @override
  String get sourceNhsHeavy => 'NHS: Menstruação intensa';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: Sangramento menstrual intenso';

  @override
  String get sourceWhoEndometriosis => 'OMS: Endometriose';

  @override
  String get ritualRecordSavedTitle => 'Registrado';

  @override
  String get ritualRecordSavedBody =>
      'Os dados do seu corpo de hoje foram salvos com segurança.';

  @override
  String get ritualFirstRecordTitle => 'Seu primeiro registro';

  @override
  String get ritualFirstRecordBody =>
      'Aqui começam os dados do seu corpo. Continue registrando e os padrões vão aparecer.';

  @override
  String get ritualOnboardingTitle => 'Seu perfil corporal está pronto';

  @override
  String get ritualOnboardingBody =>
      'A partir de agora, cada registro ajuda você a se conhecer um pouco melhor.';

  @override
  String get suggestEntry => 'Sugerir uma ideia';

  @override
  String get suggestBody =>
      'Algo não parece certo, ou falta algum recurso que você gostaria de ter? A equipe lê todas as mensagens.';

  @override
  String get suggestHint =>
      'Descreva sua ideia ou o problema que você encontrou…';

  @override
  String get suggestSend => 'Enviar';

  @override
  String get suggestThanks =>
      'Sua sugestão chegou à equipe. Lemos cada uma delas.';

  @override
  String get suggestFailed => 'Não foi possível enviar. Tente novamente.';
}
