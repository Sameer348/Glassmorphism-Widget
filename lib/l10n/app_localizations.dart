import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Glassform'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get navExplore;

  /// No description provided for @navFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get navFavorites;

  /// No description provided for @navInstalled.
  ///
  /// In en, this message translates to:
  /// **'Installed'**
  String get navInstalled;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @goHome.
  ///
  /// In en, this message translates to:
  /// **'Go home'**
  String get goHome;

  /// No description provided for @learnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get learnMore;

  /// No description provided for @browseWidgets.
  ///
  /// In en, this message translates to:
  /// **'Browse widgets'**
  String get browseWidgets;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorTitle;

  /// No description provided for @errorStorage.
  ///
  /// In en, this message translates to:
  /// **'Your data couldn’t be read or saved on this device. Please try again.'**
  String get errorStorage;

  /// No description provided for @errorConfiguration.
  ///
  /// In en, this message translates to:
  /// **'This widget design couldn’t be opened.'**
  String get errorConfiguration;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'You appear to be offline. Everything else keeps working.'**
  String get errorNetwork;

  /// No description provided for @errorPermission.
  ///
  /// In en, this message translates to:
  /// **'Permission is needed for this feature. You can change this in system settings.'**
  String get errorPermission;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Please try again.'**
  String get errorGeneric;

  /// No description provided for @notFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get notFoundTitle;

  /// No description provided for @notFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This page or widget doesn’t exist.'**
  String get notFoundBody;

  /// No description provided for @categoryClock.
  ///
  /// In en, this message translates to:
  /// **'Clock'**
  String get categoryClock;

  /// No description provided for @categoryWeather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get categoryWeather;

  /// No description provided for @categoryCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get categoryCalendar;

  /// No description provided for @categoryBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get categoryBattery;

  /// No description provided for @categoryPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get categoryPhoto;

  /// No description provided for @categoryQuote.
  ///
  /// In en, this message translates to:
  /// **'Quote'**
  String get categoryQuote;

  /// No description provided for @categoryMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get categoryMusic;

  /// No description provided for @categoryFitness.
  ///
  /// In en, this message translates to:
  /// **'Fitness'**
  String get categoryFitness;

  /// No description provided for @categorySystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get categorySystem;

  /// No description provided for @categoryUtility.
  ///
  /// In en, this message translates to:
  /// **'Utility'**
  String get categoryUtility;

  /// No description provided for @sizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get sizeSmall;

  /// No description provided for @sizeMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get sizeMedium;

  /// No description provided for @sizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get sizeLarge;

  /// No description provided for @sizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get sizeLabel;

  /// No description provided for @badgePremium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get badgePremium;

  /// No description provided for @badgeLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get badgeLocked;

  /// No description provided for @badgeFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get badgeFree;

  /// No description provided for @requirementLocation.
  ///
  /// In en, this message translates to:
  /// **'Live weather is for a city you choose. Only that city\'s public coordinates are sent to MET Norway; no location permission is used.'**
  String get requirementLocation;

  /// No description provided for @requirementCalendar.
  ///
  /// In en, this message translates to:
  /// **'Can show your next events. Calendar access is asked for only when you choose the Agenda view and tap Allow. Events are read on this device and never sent anywhere.'**
  String get requirementCalendar;

  /// No description provided for @requirementPhotos.
  ///
  /// In en, this message translates to:
  /// **'Shows photos you pick with the system photo picker. No photo-library permission is needed, and photos stay on this device.'**
  String get requirementPhotos;

  /// No description provided for @requirementHealth.
  ///
  /// In en, this message translates to:
  /// **'Shows step data from your device’s health service. Access is requested only when you add this widget, and data never leaves your device.'**
  String get requirementHealth;

  /// No description provided for @requirementMediaIos.
  ///
  /// In en, this message translates to:
  /// **'iOS doesn’t let widgets read what other apps are playing, so on iPhone this widget shows a design preview only.'**
  String get requirementMediaIos;

  /// No description provided for @requirementMediaAndroid.
  ///
  /// In en, this message translates to:
  /// **'Reading what’s playing needs notification access, which you can grant or decline. Nothing is stored or sent anywhere.'**
  String get requirementMediaAndroid;

  /// No description provided for @widgetCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 widget} other{{count} widgets}}'**
  String widgetCount(int count);

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Design widgets that look like glass.'**
  String get homeSubtitle;

  /// No description provided for @homeFeatured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get homeFeatured;

  /// No description provided for @homeRecent.
  ///
  /// In en, this message translates to:
  /// **'Recently viewed'**
  String get homeRecent;

  /// No description provided for @homeFavorites.
  ///
  /// In en, this message translates to:
  /// **'Your favorites'**
  String get homeFavorites;

  /// No description provided for @homeCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get homeCategories;

  /// No description provided for @homeRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get homeRecommended;

  /// No description provided for @premiumBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Glassform Premium'**
  String get premiumBannerTitle;

  /// No description provided for @premiumBannerBody.
  ///
  /// In en, this message translates to:
  /// **'More widgets, glass styles and controls. Free widgets stay free.'**
  String get premiumBannerBody;

  /// No description provided for @themesTitle.
  ///
  /// In en, this message translates to:
  /// **'Themes'**
  String get themesTitle;

  /// No description provided for @themesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance, accent color and default glass'**
  String get themesSubtitle;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search widgets'**
  String get searchHint;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterFreeOnly.
  ///
  /// In en, this message translates to:
  /// **'Free only'**
  String get filterFreeOnly;

  /// No description provided for @exploreEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No widgets found'**
  String get exploreEmptyTitle;

  /// No description provided for @exploreEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Try another search or category.'**
  String get exploreEmptyBody;

  /// No description provided for @addFavorite.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get addFavorite;

  /// No description provided for @removeFavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get removeFavorite;

  /// No description provided for @customize.
  ///
  /// In en, this message translates to:
  /// **'Customize'**
  String get customize;

  /// No description provided for @unlockWithPremium.
  ///
  /// In en, this message translates to:
  /// **'Unlock with Premium'**
  String get unlockWithPremium;

  /// No description provided for @previewOf.
  ///
  /// In en, this message translates to:
  /// **'Preview of {name}'**
  String previewOf(String name);

  /// No description provided for @installTitle.
  ///
  /// In en, this message translates to:
  /// **'How to add it'**
  String get installTitle;

  /// No description provided for @installStepChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a widget you like.'**
  String get installStepChoose;

  /// No description provided for @installStepCustomize.
  ///
  /// In en, this message translates to:
  /// **'Customize colors, glass and layout.'**
  String get installStepCustomize;

  /// No description provided for @installStepSave.
  ///
  /// In en, this message translates to:
  /// **'Save your design.'**
  String get installStepSave;

  /// No description provided for @installStepAddIos.
  ///
  /// In en, this message translates to:
  /// **'Touch and hold your Home Screen, tap Edit, then Add Widget, and pick Glassform.'**
  String get installStepAddIos;

  /// No description provided for @installStepAddAndroid.
  ///
  /// In en, this message translates to:
  /// **'Touch and hold your Home Screen, tap Widgets, and pick Glassform.'**
  String get installStepAddAndroid;

  /// No description provided for @installComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Home Screen widgets for this design arrive in an upcoming update. Designs you save now will be ready for them.'**
  String get installComingSoon;

  /// No description provided for @editorAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get editorAppearance;

  /// No description provided for @editorColors.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get editorColors;

  /// No description provided for @editorGlass.
  ///
  /// In en, this message translates to:
  /// **'Glass'**
  String get editorGlass;

  /// No description provided for @editorTypography.
  ///
  /// In en, this message translates to:
  /// **'Typography'**
  String get editorTypography;

  /// No description provided for @editorLayout.
  ///
  /// In en, this message translates to:
  /// **'Layout'**
  String get editorLayout;

  /// No description provided for @editorData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get editorData;

  /// No description provided for @editorAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get editorAdvanced;

  /// No description provided for @glassStyles.
  ///
  /// In en, this message translates to:
  /// **'Glass styles'**
  String get glassStyles;

  /// No description provided for @colorText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get colorText;

  /// No description provided for @colorSecondaryText.
  ///
  /// In en, this message translates to:
  /// **'Secondary text'**
  String get colorSecondaryText;

  /// No description provided for @colorAccent.
  ///
  /// In en, this message translates to:
  /// **'Accent'**
  String get colorAccent;

  /// No description provided for @colorTint.
  ///
  /// In en, this message translates to:
  /// **'Glass tint'**
  String get colorTint;

  /// No description provided for @colorGradient.
  ///
  /// In en, this message translates to:
  /// **'Gradient color'**
  String get colorGradient;

  /// No description provided for @gradient.
  ///
  /// In en, this message translates to:
  /// **'Gradient'**
  String get gradient;

  /// No description provided for @glassOpacity.
  ///
  /// In en, this message translates to:
  /// **'Opacity'**
  String get glassOpacity;

  /// No description provided for @glassBlur.
  ///
  /// In en, this message translates to:
  /// **'Blur'**
  String get glassBlur;

  /// No description provided for @glassCornerRadius.
  ///
  /// In en, this message translates to:
  /// **'Corner radius'**
  String get glassCornerRadius;

  /// No description provided for @glassBorder.
  ///
  /// In en, this message translates to:
  /// **'Border'**
  String get glassBorder;

  /// No description provided for @glassBorderOpacity.
  ///
  /// In en, this message translates to:
  /// **'Border opacity'**
  String get glassBorderOpacity;

  /// No description provided for @glassBorderWidth.
  ///
  /// In en, this message translates to:
  /// **'Border width'**
  String get glassBorderWidth;

  /// No description provided for @glassShadow.
  ///
  /// In en, this message translates to:
  /// **'Shadow'**
  String get glassShadow;

  /// No description provided for @glassShadowOpacity.
  ///
  /// In en, this message translates to:
  /// **'Shadow strength'**
  String get glassShadowOpacity;

  /// No description provided for @fontLabel.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get fontLabel;

  /// No description provided for @fontSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get fontSystem;

  /// No description provided for @fontSerif.
  ///
  /// In en, this message translates to:
  /// **'Serif'**
  String get fontSerif;

  /// No description provided for @fontMono.
  ///
  /// In en, this message translates to:
  /// **'Mono'**
  String get fontMono;

  /// No description provided for @fontWeightLabel.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get fontWeightLabel;

  /// No description provided for @weightLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get weightLight;

  /// No description provided for @weightRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get weightRegular;

  /// No description provided for @weightMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get weightMedium;

  /// No description provided for @weightBold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get weightBold;

  /// No description provided for @fontSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get fontSizeLabel;

  /// No description provided for @alignmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Alignment'**
  String get alignmentLabel;

  /// No description provided for @alignStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get alignStart;

  /// No description provided for @alignCenter.
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get alignCenter;

  /// No description provided for @alignEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get alignEnd;

  /// No description provided for @densityLabel.
  ///
  /// In en, this message translates to:
  /// **'Density'**
  String get densityLabel;

  /// No description provided for @densityCompact.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get densityCompact;

  /// No description provided for @densityStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get densityStandard;

  /// No description provided for @densityDetailed.
  ///
  /// In en, this message translates to:
  /// **'Detailed'**
  String get densityDetailed;

  /// No description provided for @iconStyleLabel.
  ///
  /// In en, this message translates to:
  /// **'Icons'**
  String get iconStyleLabel;

  /// No description provided for @iconOutlined.
  ///
  /// In en, this message translates to:
  /// **'Outlined'**
  String get iconOutlined;

  /// No description provided for @iconFilled.
  ///
  /// In en, this message translates to:
  /// **'Filled'**
  String get iconFilled;

  /// No description provided for @iconHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get iconHidden;

  /// No description provided for @paddingLabel.
  ///
  /// In en, this message translates to:
  /// **'Padding'**
  String get paddingLabel;

  /// No description provided for @designName.
  ///
  /// In en, this message translates to:
  /// **'Design name'**
  String get designName;

  /// No description provided for @resetToDefaults.
  ///
  /// In en, this message translates to:
  /// **'Reset to defaults'**
  String get resetToDefaults;

  /// No description provided for @resetToDefaultsBody.
  ///
  /// In en, this message translates to:
  /// **'Restore this widget’s original look? Your design name is kept.'**
  String get resetToDefaultsBody;

  /// No description provided for @schemaInfo.
  ///
  /// In en, this message translates to:
  /// **'Configuration format v{version}'**
  String schemaInfo(int version);

  /// No description provided for @premiumRequiredToSave.
  ///
  /// In en, this message translates to:
  /// **'This is a Premium widget. You can try every option; saving needs Premium.'**
  String get premiumRequiredToSave;

  /// No description provided for @designSaved.
  ///
  /// In en, this message translates to:
  /// **'Design saved'**
  String get designSaved;

  /// No description provided for @discardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get discardTitle;

  /// No description provided for @discardBody.
  ///
  /// In en, this message translates to:
  /// **'Your unsaved changes will be lost.'**
  String get discardBody;

  /// No description provided for @followSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get followSystem;

  /// No description provided for @timeFormat.
  ///
  /// In en, this message translates to:
  /// **'Time format'**
  String get timeFormat;

  /// No description provided for @time12h.
  ///
  /// In en, this message translates to:
  /// **'12-hour'**
  String get time12h;

  /// No description provided for @time24h.
  ///
  /// In en, this message translates to:
  /// **'24-hour'**
  String get time24h;

  /// No description provided for @showSeconds.
  ///
  /// In en, this message translates to:
  /// **'Show seconds'**
  String get showSeconds;

  /// No description provided for @showDate.
  ///
  /// In en, this message translates to:
  /// **'Show date'**
  String get showDate;

  /// No description provided for @temperatureUnit.
  ///
  /// In en, this message translates to:
  /// **'Temperature unit'**
  String get temperatureUnit;

  /// No description provided for @celsius.
  ///
  /// In en, this message translates to:
  /// **'Celsius'**
  String get celsius;

  /// No description provided for @fahrenheit.
  ///
  /// In en, this message translates to:
  /// **'Fahrenheit'**
  String get fahrenheit;

  /// No description provided for @showCondition.
  ///
  /// In en, this message translates to:
  /// **'Show condition'**
  String get showCondition;

  /// No description provided for @showHighLow.
  ///
  /// In en, this message translates to:
  /// **'Show high and low'**
  String get showHighLow;

  /// No description provided for @showForecast.
  ///
  /// In en, this message translates to:
  /// **'Show forecast'**
  String get showForecast;

  /// No description provided for @calendarView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get calendarView;

  /// No description provided for @calendarToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get calendarToday;

  /// No description provided for @calendarMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get calendarMonth;

  /// No description provided for @calendarAgenda.
  ///
  /// In en, this message translates to:
  /// **'Agenda'**
  String get calendarAgenda;

  /// No description provided for @maxEvents.
  ///
  /// In en, this message translates to:
  /// **'Events shown'**
  String get maxEvents;

  /// No description provided for @weekStartsMonday.
  ///
  /// In en, this message translates to:
  /// **'Week starts on Monday'**
  String get weekStartsMonday;

  /// No description provided for @batteryDisplay.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get batteryDisplay;

  /// No description provided for @batteryText.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get batteryText;

  /// No description provided for @batteryRing.
  ///
  /// In en, this message translates to:
  /// **'Ring'**
  String get batteryRing;

  /// No description provided for @showChargingStatus.
  ///
  /// In en, this message translates to:
  /// **'Show charging status'**
  String get showChargingStatus;

  /// No description provided for @photoLayout.
  ///
  /// In en, this message translates to:
  /// **'Layout'**
  String get photoLayout;

  /// No description provided for @photoSingle.
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get photoSingle;

  /// No description provided for @photoCollage.
  ///
  /// In en, this message translates to:
  /// **'Collage'**
  String get photoCollage;

  /// No description provided for @showAuthor.
  ///
  /// In en, this message translates to:
  /// **'Show author'**
  String get showAuthor;

  /// No description provided for @rotateDaily.
  ///
  /// In en, this message translates to:
  /// **'New quote every day'**
  String get rotateDaily;

  /// No description provided for @showArtwork.
  ///
  /// In en, this message translates to:
  /// **'Show artwork'**
  String get showArtwork;

  /// No description provided for @showControls.
  ///
  /// In en, this message translates to:
  /// **'Show controls'**
  String get showControls;

  /// No description provided for @dailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily step goal'**
  String get dailyGoal;

  /// No description provided for @showProgress.
  ///
  /// In en, this message translates to:
  /// **'Show progress'**
  String get showProgress;

  /// No description provided for @showLabels.
  ///
  /// In en, this message translates to:
  /// **'Show labels'**
  String get showLabels;

  /// No description provided for @countdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get countdownTitle;

  /// No description provided for @countdownDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get countdownDate;

  /// No description provided for @showDegrees.
  ///
  /// In en, this message translates to:
  /// **'Show degrees'**
  String get showDegrees;

  /// No description provided for @noteText.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteText;

  /// No description provided for @shortcutLabel.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get shortcutLabel;

  /// No description provided for @favoritesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet'**
  String get favoritesEmptyTitle;

  /// No description provided for @favoritesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on any widget to keep it here.'**
  String get favoritesEmptyBody;

  /// No description provided for @installedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your saved widget designs, stored on this device.'**
  String get installedSubtitle;

  /// No description provided for @installedEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved designs'**
  String get installedEmptyTitle;

  /// No description provided for @installedEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Customize a widget and save it to see it here.'**
  String get installedEmptyBody;

  /// No description provided for @lastEdited.
  ///
  /// In en, this message translates to:
  /// **'Edited {date}'**
  String lastEdited(String date);

  /// No description provided for @deleteDesign.
  ///
  /// In en, this message translates to:
  /// **'Delete design'**
  String get deleteDesign;

  /// No description provided for @deleteDesignBody.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”? This can’t be undone.'**
  String deleteDesignBody(String name);

  /// No description provided for @unreadableDesigns.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 saved design was made by a newer version of Glassform and can’t be opened here. It’s kept safely.} other{{count} saved designs were made by a newer version of Glassform and can’t be opened here. They’re kept safely.}}'**
  String unreadableDesigns(int count);

  /// No description provided for @appearanceMode.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceMode;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @accentColor.
  ///
  /// In en, this message translates to:
  /// **'Accent color'**
  String get accentColor;

  /// No description provided for @accentNamed.
  ///
  /// In en, this message translates to:
  /// **'{palette, select, purple{Purple} blue{Blue} pink{Pink} green{Green} orange{Orange} red{Red} neutral{Neutral} other{Accent}}'**
  String accentNamed(String palette);

  /// No description provided for @defaultGlassStyle.
  ///
  /// In en, this message translates to:
  /// **'Default glass style'**
  String get defaultGlassStyle;

  /// No description provided for @defaultGlassStyleBody.
  ///
  /// In en, this message translates to:
  /// **'New designs start with this style. You can change it per widget in the editor.'**
  String get defaultGlassStyleBody;

  /// No description provided for @premiumTitle.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premiumTitle;

  /// No description provided for @premiumHeadline.
  ///
  /// In en, this message translates to:
  /// **'Make it yours'**
  String get premiumHeadline;

  /// No description provided for @premiumActive.
  ///
  /// In en, this message translates to:
  /// **'Premium is active'**
  String get premiumActive;

  /// No description provided for @premiumFreeForever.
  ///
  /// In en, this message translates to:
  /// **'Every free widget stays free. Premium adds more.'**
  String get premiumFreeForever;

  /// No description provided for @premiumBenefitWidgets.
  ///
  /// In en, this message translates to:
  /// **'Premium widgets such as World Clock, Forecast and Photo Collage'**
  String get premiumBenefitWidgets;

  /// No description provided for @premiumBenefitStyles.
  ///
  /// In en, this message translates to:
  /// **'Extra glass styles: Aurora, Ember and Lagoon'**
  String get premiumBenefitStyles;

  /// No description provided for @premiumBenefitCustomization.
  ///
  /// In en, this message translates to:
  /// **'Save premium designs with every customization'**
  String get premiumBenefitCustomization;

  /// No description provided for @premiumBenefitSupport.
  ///
  /// In en, this message translates to:
  /// **'Support an app with no ads and no tracking'**
  String get premiumBenefitSupport;

  /// No description provided for @premiumBuy.
  ///
  /// In en, this message translates to:
  /// **'Unlock Premium · {price}'**
  String premiumBuy(String price);

  /// No description provided for @premiumOneTime.
  ///
  /// In en, this message translates to:
  /// **'One-time purchase. No subscription.'**
  String get premiumOneTime;

  /// No description provided for @premiumUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The store isn’t available right now. Check your connection and try again.'**
  String get premiumUnavailable;

  /// No description provided for @premiumRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get premiumRetry;

  /// No description provided for @premiumPending.
  ///
  /// In en, this message translates to:
  /// **'Your purchase is pending. Premium unlocks as soon as the store confirms it.'**
  String get premiumPending;

  /// No description provided for @premiumPurchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'The purchase didn’t go through. You haven’t been charged.'**
  String get premiumPurchaseFailed;

  /// No description provided for @premiumUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Premium unlocked'**
  String get premiumUnlocked;

  /// No description provided for @restorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get restorePurchases;

  /// No description provided for @nothingToRestore.
  ///
  /// In en, this message translates to:
  /// **'No purchases to restore'**
  String get nothingToRestore;

  /// No description provided for @premiumNoAds.
  ///
  /// In en, this message translates to:
  /// **'Glassform has no ads, now or later.'**
  String get premiumNoAds;

  /// No description provided for @settingsGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsGeneral;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy and data'**
  String get settingsPrivacy;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @showIntroduction.
  ///
  /// In en, this message translates to:
  /// **'Show introduction again'**
  String get showIntroduction;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacyTitle;

  /// No description provided for @privacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'No ads, no tracking, no account'**
  String get privacySubtitle;

  /// No description provided for @resetData.
  ///
  /// In en, this message translates to:
  /// **'Reset app data'**
  String get resetData;

  /// No description provided for @resetDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Erase saved designs, favorites and settings from this device.'**
  String get resetDataSubtitle;

  /// No description provided for @resetDataBody.
  ///
  /// In en, this message translates to:
  /// **'This erases all saved designs, favorites, recently viewed widgets, settings and the diagnostics log from this device. It can’t be undone.'**
  String get resetDataBody;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutTitle;

  /// No description provided for @licensesTitle.
  ///
  /// In en, this message translates to:
  /// **'Open-source licenses'**
  String get licensesTitle;

  /// No description provided for @aboutTagline.
  ///
  /// In en, this message translates to:
  /// **'Glass-style widgets, designed by you.'**
  String get aboutTagline;

  /// No description provided for @aboutBody.
  ///
  /// In en, this message translates to:
  /// **'Glassform lets you design translucent widgets with your own colors, glass and typography. It works offline, needs no account and contains no ads or tracking.'**
  String get aboutBody;

  /// No description provided for @privacyIntro.
  ///
  /// In en, this message translates to:
  /// **'Glassform is built to work entirely on your device. Here’s exactly what this version does.'**
  String get privacyIntro;

  /// No description provided for @privacyNoAdsTitle.
  ///
  /// In en, this message translates to:
  /// **'No ads'**
  String get privacyNoAdsTitle;

  /// No description provided for @privacyNoAdsBody.
  ///
  /// In en, this message translates to:
  /// **'There are no advertisements and no advertising SDKs in the app.'**
  String get privacyNoAdsBody;

  /// No description provided for @privacyNoTrackingTitle.
  ///
  /// In en, this message translates to:
  /// **'No analytics or tracking'**
  String get privacyNoTrackingTitle;

  /// No description provided for @privacyNoTrackingBody.
  ///
  /// In en, this message translates to:
  /// **'No analytics, telemetry, crash reporting, advertising IDs or tracking of any kind. If something goes wrong, the error is noted in a small log on this device that you can view, copy or clear under Settings → Diagnostics. Glassform never sends it anywhere.'**
  String get privacyNoTrackingBody;

  /// No description provided for @privacyNoAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'No account'**
  String get privacyNoAccountTitle;

  /// No description provided for @privacyNoAccountBody.
  ///
  /// In en, this message translates to:
  /// **'You never need to sign up or sign in.'**
  String get privacyNoAccountBody;

  /// No description provided for @privacyLocalTitle.
  ///
  /// In en, this message translates to:
  /// **'Stored on your device'**
  String get privacyLocalTitle;

  /// No description provided for @privacyLocalBody.
  ///
  /// In en, this message translates to:
  /// **'Widget designs, favorites, recently viewed widgets and appearance settings are stored only on this device. Your phone’s own system backup may include them if you’ve turned backup on.'**
  String get privacyLocalBody;

  /// No description provided for @privacyNetworkTitle.
  ///
  /// In en, this message translates to:
  /// **'Weather is the only network use'**
  String get privacyNetworkTitle;

  /// No description provided for @privacyNetworkBody.
  ///
  /// In en, this message translates to:
  /// **'Weather widgets fetch forecasts from MET Norway (api.met.no) for the city you choose. Only that city\'s coordinates, rounded to about 1 km, and the app\'s name are sent, at most about once an hour, with nothing that identifies you. Everything else works offline.'**
  String get privacyNetworkBody;

  /// No description provided for @privacyPermissionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Permissions only when needed'**
  String get privacyPermissionsTitle;

  /// No description provided for @privacyPermissionsBody.
  ///
  /// In en, this message translates to:
  /// **'Glassform asks for calendar access only if you choose to show events, and it asks for nothing else. Photos are chosen with the system picker, which needs no permission, and weather uses a city you choose instead of your location. If you say no, the rest of the app keeps working.'**
  String get privacyPermissionsBody;

  /// No description provided for @privacyPurchasesTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchases'**
  String get privacyPurchasesTitle;

  /// No description provided for @privacyPurchasesBody.
  ///
  /// In en, this message translates to:
  /// **'Premium is bought through the App Store or Google Play, under their own privacy terms. Glassform never sees your payment details or store account. It only learns whether you own Premium, and remembers that on this device. Glassform asks the store for prices or purchases only when you open the Premium page, buy or restore. On iPhone, the system’s App Store service starts with the app, as it does for any app that offers in-app purchases.'**
  String get privacyPurchasesBody;

  /// No description provided for @privacyManageData.
  ///
  /// In en, this message translates to:
  /// **'Manage your data'**
  String get privacyManageData;

  /// No description provided for @diagnosticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Diagnostics'**
  String get diagnosticsTitle;

  /// No description provided for @diagnosticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Errors noted on this device'**
  String get diagnosticsSubtitle;

  /// No description provided for @diagnosticsIntro.
  ///
  /// In en, this message translates to:
  /// **'When something goes wrong, Glassform notes the error here so you can tell the developer if you want to. The log stays on this device and is never sent automatically. It holds no personal content: text you wrote, places, events and file names are removed. It keeps the last 50 entries for up to 30 days.'**
  String get diagnosticsIntro;

  /// No description provided for @diagnosticsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No errors recorded'**
  String get diagnosticsEmpty;

  /// No description provided for @diagnosticsCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy report'**
  String get diagnosticsCopy;

  /// No description provided for @diagnosticsCopied.
  ///
  /// In en, this message translates to:
  /// **'Report copied. Paste it wherever you choose.'**
  String get diagnosticsCopied;

  /// No description provided for @diagnosticsClear.
  ///
  /// In en, this message translates to:
  /// **'Clear log'**
  String get diagnosticsClear;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingStart;

  /// No description provided for @onboardingProgress.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String onboardingProgress(int current, int total);

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Glassform'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Beautiful, translucent widgets for your Home Screen.'**
  String get onboardingWelcomeBody;

  /// No description provided for @onboardingGlassTitle.
  ///
  /// In en, this message translates to:
  /// **'Made of glass'**
  String get onboardingGlassTitle;

  /// No description provided for @onboardingGlassBody.
  ///
  /// In en, this message translates to:
  /// **'Soft blur, gentle tints and thin borders that let your wallpaper shine through.'**
  String get onboardingGlassBody;

  /// No description provided for @onboardingCustomizeTitle.
  ///
  /// In en, this message translates to:
  /// **'Make it yours'**
  String get onboardingCustomizeTitle;

  /// No description provided for @onboardingCustomizeBody.
  ///
  /// In en, this message translates to:
  /// **'Tune colors, opacity, blur, fonts and layout, with a live preview as you go.'**
  String get onboardingCustomizeBody;

  /// No description provided for @onboardingInstallTitle.
  ///
  /// In en, this message translates to:
  /// **'Add to your Home Screen'**
  String get onboardingInstallTitle;

  /// No description provided for @onboardingInstallBody.
  ///
  /// In en, this message translates to:
  /// **'Save a design, then add it from your Home Screen’s widget picker, the way your phone normally does.'**
  String get onboardingInstallBody;

  /// No description provided for @onboardingPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Private by design'**
  String get onboardingPrivacyTitle;

  /// No description provided for @onboardingPrivacyBody.
  ///
  /// In en, this message translates to:
  /// **'No ads, no tracking, no account. Your designs stay on this device, and permissions are asked only when a widget needs them.'**
  String get onboardingPrivacyBody;

  /// No description provided for @onboardingReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready when you are'**
  String get onboardingReadyTitle;

  /// No description provided for @onboardingReadyBody.
  ///
  /// In en, this message translates to:
  /// **'Explore the gallery and start designing.'**
  String get onboardingReadyBody;

  /// No description provided for @previewLocalTime.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get previewLocalTime;

  /// No description provided for @weatherSunny.
  ///
  /// In en, this message translates to:
  /// **'Sunny'**
  String get weatherSunny;

  /// No description provided for @weatherPartlyCloudy.
  ///
  /// In en, this message translates to:
  /// **'Partly cloudy'**
  String get weatherPartlyCloudy;

  /// No description provided for @weatherCloudy.
  ///
  /// In en, this message translates to:
  /// **'Cloudy'**
  String get weatherCloudy;

  /// No description provided for @weatherRain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get weatherRain;

  /// No description provided for @weatherSnow.
  ///
  /// In en, this message translates to:
  /// **'Snow'**
  String get weatherSnow;

  /// No description provided for @weatherStorm.
  ///
  /// In en, this message translates to:
  /// **'Storm'**
  String get weatherStorm;

  /// No description provided for @previewHighLow.
  ///
  /// In en, this message translates to:
  /// **'H {high}  L {low}'**
  String previewHighLow(String high, String low);

  /// No description provided for @previewSunrise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get previewSunrise;

  /// No description provided for @previewSunset.
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get previewSunset;

  /// No description provided for @previewUpNext.
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get previewUpNext;

  /// No description provided for @previewCharging.
  ///
  /// In en, this message translates to:
  /// **'Charging'**
  String get previewCharging;

  /// No description provided for @previewOnBattery.
  ///
  /// In en, this message translates to:
  /// **'On battery'**
  String get previewOnBattery;

  /// No description provided for @previewStepsGoal.
  ///
  /// In en, this message translates to:
  /// **'of {goal} steps'**
  String previewStepsGoal(int goal);

  /// No description provided for @previewKm.
  ///
  /// In en, this message translates to:
  /// **'{value} km'**
  String previewKm(String value);

  /// No description provided for @previewDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get previewDistance;

  /// No description provided for @previewMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String previewMinutes(int minutes);

  /// No description provided for @previewActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get previewActive;

  /// No description provided for @previewStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get previewStorage;

  /// No description provided for @previewGbFree.
  ///
  /// In en, this message translates to:
  /// **'{gb} GB free'**
  String previewGbFree(int gb);

  /// No description provided for @previewGbUsedOf.
  ///
  /// In en, this message translates to:
  /// **'{used} of {total} GB'**
  String previewGbUsedOf(int used, int total);

  /// No description provided for @previewConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get previewConnected;

  /// No description provided for @previewSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get previewSystem;

  /// No description provided for @previewMemory.
  ///
  /// In en, this message translates to:
  /// **'Memory'**
  String get previewMemory;

  /// No description provided for @previewCpu.
  ///
  /// In en, this message translates to:
  /// **'CPU'**
  String get previewCpu;

  /// No description provided for @previewCountdownDefault.
  ///
  /// In en, this message translates to:
  /// **'New Year'**
  String get previewCountdownDefault;

  /// No description provided for @previewDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{day left} other{days left}}'**
  String previewDaysLeft(int days);

  /// No description provided for @previewNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get previewNote;

  /// No description provided for @installAvailableAndroid.
  ///
  /// In en, this message translates to:
  /// **'This widget is available now. After saving, tap Add to Home Screen, or find Glassform in your launcher’s widget picker and choose your design.'**
  String get installAvailableAndroid;

  /// No description provided for @addToHomeScreen.
  ///
  /// In en, this message translates to:
  /// **'Add to Home Screen'**
  String get addToHomeScreen;

  /// No description provided for @addToHomeScreenFallback.
  ///
  /// In en, this message translates to:
  /// **'Touch and hold your Home Screen, tap Widgets, and pick Glassform. You can choose this design when you add it.'**
  String get addToHomeScreenFallback;

  /// No description provided for @onHomeScreen.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{On your Home Screen} other{On your Home Screen ({count})}}'**
  String onHomeScreen(int count);

  /// No description provided for @deleteDesignPlacedBody.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”? It’s on your Home Screen; that widget will switch to the default look. This can’t be undone.'**
  String deleteDesignPlacedBody(String name);

  /// No description provided for @installAvailableIos.
  ///
  /// In en, this message translates to:
  /// **'This widget is available now. After saving, add a Glassform widget from your Home Screen, then touch and hold it, tap Edit Widget, and choose your design.'**
  String get installAvailableIos;

  /// No description provided for @addToHomeScreenIos.
  ///
  /// In en, this message translates to:
  /// **'Touch and hold your Home Screen, tap Edit, then Add Widget, and pick Glassform. Then touch and hold the widget, tap Edit Widget, and choose this design.'**
  String get addToHomeScreenIos;

  /// No description provided for @showSecondsIosNote.
  ///
  /// In en, this message translates to:
  /// **'Shown in the app preview. iPhone Home Screen widgets can\'t show seconds.'**
  String get showSecondsIosNote;

  /// No description provided for @weatherPlace.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get weatherPlace;

  /// No description provided for @weatherChoosePlace.
  ///
  /// In en, this message translates to:
  /// **'Choose a place'**
  String get weatherChoosePlace;

  /// No description provided for @weatherPlaceNote.
  ///
  /// In en, this message translates to:
  /// **'Live weather is for the city you choose. Only that city\'s public coordinates are sent to MET Norway, the weather service, about once an hour at most. No location permission is used.'**
  String get weatherPlaceNote;

  /// No description provided for @weatherAttribution.
  ///
  /// In en, this message translates to:
  /// **'Weather data from MET Norway (CC BY 4.0).'**
  String get weatherAttribution;

  /// No description provided for @searchCities.
  ///
  /// In en, this message translates to:
  /// **'Search cities'**
  String get searchCities;

  /// No description provided for @noCitiesFound.
  ///
  /// In en, this message translates to:
  /// **'No matching cities'**
  String get noCitiesFound;

  /// No description provided for @aboutWeatherCredit.
  ///
  /// In en, this message translates to:
  /// **'Weather data from MET Norway, licensed under CC BY 4.0.'**
  String get aboutWeatherCredit;

  /// No description provided for @photosLabel.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get photosLabel;

  /// No description provided for @choosePhotos.
  ///
  /// In en, this message translates to:
  /// **'Choose photos'**
  String get choosePhotos;

  /// No description provided for @changePhotos.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Change photo} other{Change {count} photos}}'**
  String changePhotos(int count);

  /// No description provided for @photoPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Uses the system photo picker: Glassform only receives the photos you select, with no access to your library. Copies stay on this device for the widget.'**
  String get photoPrivacyNote;

  /// No description provided for @photoUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Photo widgets aren\'t available on this device yet.'**
  String get photoUnavailable;

  /// No description provided for @calendarAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Calendar access'**
  String get calendarAccessTitle;

  /// No description provided for @calendarAccessExplain.
  ///
  /// In en, this message translates to:
  /// **'To show your upcoming events, the widget reads your calendars on this device. Event details are never stored by Glassform or sent anywhere. You can turn this off at any time in system settings.'**
  String get calendarAccessExplain;

  /// No description provided for @calendarAccessGranted.
  ///
  /// In en, this message translates to:
  /// **'Allowed. Your next events show in the widget.'**
  String get calendarAccessGranted;

  /// No description provided for @calendarAccessDenied.
  ///
  /// In en, this message translates to:
  /// **'Not allowed. The widget shows the date only. You can allow access in system settings.'**
  String get calendarAccessDenied;

  /// No description provided for @calendarAccessNeeded.
  ///
  /// In en, this message translates to:
  /// **'Needed only to show events. Today and Month views work without it.'**
  String get calendarAccessNeeded;

  /// No description provided for @calendarAccessUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Calendar events aren\'t available on this device yet.'**
  String get calendarAccessUnavailable;

  /// No description provided for @allowCalendarAccess.
  ///
  /// In en, this message translates to:
  /// **'Allow calendar access'**
  String get allowCalendarAccess;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @placedTitle.
  ///
  /// In en, this message translates to:
  /// **'On your Home Screen'**
  String get placedTitle;

  /// No description provided for @placedIosNote.
  ///
  /// In en, this message translates to:
  /// **'To change a widget\'s design, touch and hold it on your Home Screen and tap Edit Widget.'**
  String get placedIosNote;

  /// No description provided for @savedDesignsTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved designs'**
  String get savedDesignsTitle;

  /// No description provided for @defaultLook.
  ///
  /// In en, this message translates to:
  /// **'Default look'**
  String get defaultLook;

  /// No description provided for @changeDesign.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get changeDesign;

  /// No description provided for @chooseDesignFor.
  ///
  /// In en, this message translates to:
  /// **'Design for {kind}'**
  String chooseDesignFor(String kind);

  /// No description provided for @kindClock.
  ///
  /// In en, this message translates to:
  /// **'Glass Clock'**
  String get kindClock;

  /// No description provided for @kindDateTime.
  ///
  /// In en, this message translates to:
  /// **'Glass Date and Time'**
  String get kindDateTime;

  /// No description provided for @kindBattery.
  ///
  /// In en, this message translates to:
  /// **'Glass Battery'**
  String get kindBattery;

  /// No description provided for @kindWeather.
  ///
  /// In en, this message translates to:
  /// **'Glass Weather'**
  String get kindWeather;

  /// No description provided for @kindCalendar.
  ///
  /// In en, this message translates to:
  /// **'Glass Calendar'**
  String get kindCalendar;

  /// No description provided for @kindPhoto.
  ///
  /// In en, this message translates to:
  /// **'Glass Photo'**
  String get kindPhoto;

  /// No description provided for @catalogClockMinimalDigitalName.
  ///
  /// In en, this message translates to:
  /// **'Minimal Digital'**
  String get catalogClockMinimalDigitalName;

  /// No description provided for @catalogClockMinimalDigitalDescription.
  ///
  /// In en, this message translates to:
  /// **'A quiet, thin-weight time readout.'**
  String get catalogClockMinimalDigitalDescription;

  /// No description provided for @catalogClockLargeDigitalName.
  ///
  /// In en, this message translates to:
  /// **'Large Digital'**
  String get catalogClockLargeDigitalName;

  /// No description provided for @catalogClockLargeDigitalDescription.
  ///
  /// In en, this message translates to:
  /// **'Big, bold hours and minutes you can read across a room.'**
  String get catalogClockLargeDigitalDescription;

  /// No description provided for @catalogClockGlassDigitalName.
  ///
  /// In en, this message translates to:
  /// **'Glass Digital'**
  String get catalogClockGlassDigitalName;

  /// No description provided for @catalogClockGlassDigitalDescription.
  ///
  /// In en, this message translates to:
  /// **'Time on a frosted gradient pane.'**
  String get catalogClockGlassDigitalDescription;

  /// No description provided for @catalogClockElegantName.
  ///
  /// In en, this message translates to:
  /// **'Elegant Clock'**
  String get catalogClockElegantName;

  /// No description provided for @catalogClockElegantDescription.
  ///
  /// In en, this message translates to:
  /// **'Serif time with a refined date line.'**
  String get catalogClockElegantDescription;

  /// No description provided for @catalogClockAnalogName.
  ///
  /// In en, this message translates to:
  /// **'Analog'**
  String get catalogClockAnalogName;

  /// No description provided for @catalogClockAnalogDescription.
  ///
  /// In en, this message translates to:
  /// **'A clean dial with slender hands.'**
  String get catalogClockAnalogDescription;

  /// No description provided for @catalogClockDateTimeName.
  ///
  /// In en, this message translates to:
  /// **'Date + Time'**
  String get catalogClockDateTimeName;

  /// No description provided for @catalogClockDateTimeDescription.
  ///
  /// In en, this message translates to:
  /// **'Today’s date stacked with the current time.'**
  String get catalogClockDateTimeDescription;

  /// No description provided for @catalogClockWorldName.
  ///
  /// In en, this message translates to:
  /// **'World Clock'**
  String get catalogClockWorldName;

  /// No description provided for @catalogClockWorldDescription.
  ///
  /// In en, this message translates to:
  /// **'Your time alongside the cities you care about.'**
  String get catalogClockWorldDescription;

  /// No description provided for @catalogWeatherCurrentName.
  ///
  /// In en, this message translates to:
  /// **'Current Weather'**
  String get catalogWeatherCurrentName;

  /// No description provided for @catalogWeatherCurrentDescription.
  ///
  /// In en, this message translates to:
  /// **'Conditions and temperature at a glance.'**
  String get catalogWeatherCurrentDescription;

  /// No description provided for @catalogWeatherTemperatureName.
  ///
  /// In en, this message translates to:
  /// **'Weather + Temperature'**
  String get catalogWeatherTemperatureName;

  /// No description provided for @catalogWeatherTemperatureDescription.
  ///
  /// In en, this message translates to:
  /// **'A large temperature with today’s high and low.'**
  String get catalogWeatherTemperatureDescription;

  /// No description provided for @catalogWeatherForecastName.
  ///
  /// In en, this message translates to:
  /// **'Forecast'**
  String get catalogWeatherForecastName;

  /// No description provided for @catalogWeatherForecastDescription.
  ///
  /// In en, this message translates to:
  /// **'The next five days in one row.'**
  String get catalogWeatherForecastDescription;

  /// No description provided for @catalogWeatherMinimalName.
  ///
  /// In en, this message translates to:
  /// **'Minimal Weather'**
  String get catalogWeatherMinimalName;

  /// No description provided for @catalogWeatherMinimalDescription.
  ///
  /// In en, this message translates to:
  /// **'Just an icon and a number.'**
  String get catalogWeatherMinimalDescription;

  /// No description provided for @catalogWeatherSunName.
  ///
  /// In en, this message translates to:
  /// **'Sunrise & Sunset'**
  String get catalogWeatherSunName;

  /// No description provided for @catalogWeatherSunDescription.
  ///
  /// In en, this message translates to:
  /// **'When the day begins and ends.'**
  String get catalogWeatherSunDescription;

  /// No description provided for @catalogCalendarTodayName.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get catalogCalendarTodayName;

  /// No description provided for @catalogCalendarTodayDescription.
  ///
  /// In en, this message translates to:
  /// **'The day and date, beautifully set.'**
  String get catalogCalendarTodayDescription;

  /// No description provided for @catalogCalendarMonthName.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get catalogCalendarMonthName;

  /// No description provided for @catalogCalendarMonthDescription.
  ///
  /// In en, this message translates to:
  /// **'The whole month with today highlighted.'**
  String get catalogCalendarMonthDescription;

  /// No description provided for @catalogCalendarUpcomingName.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Events'**
  String get catalogCalendarUpcomingName;

  /// No description provided for @catalogCalendarUpcomingDescription.
  ///
  /// In en, this message translates to:
  /// **'Your next events from your calendars.'**
  String get catalogCalendarUpcomingDescription;

  /// No description provided for @catalogCalendarDateName.
  ///
  /// In en, this message translates to:
  /// **'Calendar + Date'**
  String get catalogCalendarDateName;

  /// No description provided for @catalogCalendarDateDescription.
  ///
  /// In en, this message translates to:
  /// **'Today’s date beside your next events.'**
  String get catalogCalendarDateDescription;

  /// No description provided for @catalogBatteryPercentageName.
  ///
  /// In en, this message translates to:
  /// **'Battery Percentage'**
  String get catalogBatteryPercentageName;

  /// No description provided for @catalogBatteryPercentageDescription.
  ///
  /// In en, this message translates to:
  /// **'Remaining charge as a crisp number.'**
  String get catalogBatteryPercentageDescription;

  /// No description provided for @catalogBatteryRingName.
  ///
  /// In en, this message translates to:
  /// **'Battery Ring'**
  String get catalogBatteryRingName;

  /// No description provided for @catalogBatteryRingDescription.
  ///
  /// In en, this message translates to:
  /// **'Charge drawn as a glowing ring.'**
  String get catalogBatteryRingDescription;

  /// No description provided for @catalogBatteryChargingName.
  ///
  /// In en, this message translates to:
  /// **'Battery + Charging'**
  String get catalogBatteryChargingName;

  /// No description provided for @catalogBatteryChargingDescription.
  ///
  /// In en, this message translates to:
  /// **'Charge level with charging status.'**
  String get catalogBatteryChargingDescription;

  /// No description provided for @catalogPhotoSingleName.
  ///
  /// In en, this message translates to:
  /// **'Single Photo'**
  String get catalogPhotoSingleName;

  /// No description provided for @catalogPhotoSingleDescription.
  ///
  /// In en, this message translates to:
  /// **'One favorite photo framed in glass.'**
  String get catalogPhotoSingleDescription;

  /// No description provided for @catalogPhotoCollageName.
  ///
  /// In en, this message translates to:
  /// **'Photo Collage'**
  String get catalogPhotoCollageName;

  /// No description provided for @catalogPhotoCollageDescription.
  ///
  /// In en, this message translates to:
  /// **'Four photos in a soft grid.'**
  String get catalogPhotoCollageDescription;

  /// No description provided for @catalogQuoteDailyName.
  ///
  /// In en, this message translates to:
  /// **'Daily Quote'**
  String get catalogQuoteDailyName;

  /// No description provided for @catalogQuoteDailyDescription.
  ///
  /// In en, this message translates to:
  /// **'A new line of encouragement every day.'**
  String get catalogQuoteDailyDescription;

  /// No description provided for @catalogQuoteMinimalName.
  ///
  /// In en, this message translates to:
  /// **'Minimal Quote'**
  String get catalogQuoteMinimalName;

  /// No description provided for @catalogQuoteMinimalDescription.
  ///
  /// In en, this message translates to:
  /// **'Words only, nothing else.'**
  String get catalogQuoteMinimalDescription;

  /// No description provided for @catalogMusicNowPlayingName.
  ///
  /// In en, this message translates to:
  /// **'Now Playing'**
  String get catalogMusicNowPlayingName;

  /// No description provided for @catalogMusicNowPlayingDescription.
  ///
  /// In en, this message translates to:
  /// **'Track details with playback controls.'**
  String get catalogMusicNowPlayingDescription;

  /// No description provided for @catalogMusicAlbumArtName.
  ///
  /// In en, this message translates to:
  /// **'Album Art'**
  String get catalogMusicAlbumArtName;

  /// No description provided for @catalogMusicAlbumArtDescription.
  ///
  /// In en, this message translates to:
  /// **'Cover art front and center.'**
  String get catalogMusicAlbumArtDescription;

  /// No description provided for @catalogFitnessStepsName.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get catalogFitnessStepsName;

  /// No description provided for @catalogFitnessStepsDescription.
  ///
  /// In en, this message translates to:
  /// **'Today’s steps toward your goal.'**
  String get catalogFitnessStepsDescription;

  /// No description provided for @catalogFitnessActivityName.
  ///
  /// In en, this message translates to:
  /// **'Activity Summary'**
  String get catalogFitnessActivityName;

  /// No description provided for @catalogFitnessActivityDescription.
  ///
  /// In en, this message translates to:
  /// **'Steps, distance and active minutes together.'**
  String get catalogFitnessActivityDescription;

  /// No description provided for @catalogSystemStorageName.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get catalogSystemStorageName;

  /// No description provided for @catalogSystemStorageDescription.
  ///
  /// In en, this message translates to:
  /// **'How much space is left on your device.'**
  String get catalogSystemStorageDescription;

  /// No description provided for @catalogSystemDeviceInfoName.
  ///
  /// In en, this message translates to:
  /// **'Device Info'**
  String get catalogSystemDeviceInfoName;

  /// No description provided for @catalogSystemDeviceInfoDescription.
  ///
  /// In en, this message translates to:
  /// **'Model and OS version, read on-device.'**
  String get catalogSystemDeviceInfoDescription;

  /// No description provided for @catalogSystemNetworkName.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get catalogSystemNetworkName;

  /// No description provided for @catalogSystemNetworkDescription.
  ///
  /// In en, this message translates to:
  /// **'Connection type and signal.'**
  String get catalogSystemNetworkDescription;

  /// No description provided for @catalogSystemMonitorName.
  ///
  /// In en, this message translates to:
  /// **'System Monitor'**
  String get catalogSystemMonitorName;

  /// No description provided for @catalogSystemMonitorDescription.
  ///
  /// In en, this message translates to:
  /// **'Memory use, plus CPU where the platform allows it.'**
  String get catalogSystemMonitorDescription;

  /// No description provided for @catalogUtilityCountdownName.
  ///
  /// In en, this message translates to:
  /// **'Countdown'**
  String get catalogUtilityCountdownName;

  /// No description provided for @catalogUtilityCountdownDescription.
  ///
  /// In en, this message translates to:
  /// **'Days left until a date that matters.'**
  String get catalogUtilityCountdownDescription;

  /// No description provided for @catalogUtilityCompassName.
  ///
  /// In en, this message translates to:
  /// **'Compass'**
  String get catalogUtilityCompassName;

  /// No description provided for @catalogUtilityCompassDescription.
  ///
  /// In en, this message translates to:
  /// **'A glass compass dial.'**
  String get catalogUtilityCompassDescription;

  /// No description provided for @catalogUtilityNotesName.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get catalogUtilityNotesName;

  /// No description provided for @catalogUtilityNotesDescription.
  ///
  /// In en, this message translates to:
  /// **'A short note pinned to your Home Screen.'**
  String get catalogUtilityNotesDescription;

  /// No description provided for @catalogUtilityShortcutName.
  ///
  /// In en, this message translates to:
  /// **'Shortcut'**
  String get catalogUtilityShortcutName;

  /// No description provided for @catalogUtilityShortcutDescription.
  ///
  /// In en, this message translates to:
  /// **'One tap to open Glassform.'**
  String get catalogUtilityShortcutDescription;

  /// No description provided for @glassStyleFrost.
  ///
  /// In en, this message translates to:
  /// **'Frost'**
  String get glassStyleFrost;

  /// No description provided for @glassStyleClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get glassStyleClear;

  /// No description provided for @glassStyleSmoke.
  ///
  /// In en, this message translates to:
  /// **'Smoke'**
  String get glassStyleSmoke;

  /// No description provided for @glassStyleMilk.
  ///
  /// In en, this message translates to:
  /// **'Milk'**
  String get glassStyleMilk;

  /// No description provided for @glassStyleAurora.
  ///
  /// In en, this message translates to:
  /// **'Aurora'**
  String get glassStyleAurora;

  /// No description provided for @glassStyleEmber.
  ///
  /// In en, this message translates to:
  /// **'Ember'**
  String get glassStyleEmber;

  /// No description provided for @glassStyleLagoon.
  ///
  /// In en, this message translates to:
  /// **'Lagoon'**
  String get glassStyleLagoon;

  /// No description provided for @samplePlace.
  ///
  /// In en, this message translates to:
  /// **'Lisbon'**
  String get samplePlace;

  /// No description provided for @sampleEvent1.
  ///
  /// In en, this message translates to:
  /// **'Design review'**
  String get sampleEvent1;

  /// No description provided for @sampleEvent2.
  ///
  /// In en, this message translates to:
  /// **'Lunch with Sam'**
  String get sampleEvent2;

  /// No description provided for @sampleEvent3.
  ///
  /// In en, this message translates to:
  /// **'Yoga'**
  String get sampleEvent3;

  /// No description provided for @sampleEvent4.
  ///
  /// In en, this message translates to:
  /// **'Book club'**
  String get sampleEvent4;

  /// No description provided for @sampleQuote.
  ///
  /// In en, this message translates to:
  /// **'Small steps, taken daily, become the path.'**
  String get sampleQuote;

  /// No description provided for @sampleDevice.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get sampleDevice;

  /// No description provided for @sampleNote.
  ///
  /// In en, this message translates to:
  /// **'Water the plants\nCall mom\nFinish sketch'**
  String get sampleNote;

  /// No description provided for @colorWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get colorWhite;

  /// No description provided for @colorLightGray.
  ///
  /// In en, this message translates to:
  /// **'Light gray'**
  String get colorLightGray;

  /// No description provided for @colorGray.
  ///
  /// In en, this message translates to:
  /// **'Gray'**
  String get colorGray;

  /// No description provided for @colorCharcoal.
  ///
  /// In en, this message translates to:
  /// **'Charcoal'**
  String get colorCharcoal;

  /// No description provided for @colorBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get colorBlack;

  /// No description provided for @colorViolet.
  ///
  /// In en, this message translates to:
  /// **'Violet'**
  String get colorViolet;

  /// No description provided for @colorBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get colorBlue;

  /// No description provided for @colorSky.
  ///
  /// In en, this message translates to:
  /// **'Sky blue'**
  String get colorSky;

  /// No description provided for @colorGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get colorGreen;

  /// No description provided for @colorLime.
  ///
  /// In en, this message translates to:
  /// **'Lime'**
  String get colorLime;

  /// No description provided for @colorYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get colorYellow;

  /// No description provided for @colorOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get colorOrange;

  /// No description provided for @colorRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get colorRed;

  /// No description provided for @colorPink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get colorPink;

  /// No description provided for @colorSwatchLabel.
  ///
  /// In en, this message translates to:
  /// **'{setting}: {color}'**
  String colorSwatchLabel(String setting, String color);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'de', 'en', 'es', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
