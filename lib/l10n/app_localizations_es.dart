// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Glassform';

  @override
  String get navHome => 'Inicio';

  @override
  String get navExplore => 'Explorar';

  @override
  String get navFavorites => 'Favoritos';

  @override
  String get navInstalled => 'Instalados';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get loading => 'Cargando';

  @override
  String get retry => 'Reintentar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get delete => 'Eliminar';

  @override
  String get reset => 'Restablecer';

  @override
  String get discard => 'Descartar';

  @override
  String get seeAll => 'Ver todo';

  @override
  String get goHome => 'Ir al inicio';

  @override
  String get learnMore => 'Más información';

  @override
  String get browseWidgets => 'Ver widgets';

  @override
  String get errorTitle => 'Algo salió mal';

  @override
  String get errorStorage =>
      'No se pudieron leer ni guardar tus datos en este dispositivo. Inténtalo de nuevo.';

  @override
  String get errorConfiguration => 'No se pudo abrir este diseño de widget.';

  @override
  String get errorNetwork =>
      'Parece que no tienes conexión. Todo lo demás sigue funcionando.';

  @override
  String get errorPermission =>
      'Esta función necesita un permiso. Puedes cambiarlo en los ajustes del sistema.';

  @override
  String get errorGeneric => 'Inténtalo de nuevo.';

  @override
  String get notFoundTitle => 'No encontrado';

  @override
  String get notFoundBody => 'Esta página o widget no existe.';

  @override
  String get categoryClock => 'Reloj';

  @override
  String get categoryWeather => 'Tiempo';

  @override
  String get categoryCalendar => 'Calendario';

  @override
  String get categoryBattery => 'Batería';

  @override
  String get categoryPhoto => 'Foto';

  @override
  String get categoryQuote => 'Cita';

  @override
  String get categoryMusic => 'Música';

  @override
  String get categoryFitness => 'Actividad';

  @override
  String get categorySystem => 'Sistema';

  @override
  String get categoryUtility => 'Utilidades';

  @override
  String get sizeSmall => 'Pequeño';

  @override
  String get sizeMedium => 'Mediano';

  @override
  String get sizeLarge => 'Grande';

  @override
  String get sizeLabel => 'Tamaño';

  @override
  String get badgePremium => 'Premium';

  @override
  String get badgeLocked => 'Bloqueado';

  @override
  String get badgeFree => 'Gratis';

  @override
  String get requirementLocation =>
      'El tiempo en directo es para una ciudad que eliges. Solo se envían a MET Norway las coordenadas públicas de esa ciudad; no se usa el permiso de ubicación.';

  @override
  String get requirementCalendar =>
      'Puede mostrar tus próximos eventos. El acceso al calendario solo se pide cuando eliges la vista Agenda y tocas Permitir. Los eventos se leen en este dispositivo y nunca se envían.';

  @override
  String get requirementPhotos =>
      'Muestra las fotos que eliges con el selector de fotos del sistema. No necesita permiso para la fototeca, y las fotos se quedan en este dispositivo.';

  @override
  String get requirementHealth =>
      'Muestra los pasos del servicio de salud de tu dispositivo. El acceso solo se pide al añadir este widget, y los datos nunca salen de tu dispositivo.';

  @override
  String get requirementMediaIos =>
      'iOS no permite que los widgets lean lo que reproducen otras apps, así que en el iPhone este widget solo muestra una vista previa del diseño.';

  @override
  String get requirementMediaAndroid =>
      'Para saber qué suena se necesita acceso a las notificaciones, que puedes conceder o rechazar. No se guarda ni se envía nada.';

  @override
  String widgetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count widgets',
      one: '1 widget',
    );
    return '$_temp0';
  }

  @override
  String get greetingMorning => 'Buenos días';

  @override
  String get greetingAfternoon => 'Buenas tardes';

  @override
  String get greetingEvening => 'Buenas noches';

  @override
  String get homeSubtitle => 'Diseña widgets que parecen de cristal.';

  @override
  String get homeFeatured => 'Destacados';

  @override
  String get homeRecent => 'Vistos recientemente';

  @override
  String get homeFavorites => 'Tus favoritos';

  @override
  String get homeCategories => 'Categorías';

  @override
  String get homeRecommended => 'Recomendados';

  @override
  String get premiumBannerTitle => 'Glassform Premium';

  @override
  String get premiumBannerBody =>
      'Más widgets, estilos de cristal y controles. Los widgets gratuitos siguen siendo gratis.';

  @override
  String get themesTitle => 'Temas';

  @override
  String get themesSubtitle =>
      'Apariencia, color de acento y cristal predeterminado';

  @override
  String get searchHint => 'Buscar widgets';

  @override
  String get filterAll => 'Todos';

  @override
  String get filterFreeOnly => 'Solo gratis';

  @override
  String get exploreEmptyTitle => 'No se encontraron widgets';

  @override
  String get exploreEmptyBody => 'Prueba con otra búsqueda o categoría.';

  @override
  String get addFavorite => 'Añadir a favoritos';

  @override
  String get removeFavorite => 'Quitar de favoritos';

  @override
  String get customize => 'Personalizar';

  @override
  String get unlockWithPremium => 'Desbloquear con Premium';

  @override
  String previewOf(String name) {
    return 'Vista previa de $name';
  }

  @override
  String get installTitle => 'Cómo añadirlo';

  @override
  String get installStepChoose => 'Elige un widget que te guste.';

  @override
  String get installStepCustomize =>
      'Personaliza los colores, el cristal y el diseño.';

  @override
  String get installStepSave => 'Guarda tu diseño.';

  @override
  String get installStepAddIos =>
      'Mantén pulsada la pantalla de inicio, toca Editar, luego Añadir widget, y elige Glassform.';

  @override
  String get installStepAddAndroid =>
      'Mantén pulsada la pantalla de inicio, toca Widgets y elige Glassform.';

  @override
  String get installComingSoon =>
      'Los widgets de pantalla de inicio para este diseño llegarán en una próxima actualización. Los diseños que guardes ahora estarán listos para ellos.';

  @override
  String get editorAppearance => 'Apariencia';

  @override
  String get editorColors => 'Colores';

  @override
  String get editorGlass => 'Cristal';

  @override
  String get editorTypography => 'Tipografía';

  @override
  String get editorLayout => 'Diseño';

  @override
  String get editorData => 'Datos';

  @override
  String get editorAdvanced => 'Avanzado';

  @override
  String get glassStyles => 'Estilos de cristal';

  @override
  String get colorText => 'Texto';

  @override
  String get colorSecondaryText => 'Texto secundario';

  @override
  String get colorAccent => 'Acento';

  @override
  String get colorTint => 'Tinte del cristal';

  @override
  String get colorGradient => 'Color del degradado';

  @override
  String get gradient => 'Degradado';

  @override
  String get glassOpacity => 'Opacidad';

  @override
  String get glassBlur => 'Desenfoque';

  @override
  String get glassCornerRadius => 'Radio de las esquinas';

  @override
  String get glassBorder => 'Borde';

  @override
  String get glassBorderOpacity => 'Opacidad del borde';

  @override
  String get glassBorderWidth => 'Grosor del borde';

  @override
  String get glassShadow => 'Sombra';

  @override
  String get glassShadowOpacity => 'Intensidad de la sombra';

  @override
  String get fontLabel => 'Fuente';

  @override
  String get fontSystem => 'Sistema';

  @override
  String get fontSerif => 'Serif';

  @override
  String get fontMono => 'Mono';

  @override
  String get fontWeightLabel => 'Grosor';

  @override
  String get weightLight => 'Fina';

  @override
  String get weightRegular => 'Normal';

  @override
  String get weightMedium => 'Media';

  @override
  String get weightBold => 'Negrita';

  @override
  String get fontSizeLabel => 'Tamaño del texto';

  @override
  String get alignmentLabel => 'Alineación';

  @override
  String get alignStart => 'Inicio';

  @override
  String get alignCenter => 'Centro';

  @override
  String get alignEnd => 'Final';

  @override
  String get densityLabel => 'Densidad';

  @override
  String get densityCompact => 'Compacta';

  @override
  String get densityStandard => 'Estándar';

  @override
  String get densityDetailed => 'Detallada';

  @override
  String get iconStyleLabel => 'Iconos';

  @override
  String get iconOutlined => 'Contorno';

  @override
  String get iconFilled => 'Rellenos';

  @override
  String get iconHidden => 'Ocultos';

  @override
  String get paddingLabel => 'Margen interior';

  @override
  String get designName => 'Nombre del diseño';

  @override
  String get resetToDefaults => 'Restablecer valores predeterminados';

  @override
  String get resetToDefaultsBody =>
      '¿Restaurar el aspecto original de este widget? Se conserva el nombre del diseño.';

  @override
  String schemaInfo(int version) {
    return 'Formato de configuración v$version';
  }

  @override
  String get premiumRequiredToSave =>
      'Este es un widget Premium. Puedes probar todas las opciones; para guardarlo necesitas Premium.';

  @override
  String get designSaved => 'Diseño guardado';

  @override
  String get discardTitle => '¿Descartar los cambios?';

  @override
  String get discardBody => 'Se perderán los cambios que no hayas guardado.';

  @override
  String get followSystem => 'Sistema';

  @override
  String get timeFormat => 'Formato de hora';

  @override
  String get time12h => '12 horas';

  @override
  String get time24h => '24 horas';

  @override
  String get showSeconds => 'Mostrar segundos';

  @override
  String get showDate => 'Mostrar fecha';

  @override
  String get temperatureUnit => 'Unidad de temperatura';

  @override
  String get celsius => 'Celsius';

  @override
  String get fahrenheit => 'Fahrenheit';

  @override
  String get showCondition => 'Mostrar el estado del cielo';

  @override
  String get showHighLow => 'Mostrar máxima y mínima';

  @override
  String get showForecast => 'Mostrar previsión';

  @override
  String get calendarView => 'Vista';

  @override
  String get calendarToday => 'Hoy';

  @override
  String get calendarMonth => 'Mes';

  @override
  String get calendarAgenda => 'Agenda';

  @override
  String get maxEvents => 'Eventos mostrados';

  @override
  String get weekStartsMonday => 'La semana empieza el lunes';

  @override
  String get batteryDisplay => 'Visualización';

  @override
  String get batteryText => 'Número';

  @override
  String get batteryRing => 'Anillo';

  @override
  String get showChargingStatus => 'Mostrar estado de carga';

  @override
  String get photoLayout => 'Diseño';

  @override
  String get photoSingle => 'Una foto';

  @override
  String get photoCollage => 'Collage';

  @override
  String get showAuthor => 'Mostrar autor';

  @override
  String get rotateDaily => 'Una cita nueva cada día';

  @override
  String get showArtwork => 'Mostrar portada';

  @override
  String get showControls => 'Mostrar controles';

  @override
  String get dailyGoal => 'Objetivo diario de pasos';

  @override
  String get showProgress => 'Mostrar progreso';

  @override
  String get showLabels => 'Mostrar etiquetas';

  @override
  String get countdownTitle => 'Título';

  @override
  String get countdownDate => 'Fecha';

  @override
  String get showDegrees => 'Mostrar grados';

  @override
  String get noteText => 'Nota';

  @override
  String get shortcutLabel => 'Etiqueta';

  @override
  String get favoritesEmptyTitle => 'Aún no hay favoritos';

  @override
  String get favoritesEmptyBody =>
      'Toca el corazón de cualquier widget para guardarlo aquí.';

  @override
  String get installedSubtitle =>
      'Tus diseños de widgets guardados, almacenados en este dispositivo.';

  @override
  String get installedEmptyTitle => 'No hay diseños guardados';

  @override
  String get installedEmptyBody =>
      'Personaliza un widget y guárdalo para verlo aquí.';

  @override
  String lastEdited(String date) {
    return 'Editado $date';
  }

  @override
  String get deleteDesign => 'Eliminar diseño';

  @override
  String deleteDesignBody(String name) {
    return '¿Eliminar «$name»? No se puede deshacer.';
  }

  @override
  String unreadableDesigns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count diseños guardados se crearon con una versión más reciente de Glassform y no se pueden abrir aquí. Se conservan de forma segura.',
      one: '1 diseño guardado se creó con una versión más reciente de Glassform y no se puede abrir aquí. Se conserva de forma segura.',
    );
    return '$_temp0';
  }

  @override
  String get appearanceMode => 'Apariencia';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get accentColor => 'Color de acento';

  @override
  String accentNamed(String palette) {
    String _temp0 = intl.Intl.selectLogic(palette, {
      'purple': 'Morado',
      'blue': 'Azul',
      'pink': 'Rosa',
      'green': 'Verde',
      'orange': 'Naranja',
      'red': 'Rojo',
      'neutral': 'Neutro',
      'other': 'Acento',
    });
    return '$_temp0';
  }

  @override
  String get defaultGlassStyle => 'Estilo de cristal predeterminado';

  @override
  String get defaultGlassStyleBody =>
      'Los diseños nuevos empiezan con este estilo. Puedes cambiarlo en cada widget desde el editor.';

  @override
  String get premiumTitle => 'Premium';

  @override
  String get premiumHeadline => 'Hazlo tuyo';

  @override
  String get premiumActive => 'Premium está activo';

  @override
  String get premiumFreeForever =>
      'Todos los widgets gratuitos siguen siendo gratis. Premium añade más.';

  @override
  String get premiumBenefitWidgets =>
      'Widgets Premium como Reloj mundial, Previsión y Collage de fotos';

  @override
  String get premiumBenefitStyles =>
      'Estilos de cristal extra: Aurora, Brasa y Laguna';

  @override
  String get premiumBenefitCustomization =>
      'Guarda diseños Premium con toda la personalización';

  @override
  String get premiumBenefitSupport =>
      'Apoya una app sin anuncios y sin rastreo';

  @override
  String premiumBuy(String price) {
    return 'Desbloquear Premium · $price';
  }

  @override
  String get premiumOneTime => 'Pago único. Sin suscripción.';

  @override
  String get premiumUnavailable =>
      'La tienda no está disponible ahora. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get premiumRetry => 'Reintentar';

  @override
  String get premiumPending =>
      'Tu compra está pendiente. Premium se desbloqueará en cuanto la tienda la confirme.';

  @override
  String get premiumPurchaseFailed =>
      'La compra no se completó. No se te ha cobrado.';

  @override
  String get premiumUnlocked => 'Premium desbloqueado';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get nothingToRestore => 'No hay compras que restaurar';

  @override
  String get premiumNoAds => 'Glassform no tiene anuncios, ni ahora ni nunca.';

  @override
  String get settingsGeneral => 'General';

  @override
  String get settingsPrivacy => 'Privacidad y datos';

  @override
  String get settingsAbout => 'Información';

  @override
  String get showIntroduction => 'Ver la introducción de nuevo';

  @override
  String get privacyTitle => 'Privacidad';

  @override
  String get privacySubtitle => 'Sin anuncios, sin rastreo, sin cuenta';

  @override
  String get resetData => 'Borrar datos de la app';

  @override
  String get resetDataSubtitle =>
      'Borra de este dispositivo los diseños guardados, los favoritos y los ajustes.';

  @override
  String get resetDataBody =>
      'Se borrarán de este dispositivo todos los diseños guardados, los favoritos, los widgets vistos recientemente, los ajustes y el registro de diagnóstico. No se puede deshacer.';

  @override
  String get aboutTitle => 'Información';

  @override
  String get licensesTitle => 'Licencias de código abierto';

  @override
  String get aboutTagline => 'Widgets de cristal, diseñados por ti.';

  @override
  String get aboutBody =>
      'Glassform te permite diseñar widgets translúcidos con tus propios colores, cristal y tipografía. Funciona sin conexión, no necesita cuenta y no contiene anuncios ni rastreo.';

  @override
  String get privacyIntro =>
      'Glassform está pensado para funcionar por completo en tu dispositivo. Esto es exactamente lo que hace esta versión.';

  @override
  String get privacyNoAdsTitle => 'Sin anuncios';

  @override
  String get privacyNoAdsBody =>
      'La app no tiene anuncios ni SDK de publicidad.';

  @override
  String get privacyNoTrackingTitle => 'Sin analíticas ni rastreo';

  @override
  String get privacyNoTrackingBody =>
      'Sin analíticas, telemetría, informes de fallos, identificadores publicitarios ni rastreo de ningún tipo. Si algo falla, el error se anota en un pequeño registro de este dispositivo que puedes ver, copiar o borrar en Ajustes → Diagnóstico. Glassform nunca lo envía a ningún sitio.';

  @override
  String get privacyNoAccountTitle => 'Sin cuenta';

  @override
  String get privacyNoAccountBody =>
      'Nunca tendrás que registrarte ni iniciar sesión.';

  @override
  String get privacyLocalTitle => 'Guardado en tu dispositivo';

  @override
  String get privacyLocalBody =>
      'Los diseños de widgets, los favoritos, los widgets vistos recientemente y los ajustes de apariencia se guardan solo en este dispositivo. La copia de seguridad del sistema de tu teléfono puede incluirlos si la tienes activada.';

  @override
  String get privacyNetworkTitle => 'El tiempo es el único uso de la red';

  @override
  String get privacyNetworkBody =>
      'Los widgets del tiempo obtienen la previsión de MET Norway (api.met.no) para la ciudad que eliges. Solo se envían las coordenadas de esa ciudad, redondeadas a aproximadamente 1 km, y el nombre de la app, como mucho una vez por hora aproximadamente, sin nada que te identifique. Todo lo demás funciona sin conexión.';

  @override
  String get privacyPermissionsTitle => 'Permisos solo cuando hacen falta';

  @override
  String get privacyPermissionsBody =>
      'Glassform solo pide acceso al calendario si eliges mostrar eventos, y no pide nada más. Las fotos se eligen con el selector del sistema, que no necesita permiso, y el tiempo usa una ciudad que eliges en lugar de tu ubicación. Si dices que no, el resto de la app sigue funcionando.';

  @override
  String get privacyPurchasesTitle => 'Compras';

  @override
  String get privacyPurchasesBody =>
      'Premium se compra a través de App Store o Google Play, bajo sus propias condiciones de privacidad. Glassform nunca ve tus datos de pago ni tu cuenta de la tienda. Solo sabe si tienes Premium y lo recuerda en este dispositivo. Glassform solo consulta precios o compras a la tienda cuando abres la página Premium, compras o restauras. En el iPhone, el servicio App Store del sistema se inicia con la app, como en cualquier app que ofrece compras integradas.';

  @override
  String get privacyManageData => 'Gestionar tus datos';

  @override
  String get diagnosticsTitle => 'Diagnóstico';

  @override
  String get diagnosticsSubtitle => 'Errores anotados en este dispositivo';

  @override
  String get diagnosticsIntro =>
      'Cuando algo falla, Glassform anota el error aquí para que puedas contárselo al desarrollador si quieres. El registro se queda en este dispositivo y nunca se envía automáticamente. No contiene contenido personal: se eliminan los textos que escribiste, los lugares, los eventos y los nombres de archivo. Guarda las últimas 50 entradas durante un máximo de 30 días.';

  @override
  String get diagnosticsEmpty => 'No hay errores registrados';

  @override
  String get diagnosticsCopy => 'Copiar informe';

  @override
  String get diagnosticsCopied => 'Informe copiado. Pégalo donde quieras.';

  @override
  String get diagnosticsClear => 'Borrar registro';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingStart => 'Empezar';

  @override
  String onboardingProgress(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get onboardingWelcomeTitle => 'Te damos la bienvenida a Glassform';

  @override
  String get onboardingWelcomeBody =>
      'Widgets bonitos y translúcidos para tu pantalla de inicio.';

  @override
  String get onboardingGlassTitle => 'Hechos de cristal';

  @override
  String get onboardingGlassBody =>
      'Desenfoque suave, tintes delicados y bordes finos que dejan ver tu fondo de pantalla.';

  @override
  String get onboardingCustomizeTitle => 'Hazlo tuyo';

  @override
  String get onboardingCustomizeBody =>
      'Ajusta colores, opacidad, desenfoque, fuentes y diseño, con una vista previa en directo.';

  @override
  String get onboardingInstallTitle => 'Añádelo a tu pantalla de inicio';

  @override
  String get onboardingInstallBody =>
      'Guarda un diseño y añádelo desde el selector de widgets de tu pantalla de inicio, como haces normalmente en tu teléfono.';

  @override
  String get onboardingPrivacyTitle => 'Privado por diseño';

  @override
  String get onboardingPrivacyBody =>
      'Sin anuncios, sin rastreo, sin cuenta. Tus diseños se quedan en este dispositivo, y los permisos solo se piden cuando un widget los necesita.';

  @override
  String get onboardingReadyTitle => 'Cuando quieras';

  @override
  String get onboardingReadyBody => 'Explora la galería y empieza a diseñar.';

  @override
  String get previewLocalTime => 'Local';

  @override
  String get weatherSunny => 'Soleado';

  @override
  String get weatherPartlyCloudy => 'Parcialmente nublado';

  @override
  String get weatherCloudy => 'Nublado';

  @override
  String get weatherRain => 'Lluvia';

  @override
  String get weatherSnow => 'Nieve';

  @override
  String get weatherStorm => 'Tormenta';

  @override
  String previewHighLow(String high, String low) {
    return 'Máx. $high  Mín. $low';
  }

  @override
  String get previewSunrise => 'Amanecer';

  @override
  String get previewSunset => 'Atardecer';

  @override
  String get previewUpNext => 'A continuación';

  @override
  String get previewCharging => 'Cargando';

  @override
  String get previewOnBattery => 'Con batería';

  @override
  String previewStepsGoal(int goal) {
    return 'de $goal pasos';
  }

  @override
  String previewKm(String value) {
    return '$value km';
  }

  @override
  String get previewDistance => 'Distancia';

  @override
  String previewMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get previewActive => 'Activo';

  @override
  String get previewStorage => 'Almacenamiento';

  @override
  String previewGbFree(int gb) {
    return '$gb GB libres';
  }

  @override
  String previewGbUsedOf(int used, int total) {
    return '$used de $total GB';
  }

  @override
  String get previewConnected => 'Conectado';

  @override
  String get previewSystem => 'Sistema';

  @override
  String get previewMemory => 'Memoria';

  @override
  String get previewCpu => 'CPU';

  @override
  String get previewCountdownDefault => 'Año Nuevo';

  @override
  String previewDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'días restantes',
      one: 'día restante',
    );
    return '$_temp0';
  }

  @override
  String get previewNote => 'Nota';

  @override
  String get installAvailableAndroid =>
      'Este widget ya está disponible. Después de guardar, toca Añadir a la pantalla de inicio, o busca Glassform en el selector de widgets de tu launcher y elige tu diseño.';

  @override
  String get addToHomeScreen => 'Añadir a la pantalla de inicio';

  @override
  String get addToHomeScreenFallback =>
      'Mantén pulsada la pantalla de inicio, toca Widgets y elige Glassform. Podrás elegir este diseño al añadirlo.';

  @override
  String onHomeScreen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En tu pantalla de inicio ($count)',
      one: 'En tu pantalla de inicio',
    );
    return '$_temp0';
  }

  @override
  String deleteDesignPlacedBody(String name) {
    return '¿Eliminar «$name»? Está en tu pantalla de inicio; ese widget pasará al aspecto predeterminado. No se puede deshacer.';
  }

  @override
  String get installAvailableIos =>
      'Este widget ya está disponible. Después de guardar, añade un widget de Glassform desde la pantalla de inicio, mantenlo pulsado, toca Editar widget y elige tu diseño.';

  @override
  String get addToHomeScreenIos =>
      'Mantén pulsada la pantalla de inicio, toca Editar, luego Añadir widget, y elige Glassform. Después mantén pulsado el widget, toca Editar widget y elige este diseño.';

  @override
  String get showSecondsIosNote =>
      'Se muestran en la vista previa de la app. Los widgets de la pantalla de inicio del iPhone no pueden mostrar segundos.';

  @override
  String get weatherPlace => 'Lugar';

  @override
  String get weatherChoosePlace => 'Elegir un lugar';

  @override
  String get weatherPlaceNote =>
      'El tiempo en directo es para la ciudad que eliges. Solo se envían las coordenadas públicas de esa ciudad a MET Norway, el servicio meteorológico, como mucho una vez por hora aproximadamente. No se usa el permiso de ubicación.';

  @override
  String get weatherAttribution =>
      'Datos meteorológicos de MET Norway (CC BY 4.0).';

  @override
  String get searchCities => 'Buscar ciudades';

  @override
  String get noCitiesFound => 'No hay ciudades que coincidan';

  @override
  String get aboutWeatherCredit =>
      'Datos meteorológicos de MET Norway, con licencia CC BY 4.0.';

  @override
  String get photosLabel => 'Fotos';

  @override
  String get choosePhotos => 'Elegir fotos';

  @override
  String changePhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cambiar $count fotos',
      one: 'Cambiar foto',
    );
    return '$_temp0';
  }

  @override
  String get photoPrivacyNote =>
      'Usa el selector de fotos del sistema: Glassform solo recibe las fotos que eliges, sin acceso a tu fototeca. Las copias se quedan en este dispositivo para el widget.';

  @override
  String get photoUnavailable =>
      'Los widgets de fotos aún no están disponibles en este dispositivo.';

  @override
  String get calendarAccessTitle => 'Acceso al calendario';

  @override
  String get calendarAccessExplain =>
      'Para mostrar tus próximos eventos, el widget lee tus calendarios en este dispositivo. Glassform nunca guarda los detalles de los eventos ni los envía a ningún sitio. Puedes desactivarlo cuando quieras en los ajustes del sistema.';

  @override
  String get calendarAccessGranted =>
      'Permitido. Tus próximos eventos aparecen en el widget.';

  @override
  String get calendarAccessDenied =>
      'No permitido. El widget solo muestra la fecha. Puedes permitir el acceso en los ajustes del sistema.';

  @override
  String get calendarAccessNeeded =>
      'Solo hace falta para mostrar eventos. Las vistas Hoy y Mes funcionan sin él.';

  @override
  String get calendarAccessUnavailable =>
      'Los eventos del calendario aún no están disponibles en este dispositivo.';

  @override
  String get allowCalendarAccess => 'Permitir acceso al calendario';

  @override
  String get notNow => 'Ahora no';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get placedTitle => 'En tu pantalla de inicio';

  @override
  String get placedIosNote =>
      'Para cambiar el diseño de un widget, mantenlo pulsado en la pantalla de inicio y toca Editar widget.';

  @override
  String get savedDesignsTitle => 'Diseños guardados';

  @override
  String get defaultLook => 'Aspecto predeterminado';

  @override
  String get changeDesign => 'Cambiar';

  @override
  String chooseDesignFor(String kind) {
    return 'Diseño para $kind';
  }

  @override
  String get kindClock => 'Reloj de cristal';

  @override
  String get kindDateTime => 'Fecha y hora de cristal';

  @override
  String get kindBattery => 'Batería de cristal';

  @override
  String get kindWeather => 'Tiempo de cristal';

  @override
  String get kindCalendar => 'Calendario de cristal';

  @override
  String get kindPhoto => 'Foto de cristal';

  @override
  String get catalogClockMinimalDigitalName => 'Digital minimalista';

  @override
  String get catalogClockMinimalDigitalDescription =>
      'Una hora discreta, con trazo fino.';

  @override
  String get catalogClockLargeDigitalName => 'Digital grande';

  @override
  String get catalogClockLargeDigitalDescription =>
      'Horas y minutos grandes que se leen desde el otro lado de la habitación.';

  @override
  String get catalogClockGlassDigitalName => 'Digital de cristal';

  @override
  String get catalogClockGlassDigitalDescription =>
      'La hora sobre un panel esmerilado con degradado.';

  @override
  String get catalogClockElegantName => 'Reloj elegante';

  @override
  String get catalogClockElegantDescription =>
      'Hora con serifa y una línea de fecha refinada.';

  @override
  String get catalogClockAnalogName => 'Analógico';

  @override
  String get catalogClockAnalogDescription =>
      'Una esfera limpia con agujas finas.';

  @override
  String get catalogClockDateTimeName => 'Fecha + hora';

  @override
  String get catalogClockDateTimeDescription =>
      'La fecha de hoy junto a la hora actual.';

  @override
  String get catalogClockWorldName => 'Reloj mundial';

  @override
  String get catalogClockWorldDescription =>
      'Tu hora junto a las ciudades que te importan.';

  @override
  String get catalogWeatherCurrentName => 'Tiempo actual';

  @override
  String get catalogWeatherCurrentDescription =>
      'Estado del cielo y temperatura de un vistazo.';

  @override
  String get catalogWeatherTemperatureName => 'Tiempo + temperatura';

  @override
  String get catalogWeatherTemperatureDescription =>
      'Una temperatura grande con la máxima y la mínima de hoy.';

  @override
  String get catalogWeatherForecastName => 'Previsión';

  @override
  String get catalogWeatherForecastDescription =>
      'Los próximos cinco días en una fila.';

  @override
  String get catalogWeatherMinimalName => 'Tiempo minimalista';

  @override
  String get catalogWeatherMinimalDescription => 'Solo un icono y un número.';

  @override
  String get catalogWeatherSunName => 'Amanecer y atardecer';

  @override
  String get catalogWeatherSunDescription => 'Cuándo empieza y termina el día.';

  @override
  String get catalogCalendarTodayName => 'Hoy';

  @override
  String get catalogCalendarTodayDescription =>
      'El día y la fecha, con estilo.';

  @override
  String get catalogCalendarMonthName => 'Mes';

  @override
  String get catalogCalendarMonthDescription =>
      'El mes completo con el día de hoy resaltado.';

  @override
  String get catalogCalendarUpcomingName => 'Próximos eventos';

  @override
  String get catalogCalendarUpcomingDescription =>
      'Tus próximos eventos de tus calendarios.';

  @override
  String get catalogCalendarDateName => 'Calendario + fecha';

  @override
  String get catalogCalendarDateDescription =>
      'La fecha de hoy junto a tus próximos eventos.';

  @override
  String get catalogBatteryPercentageName => 'Porcentaje de batería';

  @override
  String get catalogBatteryPercentageDescription =>
      'La carga restante en un número nítido.';

  @override
  String get catalogBatteryRingName => 'Anillo de batería';

  @override
  String get catalogBatteryRingDescription =>
      'La carga dibujada como un anillo luminoso.';

  @override
  String get catalogBatteryChargingName => 'Batería + carga';

  @override
  String get catalogBatteryChargingDescription =>
      'Nivel de carga con el estado de carga.';

  @override
  String get catalogPhotoSingleName => 'Una foto';

  @override
  String get catalogPhotoSingleDescription =>
      'Una foto favorita enmarcada en cristal.';

  @override
  String get catalogPhotoCollageName => 'Collage de fotos';

  @override
  String get catalogPhotoCollageDescription =>
      'Cuatro fotos en una cuadrícula suave.';

  @override
  String get catalogQuoteDailyName => 'Cita del día';

  @override
  String get catalogQuoteDailyDescription =>
      'Una frase de ánimo nueva cada día.';

  @override
  String get catalogQuoteMinimalName => 'Cita minimalista';

  @override
  String get catalogQuoteMinimalDescription => 'Solo palabras, nada más.';

  @override
  String get catalogMusicNowPlayingName => 'Reproduciendo';

  @override
  String get catalogMusicNowPlayingDescription =>
      'Detalles de la canción con controles de reproducción.';

  @override
  String get catalogMusicAlbumArtName => 'Portada del álbum';

  @override
  String get catalogMusicAlbumArtDescription => 'La portada en primer plano.';

  @override
  String get catalogFitnessStepsName => 'Pasos';

  @override
  String get catalogFitnessStepsDescription =>
      'Los pasos de hoy hacia tu objetivo.';

  @override
  String get catalogFitnessActivityName => 'Resumen de actividad';

  @override
  String get catalogFitnessActivityDescription =>
      'Pasos, distancia y minutos activos juntos.';

  @override
  String get catalogSystemStorageName => 'Almacenamiento';

  @override
  String get catalogSystemStorageDescription =>
      'Cuánto espacio queda en tu dispositivo.';

  @override
  String get catalogSystemDeviceInfoName => 'Info del dispositivo';

  @override
  String get catalogSystemDeviceInfoDescription =>
      'Modelo y versión del sistema, leídos en el dispositivo.';

  @override
  String get catalogSystemNetworkName => 'Red';

  @override
  String get catalogSystemNetworkDescription => 'Tipo de conexión y señal.';

  @override
  String get catalogSystemMonitorName => 'Monitor del sistema';

  @override
  String get catalogSystemMonitorDescription =>
      'Uso de memoria y, donde la plataforma lo permite, de CPU.';

  @override
  String get catalogUtilityCountdownName => 'Cuenta atrás';

  @override
  String get catalogUtilityCountdownDescription =>
      'Los días que faltan para una fecha importante.';

  @override
  String get catalogUtilityCompassName => 'Brújula';

  @override
  String get catalogUtilityCompassDescription =>
      'Una esfera de brújula de cristal.';

  @override
  String get catalogUtilityNotesName => 'Notas';

  @override
  String get catalogUtilityNotesDescription =>
      'Una nota breve fijada en tu pantalla de inicio.';

  @override
  String get catalogUtilityShortcutName => 'Acceso directo';

  @override
  String get catalogUtilityShortcutDescription =>
      'Abre Glassform con un toque.';

  @override
  String get glassStyleFrost => 'Escarcha';

  @override
  String get glassStyleClear => 'Transparente';

  @override
  String get glassStyleSmoke => 'Humo';

  @override
  String get glassStyleMilk => 'Leche';

  @override
  String get glassStyleAurora => 'Aurora';

  @override
  String get glassStyleEmber => 'Brasa';

  @override
  String get glassStyleLagoon => 'Laguna';

  @override
  String get samplePlace => 'Lisboa';

  @override
  String get sampleEvent1 => 'Revisión de diseño';

  @override
  String get sampleEvent2 => 'Comida con Sam';

  @override
  String get sampleEvent3 => 'Yoga';

  @override
  String get sampleEvent4 => 'Club de lectura';

  @override
  String get sampleQuote =>
      'Pequeños pasos, dados cada día, se convierten en el camino.';

  @override
  String get sampleDevice => 'Teléfono';

  @override
  String get sampleNote =>
      'Regar las plantas\nLlamar a mamá\nTerminar el boceto';

  @override
  String get colorWhite => 'Blanco';

  @override
  String get colorLightGray => 'Gris claro';

  @override
  String get colorGray => 'Gris';

  @override
  String get colorCharcoal => 'Carbón';

  @override
  String get colorBlack => 'Negro';

  @override
  String get colorViolet => 'Violeta';

  @override
  String get colorBlue => 'Azul';

  @override
  String get colorSky => 'Celeste';

  @override
  String get colorGreen => 'Verde';

  @override
  String get colorLime => 'Lima';

  @override
  String get colorYellow => 'Amarillo';

  @override
  String get colorOrange => 'Naranja';

  @override
  String get colorRed => 'Rojo';

  @override
  String get colorPink => 'Rosa';

  @override
  String colorSwatchLabel(String setting, String color) {
    return '$setting: $color';
  }
}
