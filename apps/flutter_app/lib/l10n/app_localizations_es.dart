// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'Inicio de sesión por correo, cuestionario inicial y registro diario.';

  @override
  String get connecting => 'Conectando...';

  @override
  String get continueAction => 'Continuar';

  @override
  String get login => 'Iniciar sesión';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get email => 'Correo electrónico';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'Enviar código';

  @override
  String get verificationCode => 'Código de verificación';

  @override
  String get verifyAndLogin => 'Verificar e iniciar sesión';

  @override
  String get resendCode => 'Reenviar';

  @override
  String get verifyEmail => 'Verificar correo';

  @override
  String get enterEmail => 'Introduce tu correo';

  @override
  String get editEmail => 'Editar';

  @override
  String get clearEmail => 'Borrar correo';

  @override
  String get enterCode => 'Introduce el código de verificación';

  @override
  String get codePlaceholder => 'Introduce el código de 6 dígitos';

  @override
  String get pasteCode => 'Pegar código';

  @override
  String get resendAvailable => 'Ya puedes reenviar el código';

  @override
  String resendCountdown(int seconds) {
    return 'Reenviar en $seconds s';
  }

  @override
  String get devCode => 'Código de verificación de desarrollo';

  @override
  String get codeCopied => 'Código de verificación copiado';

  @override
  String get copyCode => 'Copiar código';

  @override
  String get fillAndLogin => 'Rellenar e iniciar sesión';

  @override
  String get browseEncyclopedia => 'Explorar la enciclopedia';

  @override
  String get codeResent => 'Te hemos enviado un nuevo código de verificación';

  @override
  String get clipboardCodeMissing =>
      'El portapapeles no contiene un código de 6 dígitos';

  @override
  String get emailCodeLogin => 'Iniciar sesión con código por correo';

  @override
  String get codeSentDescription =>
      'Hemos enviado un código de verificación de 6 dígitos a tu correo.';

  @override
  String get verificationStep => 'Verificar';

  @override
  String get sendCodeFailed =>
      'No se pudo enviar el código de verificación. Inténtalo de nuevo.';

  @override
  String get invalidOrExpiredCode =>
      'El código de verificación no es válido o ha caducado.';

  @override
  String get loginFailed => 'No se pudo iniciar sesión. Inténtalo de nuevo.';

  @override
  String get unexpectedError => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get codeSentHint => 'Se ha enviado un código a este correo.';

  @override
  String get marketingHint => 'No enviamos correos publicitarios.';

  @override
  String get invalidEmail => 'Introduce una dirección de correo válida.';

  @override
  String get invalidCode => 'Introduce el código de 6 dígitos.';

  @override
  String get loadFailed => 'No se pudo cargar. Inténtalo de nuevo.';

  @override
  String get homeTab => 'Diario';

  @override
  String get analysisTab => 'Análisis';

  @override
  String get encyclopediaTab => 'Enciclopedia';

  @override
  String get settingsTab => 'Ajustes';

  @override
  String get homeTitle => 'Registro diario';

  @override
  String get homeSubtitle =>
      'Mantiene el diseño de tarjetas ligeras y el fondo suave de la app Taro.';

  @override
  String get openOnboarding => 'Continuar cuestionario';

  @override
  String get viewAnalysis => 'Ver análisis';

  @override
  String get todaySummary => 'Hoy';

  @override
  String get signedInAs => 'Sesión iniciada como';

  @override
  String get analysisTitle => 'Análisis';

  @override
  String get analysisSubtitle =>
      'Los registros se agrupan en ciclos con tendencias y alertas de riesgo.';

  @override
  String get startAnalysis => 'Iniciar análisis';

  @override
  String get healthScore => 'Puntuación de salud';

  @override
  String get cycleCount => 'Número de ciclos';

  @override
  String get trend => 'Tendencia';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsSubtitle =>
      'Cuenta, privacidad y preferencias de registro.';

  @override
  String get signedInAccount => 'Cuenta con sesión iniciada';

  @override
  String get accountSection => 'Cuenta';

  @override
  String get privacyLanguageSection => 'Privacidad e idioma';

  @override
  String get recordDisplaySection => 'Visualización del registro';

  @override
  String get supportFeedbackSection => 'Ayuda y comentarios';

  @override
  String get nickname => 'Apodo';

  @override
  String get nicknameSaved => 'Apodo guardado';

  @override
  String get saving => 'Guardando...';

  @override
  String get saveNickname => 'Guardar apodo';

  @override
  String get tamponHabit => 'Uso tampones';

  @override
  String get tamponHabitHint =>
      'Se sincroniza con tu cuenta y controla si el registro de tampones aparece en la página de inicio';

  @override
  String get showTamponRecords => 'Mostrar registro de tampones';

  @override
  String get hideTamponRecords => 'Ocultar registro de tampones';

  @override
  String researchConsent(Object status) {
    return 'Consentimiento para investigación: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'Estado del consentimiento para investigación: $status';
  }

  @override
  String get consentAgreed => 'Aceptado';

  @override
  String get consentDeclined => 'Rechazado';

  @override
  String get consentNotSet => 'Sin definir';

  @override
  String get consentUnavailable => 'No disponible';

  @override
  String get editResearchConsent => 'Editar consentimiento para investigación';

  @override
  String get savingPreferences => 'Guardando preferencias...';

  @override
  String get preferencesSaveFailed =>
      'No se pudo guardar. Se restauró la configuración anterior.';

  @override
  String get displaySettingsSaved => 'Ajustes de visualización guardados';

  @override
  String get inputModeSaved => 'Método de registro guardado';

  @override
  String get showPadModule => 'Mostrar módulo de toallas';

  @override
  String get showPadModuleHint =>
      'Solo afecta a la página de inicio, no a los registros guardados';

  @override
  String get showRealtimeBleeding =>
      'Mostrar volumen de sangrado en tiempo real';

  @override
  String get showRealtimeBleedingHint =>
      'Solo oculta el resumen, sin afectar a los registros ni al análisis';

  @override
  String get inputMode => 'Modo de registro';

  @override
  String get inputModeHint =>
      'El modo de precisión usa un control deslizante para ajustar el volumen de sangrado. El modo rápido usa botones para añadir con un toque.';

  @override
  String get padPrecisionMode => 'Modo de precisión para toallas';

  @override
  String get tamponPrecisionMode => 'Modo de precisión para tampones';

  @override
  String get dragSliderInput => 'Desliza para registrar';

  @override
  String get quickButtonInput => 'Toca un botón para añadir rápido';

  @override
  String get padPrecisionPreview =>
      'Vista previa del modo de precisión para toallas';

  @override
  String get tamponPrecisionPreview =>
      'Vista previa del modo de precisión para tampones';

  @override
  String get previewSpecifications => 'Ver tipos y vista previa del volumen';

  @override
  String get previewTamponHeight =>
      'Ver modelos y vista previa de la altura de absorción';

  @override
  String get previewEnabledEffect => 'Ver cómo queda al activarlo';

  @override
  String get padPreviewTitle => 'Toalla · Vista previa del modo de precisión';

  @override
  String get tamponPreviewTitle =>
      'Tampón · Vista previa del modo de precisión';

  @override
  String get precisionEnabledCaption =>
      'El registro de precisión está activado. La página de inicio usa los mismos tipos y controles deslizantes.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'El registro de precisión está activado. La altura de absorción cambia según el volumen de sangrado.';

  @override
  String get quickModeCaption =>
      'El modo rápido está activo. Activa el modo de precisión para usar el control deslizante en la página de inicio.';

  @override
  String get padUnit => 'mL / toalla';

  @override
  String get tamponUnit => 'mL / tampón';

  @override
  String get padLiner => 'Protegeslip';

  @override
  String get padDay => 'Día';

  @override
  String get padNight => 'Noche';

  @override
  String get padPants => 'Ropa interior menstrual';

  @override
  String get tamponMini => 'Mini';

  @override
  String get tamponRegular => 'Normal';

  @override
  String get tamponLarge => 'Super';

  @override
  String get tamponSuper => 'Super Plus';

  @override
  String get pad => 'Toalla higiénica';

  @override
  String get tampon => 'Tampón';

  @override
  String bleedingVolume(Object volume) {
    return 'Volumen $volume';
  }

  @override
  String get volumeLow => 'Bajo';

  @override
  String get volumeMedium => 'Medio';

  @override
  String get volumeHigh => 'Alto';

  @override
  String get preview => 'Vista previa';

  @override
  String get done => 'Listo';

  @override
  String get submitFeedback => 'Enviar comentarios';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get deleteAccountDescription =>
      'Al eliminar tu cuenta, se cerrará la sesión de inmediato. Si vuelves a registrarte con el mismo correo, se creará una cuenta nueva y no se recuperarán los datos actuales.';

  @override
  String get confirmCurrentEmail =>
      'Introduce tu correo actual para confirmar la eliminación:';

  @override
  String get confirmEmail => 'Confirmar correo';

  @override
  String get deletingAccountState =>
      'Eliminando tu cuenta y cerrando la sesión actual...';

  @override
  String get cancel => 'Cancelar';

  @override
  String get deleting => 'Eliminando...';

  @override
  String get confirmDelete => 'Confirmar eliminación';

  @override
  String get confirmDeleteEmailError =>
      'Introduce el correo de la sesión actual para confirmar la eliminación';

  @override
  String get accountDeleted =>
      'Cuenta eliminada. Si vuelves a registrarte, se creará una cuenta nueva.';

  @override
  String get guestBanner =>
      'Modo invitada: puedes consultar la enciclopedia, pero el registro y el análisis requieren iniciar sesión.';

  @override
  String get goToLogin => 'Iniciar sesión';

  @override
  String get continueAfterLogin => 'Continuar tras iniciar sesión';

  @override
  String get loginRequired => 'Inicia sesión para usar esta función.';

  @override
  String get loginBenefitDescription =>
      'Inicia sesión para guardar tus registros diarios, ver el análisis y sincronizar tus datos entre dispositivos.';

  @override
  String get loginBenefitRecords => 'Tus registros, siempre a salvo';

  @override
  String get loginBenefitAnalysis => 'Análisis de ciclo automático';

  @override
  String get loginBenefitSync => 'Sincronización entre dispositivos';

  @override
  String get browseFirst => 'Echar un vistazo primero';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get languageZh => 'Chino';

  @override
  String get languageEn => 'Inglés';

  @override
  String get apiBaseUrl => 'URL base de la API';

  @override
  String get copyTokenHint =>
      'El cliente Flutter usa autenticación con token Bearer y no depende de cookies.';

  @override
  String get loggedOut => 'Sesión cerrada';

  @override
  String get onboardingTitle => 'Cuestionario inicial';

  @override
  String get onboardingSubtitle =>
      'El repositorio ya tiene las API completas del cuestionario. Flutter mantiene primero una página provisional y después puede seguir el flujo de Taro.';

  @override
  String get goToHome => 'Ir al inicio';

  @override
  String get unknown => 'Sin definir';

  @override
  String get authenticated => 'Sesión iniciada';

  @override
  String get notAuthenticated => 'Sesión no iniciada';

  @override
  String get useTampon => 'Activar módulo de tampones';

  @override
  String get refresh => 'Actualizar';

  @override
  String get loading => 'Cargando...';

  @override
  String get retry => 'Reintentar';

  @override
  String get guestGateTitle => 'Inicio de sesión necesario';

  @override
  String get guestGateDescription =>
      'La enciclopedia es pública. El registro, el análisis y los ajustes requieren iniciar sesión.';

  @override
  String get backToEncyclopedia => 'Volver a la enciclopedia';

  @override
  String get feedbackTitle => 'Comentarios';

  @override
  String get feedbackType => 'Tipo de problema';

  @override
  String get feedbackBug => 'Error';

  @override
  String get feedbackExperience => 'Usabilidad';

  @override
  String get feedbackFeature => 'Sugerencia de función';

  @override
  String get feedbackContent => 'Contenido';

  @override
  String get feedbackOther => 'Otro';

  @override
  String get feedbackSubmitted => 'Enviado';

  @override
  String get feedbackDraftRestored => 'Se restauró el borrador anterior';

  @override
  String get feedbackDraftHint => 'El borrador se guarda automáticamente';

  @override
  String feedbackDraftSaved(Object time) {
    return 'Borrador guardado $time';
  }

  @override
  String get feedbackDescription => 'Descripción';

  @override
  String get feedbackDescriptionHint =>
      'Describe qué hiciste, qué esperabas y qué ocurrió';

  @override
  String get feedbackSpecificHint =>
      'Los detalles concretos nos ayudan a investigar';

  @override
  String get feedbackMinimumHint => 'Escribe al menos 5 caracteres';

  @override
  String get feedbackContact => 'Contacto (opcional)';

  @override
  String get feedbackContactHint => 'Correo / WeChat / teléfono';

  @override
  String get submitting => 'Enviando...';

  @override
  String get cycleDetail => 'Detalles del ciclo';

  @override
  String get cycleShareCopied => 'Ruta para compartir el ciclo copiada';

  @override
  String get cycleSummaryCopied => 'Resumen del ciclo copiado';

  @override
  String get copyCycleSummary => 'Copiar resumen del ciclo';

  @override
  String get explanationLinkCopied => 'Enlace explicativo copiado';

  @override
  String get dailyDetails => 'Detalles diarios';

  @override
  String get noBleedingDays =>
      'No hay días de sangrado registrados en este ciclo.';

  @override
  String get productSettlement => 'Resumen de productos';

  @override
  String get cycleLoadFailed => 'No se pudieron cargar los detalles del ciclo';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days días · $volume mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'Color $color · coágulos $clot · síntomas $symptoms';
  }

  @override
  String get notRecorded => 'Sin registrar';

  @override
  String get level => 'Nivel';

  @override
  String get distribution => 'Distribución';

  @override
  String get color => 'Color';

  @override
  String get clot => 'Coágulos';

  @override
  String get distributionAbnormal => 'Distribución atípica';

  @override
  String get colorAbnormal => 'Color atípico';

  @override
  String get clotAbnormal => 'Coágulos atípicos';

  @override
  String get trendStable => 'La tendencia general es estable';

  @override
  String summaryHighlights(Object highlights) {
    return 'Aspectos destacados: $highlights';
  }

  @override
  String get encyclopediaTitle => 'Enciclopedia';

  @override
  String get encyclopediaSubtitle =>
      'Entiende el volumen, los riesgos y los cambios.';

  @override
  String get encyclopediaNote => 'NOTA DE SALUD';

  @override
  String get encyclopediaHeroTitle => 'Entender el volumen menstrual';

  @override
  String get encyclopediaHeroBody =>
      'El volumen del sangrado se puede entender y estimar. Es una señal de salud real.';

  @override
  String get copiedLink => 'Enlace copiado';

  @override
  String get collapse => 'Contraer';

  @override
  String get expand => 'Expandir';

  @override
  String get keyPoints => 'Puntos clave';

  @override
  String get redFlags => 'Señales de alarma';

  @override
  String get kbVitalTag => 'Seguimiento';

  @override
  String get kbVitalTitle => 'La menstruación es un signo vital';

  @override
  String get kbVitalLead =>
      'La duración del ciclo, el volumen, el color, el dolor y los patrones de sangrado son señales de tu cuerpo.';

  @override
  String get kbVitalBody1 =>
      'Considera cada menstruación como una instantánea mensual de tu salud para detectar antes un sangrado abundante, el riesgo de anemia o el dolor persistente.';

  @override
  String get kbVitalBody2 =>
      'Un registro constante convierte síntomas difusos en datos comparables que puedes comentar con tu profesional de salud.';

  @override
  String get kbVitalBullet1 =>
      'Registra los cambios para verlos con claridad, con tranquilidad';

  @override
  String get kbVitalBullet2 =>
      'Los patrones importan más que un solo día inusual';

  @override
  String get kbVitalBullet3 =>
      'Describir con claridad ayuda a tomar mejores decisiones';

  @override
  String get kbNormalTag => 'Lo básico';

  @override
  String get kbNormalTitle => 'Conoce el rango habitual para detectar cambios';

  @override
  String get kbNormalLead => 'La menstruación es mucho más que si llega o no.';

  @override
  String get kbNormalBody =>
      'Observa juntos la duración del ciclo, los días de sangrado, el volumen, los coágulos, el color y el dolor. Los cambios repentinos merecen atención.';

  @override
  String get kbNormalBullet1 =>
      'Los ciclos de 21-35 días son habituales; lo importante es tu propio patrón';

  @override
  String get kbNormalBullet2 =>
      'La menstruación suele durar 3-7 días; un sangrado de más de 8 días es prolongado y requiere atención';

  @override
  String get kbNormalBullet3 =>
      'Entre 20 y 80 mL por ciclo es habitual; mucho más puede indicar un riesgo';

  @override
  String get kbNormalBullet4 =>
      'Conviene registrar coágulos grandes frecuentes, cansancio, mareos o fugas durante la noche';

  @override
  String get kbRiskTag => 'Riesgo';

  @override
  String get kbRiskTitle => 'El sangrado abundante es fácil de pasar por alto';

  @override
  String get kbRiskLead =>
      'Un flujo abundante no es señal de mejor salud y no debe ignorarse.';

  @override
  String get kbRiskBody =>
      'Presta atención si necesitas cambiar de producto con frecuencia, si afecta a tu sueño o tu trabajo, o si aparecen cansancio y mareos.';

  @override
  String get kbRiskFlag1 =>
      'Empapar una toalla o un tampón cada hora durante varias horas seguidas';

  @override
  String get kbRiskFlag2 =>
      'Tener que cambiarte por la noche o combinar varios productos';

  @override
  String get kbRiskFlag3 =>
      'Sangrado de más de 7 días que altera tu vida diaria';

  @override
  String get kbRiskFlag4 => 'Cansancio, mareos, palpitaciones o falta de aire';

  @override
  String get kbTrackTag => 'Lista';

  @override
  String get kbTrackTitle => 'Registra 6 aspectos útiles';

  @override
  String get kbTrackLead => 'Basta con un registro breve y constante.';

  @override
  String get kbTrackBody =>
      'Estos aspectos permiten analizar tendencias y generar alertas de riesgo.';

  @override
  String get kbTrackBullet1 => 'Fecha de inicio, fecha de fin y duración';

  @override
  String get kbTrackBullet2 =>
      'Volumen diario o frecuencia de cambio de producto';

  @override
  String get kbTrackBullet3 => 'Color y coágulos';

  @override
  String get kbTrackBullet4 => 'Intensidad del dolor y uso de medicación';

  @override
  String get kbTrackBullet5 => 'Sangrado fuera de la menstruación';

  @override
  String get kbTrackBullet6 => 'Cambios en la energía y el sueño';

  @override
  String get homeSubtitleActive =>
      'Registra cada día. Los borradores se guardan automáticamente.';

  @override
  String get firstDayGuide =>
      'Te hemos llevado a tu fecha de inicio más reciente. Registra primero este día.';

  @override
  String get earliestDateReached => 'Has llegado a la fecha más antigua';

  @override
  String get todayReached => 'Ya estás en el día de hoy';

  @override
  String deletedEvent(Object target) {
    return 'Se eliminó $target';
  }

  @override
  String get undo => 'Deshacer';

  @override
  String get editEvent => 'Editar evento';

  @override
  String get padType => 'Tipo de toalla';

  @override
  String get tamponModel => 'Modelo de tampón';

  @override
  String get clotType => 'Tipo de coágulo';

  @override
  String get smallClot => 'Coágulo pequeño';

  @override
  String get largeClot => 'Coágulo grande';

  @override
  String get delete => 'Eliminar';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get recordSaved => 'Registro guardado';

  @override
  String get recordSaveFailedDraftKept =>
      'No se pudo enviar. Los cambios se conservan en tu borrador local.';

  @override
  String get recentDays => 'Últimos 14 días';

  @override
  String get dateStripHint =>
      'Toca una fecha para cambiar. Los puntos indican el color; los números, el volumen.';

  @override
  String get previousDay => 'Día anterior';

  @override
  String get nextDay => 'Día siguiente';

  @override
  String get today => 'Hoy';

  @override
  String get switching => 'Cambiando';

  @override
  String get todayLimit => 'Ya es hoy';

  @override
  String get markColorAndClots => 'Marcar color y coágulos';

  @override
  String get colorAndSymptoms => 'Color y síntomas';

  @override
  String get addSmallClot => '+ Coágulo pequeño';

  @override
  String get addLargeClot => '+ Coágulo grande';

  @override
  String get recordedItems => 'Elementos registrados';

  @override
  String get todayRecords => 'Registros de hoy';

  @override
  String get noRecordsToday => 'Aún no hay registros hoy.';

  @override
  String get saveRecord => 'Guardar registro';

  @override
  String get synced => 'Sincronizado';

  @override
  String symptomEvent(Object name) {
    return 'Síntoma · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'Toalla · $type · $volume mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'Tampón · $model · $volume mL';
  }

  @override
  String quotedEvent(Object name) {
    return '«$name»';
  }

  @override
  String get symptom => 'Síntoma';

  @override
  String get padRecord => 'Registro de toalla';

  @override
  String get tamponRecord => 'Registro de tampón';

  @override
  String get colorPink => 'Rosa';

  @override
  String get colorRed => 'Rojo';

  @override
  String get colorRust => 'Rojo óxido';

  @override
  String get colorDark => 'Rojo oscuro';

  @override
  String get colorBrown => 'Marrón';

  @override
  String get draftPending => 'Borrador pendiente';

  @override
  String todayTotal(Object volume) {
    return 'Total de hoy $volume mL';
  }

  @override
  String get realtimeVolumeHidden => 'Volumen en tiempo real oculto';

  @override
  String get clotEstimate => 'Estimación de coágulos';

  @override
  String get syncing => 'Sincronizando';

  @override
  String draftSavedAt(Object time) {
    return 'Borrador guardado $time';
  }

  @override
  String syncedAt(Object time) {
    return 'Sincronizado $time';
  }

  @override
  String get cloudRecord => 'Registro en la nube';

  @override
  String get quickInput => 'Añadir rápido';

  @override
  String get additionalInput => 'Añadir más';

  @override
  String get precisionInputHint =>
      'Desliza para elegir un valor preciso en mL.';

  @override
  String get quickInputHint =>
      'Toca un valor predefinido para añadirlo rápido.';

  @override
  String addVolume(Object volume) {
    return 'Añadir $volume mL';
  }

  @override
  String get tapToAdd => 'Toca para añadir';

  @override
  String get reviewBeforeSubmit => 'Revisar antes de enviar';

  @override
  String get submitAndStart => 'Enviar y empezar a registrar';

  @override
  String completedProgress(Object current, Object total) {
    return 'Completado $current/$total';
  }

  @override
  String get previousQuestion => 'Anterior';

  @override
  String get skip => 'Omitir';

  @override
  String get nextQuestion => 'Siguiente';

  @override
  String get submittingShort => 'Enviando';

  @override
  String get searchAndSelect => 'Buscar y seleccionar';

  @override
  String get uncertain => 'No estoy segura';

  @override
  String get uncertainOrForgot => 'No estoy segura / no lo recuerdo';

  @override
  String get preferNotToSay => 'Prefiero no decirlo';

  @override
  String get selectDate => 'Seleccionar fecha';

  @override
  String get exactDate => 'Fecha exacta';

  @override
  String get yearMonthOnly => 'Solo año y mes';

  @override
  String get year => 'Año';

  @override
  String get month => 'Mes';

  @override
  String get analysisSubtitleActive =>
      'Revisa los riesgos y los cambios de tu ciclo.';

  @override
  String loadFailedWithError(Object error) {
    return 'No se pudo cargar: $error';
  }

  @override
  String get priorityRisks => 'Riesgos prioritarios';

  @override
  String get allCycles => 'Todos los ciclos';

  @override
  String get cycles => 'Ciclos';

  @override
  String get noCycles => 'Aún no hay ciclos disponibles para analizar.';

  @override
  String get moreCycles => 'Más ciclos';

  @override
  String get riskLinkCopied => 'Enlace de referencia copiado';

  @override
  String get sharing => 'Compartiendo...';

  @override
  String get share => 'Compartir';

  @override
  String get scoreUnit => 'pts';

  @override
  String get regularity => 'Regularidad';

  @override
  String get recentCycle => 'Ciclo reciente';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days días · $volume mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · intervalo de $days días';
  }

  @override
  String get sourceAcogVital => 'ACOG: El ciclo menstrual como signo vital';

  @override
  String get sourceMayoCycle =>
      'Mayo Clinic: Conceptos básicos del ciclo menstrual';

  @override
  String get sourceCdcHeavy => 'CDC: Sangrado menstrual abundante';

  @override
  String get sourceNhsHeavy => 'NHS: Menstruaciones abundantes';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: Sangrado menstrual abundante';

  @override
  String get sourceWhoEndometriosis => 'OMS: Endometriosis';

  @override
  String get ritualRecordSavedTitle => 'Registrado';

  @override
  String get ritualRecordSavedBody =>
      'Los datos de tu cuerpo de hoy se han guardado de forma segura.';

  @override
  String get ritualFirstRecordTitle => 'Tu primer registro';

  @override
  String get ritualFirstRecordBody =>
      'Aquí empiezan los datos de tu cuerpo. Sigue registrando y los patrones irán apareciendo.';

  @override
  String get ritualOnboardingTitle => 'Tu perfil corporal está listo';

  @override
  String get ritualOnboardingBody =>
      'A partir de ahora, cada registro te ayuda a conocerte un poco mejor.';

  @override
  String get suggestEntry => 'Sugiere una idea';

  @override
  String get suggestBody =>
      '¿Algo no se siente bien o echas en falta alguna función? El equipo lee cada mensaje.';

  @override
  String get suggestHint => 'Describe tu idea o el problema que encontraste…';

  @override
  String get suggestSend => 'Enviar';

  @override
  String get suggestThanks =>
      'Tu sugerencia ya llegó al equipo. Leemos cada una.';

  @override
  String get suggestFailed => 'No se pudo enviar. Inténtalo de nuevo.';
}
