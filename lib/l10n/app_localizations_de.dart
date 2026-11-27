// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Glassform';

  @override
  String get navHome => 'Start';

  @override
  String get navExplore => 'Entdecken';

  @override
  String get navFavorites => 'Favoriten';

  @override
  String get navInstalled => 'Installiert';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get loading => 'Wird geladen';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Sichern';

  @override
  String get delete => 'Löschen';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get discard => 'Verwerfen';

  @override
  String get seeAll => 'Alle anzeigen';

  @override
  String get goHome => 'Zur Startseite';

  @override
  String get learnMore => 'Mehr erfahren';

  @override
  String get browseWidgets => 'Widgets ansehen';

  @override
  String get errorTitle => 'Etwas ist schiefgelaufen';

  @override
  String get errorStorage =>
      'Deine Daten konnten auf diesem Gerät nicht gelesen oder gesichert werden. Bitte versuche es erneut.';

  @override
  String get errorConfiguration =>
      'Dieses Widget-Design konnte nicht geöffnet werden.';

  @override
  String get errorNetwork =>
      'Du scheinst offline zu sein. Alles andere funktioniert weiterhin.';

  @override
  String get errorPermission =>
      'Für diese Funktion ist eine Berechtigung nötig. Du kannst das in den Systemeinstellungen ändern.';

  @override
  String get errorGeneric => 'Bitte versuche es erneut.';

  @override
  String get notFoundTitle => 'Nicht gefunden';

  @override
  String get notFoundBody => 'Diese Seite oder dieses Widget gibt es nicht.';

  @override
  String get categoryClock => 'Uhr';

  @override
  String get categoryWeather => 'Wetter';

  @override
  String get categoryCalendar => 'Kalender';

  @override
  String get categoryBattery => 'Batterie';

  @override
  String get categoryPhoto => 'Foto';

  @override
  String get categoryQuote => 'Zitat';

  @override
  String get categoryMusic => 'Musik';

  @override
  String get categoryFitness => 'Fitness';

  @override
  String get categorySystem => 'System';

  @override
  String get categoryUtility => 'Werkzeuge';

  @override
  String get sizeSmall => 'Klein';

  @override
  String get sizeMedium => 'Mittel';

  @override
  String get sizeLarge => 'Groß';

  @override
  String get sizeLabel => 'Größe';

  @override
  String get badgePremium => 'Premium';

  @override
  String get badgeLocked => 'Gesperrt';

  @override
  String get badgeFree => 'Gratis';

  @override
  String get requirementLocation =>
      'Das Live-Wetter gilt für eine Stadt, die du auswählst. Nur die öffentlichen Koordinaten dieser Stadt werden an MET Norway gesendet; die Standortberechtigung wird nicht verwendet.';

  @override
  String get requirementCalendar =>
      'Kann deine nächsten Termine anzeigen. Der Kalenderzugriff wird erst angefragt, wenn du die Agenda-Ansicht wählst und auf „Erlauben“ tippst. Termine werden auf diesem Gerät gelesen und nie versendet.';

  @override
  String get requirementPhotos =>
      'Zeigt Fotos, die du mit der Fotoauswahl des Systems auswählst. Es ist keine Berechtigung für die Mediathek nötig, und die Fotos bleiben auf diesem Gerät.';

  @override
  String get requirementHealth =>
      'Zeigt Schrittdaten aus dem Gesundheitsdienst deines Geräts. Der Zugriff wird erst beim Hinzufügen dieses Widgets angefragt, und die Daten verlassen dein Gerät nie.';

  @override
  String get requirementMediaIos =>
      'iOS erlaubt Widgets nicht, zu lesen, was andere Apps abspielen. Auf dem iPhone zeigt dieses Widget daher nur eine Designvorschau.';

  @override
  String get requirementMediaAndroid =>
      'Um zu lesen, was gerade läuft, ist Zugriff auf Benachrichtigungen nötig, den du erlauben oder ablehnen kannst. Es wird nichts gespeichert oder versendet.';

  @override
  String widgetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Widgets',
      one: '1 Widget',
    );
    return '$_temp0';
  }

  @override
  String get greetingMorning => 'Guten Morgen';

  @override
  String get greetingAfternoon => 'Guten Tag';

  @override
  String get greetingEvening => 'Guten Abend';

  @override
  String get homeSubtitle => 'Gestalte Widgets, die wie Glas aussehen.';

  @override
  String get homeFeatured => 'Empfohlen';

  @override
  String get homeRecent => 'Zuletzt angesehen';

  @override
  String get homeFavorites => 'Deine Favoriten';

  @override
  String get homeCategories => 'Kategorien';

  @override
  String get homeRecommended => 'Vorschläge';

  @override
  String get premiumBannerTitle => 'Glassform Premium';

  @override
  String get premiumBannerBody =>
      'Mehr Widgets, Glasstile und Einstellungen. Kostenlose Widgets bleiben kostenlos.';

  @override
  String get themesTitle => 'Designs';

  @override
  String get themesSubtitle => 'Erscheinungsbild, Akzentfarbe und Standardglas';

  @override
  String get searchHint => 'Widgets suchen';

  @override
  String get filterAll => 'Alle';

  @override
  String get filterFreeOnly => 'Nur gratis';

  @override
  String get exploreEmptyTitle => 'Keine Widgets gefunden';

  @override
  String get exploreEmptyBody => 'Versuche eine andere Suche oder Kategorie.';

  @override
  String get addFavorite => 'Zu Favoriten hinzufügen';

  @override
  String get removeFavorite => 'Aus Favoriten entfernen';

  @override
  String get customize => 'Anpassen';

  @override
  String get unlockWithPremium => 'Mit Premium freischalten';

  @override
  String previewOf(String name) {
    return 'Vorschau von $name';
  }

  @override
  String get installTitle => 'So fügst du es hinzu';

  @override
  String get installStepChoose => 'Wähle ein Widget, das dir gefällt.';

  @override
  String get installStepCustomize => 'Passe Farben, Glas und Layout an.';

  @override
  String get installStepSave => 'Sichere dein Design.';

  @override
  String get installStepAddIos =>
      'Halte den Home-Bildschirm gedrückt, tippe auf „Bearbeiten“, dann auf „Widget hinzufügen“ und wähle Glassform.';

  @override
  String get installStepAddAndroid =>
      'Halte den Startbildschirm gedrückt, tippe auf „Widgets“ und wähle Glassform.';

  @override
  String get installComingSoon =>
      'Startbildschirm-Widgets für dieses Design kommen mit einem künftigen Update. Designs, die du jetzt sicherst, sind dann bereit.';

  @override
  String get editorAppearance => 'Aussehen';

  @override
  String get editorColors => 'Farben';

  @override
  String get editorGlass => 'Glas';

  @override
  String get editorTypography => 'Schrift';

  @override
  String get editorLayout => 'Layout';

  @override
  String get editorData => 'Daten';

  @override
  String get editorAdvanced => 'Erweitert';

  @override
  String get glassStyles => 'Glasstile';

  @override
  String get colorText => 'Text';

  @override
  String get colorSecondaryText => 'Nebentext';

  @override
  String get colorAccent => 'Akzent';

  @override
  String get colorTint => 'Glastönung';

  @override
  String get colorGradient => 'Verlaufsfarbe';

  @override
  String get gradient => 'Verlauf';

  @override
  String get glassOpacity => 'Deckkraft';

  @override
  String get glassBlur => 'Unschärfe';

  @override
  String get glassCornerRadius => 'Eckenradius';

  @override
  String get glassBorder => 'Rahmen';

  @override
  String get glassBorderOpacity => 'Rahmendeckkraft';

  @override
  String get glassBorderWidth => 'Rahmenbreite';

  @override
  String get glassShadow => 'Schatten';

  @override
  String get glassShadowOpacity => 'Schattenstärke';

  @override
  String get fontLabel => 'Schrift';

  @override
  String get fontSystem => 'System';

  @override
  String get fontSerif => 'Serif';

  @override
  String get fontMono => 'Mono';

  @override
  String get fontWeightLabel => 'Stärke';

  @override
  String get weightLight => 'Leicht';

  @override
  String get weightRegular => 'Normal';

  @override
  String get weightMedium => 'Mittel';

  @override
  String get weightBold => 'Fett';

  @override
  String get fontSizeLabel => 'Textgröße';

  @override
  String get alignmentLabel => 'Ausrichtung';

  @override
  String get alignStart => 'Anfang';

  @override
  String get alignCenter => 'Mitte';

  @override
  String get alignEnd => 'Ende';

  @override
  String get densityLabel => 'Dichte';

  @override
  String get densityCompact => 'Kompakt';

  @override
  String get densityStandard => 'Standard';

  @override
  String get densityDetailed => 'Ausführlich';

  @override
  String get iconStyleLabel => 'Symbole';

  @override
  String get iconOutlined => 'Umriss';

  @override
  String get iconFilled => 'Gefüllt';

  @override
  String get iconHidden => 'Ausgeblendet';

  @override
  String get paddingLabel => 'Innenabstand';

  @override
  String get designName => 'Designname';

  @override
  String get resetToDefaults => 'Auf Standard zurücksetzen';

  @override
  String get resetToDefaultsBody =>
      'Das ursprüngliche Aussehen dieses Widgets wiederherstellen? Der Designname bleibt erhalten.';

  @override
  String schemaInfo(int version) {
    return 'Konfigurationsformat v$version';
  }

  @override
  String get premiumRequiredToSave =>
      'Dies ist ein Premium-Widget. Du kannst alle Optionen ausprobieren; zum Sichern brauchst du Premium.';

  @override
  String get designSaved => 'Design gesichert';

  @override
  String get discardTitle => 'Änderungen verwerfen?';

  @override
  String get discardBody =>
      'Deine nicht gesicherten Änderungen gehen verloren.';

  @override
  String get followSystem => 'System';

  @override
  String get timeFormat => 'Zeitformat';

  @override
  String get time12h => '12 Stunden';

  @override
  String get time24h => '24 Stunden';

  @override
  String get showSeconds => 'Sekunden anzeigen';

  @override
  String get showDate => 'Datum anzeigen';

  @override
  String get temperatureUnit => 'Temperatureinheit';

  @override
  String get celsius => 'Celsius';

  @override
  String get fahrenheit => 'Fahrenheit';

  @override
  String get showCondition => 'Wetterlage anzeigen';

  @override
  String get showHighLow => 'Höchst- und Tiefstwert anzeigen';

  @override
  String get showForecast => 'Vorhersage anzeigen';

  @override
  String get calendarView => 'Ansicht';

  @override
  String get calendarToday => 'Heute';

  @override
  String get calendarMonth => 'Monat';

  @override
  String get calendarAgenda => 'Agenda';

  @override
  String get maxEvents => 'Angezeigte Termine';

  @override
  String get weekStartsMonday => 'Woche beginnt am Montag';

  @override
  String get batteryDisplay => 'Anzeige';

  @override
  String get batteryText => 'Zahl';

  @override
  String get batteryRing => 'Ring';

  @override
  String get showChargingStatus => 'Ladestatus anzeigen';

  @override
  String get photoLayout => 'Layout';

  @override
  String get photoSingle => 'Einzeln';

  @override
  String get photoCollage => 'Collage';

  @override
  String get showAuthor => 'Autor anzeigen';

  @override
  String get rotateDaily => 'Jeden Tag ein neues Zitat';

  @override
  String get showArtwork => 'Cover anzeigen';

  @override
  String get showControls => 'Steuerung anzeigen';

  @override
  String get dailyGoal => 'Tägliches Schrittziel';

  @override
  String get showProgress => 'Fortschritt anzeigen';

  @override
  String get showLabels => 'Beschriftungen anzeigen';

  @override
  String get countdownTitle => 'Titel';

  @override
  String get countdownDate => 'Datum';

  @override
  String get showDegrees => 'Grad anzeigen';

  @override
  String get noteText => 'Notiz';

  @override
  String get shortcutLabel => 'Beschriftung';

  @override
  String get favoritesEmptyTitle => 'Noch keine Favoriten';

  @override
  String get favoritesEmptyBody =>
      'Tippe bei einem Widget auf das Herz, um es hier zu behalten.';

  @override
  String get installedSubtitle =>
      'Deine gesicherten Widget-Designs, gespeichert auf diesem Gerät.';

  @override
  String get installedEmptyTitle => 'Keine gesicherten Designs';

  @override
  String get installedEmptyBody =>
      'Passe ein Widget an und sichere es, damit es hier erscheint.';

  @override
  String lastEdited(String date) {
    return 'Bearbeitet am $date';
  }

  @override
  String get deleteDesign => 'Design löschen';

  @override
  String deleteDesignBody(String name) {
    return '„$name“ löschen? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String unreadableDesigns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count gesicherte Designs wurden mit einer neueren Glassform-Version erstellt und können hier nicht geöffnet werden. Sie bleiben sicher erhalten.',
      one: '1 gesichertes Design wurde mit einer neueren Glassform-Version erstellt und kann hier nicht geöffnet werden. Es bleibt sicher erhalten.',
    );
    return '$_temp0';
  }

  @override
  String get appearanceMode => 'Erscheinungsbild';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get accentColor => 'Akzentfarbe';

  @override
  String accentNamed(String palette) {
    String _temp0 = intl.Intl.selectLogic(palette, {
      'purple': 'Lila',
      'blue': 'Blau',
      'pink': 'Rosa',
      'green': 'Grün',
      'orange': 'Orange',
      'red': 'Rot',
      'neutral': 'Neutral',
      'other': 'Akzent',
    });
    return '$_temp0';
  }

  @override
  String get defaultGlassStyle => 'Standard-Glasstil';

  @override
  String get defaultGlassStyleBody =>
      'Neue Designs beginnen mit diesem Stil. Im Editor kannst du ihn für jedes Widget ändern.';

  @override
  String get premiumTitle => 'Premium';

  @override
  String get premiumHeadline => 'Mach es zu deinem';

  @override
  String get premiumActive => 'Premium ist aktiv';

  @override
  String get premiumFreeForever =>
      'Jedes kostenlose Widget bleibt kostenlos. Premium bietet mehr.';

  @override
  String get premiumBenefitWidgets =>
      'Premium-Widgets wie Weltuhr, Vorhersage und Fotocollage';

  @override
  String get premiumBenefitStyles =>
      'Zusätzliche Glasstile: Aurora, Glut und Lagune';

  @override
  String get premiumBenefitCustomization =>
      'Premium-Designs mit allen Anpassungen sichern';

  @override
  String get premiumBenefitSupport =>
      'Unterstütze eine App ohne Werbung und ohne Tracking';

  @override
  String premiumBuy(String price) {
    return 'Premium freischalten · $price';
  }

  @override
  String get premiumOneTime => 'Einmaliger Kauf. Kein Abo.';

  @override
  String get premiumUnavailable =>
      'Der Store ist gerade nicht verfügbar. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get premiumRetry => 'Erneut versuchen';

  @override
  String get premiumPending =>
      'Dein Kauf ist ausstehend. Premium wird freigeschaltet, sobald der Store ihn bestätigt.';

  @override
  String get premiumPurchaseFailed =>
      'Der Kauf wurde nicht abgeschlossen. Dir wurde nichts berechnet.';

  @override
  String get premiumUnlocked => 'Premium freigeschaltet';

  @override
  String get restorePurchases => 'Käufe wiederherstellen';

  @override
  String get nothingToRestore => 'Keine Käufe zum Wiederherstellen';

  @override
  String get premiumNoAds =>
      'Glassform hat keine Werbung – weder jetzt noch später.';

  @override
  String get settingsGeneral => 'Allgemein';

  @override
  String get settingsPrivacy => 'Datenschutz und Daten';

  @override
  String get settingsAbout => 'Info';

  @override
  String get showIntroduction => 'Einführung erneut zeigen';

  @override
  String get privacyTitle => 'Datenschutz';

  @override
  String get privacySubtitle => 'Keine Werbung, kein Tracking, kein Konto';

  @override
  String get resetData => 'App-Daten zurücksetzen';

  @override
  String get resetDataSubtitle =>
      'Gesicherte Designs, Favoriten und Einstellungen von diesem Gerät löschen.';

  @override
  String get resetDataBody =>
      'Damit werden alle gesicherten Designs, Favoriten, zuletzt angesehenen Widgets, Einstellungen und das Diagnoseprotokoll von diesem Gerät gelöscht. Das kann nicht rückgängig gemacht werden.';

  @override
  String get aboutTitle => 'Info';

  @override
  String get licensesTitle => 'Open-Source-Lizenzen';

  @override
  String get aboutTagline => 'Widgets im Glas-Stil, von dir gestaltet.';

  @override
  String get aboutBody =>
      'Mit Glassform gestaltest du durchscheinende Widgets mit eigenen Farben, eigenem Glas und eigener Typografie. Die App funktioniert offline, braucht kein Konto und enthält weder Werbung noch Tracking.';

  @override
  String get privacyIntro =>
      'Glassform ist so gebaut, dass es vollständig auf deinem Gerät funktioniert. Das macht diese Version genau.';

  @override
  String get privacyNoAdsTitle => 'Keine Werbung';

  @override
  String get privacyNoAdsBody =>
      'Die App enthält keine Werbung und keine Werbe-SDKs.';

  @override
  String get privacyNoTrackingTitle => 'Keine Analyse, kein Tracking';

  @override
  String get privacyNoTrackingBody =>
      'Keine Analyse, Telemetrie, Absturzberichte, Werbe-IDs oder Tracking jeglicher Art. Wenn etwas schiefgeht, wird der Fehler in einem kleinen Protokoll auf diesem Gerät notiert, das du unter Einstellungen → Diagnose ansehen, kopieren oder löschen kannst. Glassform sendet es nie irgendwohin.';

  @override
  String get privacyNoAccountTitle => 'Kein Konto';

  @override
  String get privacyNoAccountBody =>
      'Du musst dich nie registrieren oder anmelden.';

  @override
  String get privacyLocalTitle => 'Auf deinem Gerät gespeichert';

  @override
  String get privacyLocalBody =>
      'Widget-Designs, Favoriten, zuletzt angesehene Widgets und Darstellungseinstellungen werden nur auf diesem Gerät gespeichert. Die Systemsicherung deines Telefons kann sie enthalten, wenn du sie aktiviert hast.';

  @override
  String get privacyNetworkTitle => 'Wetter ist die einzige Netzwerknutzung';

  @override
  String get privacyNetworkBody =>
      'Wetter-Widgets laden Vorhersagen von MET Norway (api.met.no) für die Stadt, die du auswählst. Gesendet werden nur die Koordinaten dieser Stadt, auf etwa 1 km gerundet, und der Name der App – höchstens etwa einmal pro Stunde und ohne etwas, das dich identifiziert. Alles andere funktioniert offline.';

  @override
  String get privacyPermissionsTitle => 'Berechtigungen nur bei Bedarf';

  @override
  String get privacyPermissionsBody =>
      'Glassform fragt nur nach Kalenderzugriff, wenn du Termine anzeigen möchtest, und nach sonst nichts. Fotos wählst du mit der Systemauswahl, die keine Berechtigung braucht, und das Wetter nutzt eine von dir gewählte Stadt statt deines Standorts. Wenn du ablehnst, funktioniert der Rest der App weiter.';

  @override
  String get privacyPurchasesTitle => 'Käufe';

  @override
  String get privacyPurchasesBody =>
      'Premium wird über den App Store oder Google Play gekauft, zu deren eigenen Datenschutzbedingungen. Glassform sieht nie deine Zahlungsdaten oder dein Store-Konto. Es erfährt nur, ob du Premium besitzt, und merkt sich das auf diesem Gerät. Glassform fragt den Store nur nach Preisen oder Käufen, wenn du die Premium-Seite öffnest, kaufst oder wiederherstellst. Auf dem iPhone startet der App-Store-Dienst des Systems mit der App, wie bei jeder App mit In-App-Käufen.';

  @override
  String get privacyManageData => 'Deine Daten verwalten';

  @override
  String get diagnosticsTitle => 'Diagnose';

  @override
  String get diagnosticsSubtitle => 'Auf diesem Gerät notierte Fehler';

  @override
  String get diagnosticsIntro =>
      'Wenn etwas schiefgeht, notiert Glassform den Fehler hier, damit du ihn dem Entwickler melden kannst, wenn du möchtest. Das Protokoll bleibt auf diesem Gerät und wird nie automatisch gesendet. Es enthält keine persönlichen Inhalte: Von dir geschriebene Texte, Orte, Termine und Dateinamen werden entfernt. Es behält die letzten 50 Einträge für bis zu 30 Tage.';

  @override
  String get diagnosticsEmpty => 'Keine Fehler aufgezeichnet';

  @override
  String get diagnosticsCopy => 'Bericht kopieren';

  @override
  String get diagnosticsCopied =>
      'Bericht kopiert. Füge ihn ein, wo du möchtest.';

  @override
  String get diagnosticsClear => 'Protokoll löschen';

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String get onboardingNext => 'Weiter';

  @override
  String get onboardingStart => 'Los geht’s';

  @override
  String onboardingProgress(int current, int total) {
    return 'Schritt $current von $total';
  }

  @override
  String get onboardingWelcomeTitle => 'Willkommen bei Glassform';

  @override
  String get onboardingWelcomeBody =>
      'Schöne, durchscheinende Widgets für deinen Startbildschirm.';

  @override
  String get onboardingGlassTitle => 'Aus Glas gemacht';

  @override
  String get onboardingGlassBody =>
      'Weiche Unschärfe, sanfte Tönungen und feine Rahmen, durch die dein Hintergrundbild scheint.';

  @override
  String get onboardingCustomizeTitle => 'Mach es zu deinem';

  @override
  String get onboardingCustomizeBody =>
      'Passe Farben, Deckkraft, Unschärfe, Schriften und Layout an – mit Live-Vorschau.';

  @override
  String get onboardingInstallTitle => 'Auf den Startbildschirm';

  @override
  String get onboardingInstallBody =>
      'Sichere ein Design und füge es dann über die Widget-Auswahl deines Startbildschirms hinzu, wie du es auf deinem Telefon gewohnt bist.';

  @override
  String get onboardingPrivacyTitle => 'Privat von Grund auf';

  @override
  String get onboardingPrivacyBody =>
      'Keine Werbung, kein Tracking, kein Konto. Deine Designs bleiben auf diesem Gerät, und Berechtigungen werden nur angefragt, wenn ein Widget sie braucht.';

  @override
  String get onboardingReadyTitle => 'Bereit, wenn du es bist';

  @override
  String get onboardingReadyBody =>
      'Entdecke die Galerie und fang an zu gestalten.';

  @override
  String get previewLocalTime => 'Lokal';

  @override
  String get weatherSunny => 'Sonnig';

  @override
  String get weatherPartlyCloudy => 'Teilweise bewölkt';

  @override
  String get weatherCloudy => 'Bewölkt';

  @override
  String get weatherRain => 'Regen';

  @override
  String get weatherSnow => 'Schnee';

  @override
  String get weatherStorm => 'Gewitter';

  @override
  String previewHighLow(String high, String low) {
    return 'H $high  T $low';
  }

  @override
  String get previewSunrise => 'Sonnenaufgang';

  @override
  String get previewSunset => 'Sonnenuntergang';

  @override
  String get previewUpNext => 'Als Nächstes';

  @override
  String get previewCharging => 'Wird geladen';

  @override
  String get previewOnBattery => 'Akkubetrieb';

  @override
  String previewStepsGoal(int goal) {
    return 'von $goal Schritten';
  }

  @override
  String previewKm(String value) {
    return '$value km';
  }

  @override
  String get previewDistance => 'Strecke';

  @override
  String previewMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get previewActive => 'Aktiv';

  @override
  String get previewStorage => 'Speicher';

  @override
  String previewGbFree(int gb) {
    return '$gb GB frei';
  }

  @override
  String previewGbUsedOf(int used, int total) {
    return '$used von $total GB';
  }

  @override
  String get previewConnected => 'Verbunden';

  @override
  String get previewSystem => 'System';

  @override
  String get previewMemory => 'Arbeitsspeicher';

  @override
  String get previewCpu => 'CPU';

  @override
  String get previewCountdownDefault => 'Neujahr';

  @override
  String previewDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tage übrig',
      one: 'Tag übrig',
    );
    return '$_temp0';
  }

  @override
  String get previewNote => 'Notiz';

  @override
  String get installAvailableAndroid =>
      'Dieses Widget ist jetzt verfügbar. Tippe nach dem Sichern auf „Zum Startbildschirm hinzufügen“ oder suche Glassform in der Widget-Auswahl deines Launchers und wähle dein Design.';

  @override
  String get addToHomeScreen => 'Zum Startbildschirm hinzufügen';

  @override
  String get addToHomeScreenFallback =>
      'Halte den Startbildschirm gedrückt, tippe auf „Widgets“ und wähle Glassform. Beim Hinzufügen kannst du dieses Design auswählen.';

  @override
  String onHomeScreen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Auf deinem Startbildschirm ($count)',
      one: 'Auf deinem Startbildschirm',
    );
    return '$_temp0';
  }

  @override
  String deleteDesignPlacedBody(String name) {
    return '„$name“ löschen? Es ist auf deinem Startbildschirm; dieses Widget wechselt dann zum Standardaussehen. Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get installAvailableIos =>
      'Dieses Widget ist jetzt verfügbar. Füge nach dem Sichern ein Glassform-Widget auf deinem Home-Bildschirm hinzu, halte es gedrückt, tippe auf „Widget bearbeiten“ und wähle dein Design.';

  @override
  String get addToHomeScreenIos =>
      'Halte den Home-Bildschirm gedrückt, tippe auf „Bearbeiten“, dann auf „Widget hinzufügen“ und wähle Glassform. Halte dann das Widget gedrückt, tippe auf „Widget bearbeiten“ und wähle dieses Design.';

  @override
  String get showSecondsIosNote =>
      'Wird in der App-Vorschau angezeigt. Widgets auf dem iPhone-Home-Bildschirm können keine Sekunden anzeigen.';

  @override
  String get weatherPlace => 'Ort';

  @override
  String get weatherChoosePlace => 'Ort auswählen';

  @override
  String get weatherPlaceNote =>
      'Das Live-Wetter gilt für die Stadt, die du auswählst. Nur die öffentlichen Koordinaten dieser Stadt werden an den Wetterdienst MET Norway gesendet, höchstens etwa einmal pro Stunde. Die Standortberechtigung wird nicht verwendet.';

  @override
  String get weatherAttribution => 'Wetterdaten von MET Norway (CC BY 4.0).';

  @override
  String get searchCities => 'Städte suchen';

  @override
  String get noCitiesFound => 'Keine passenden Städte';

  @override
  String get aboutWeatherCredit =>
      'Wetterdaten von MET Norway, lizenziert unter CC BY 4.0.';

  @override
  String get photosLabel => 'Fotos';

  @override
  String get choosePhotos => 'Fotos auswählen';

  @override
  String changePhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fotos ändern',
      one: 'Foto ändern',
    );
    return '$_temp0';
  }

  @override
  String get photoPrivacyNote =>
      'Verwendet die Fotoauswahl des Systems: Glassform erhält nur die Fotos, die du auswählst, ohne Zugriff auf deine Mediathek. Kopien bleiben für das Widget auf diesem Gerät.';

  @override
  String get photoUnavailable =>
      'Foto-Widgets sind auf diesem Gerät noch nicht verfügbar.';

  @override
  String get calendarAccessTitle => 'Kalenderzugriff';

  @override
  String get calendarAccessExplain =>
      'Um deine nächsten Termine anzuzeigen, liest das Widget deine Kalender auf diesem Gerät. Glassform speichert keine Termindetails und sendet sie nirgendwohin. Du kannst das jederzeit in den Systemeinstellungen ausschalten.';

  @override
  String get calendarAccessGranted =>
      'Erlaubt. Deine nächsten Termine erscheinen im Widget.';

  @override
  String get calendarAccessDenied =>
      'Nicht erlaubt. Das Widget zeigt nur das Datum. Du kannst den Zugriff in den Systemeinstellungen erlauben.';

  @override
  String get calendarAccessNeeded =>
      'Nur nötig, um Termine anzuzeigen. Die Ansichten „Heute“ und „Monat“ funktionieren ohne.';

  @override
  String get calendarAccessUnavailable =>
      'Kalendertermine sind auf diesem Gerät noch nicht verfügbar.';

  @override
  String get allowCalendarAccess => 'Kalenderzugriff erlauben';

  @override
  String get notNow => 'Nicht jetzt';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get placedTitle => 'Auf deinem Startbildschirm';

  @override
  String get placedIosNote =>
      'Um das Design eines Widgets zu ändern, halte es auf dem Home-Bildschirm gedrückt und tippe auf „Widget bearbeiten“.';

  @override
  String get savedDesignsTitle => 'Gesicherte Designs';

  @override
  String get defaultLook => 'Standardaussehen';

  @override
  String get changeDesign => 'Ändern';

  @override
  String chooseDesignFor(String kind) {
    return 'Design für $kind';
  }

  @override
  String get kindClock => 'Glasuhr';

  @override
  String get kindDateTime => 'Glas-Datum und -Uhrzeit';

  @override
  String get kindBattery => 'Glas-Batterie';

  @override
  String get kindWeather => 'Glas-Wetter';

  @override
  String get kindCalendar => 'Glas-Kalender';

  @override
  String get kindPhoto => 'Glas-Foto';

  @override
  String get catalogClockMinimalDigitalName => 'Minimal digital';

  @override
  String get catalogClockMinimalDigitalDescription =>
      'Eine ruhige Zeitanzeige in feiner Schrift.';

  @override
  String get catalogClockLargeDigitalName => 'Groß digital';

  @override
  String get catalogClockLargeDigitalDescription =>
      'Große, kräftige Stunden und Minuten, quer durch den Raum lesbar.';

  @override
  String get catalogClockGlassDigitalName => 'Glas digital';

  @override
  String get catalogClockGlassDigitalDescription =>
      'Die Uhrzeit auf einer matten Verlaufsscheibe.';

  @override
  String get catalogClockElegantName => 'Elegante Uhr';

  @override
  String get catalogClockElegantDescription =>
      'Uhrzeit in Serifenschrift mit edler Datumszeile.';

  @override
  String get catalogClockAnalogName => 'Analog';

  @override
  String get catalogClockAnalogDescription =>
      'Ein klares Zifferblatt mit schlanken Zeigern.';

  @override
  String get catalogClockDateTimeName => 'Datum + Uhrzeit';

  @override
  String get catalogClockDateTimeDescription =>
      'Das heutige Datum über der aktuellen Uhrzeit.';

  @override
  String get catalogClockWorldName => 'Weltuhr';

  @override
  String get catalogClockWorldDescription =>
      'Deine Uhrzeit neben den Städten, die dir wichtig sind.';

  @override
  String get catalogWeatherCurrentName => 'Aktuelles Wetter';

  @override
  String get catalogWeatherCurrentDescription =>
      'Wetterlage und Temperatur auf einen Blick.';

  @override
  String get catalogWeatherTemperatureName => 'Wetter + Temperatur';

  @override
  String get catalogWeatherTemperatureDescription =>
      'Eine große Temperatur mit dem heutigen Höchst- und Tiefstwert.';

  @override
  String get catalogWeatherForecastName => 'Vorhersage';

  @override
  String get catalogWeatherForecastDescription =>
      'Die nächsten fünf Tage in einer Reihe.';

  @override
  String get catalogWeatherMinimalName => 'Minimales Wetter';

  @override
  String get catalogWeatherMinimalDescription =>
      'Nur ein Symbol und eine Zahl.';

  @override
  String get catalogWeatherSunName => 'Sonnenauf- und -untergang';

  @override
  String get catalogWeatherSunDescription => 'Wann der Tag beginnt und endet.';

  @override
  String get catalogCalendarTodayName => 'Heute';

  @override
  String get catalogCalendarTodayDescription => 'Tag und Datum, schön gesetzt.';

  @override
  String get catalogCalendarMonthName => 'Monat';

  @override
  String get catalogCalendarMonthDescription =>
      'Der ganze Monat mit hervorgehobenem Heute.';

  @override
  String get catalogCalendarUpcomingName => 'Nächste Termine';

  @override
  String get catalogCalendarUpcomingDescription =>
      'Deine nächsten Termine aus deinen Kalendern.';

  @override
  String get catalogCalendarDateName => 'Kalender + Datum';

  @override
  String get catalogCalendarDateDescription =>
      'Das heutige Datum neben deinen nächsten Terminen.';

  @override
  String get catalogBatteryPercentageName => 'Batterie in Prozent';

  @override
  String get catalogBatteryPercentageDescription =>
      'Die restliche Ladung als klare Zahl.';

  @override
  String get catalogBatteryRingName => 'Batteriering';

  @override
  String get catalogBatteryRingDescription =>
      'Die Ladung als leuchtender Ring.';

  @override
  String get catalogBatteryChargingName => 'Batterie + Laden';

  @override
  String get catalogBatteryChargingDescription => 'Ladestand mit Ladestatus.';

  @override
  String get catalogPhotoSingleName => 'Einzelfoto';

  @override
  String get catalogPhotoSingleDescription =>
      'Ein Lieblingsfoto, in Glas gerahmt.';

  @override
  String get catalogPhotoCollageName => 'Fotocollage';

  @override
  String get catalogPhotoCollageDescription =>
      'Vier Fotos in einem sanften Raster.';

  @override
  String get catalogQuoteDailyName => 'Tageszitat';

  @override
  String get catalogQuoteDailyDescription =>
      'Jeden Tag ein neuer ermutigender Satz.';

  @override
  String get catalogQuoteMinimalName => 'Minimales Zitat';

  @override
  String get catalogQuoteMinimalDescription => 'Nur Worte, sonst nichts.';

  @override
  String get catalogMusicNowPlayingName => 'Aktuelle Wiedergabe';

  @override
  String get catalogMusicNowPlayingDescription =>
      'Titeldetails mit Wiedergabesteuerung.';

  @override
  String get catalogMusicAlbumArtName => 'Albumcover';

  @override
  String get catalogMusicAlbumArtDescription => 'Das Cover im Mittelpunkt.';

  @override
  String get catalogFitnessStepsName => 'Schritte';

  @override
  String get catalogFitnessStepsDescription =>
      'Deine heutigen Schritte auf dem Weg zum Ziel.';

  @override
  String get catalogFitnessActivityName => 'Aktivitätsübersicht';

  @override
  String get catalogFitnessActivityDescription =>
      'Schritte, Strecke und aktive Minuten zusammen.';

  @override
  String get catalogSystemStorageName => 'Speicher';

  @override
  String get catalogSystemStorageDescription =>
      'Wie viel Platz auf deinem Gerät noch frei ist.';

  @override
  String get catalogSystemDeviceInfoName => 'Geräteinfo';

  @override
  String get catalogSystemDeviceInfoDescription =>
      'Modell und Systemversion, auf dem Gerät gelesen.';

  @override
  String get catalogSystemNetworkName => 'Netzwerk';

  @override
  String get catalogSystemNetworkDescription => 'Verbindungsart und Signal.';

  @override
  String get catalogSystemMonitorName => 'Systemmonitor';

  @override
  String get catalogSystemMonitorDescription =>
      'Speichernutzung und, wo die Plattform es erlaubt, CPU.';

  @override
  String get catalogUtilityCountdownName => 'Countdown';

  @override
  String get catalogUtilityCountdownDescription =>
      'Die Tage bis zu einem wichtigen Datum.';

  @override
  String get catalogUtilityCompassName => 'Kompass';

  @override
  String get catalogUtilityCompassDescription =>
      'Ein Kompass-Zifferblatt aus Glas.';

  @override
  String get catalogUtilityNotesName => 'Notizen';

  @override
  String get catalogUtilityNotesDescription =>
      'Eine kurze Notiz auf deinem Startbildschirm.';

  @override
  String get catalogUtilityShortcutName => 'Kurzbefehl';

  @override
  String get catalogUtilityShortcutDescription =>
      'Glassform mit einem Tipp öffnen.';

  @override
  String get glassStyleFrost => 'Frost';

  @override
  String get glassStyleClear => 'Klar';

  @override
  String get glassStyleSmoke => 'Rauch';

  @override
  String get glassStyleMilk => 'Milch';

  @override
  String get glassStyleAurora => 'Aurora';

  @override
  String get glassStyleEmber => 'Glut';

  @override
  String get glassStyleLagoon => 'Lagune';

  @override
  String get samplePlace => 'Lissabon';

  @override
  String get sampleEvent1 => 'Design-Review';

  @override
  String get sampleEvent2 => 'Mittagessen mit Sam';

  @override
  String get sampleEvent3 => 'Yoga';

  @override
  String get sampleEvent4 => 'Buchclub';

  @override
  String get sampleQuote =>
      'Kleine Schritte, täglich gegangen, werden zum Weg.';

  @override
  String get sampleDevice => 'Telefon';

  @override
  String get sampleNote =>
      'Pflanzen gießen\nMama anrufen\nSkizze fertigstellen';

  @override
  String get colorWhite => 'Weiß';

  @override
  String get colorLightGray => 'Hellgrau';

  @override
  String get colorGray => 'Grau';

  @override
  String get colorCharcoal => 'Anthrazit';

  @override
  String get colorBlack => 'Schwarz';

  @override
  String get colorViolet => 'Violett';

  @override
  String get colorBlue => 'Blau';

  @override
  String get colorSky => 'Himmelblau';

  @override
  String get colorGreen => 'Grün';

  @override
  String get colorLime => 'Limette';

  @override
  String get colorYellow => 'Gelb';

  @override
  String get colorOrange => 'Orange';

  @override
  String get colorRed => 'Rot';

  @override
  String get colorPink => 'Rosa';

  @override
  String colorSwatchLabel(String setting, String color) {
    return '$setting: $color';
  }
}
