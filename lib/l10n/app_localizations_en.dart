// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Glassform';

  @override
  String get navHome => 'Home';

  @override
  String get navExplore => 'Explore';

  @override
  String get navFavorites => 'Favorites';

  @override
  String get navInstalled => 'Installed';

  @override
  String get navSettings => 'Settings';

  @override
  String get loading => 'Loading';

  @override
  String get retry => 'Try again';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get reset => 'Reset';

  @override
  String get discard => 'Discard';

  @override
  String get seeAll => 'See all';

  @override
  String get goHome => 'Go home';

  @override
  String get learnMore => 'Learn more';

  @override
  String get browseWidgets => 'Browse widgets';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get errorStorage =>
      'Your data couldn’t be read or saved on this device. Please try again.';

  @override
  String get errorConfiguration => 'This widget design couldn’t be opened.';

  @override
  String get errorNetwork =>
      'You appear to be offline. Everything else keeps working.';

  @override
  String get errorPermission =>
      'Permission is needed for this feature. You can change this in system settings.';

  @override
  String get errorGeneric => 'Please try again.';

  @override
  String get notFoundTitle => 'Not found';

  @override
  String get notFoundBody => 'This page or widget doesn’t exist.';

  @override
  String get categoryClock => 'Clock';

  @override
  String get categoryWeather => 'Weather';

  @override
  String get categoryCalendar => 'Calendar';

  @override
  String get categoryBattery => 'Battery';

  @override
  String get categoryPhoto => 'Photo';

  @override
  String get categoryQuote => 'Quote';

  @override
  String get categoryMusic => 'Music';

  @override
  String get categoryFitness => 'Fitness';

  @override
  String get categorySystem => 'System';

  @override
  String get categoryUtility => 'Utility';

  @override
  String get sizeSmall => 'Small';

  @override
  String get sizeMedium => 'Medium';

  @override
  String get sizeLarge => 'Large';

  @override
  String get sizeLabel => 'Size';

  @override
  String get badgePremium => 'Premium';

  @override
  String get badgeLocked => 'Locked';

  @override
  String get badgeFree => 'Free';

  @override
  String get requirementLocation =>
      'Live weather is for a city you choose. Only that city\'s public coordinates are sent to MET Norway; no location permission is used.';

  @override
  String get requirementCalendar =>
      'Can show your next events. Calendar access is asked for only when you choose the Agenda view and tap Allow. Events are read on this device and never sent anywhere.';

  @override
  String get requirementPhotos =>
      'Shows photos you pick with the system photo picker. No photo-library permission is needed, and photos stay on this device.';

  @override
  String get requirementHealth =>
      'Shows step data from your device’s health service. Access is requested only when you add this widget, and data never leaves your device.';

  @override
  String get requirementMediaIos =>
      'iOS doesn’t let widgets read what other apps are playing, so on iPhone this widget shows a design preview only.';

  @override
  String get requirementMediaAndroid =>
      'Reading what’s playing needs notification access, which you can grant or decline. Nothing is stored or sent anywhere.';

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
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get homeSubtitle => 'Design widgets that look like glass.';

  @override
  String get homeFeatured => 'Featured';

  @override
  String get homeRecent => 'Recently viewed';

  @override
  String get homeFavorites => 'Your favorites';

  @override
  String get homeCategories => 'Categories';

  @override
  String get homeRecommended => 'Recommended';

  @override
  String get premiumBannerTitle => 'Glassform Premium';

  @override
  String get premiumBannerBody =>
      'More widgets, glass styles and controls. Free widgets stay free.';

  @override
  String get themesTitle => 'Themes';

  @override
  String get themesSubtitle => 'Appearance, accent color and default glass';

  @override
  String get searchHint => 'Search widgets';

  @override
  String get filterAll => 'All';

  @override
  String get filterFreeOnly => 'Free only';

  @override
  String get exploreEmptyTitle => 'No widgets found';

  @override
  String get exploreEmptyBody => 'Try another search or category.';

  @override
  String get addFavorite => 'Add to favorites';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get customize => 'Customize';

  @override
  String get unlockWithPremium => 'Unlock with Premium';

  @override
  String previewOf(String name) {
    return 'Preview of $name';
  }

  @override
  String get installTitle => 'How to add it';

  @override
  String get installStepChoose => 'Choose a widget you like.';

  @override
  String get installStepCustomize => 'Customize colors, glass and layout.';

  @override
  String get installStepSave => 'Save your design.';

  @override
  String get installStepAddIos =>
      'Touch and hold your Home Screen, tap Edit, then Add Widget, and pick Glassform.';

  @override
  String get installStepAddAndroid =>
      'Touch and hold your Home Screen, tap Widgets, and pick Glassform.';

  @override
  String get installComingSoon =>
      'Home Screen widgets for this design arrive in an upcoming update. Designs you save now will be ready for them.';

  @override
  String get editorAppearance => 'Appearance';

  @override
  String get editorColors => 'Colors';

  @override
  String get editorGlass => 'Glass';

  @override
  String get editorTypography => 'Typography';

  @override
  String get editorLayout => 'Layout';

  @override
  String get editorData => 'Data';

  @override
  String get editorAdvanced => 'Advanced';

  @override
  String get glassStyles => 'Glass styles';

  @override
  String get colorText => 'Text';

  @override
  String get colorSecondaryText => 'Secondary text';

  @override
  String get colorAccent => 'Accent';

  @override
  String get colorTint => 'Glass tint';

  @override
  String get colorGradient => 'Gradient color';

  @override
  String get gradient => 'Gradient';

  @override
  String get glassOpacity => 'Opacity';

  @override
  String get glassBlur => 'Blur';

  @override
  String get glassCornerRadius => 'Corner radius';

  @override
  String get glassBorder => 'Border';

  @override
  String get glassBorderOpacity => 'Border opacity';

  @override
  String get glassBorderWidth => 'Border width';

  @override
  String get glassShadow => 'Shadow';

  @override
  String get glassShadowOpacity => 'Shadow strength';

  @override
  String get fontLabel => 'Font';

  @override
  String get fontSystem => 'System';

  @override
  String get fontSerif => 'Serif';

  @override
  String get fontMono => 'Mono';

  @override
  String get fontWeightLabel => 'Weight';

  @override
  String get weightLight => 'Light';

  @override
  String get weightRegular => 'Regular';

  @override
  String get weightMedium => 'Medium';

  @override
  String get weightBold => 'Bold';

  @override
  String get fontSizeLabel => 'Text size';

  @override
  String get alignmentLabel => 'Alignment';

  @override
  String get alignStart => 'Start';

  @override
  String get alignCenter => 'Center';

  @override
  String get alignEnd => 'End';

  @override
  String get densityLabel => 'Density';

  @override
  String get densityCompact => 'Compact';

  @override
  String get densityStandard => 'Standard';

  @override
  String get densityDetailed => 'Detailed';

  @override
  String get iconStyleLabel => 'Icons';

  @override
  String get iconOutlined => 'Outlined';

  @override
  String get iconFilled => 'Filled';

  @override
  String get iconHidden => 'Hidden';

  @override
  String get paddingLabel => 'Padding';

  @override
  String get designName => 'Design name';

  @override
  String get resetToDefaults => 'Reset to defaults';

  @override
  String get resetToDefaultsBody =>
      'Restore this widget’s original look? Your design name is kept.';

  @override
  String schemaInfo(int version) {
    return 'Configuration format v$version';
  }

  @override
  String get premiumRequiredToSave =>
      'This is a Premium widget. You can try every option; saving needs Premium.';

  @override
  String get designSaved => 'Design saved';

  @override
  String get discardTitle => 'Discard changes?';

  @override
  String get discardBody => 'Your unsaved changes will be lost.';

  @override
  String get followSystem => 'System';

  @override
  String get timeFormat => 'Time format';

  @override
  String get time12h => '12-hour';

  @override
  String get time24h => '24-hour';

  @override
  String get showSeconds => 'Show seconds';

  @override
  String get showDate => 'Show date';

  @override
  String get temperatureUnit => 'Temperature unit';

  @override
  String get celsius => 'Celsius';

  @override
  String get fahrenheit => 'Fahrenheit';

  @override
  String get showCondition => 'Show condition';

  @override
  String get showHighLow => 'Show high and low';

  @override
  String get showForecast => 'Show forecast';

  @override
  String get calendarView => 'View';

  @override
  String get calendarToday => 'Today';

  @override
  String get calendarMonth => 'Month';

  @override
  String get calendarAgenda => 'Agenda';

  @override
  String get maxEvents => 'Events shown';

  @override
  String get weekStartsMonday => 'Week starts on Monday';

  @override
  String get batteryDisplay => 'Display';

  @override
  String get batteryText => 'Number';

  @override
  String get batteryRing => 'Ring';

  @override
  String get showChargingStatus => 'Show charging status';

  @override
  String get photoLayout => 'Layout';

  @override
  String get photoSingle => 'Single';

  @override
  String get photoCollage => 'Collage';

  @override
  String get showAuthor => 'Show author';

  @override
  String get rotateDaily => 'New quote every day';

  @override
  String get showArtwork => 'Show artwork';

  @override
  String get showControls => 'Show controls';

  @override
  String get dailyGoal => 'Daily step goal';

  @override
  String get showProgress => 'Show progress';

  @override
  String get showLabels => 'Show labels';

  @override
  String get countdownTitle => 'Title';

  @override
  String get countdownDate => 'Date';

  @override
  String get showDegrees => 'Show degrees';

  @override
  String get noteText => 'Note';

  @override
  String get shortcutLabel => 'Label';

  @override
  String get favoritesEmptyTitle => 'No favorites yet';

  @override
  String get favoritesEmptyBody =>
      'Tap the heart on any widget to keep it here.';

  @override
  String get installedSubtitle =>
      'Your saved widget designs, stored on this device.';

  @override
  String get installedEmptyTitle => 'No saved designs';

  @override
  String get installedEmptyBody =>
      'Customize a widget and save it to see it here.';

  @override
  String lastEdited(String date) {
    return 'Edited $date';
  }

  @override
  String get deleteDesign => 'Delete design';

  @override
  String deleteDesignBody(String name) {
    return 'Delete “$name”? This can’t be undone.';
  }

  @override
  String unreadableDesigns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count saved designs were made by a newer version of Glassform and can’t be opened here. They’re kept safely.',
      one: '1 saved design was made by a newer version of Glassform and can’t be opened here. It’s kept safely.',
    );
    return '$_temp0';
  }

  @override
  String get appearanceMode => 'Appearance';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get accentColor => 'Accent color';

  @override
  String accentNamed(String palette) {
    String _temp0 = intl.Intl.selectLogic(palette, {
      'purple': 'Purple',
      'blue': 'Blue',
      'pink': 'Pink',
      'green': 'Green',
      'orange': 'Orange',
      'red': 'Red',
      'neutral': 'Neutral',
      'other': 'Accent',
    });
    return '$_temp0';
  }

  @override
  String get defaultGlassStyle => 'Default glass style';

  @override
  String get defaultGlassStyleBody =>
      'New designs start with this style. You can change it per widget in the editor.';

  @override
  String get premiumTitle => 'Premium';

  @override
  String get premiumHeadline => 'Make it yours';

  @override
  String get premiumActive => 'Premium is active';

  @override
  String get premiumFreeForever =>
      'Every free widget stays free. Premium adds more.';

  @override
  String get premiumBenefitWidgets =>
      'Premium widgets such as World Clock, Forecast and Photo Collage';

  @override
  String get premiumBenefitStyles =>
      'Extra glass styles: Aurora, Ember and Lagoon';

  @override
  String get premiumBenefitCustomization =>
      'Save premium designs with every customization';

  @override
  String get premiumBenefitSupport =>
      'Support an app with no ads and no tracking';

  @override
  String premiumBuy(String price) {
    return 'Unlock Premium · $price';
  }

  @override
  String get premiumOneTime => 'One-time purchase. No subscription.';

  @override
  String get premiumUnavailable =>
      'The store isn’t available right now. Check your connection and try again.';

  @override
  String get premiumRetry => 'Try again';

  @override
  String get premiumPending =>
      'Your purchase is pending. Premium unlocks as soon as the store confirms it.';

  @override
  String get premiumPurchaseFailed =>
      'The purchase didn’t go through. You haven’t been charged.';

  @override
  String get premiumUnlocked => 'Premium unlocked';

  @override
  String get restorePurchases => 'Restore purchases';

  @override
  String get nothingToRestore => 'No purchases to restore';

  @override
  String get premiumNoAds => 'Glassform has no ads, now or later.';

  @override
  String get settingsGeneral => 'General';

  @override
  String get settingsPrivacy => 'Privacy and data';

  @override
  String get settingsAbout => 'About';

  @override
  String get showIntroduction => 'Show introduction again';

  @override
  String get privacyTitle => 'Privacy';

  @override
  String get privacySubtitle => 'No ads, no tracking, no account';

  @override
  String get resetData => 'Reset app data';

  @override
  String get resetDataSubtitle =>
      'Erase saved designs, favorites and settings from this device.';

  @override
  String get resetDataBody =>
      'This erases all saved designs, favorites, recently viewed widgets, settings and the diagnostics log from this device. It can’t be undone.';

  @override
  String get aboutTitle => 'About';

  @override
  String get licensesTitle => 'Open-source licenses';

  @override
  String get aboutTagline => 'Glass-style widgets, designed by you.';

  @override
  String get aboutBody =>
      'Glassform lets you design translucent widgets with your own colors, glass and typography. It works offline, needs no account and contains no ads or tracking.';

  @override
  String get privacyIntro =>
      'Glassform is built to work entirely on your device. Here’s exactly what this version does.';

  @override
  String get privacyNoAdsTitle => 'No ads';

  @override
  String get privacyNoAdsBody =>
      'There are no advertisements and no advertising SDKs in the app.';

  @override
  String get privacyNoTrackingTitle => 'No analytics or tracking';

  @override
  String get privacyNoTrackingBody =>
      'No analytics, telemetry, crash reporting, advertising IDs or tracking of any kind. If something goes wrong, the error is noted in a small log on this device that you can view, copy or clear under Settings → Diagnostics. Glassform never sends it anywhere.';

  @override
  String get privacyNoAccountTitle => 'No account';

  @override
  String get privacyNoAccountBody => 'You never need to sign up or sign in.';

  @override
  String get privacyLocalTitle => 'Stored on your device';

  @override
  String get privacyLocalBody =>
      'Widget designs, favorites, recently viewed widgets and appearance settings are stored only on this device. Your phone’s own system backup may include them if you’ve turned backup on.';

  @override
  String get privacyNetworkTitle => 'Weather is the only network use';

  @override
  String get privacyNetworkBody =>
      'Weather widgets fetch forecasts from MET Norway (api.met.no) for the city you choose. Only that city\'s coordinates, rounded to about 1 km, and the app\'s name are sent, at most about once an hour, with nothing that identifies you. Everything else works offline.';

  @override
  String get privacyPermissionsTitle => 'Permissions only when needed';

  @override
  String get privacyPermissionsBody =>
      'Glassform asks for calendar access only if you choose to show events, and it asks for nothing else. Photos are chosen with the system picker, which needs no permission, and weather uses a city you choose instead of your location. If you say no, the rest of the app keeps working.';

  @override
  String get privacyPurchasesTitle => 'Purchases';

  @override
  String get privacyPurchasesBody =>
      'Premium is bought through the App Store or Google Play, under their own privacy terms. Glassform never sees your payment details or store account. It only learns whether you own Premium, and remembers that on this device. Glassform asks the store for prices or purchases only when you open the Premium page, buy or restore. On iPhone, the system’s App Store service starts with the app, as it does for any app that offers in-app purchases.';

  @override
  String get privacyManageData => 'Manage your data';

  @override
  String get diagnosticsTitle => 'Diagnostics';

  @override
  String get diagnosticsSubtitle => 'Errors noted on this device';

  @override
  String get diagnosticsIntro =>
      'When something goes wrong, Glassform notes the error here so you can tell the developer if you want to. The log stays on this device and is never sent automatically. It holds no personal content: text you wrote, places, events and file names are removed. It keeps the last 50 entries for up to 30 days.';

  @override
  String get diagnosticsEmpty => 'No errors recorded';

  @override
  String get diagnosticsCopy => 'Copy report';

  @override
  String get diagnosticsCopied =>
      'Report copied. Paste it wherever you choose.';

  @override
  String get diagnosticsClear => 'Clear log';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Get started';

  @override
  String onboardingProgress(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get onboardingWelcomeTitle => 'Welcome to Glassform';

  @override
  String get onboardingWelcomeBody =>
      'Beautiful, translucent widgets for your Home Screen.';

  @override
  String get onboardingGlassTitle => 'Made of glass';

  @override
  String get onboardingGlassBody =>
      'Soft blur, gentle tints and thin borders that let your wallpaper shine through.';

  @override
  String get onboardingCustomizeTitle => 'Make it yours';

  @override
  String get onboardingCustomizeBody =>
      'Tune colors, opacity, blur, fonts and layout, with a live preview as you go.';

  @override
  String get onboardingInstallTitle => 'Add to your Home Screen';

  @override
  String get onboardingInstallBody =>
      'Save a design, then add it from your Home Screen’s widget picker, the way your phone normally does.';

  @override
  String get onboardingPrivacyTitle => 'Private by design';

  @override
  String get onboardingPrivacyBody =>
      'No ads, no tracking, no account. Your designs stay on this device, and permissions are asked only when a widget needs them.';

  @override
  String get onboardingReadyTitle => 'Ready when you are';

  @override
  String get onboardingReadyBody => 'Explore the gallery and start designing.';

  @override
  String get previewLocalTime => 'Local';

  @override
  String get weatherSunny => 'Sunny';

  @override
  String get weatherPartlyCloudy => 'Partly cloudy';

  @override
  String get weatherCloudy => 'Cloudy';

  @override
  String get weatherRain => 'Rain';

  @override
  String get weatherSnow => 'Snow';

  @override
  String get weatherStorm => 'Storm';

  @override
  String previewHighLow(String high, String low) {
    return 'H $high  L $low';
  }

  @override
  String get previewSunrise => 'Sunrise';

  @override
  String get previewSunset => 'Sunset';

  @override
  String get previewUpNext => 'Up next';

  @override
  String get previewCharging => 'Charging';

  @override
  String get previewOnBattery => 'On battery';

  @override
  String previewStepsGoal(int goal) {
    return 'of $goal steps';
  }

  @override
  String previewKm(String value) {
    return '$value km';
  }

  @override
  String get previewDistance => 'Distance';

  @override
  String previewMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get previewActive => 'Active';

  @override
  String get previewStorage => 'Storage';

  @override
  String previewGbFree(int gb) {
    return '$gb GB free';
  }

  @override
  String previewGbUsedOf(int used, int total) {
    return '$used of $total GB';
  }

  @override
  String get previewConnected => 'Connected';

  @override
  String get previewSystem => 'System';

  @override
  String get previewMemory => 'Memory';

  @override
  String get previewCpu => 'CPU';

  @override
  String get previewCountdownDefault => 'New Year';

  @override
  String previewDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'days left',
      one: 'day left',
    );
    return '$_temp0';
  }

  @override
  String get previewNote => 'Note';

  @override
  String get installAvailableAndroid =>
      'This widget is available now. After saving, tap Add to Home Screen, or find Glassform in your launcher’s widget picker and choose your design.';

  @override
  String get addToHomeScreen => 'Add to Home Screen';

  @override
  String get addToHomeScreenFallback =>
      'Touch and hold your Home Screen, tap Widgets, and pick Glassform. You can choose this design when you add it.';

  @override
  String onHomeScreen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'On your Home Screen ($count)',
      one: 'On your Home Screen',
    );
    return '$_temp0';
  }

  @override
  String deleteDesignPlacedBody(String name) {
    return 'Delete “$name”? It’s on your Home Screen; that widget will switch to the default look. This can’t be undone.';
  }

  @override
  String get installAvailableIos =>
      'This widget is available now. After saving, add a Glassform widget from your Home Screen, then touch and hold it, tap Edit Widget, and choose your design.';

  @override
  String get addToHomeScreenIos =>
      'Touch and hold your Home Screen, tap Edit, then Add Widget, and pick Glassform. Then touch and hold the widget, tap Edit Widget, and choose this design.';

  @override
  String get showSecondsIosNote =>
      'Shown in the app preview. iPhone Home Screen widgets can\'t show seconds.';

  @override
  String get weatherPlace => 'Place';

  @override
  String get weatherChoosePlace => 'Choose a place';

  @override
  String get weatherPlaceNote =>
      'Live weather is for the city you choose. Only that city\'s public coordinates are sent to MET Norway, the weather service, about once an hour at most. No location permission is used.';

  @override
  String get weatherAttribution => 'Weather data from MET Norway (CC BY 4.0).';

  @override
  String get searchCities => 'Search cities';

  @override
  String get noCitiesFound => 'No matching cities';

  @override
  String get aboutWeatherCredit =>
      'Weather data from MET Norway, licensed under CC BY 4.0.';

  @override
  String get photosLabel => 'Photos';

  @override
  String get choosePhotos => 'Choose photos';

  @override
  String changePhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Change $count photos',
      one: 'Change photo',
    );
    return '$_temp0';
  }

  @override
  String get photoPrivacyNote =>
      'Uses the system photo picker: Glassform only receives the photos you select, with no access to your library. Copies stay on this device for the widget.';

  @override
  String get photoUnavailable =>
      'Photo widgets aren\'t available on this device yet.';

  @override
  String get calendarAccessTitle => 'Calendar access';

  @override
  String get calendarAccessExplain =>
      'To show your upcoming events, the widget reads your calendars on this device. Event details are never stored by Glassform or sent anywhere. You can turn this off at any time in system settings.';

  @override
  String get calendarAccessGranted =>
      'Allowed. Your next events show in the widget.';

  @override
  String get calendarAccessDenied =>
      'Not allowed. The widget shows the date only. You can allow access in system settings.';

  @override
  String get calendarAccessNeeded =>
      'Needed only to show events. Today and Month views work without it.';

  @override
  String get calendarAccessUnavailable =>
      'Calendar events aren\'t available on this device yet.';

  @override
  String get allowCalendarAccess => 'Allow calendar access';

  @override
  String get notNow => 'Not now';

  @override
  String get continueLabel => 'Continue';

  @override
  String get placedTitle => 'On your Home Screen';

  @override
  String get placedIosNote =>
      'To change a widget\'s design, touch and hold it on your Home Screen and tap Edit Widget.';

  @override
  String get savedDesignsTitle => 'Saved designs';

  @override
  String get defaultLook => 'Default look';

  @override
  String get changeDesign => 'Change';

  @override
  String chooseDesignFor(String kind) {
    return 'Design for $kind';
  }

  @override
  String get kindClock => 'Glass Clock';

  @override
  String get kindDateTime => 'Glass Date and Time';

  @override
  String get kindBattery => 'Glass Battery';

  @override
  String get kindWeather => 'Glass Weather';

  @override
  String get kindCalendar => 'Glass Calendar';

  @override
  String get kindPhoto => 'Glass Photo';

  @override
  String get catalogClockMinimalDigitalName => 'Minimal Digital';

  @override
  String get catalogClockMinimalDigitalDescription =>
      'A quiet, thin-weight time readout.';

  @override
  String get catalogClockLargeDigitalName => 'Large Digital';

  @override
  String get catalogClockLargeDigitalDescription =>
      'Big, bold hours and minutes you can read across a room.';

  @override
  String get catalogClockGlassDigitalName => 'Glass Digital';

  @override
  String get catalogClockGlassDigitalDescription =>
      'Time on a frosted gradient pane.';

  @override
  String get catalogClockElegantName => 'Elegant Clock';

  @override
  String get catalogClockElegantDescription =>
      'Serif time with a refined date line.';

  @override
  String get catalogClockAnalogName => 'Analog';

  @override
  String get catalogClockAnalogDescription =>
      'A clean dial with slender hands.';

  @override
  String get catalogClockDateTimeName => 'Date + Time';

  @override
  String get catalogClockDateTimeDescription =>
      'Today’s date stacked with the current time.';

  @override
  String get catalogClockWorldName => 'World Clock';

  @override
  String get catalogClockWorldDescription =>
      'Your time alongside the cities you care about.';

  @override
  String get catalogWeatherCurrentName => 'Current Weather';

  @override
  String get catalogWeatherCurrentDescription =>
      'Conditions and temperature at a glance.';

  @override
  String get catalogWeatherTemperatureName => 'Weather + Temperature';

  @override
  String get catalogWeatherTemperatureDescription =>
      'A large temperature with today’s high and low.';

  @override
  String get catalogWeatherForecastName => 'Forecast';

  @override
  String get catalogWeatherForecastDescription =>
      'The next five days in one row.';

  @override
  String get catalogWeatherMinimalName => 'Minimal Weather';

  @override
  String get catalogWeatherMinimalDescription => 'Just an icon and a number.';

  @override
  String get catalogWeatherSunName => 'Sunrise & Sunset';

  @override
  String get catalogWeatherSunDescription => 'When the day begins and ends.';

  @override
  String get catalogCalendarTodayName => 'Today';

  @override
  String get catalogCalendarTodayDescription =>
      'The day and date, beautifully set.';

  @override
  String get catalogCalendarMonthName => 'Month';

  @override
  String get catalogCalendarMonthDescription =>
      'The whole month with today highlighted.';

  @override
  String get catalogCalendarUpcomingName => 'Upcoming Events';

  @override
  String get catalogCalendarUpcomingDescription =>
      'Your next events from your calendars.';

  @override
  String get catalogCalendarDateName => 'Calendar + Date';

  @override
  String get catalogCalendarDateDescription =>
      'Today’s date beside your next events.';

  @override
  String get catalogBatteryPercentageName => 'Battery Percentage';

  @override
  String get catalogBatteryPercentageDescription =>
      'Remaining charge as a crisp number.';

  @override
  String get catalogBatteryRingName => 'Battery Ring';

  @override
  String get catalogBatteryRingDescription => 'Charge drawn as a glowing ring.';

  @override
  String get catalogBatteryChargingName => 'Battery + Charging';

  @override
  String get catalogBatteryChargingDescription =>
      'Charge level with charging status.';

  @override
  String get catalogPhotoSingleName => 'Single Photo';

  @override
  String get catalogPhotoSingleDescription =>
      'One favorite photo framed in glass.';

  @override
  String get catalogPhotoCollageName => 'Photo Collage';

  @override
  String get catalogPhotoCollageDescription => 'Four photos in a soft grid.';

  @override
  String get catalogQuoteDailyName => 'Daily Quote';

  @override
  String get catalogQuoteDailyDescription =>
      'A new line of encouragement every day.';

  @override
  String get catalogQuoteMinimalName => 'Minimal Quote';

  @override
  String get catalogQuoteMinimalDescription => 'Words only, nothing else.';

  @override
  String get catalogMusicNowPlayingName => 'Now Playing';

  @override
  String get catalogMusicNowPlayingDescription =>
      'Track details with playback controls.';

  @override
  String get catalogMusicAlbumArtName => 'Album Art';

  @override
  String get catalogMusicAlbumArtDescription => 'Cover art front and center.';

  @override
  String get catalogFitnessStepsName => 'Steps';

  @override
  String get catalogFitnessStepsDescription =>
      'Today’s steps toward your goal.';

  @override
  String get catalogFitnessActivityName => 'Activity Summary';

  @override
  String get catalogFitnessActivityDescription =>
      'Steps, distance and active minutes together.';

  @override
  String get catalogSystemStorageName => 'Storage';

  @override
  String get catalogSystemStorageDescription =>
      'How much space is left on your device.';

  @override
  String get catalogSystemDeviceInfoName => 'Device Info';

  @override
  String get catalogSystemDeviceInfoDescription =>
      'Model and OS version, read on-device.';

  @override
  String get catalogSystemNetworkName => 'Network';

  @override
  String get catalogSystemNetworkDescription => 'Connection type and signal.';

  @override
  String get catalogSystemMonitorName => 'System Monitor';

  @override
  String get catalogSystemMonitorDescription =>
      'Memory use, plus CPU where the platform allows it.';

  @override
  String get catalogUtilityCountdownName => 'Countdown';

  @override
  String get catalogUtilityCountdownDescription =>
      'Days left until a date that matters.';

  @override
  String get catalogUtilityCompassName => 'Compass';

  @override
  String get catalogUtilityCompassDescription => 'A glass compass dial.';

  @override
  String get catalogUtilityNotesName => 'Notes';

  @override
  String get catalogUtilityNotesDescription =>
      'A short note pinned to your Home Screen.';

  @override
  String get catalogUtilityShortcutName => 'Shortcut';

  @override
  String get catalogUtilityShortcutDescription => 'One tap to open Glassform.';

  @override
  String get glassStyleFrost => 'Frost';

  @override
  String get glassStyleClear => 'Clear';

  @override
  String get glassStyleSmoke => 'Smoke';

  @override
  String get glassStyleMilk => 'Milk';

  @override
  String get glassStyleAurora => 'Aurora';

  @override
  String get glassStyleEmber => 'Ember';

  @override
  String get glassStyleLagoon => 'Lagoon';

  @override
  String get samplePlace => 'Lisbon';

  @override
  String get sampleEvent1 => 'Design review';

  @override
  String get sampleEvent2 => 'Lunch with Sam';

  @override
  String get sampleEvent3 => 'Yoga';

  @override
  String get sampleEvent4 => 'Book club';

  @override
  String get sampleQuote => 'Small steps, taken daily, become the path.';

  @override
  String get sampleDevice => 'Phone';

  @override
  String get sampleNote => 'Water the plants\nCall mom\nFinish sketch';

  @override
  String get colorWhite => 'White';

  @override
  String get colorLightGray => 'Light gray';

  @override
  String get colorGray => 'Gray';

  @override
  String get colorCharcoal => 'Charcoal';

  @override
  String get colorBlack => 'Black';

  @override
  String get colorViolet => 'Violet';

  @override
  String get colorBlue => 'Blue';

  @override
  String get colorSky => 'Sky blue';

  @override
  String get colorGreen => 'Green';

  @override
  String get colorLime => 'Lime';

  @override
  String get colorYellow => 'Yellow';

  @override
  String get colorOrange => 'Orange';

  @override
  String get colorRed => 'Red';

  @override
  String get colorPink => 'Pink';

  @override
  String colorSwatchLabel(String setting, String color) {
    return '$setting: $color';
  }
}
