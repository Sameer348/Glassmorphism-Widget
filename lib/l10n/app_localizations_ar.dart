// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Glassform';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navExplore => 'استكشاف';

  @override
  String get navFavorites => 'المفضلة';

  @override
  String get navInstalled => 'المثبّتة';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get loading => 'جارٍ التحميل';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get delete => 'حذف';

  @override
  String get reset => 'إعادة تعيين';

  @override
  String get discard => 'تجاهل';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get goHome => 'الذهاب إلى الرئيسية';

  @override
  String get learnMore => 'معرفة المزيد';

  @override
  String get browseWidgets => 'تصفّح الأدوات';

  @override
  String get errorTitle => 'حدث خطأ ما';

  @override
  String get errorStorage =>
      'تعذّرت قراءة بياناتك أو حفظها على هذا الجهاز. يُرجى المحاولة مرة أخرى.';

  @override
  String get errorConfiguration => 'تعذّر فتح تصميم هذه الأداة.';

  @override
  String get errorNetwork =>
      'يبدو أنك غير متصل بالإنترنت. كل شيء آخر يستمر في العمل.';

  @override
  String get errorPermission =>
      'تحتاج هذه الميزة إلى إذن. يمكنك تغيير ذلك من إعدادات النظام.';

  @override
  String get errorGeneric => 'يُرجى المحاولة مرة أخرى.';

  @override
  String get notFoundTitle => 'غير موجود';

  @override
  String get notFoundBody => 'هذه الصفحة أو الأداة غير موجودة.';

  @override
  String get categoryClock => 'الساعة';

  @override
  String get categoryWeather => 'الطقس';

  @override
  String get categoryCalendar => 'التقويم';

  @override
  String get categoryBattery => 'البطارية';

  @override
  String get categoryPhoto => 'الصور';

  @override
  String get categoryQuote => 'الاقتباسات';

  @override
  String get categoryMusic => 'الموسيقى';

  @override
  String get categoryFitness => 'اللياقة';

  @override
  String get categorySystem => 'النظام';

  @override
  String get categoryUtility => 'أدوات مساعدة';

  @override
  String get sizeSmall => 'صغير';

  @override
  String get sizeMedium => 'متوسط';

  @override
  String get sizeLarge => 'كبير';

  @override
  String get sizeLabel => 'الحجم';

  @override
  String get badgePremium => 'مميز';

  @override
  String get badgeLocked => 'مقفل';

  @override
  String get badgeFree => 'مجاني';

  @override
  String get requirementLocation =>
      'الطقس المباشر لمدينة تختارها. تُرسَل الإحداثيات العامة لتلك المدينة فقط إلى MET Norway، ولا يُستخدم إذن الموقع.';

  @override
  String get requirementCalendar =>
      'يمكنها عرض أحداثك القادمة. لا يُطلب الوصول إلى التقويم إلا عند اختيار عرض جدول الأعمال والنقر على «السماح». تُقرأ الأحداث على هذا الجهاز ولا تُرسَل إلى أي مكان.';

  @override
  String get requirementPhotos =>
      'تعرض الصور التي تختارها بأداة اختيار الصور في النظام. لا حاجة إلى إذن الوصول إلى مكتبة الصور، وتبقى الصور على هذا الجهاز.';

  @override
  String get requirementHealth =>
      'تعرض بيانات الخطوات من خدمة الصحة في جهازك. لا يُطلب الوصول إلا عند إضافة هذه الأداة، ولا تغادر البيانات جهازك أبدًا.';

  @override
  String get requirementMediaIos =>
      'لا يسمح iOS للأدوات بقراءة ما تشغّله التطبيقات الأخرى، لذا تعرض هذه الأداة على iPhone معاينة للتصميم فقط.';

  @override
  String get requirementMediaAndroid =>
      'تتطلب معرفة ما يُشغَّل الوصول إلى الإشعارات، ويمكنك منحه أو رفضه. لا يُخزَّن أي شيء ولا يُرسَل.';

  @override
  String widgetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أداة',
      many: '$count أداة',
      few: '$count أدوات',
      two: 'أداتان',
      one: 'أداة واحدة',
      zero: 'لا توجد أدوات',
    );
    return '$_temp0';
  }

  @override
  String get greetingMorning => 'صباح الخير';

  @override
  String get greetingAfternoon => 'مساء الخير';

  @override
  String get greetingEvening => 'مساء الخير';

  @override
  String get homeSubtitle => 'صمّم أدوات تبدو كالزجاج.';

  @override
  String get homeFeatured => 'مختارات';

  @override
  String get homeRecent => 'شوهدت مؤخرًا';

  @override
  String get homeFavorites => 'مفضلتك';

  @override
  String get homeCategories => 'الفئات';

  @override
  String get homeRecommended => 'مقترحات';

  @override
  String get premiumBannerTitle => 'Glassform المميز';

  @override
  String get premiumBannerBody =>
      'أدوات وأنماط زجاج وخيارات أكثر. تبقى الأدوات المجانية مجانية.';

  @override
  String get themesTitle => 'السمات';

  @override
  String get themesSubtitle => 'المظهر ولون التمييز والزجاج الافتراضي';

  @override
  String get searchHint => 'البحث في الأدوات';

  @override
  String get filterAll => 'الكل';

  @override
  String get filterFreeOnly => 'المجانية فقط';

  @override
  String get exploreEmptyTitle => 'لم يُعثر على أدوات';

  @override
  String get exploreEmptyBody => 'جرّب بحثًا أو فئة أخرى.';

  @override
  String get addFavorite => 'إضافة إلى المفضلة';

  @override
  String get removeFavorite => 'إزالة من المفضلة';

  @override
  String get customize => 'تخصيص';

  @override
  String get unlockWithPremium => 'فتح بالاشتراك المميز';

  @override
  String previewOf(String name) {
    return 'معاينة $name';
  }

  @override
  String get installTitle => 'طريقة الإضافة';

  @override
  String get installStepChoose => 'اختر أداة تعجبك.';

  @override
  String get installStepCustomize => 'خصّص الألوان والزجاج والتخطيط.';

  @override
  String get installStepSave => 'احفظ تصميمك.';

  @override
  String get installStepAddIos =>
      'المس الشاشة الرئيسية مطولًا، ثم انقر على «تعديل»، ثم «إضافة أداة»، واختر Glassform.';

  @override
  String get installStepAddAndroid =>
      'المس الشاشة الرئيسية مطولًا، ثم انقر على «الأدوات» واختر Glassform.';

  @override
  String get installComingSoon =>
      'ستتوفر أدوات الشاشة الرئيسية لهذا التصميم في تحديث قادم. ستكون التصاميم التي تحفظها الآن جاهزة لها.';

  @override
  String get editorAppearance => 'المظهر';

  @override
  String get editorColors => 'الألوان';

  @override
  String get editorGlass => 'الزجاج';

  @override
  String get editorTypography => 'الخطوط';

  @override
  String get editorLayout => 'التخطيط';

  @override
  String get editorData => 'البيانات';

  @override
  String get editorAdvanced => 'متقدم';

  @override
  String get glassStyles => 'أنماط الزجاج';

  @override
  String get colorText => 'النص';

  @override
  String get colorSecondaryText => 'النص الثانوي';

  @override
  String get colorAccent => 'لون التمييز';

  @override
  String get colorTint => 'صبغة الزجاج';

  @override
  String get colorGradient => 'لون التدرّج';

  @override
  String get gradient => 'تدرّج';

  @override
  String get glassOpacity => 'العتامة';

  @override
  String get glassBlur => 'التمويه';

  @override
  String get glassCornerRadius => 'استدارة الزوايا';

  @override
  String get glassBorder => 'الحد';

  @override
  String get glassBorderOpacity => 'عتامة الحد';

  @override
  String get glassBorderWidth => 'عرض الحد';

  @override
  String get glassShadow => 'الظل';

  @override
  String get glassShadowOpacity => 'قوة الظل';

  @override
  String get fontLabel => 'الخط';

  @override
  String get fontSystem => 'النظام';

  @override
  String get fontSerif => 'مذيّل';

  @override
  String get fontMono => 'أحادي المسافة';

  @override
  String get fontWeightLabel => 'السُمك';

  @override
  String get weightLight => 'رفيع';

  @override
  String get weightRegular => 'عادي';

  @override
  String get weightMedium => 'متوسط';

  @override
  String get weightBold => 'عريض';

  @override
  String get fontSizeLabel => 'حجم النص';

  @override
  String get alignmentLabel => 'المحاذاة';

  @override
  String get alignStart => 'البداية';

  @override
  String get alignCenter => 'الوسط';

  @override
  String get alignEnd => 'النهاية';

  @override
  String get densityLabel => 'الكثافة';

  @override
  String get densityCompact => 'مضغوط';

  @override
  String get densityStandard => 'قياسي';

  @override
  String get densityDetailed => 'مفصّل';

  @override
  String get iconStyleLabel => 'الأيقونات';

  @override
  String get iconOutlined => 'مخطّطة';

  @override
  String get iconFilled => 'مملوءة';

  @override
  String get iconHidden => 'مخفية';

  @override
  String get paddingLabel => 'الحشو';

  @override
  String get designName => 'اسم التصميم';

  @override
  String get resetToDefaults => 'استعادة الإعدادات الافتراضية';

  @override
  String get resetToDefaultsBody =>
      'هل تريد استعادة المظهر الأصلي لهذه الأداة؟ سيُحتفظ باسم التصميم.';

  @override
  String schemaInfo(int version) {
    return 'تنسيق الإعداد الإصدار $version';
  }

  @override
  String get premiumRequiredToSave =>
      'هذه أداة مميزة. يمكنك تجربة كل الخيارات، لكن الحفظ يتطلب الاشتراك المميز.';

  @override
  String get designSaved => 'تم حفظ التصميم';

  @override
  String get discardTitle => 'تجاهل التغييرات؟';

  @override
  String get discardBody => 'ستفقد التغييرات التي لم تحفظها.';

  @override
  String get followSystem => 'النظام';

  @override
  String get timeFormat => 'تنسيق الوقت';

  @override
  String get time12h => '12 ساعة';

  @override
  String get time24h => '24 ساعة';

  @override
  String get showSeconds => 'إظهار الثواني';

  @override
  String get showDate => 'إظهار التاريخ';

  @override
  String get temperatureUnit => 'وحدة الحرارة';

  @override
  String get celsius => 'مئوية';

  @override
  String get fahrenheit => 'فهرنهايت';

  @override
  String get showCondition => 'إظهار حالة الطقس';

  @override
  String get showHighLow => 'إظهار العظمى والصغرى';

  @override
  String get showForecast => 'إظهار التوقعات';

  @override
  String get calendarView => 'العرض';

  @override
  String get calendarToday => 'اليوم';

  @override
  String get calendarMonth => 'الشهر';

  @override
  String get calendarAgenda => 'جدول الأعمال';

  @override
  String get maxEvents => 'الأحداث المعروضة';

  @override
  String get weekStartsMonday => 'يبدأ الأسبوع يوم الاثنين';

  @override
  String get batteryDisplay => 'طريقة العرض';

  @override
  String get batteryText => 'رقم';

  @override
  String get batteryRing => 'حلقة';

  @override
  String get showChargingStatus => 'إظهار حالة الشحن';

  @override
  String get photoLayout => 'التخطيط';

  @override
  String get photoSingle => 'صورة واحدة';

  @override
  String get photoCollage => 'مجمّعة';

  @override
  String get showAuthor => 'إظهار القائل';

  @override
  String get rotateDaily => 'اقتباس جديد كل يوم';

  @override
  String get showArtwork => 'إظهار الغلاف';

  @override
  String get showControls => 'إظهار أزرار التحكم';

  @override
  String get dailyGoal => 'هدف الخطوات اليومي';

  @override
  String get showProgress => 'إظهار التقدم';

  @override
  String get showLabels => 'إظهار التسميات';

  @override
  String get countdownTitle => 'العنوان';

  @override
  String get countdownDate => 'التاريخ';

  @override
  String get showDegrees => 'إظهار الدرجات';

  @override
  String get noteText => 'الملاحظة';

  @override
  String get shortcutLabel => 'التسمية';

  @override
  String get favoritesEmptyTitle => 'لا توجد مفضلة بعد';

  @override
  String get favoritesEmptyBody => 'انقر على القلب في أي أداة لتحتفظ بها هنا.';

  @override
  String get installedSubtitle =>
      'تصاميم أدواتك المحفوظة، مخزّنة على هذا الجهاز.';

  @override
  String get installedEmptyTitle => 'لا توجد تصاميم محفوظة';

  @override
  String get installedEmptyBody => 'خصّص أداة واحفظها لتظهر هنا.';

  @override
  String lastEdited(String date) {
    return 'عُدّل في $date';
  }

  @override
  String get deleteDesign => 'حذف التصميم';

  @override
  String deleteDesignBody(String name) {
    return 'هل تريد حذف «$name»؟ لا يمكن التراجع عن ذلك.';
  }

  @override
  String unreadableDesigns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count تصميمًا محفوظًا أُنشئ بإصدار أحدث من Glassform ولا يمكن فتحه هنا. يُحتفظ بها بأمان.',
      few:
          '$count تصاميم محفوظة أُنشئت بإصدار أحدث من Glassform ولا يمكن فتحها هنا. يُحتفظ بها بأمان.',
      two: 'تصميمان محفوظان أُنشئا بإصدار أحدث من Glassform ولا يمكن فتحهما هنا. يُحتفظ بهما بأمان.',
      one: 'تصميم محفوظ واحد أُنشئ بإصدار أحدث من Glassform ولا يمكن فتحه هنا. يُحتفظ به بأمان.',
    );
    return '$_temp0';
  }

  @override
  String get appearanceMode => 'المظهر';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get accentColor => 'لون التمييز';

  @override
  String accentNamed(String palette) {
    String _temp0 = intl.Intl.selectLogic(palette, {
      'purple': 'بنفسجي',
      'blue': 'أزرق',
      'pink': 'وردي',
      'green': 'أخضر',
      'orange': 'برتقالي',
      'red': 'أحمر',
      'neutral': 'محايد',
      'other': 'لون التمييز',
    });
    return '$_temp0';
  }

  @override
  String get defaultGlassStyle => 'نمط الزجاج الافتراضي';

  @override
  String get defaultGlassStyleBody =>
      'تبدأ التصاميم الجديدة بهذا النمط. يمكنك تغييره لكل أداة في المحرر.';

  @override
  String get premiumTitle => 'الاشتراك المميز';

  @override
  String get premiumHeadline => 'اجعلها على ذوقك';

  @override
  String get premiumActive => 'الاشتراك المميز مفعّل';

  @override
  String get premiumFreeForever =>
      'كل أداة مجانية تبقى مجانية. والاشتراك المميز يضيف المزيد.';

  @override
  String get premiumBenefitWidgets =>
      'أدوات مميزة مثل الساعة العالمية والتوقعات ومجمّعة الصور';

  @override
  String get premiumBenefitStyles => 'أنماط زجاج إضافية: شفق وجمر وبحيرة';

  @override
  String get premiumBenefitCustomization =>
      'احفظ التصاميم المميزة بكل التخصيصات';

  @override
  String get premiumBenefitSupport => 'ادعم تطبيقًا بلا إعلانات وبلا تتبّع';

  @override
  String premiumBuy(String price) {
    return 'فتح المميز · $price';
  }

  @override
  String get premiumOneTime => 'شراء لمرة واحدة. بلا اشتراك دوري.';

  @override
  String get premiumUnavailable =>
      'المتجر غير متاح الآن. تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String get premiumRetry => 'إعادة المحاولة';

  @override
  String get premiumPending =>
      'عملية الشراء معلّقة. سيُفتح الاشتراك المميز فور تأكيد المتجر لها.';

  @override
  String get premiumPurchaseFailed =>
      'لم تكتمل عملية الشراء. لم يُخصم منك أي مبلغ.';

  @override
  String get premiumUnlocked => 'تم فتح الاشتراك المميز';

  @override
  String get restorePurchases => 'استعادة المشتريات';

  @override
  String get nothingToRestore => 'لا توجد مشتريات لاستعادتها';

  @override
  String get premiumNoAds => 'لا إعلانات في Glassform، لا الآن ولا لاحقًا.';

  @override
  String get settingsGeneral => 'عام';

  @override
  String get settingsPrivacy => 'الخصوصية والبيانات';

  @override
  String get settingsAbout => 'حول';

  @override
  String get showIntroduction => 'عرض المقدمة مرة أخرى';

  @override
  String get privacyTitle => 'الخصوصية';

  @override
  String get privacySubtitle => 'بلا إعلانات، بلا تتبّع، بلا حساب';

  @override
  String get resetData => 'إعادة تعيين بيانات التطبيق';

  @override
  String get resetDataSubtitle =>
      'مسح التصاميم المحفوظة والمفضلة والإعدادات من هذا الجهاز.';

  @override
  String get resetDataBody =>
      'سيؤدي هذا إلى مسح كل التصاميم المحفوظة والمفضلة والأدوات التي شوهدت مؤخرًا والإعدادات وسجل التشخيص من هذا الجهاز. لا يمكن التراجع عن ذلك.';

  @override
  String get aboutTitle => 'حول';

  @override
  String get licensesTitle => 'تراخيص البرمجيات مفتوحة المصدر';

  @override
  String get aboutTagline => 'أدوات بطابع زجاجي، من تصميمك.';

  @override
  String get aboutBody =>
      'يتيح لك Glassform تصميم أدوات شفافة بألوانك وزجاجك وخطوطك. يعمل دون اتصال، ولا يحتاج إلى حساب، ولا يحتوي على إعلانات أو تتبّع.';

  @override
  String get privacyIntro =>
      'صُمّم Glassform ليعمل بالكامل على جهازك. إليك بالضبط ما يفعله هذا الإصدار.';

  @override
  String get privacyNoAdsTitle => 'بلا إعلانات';

  @override
  String get privacyNoAdsBody =>
      'لا توجد إعلانات ولا أدوات تطوير إعلانية في التطبيق.';

  @override
  String get privacyNoTrackingTitle => 'بلا تحليلات أو تتبّع';

  @override
  String get privacyNoTrackingBody =>
      'لا تحليلات ولا قياس عن بُعد ولا تقارير أعطال ولا معرّفات إعلانية ولا تتبّع من أي نوع. إذا حدث خطأ، يُسجَّل في سجل صغير على هذا الجهاز يمكنك عرضه أو نسخه أو مسحه من الإعدادات ← التشخيص. لا يرسله Glassform إلى أي مكان أبدًا.';

  @override
  String get privacyNoAccountTitle => 'بلا حساب';

  @override
  String get privacyNoAccountBody =>
      'لن تحتاج أبدًا إلى التسجيل أو تسجيل الدخول.';

  @override
  String get privacyLocalTitle => 'مخزّن على جهازك';

  @override
  String get privacyLocalBody =>
      'تُخزَّن تصاميم الأدوات والمفضلة والأدوات التي شوهدت مؤخرًا وإعدادات المظهر على هذا الجهاز فقط. قد تتضمنها النسخة الاحتياطية لنظام هاتفك إذا كانت مفعّلة.';

  @override
  String get privacyNetworkTitle => 'الطقس هو الاستخدام الوحيد للشبكة';

  @override
  String get privacyNetworkBody =>
      'تجلب أدوات الطقس التوقعات من MET Norway ‏(api.met.no) للمدينة التي تختارها. لا يُرسَل سوى إحداثيات تلك المدينة، مقرّبة إلى نحو كيلومتر واحد، واسم التطبيق، مرة واحدة تقريبًا في الساعة على الأكثر، دون أي شيء يحدد هويتك. كل شيء آخر يعمل دون اتصال.';

  @override
  String get privacyPermissionsTitle => 'الأذونات عند الحاجة فقط';

  @override
  String get privacyPermissionsBody =>
      'لا يطلب Glassform الوصول إلى التقويم إلا إذا اخترت عرض الأحداث، ولا يطلب أي شيء آخر. تُختار الصور بأداة الاختيار في النظام التي لا تحتاج إلى إذن، ويستخدم الطقس مدينة تختارها بدلًا من موقعك. إذا رفضت، يستمر باقي التطبيق في العمل.';

  @override
  String get privacyPurchasesTitle => 'المشتريات';

  @override
  String get privacyPurchasesBody =>
      'يُشترى الاشتراك المميز عبر App Store أو Google Play وفق شروط الخصوصية الخاصة بهما. لا يرى Glassform أبدًا تفاصيل الدفع أو حسابك في المتجر، بل يعرف فقط إن كنت تملك الاشتراك المميز ويتذكر ذلك على هذا الجهاز. لا يسأل Glassform المتجر عن الأسعار أو المشتريات إلا عند فتح صفحة الاشتراك المميز أو الشراء أو الاستعادة. على iPhone، تبدأ خدمة App Store في النظام مع التطبيق، كما في أي تطبيق يقدّم مشتريات داخلية.';

  @override
  String get privacyManageData => 'إدارة بياناتك';

  @override
  String get diagnosticsTitle => 'التشخيص';

  @override
  String get diagnosticsSubtitle => 'أخطاء مسجّلة على هذا الجهاز';

  @override
  String get diagnosticsIntro =>
      'عندما يحدث خطأ، يسجّله Glassform هنا لتتمكن من إبلاغ المطوّر إن أردت. يبقى السجل على هذا الجهاز ولا يُرسَل تلقائيًا أبدًا. لا يحتوي على أي محتوى شخصي: تُحذف النصوص التي كتبتها والأماكن والأحداث وأسماء الملفات. يحتفظ بآخر 50 إدخالًا لمدة تصل إلى 30 يومًا.';

  @override
  String get diagnosticsEmpty => 'لا توجد أخطاء مسجّلة';

  @override
  String get diagnosticsCopy => 'نسخ التقرير';

  @override
  String get diagnosticsCopied => 'تم نسخ التقرير. الصقه حيث تشاء.';

  @override
  String get diagnosticsClear => 'مسح السجل';

  @override
  String get onboardingSkip => 'تخطٍّ';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingStart => 'ابدأ';

  @override
  String onboardingProgress(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String get onboardingWelcomeTitle => 'مرحبًا بك في Glassform';

  @override
  String get onboardingWelcomeBody => 'أدوات شفافة وجميلة لشاشتك الرئيسية.';

  @override
  String get onboardingGlassTitle => 'مصنوعة من الزجاج';

  @override
  String get onboardingGlassBody =>
      'تمويه ناعم وصبغات رقيقة وحدود رفيعة تُظهر خلفيتك من خلالها.';

  @override
  String get onboardingCustomizeTitle => 'اجعلها على ذوقك';

  @override
  String get onboardingCustomizeBody =>
      'اضبط الألوان والعتامة والتمويه والخطوط والتخطيط، مع معاينة مباشرة.';

  @override
  String get onboardingInstallTitle => 'أضفها إلى شاشتك الرئيسية';

  @override
  String get onboardingInstallBody =>
      'احفظ تصميمًا، ثم أضفه من أداة اختيار الأدوات في شاشتك الرئيسية كما تفعل عادةً في هاتفك.';

  @override
  String get onboardingPrivacyTitle => 'خاص من الأساس';

  @override
  String get onboardingPrivacyBody =>
      'بلا إعلانات، بلا تتبّع، بلا حساب. تبقى تصاميمك على هذا الجهاز، ولا تُطلب الأذونات إلا عندما تحتاجها أداة.';

  @override
  String get onboardingReadyTitle => 'جاهز متى شئت';

  @override
  String get onboardingReadyBody => 'استكشف المعرض وابدأ التصميم.';

  @override
  String get previewLocalTime => 'محلي';

  @override
  String get weatherSunny => 'مشمس';

  @override
  String get weatherPartlyCloudy => 'غائم جزئيًا';

  @override
  String get weatherCloudy => 'غائم';

  @override
  String get weatherRain => 'مطر';

  @override
  String get weatherSnow => 'ثلج';

  @override
  String get weatherStorm => 'عاصفة';

  @override
  String previewHighLow(String high, String low) {
    return 'ع $high  ص $low';
  }

  @override
  String get previewSunrise => 'الشروق';

  @override
  String get previewSunset => 'الغروب';

  @override
  String get previewUpNext => 'التالي';

  @override
  String get previewCharging => 'قيد الشحن';

  @override
  String get previewOnBattery => 'على البطارية';

  @override
  String previewStepsGoal(int goal) {
    return 'من $goal خطوة';
  }

  @override
  String previewKm(String value) {
    return '$value كم';
  }

  @override
  String get previewDistance => 'المسافة';

  @override
  String previewMinutes(int minutes) {
    return '$minutes د';
  }

  @override
  String get previewActive => 'نشِط';

  @override
  String get previewStorage => 'التخزين';

  @override
  String previewGbFree(int gb) {
    return '$gb غ.ب متاحة';
  }

  @override
  String previewGbUsedOf(int used, int total) {
    return '$used من $total غ.ب';
  }

  @override
  String get previewConnected => 'متصل';

  @override
  String get previewSystem => 'النظام';

  @override
  String get previewMemory => 'الذاكرة';

  @override
  String get previewCpu => 'المعالج';

  @override
  String get previewCountdownDefault => 'رأس السنة';

  @override
  String previewDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'يومًا متبقيًا',
      few: 'أيام متبقية',
      two: 'يومان متبقيان',
      one: 'يوم متبقٍ',
    );
    return '$_temp0';
  }

  @override
  String get previewNote => 'ملاحظة';

  @override
  String get installAvailableAndroid =>
      'هذه الأداة متاحة الآن. بعد الحفظ، انقر على «إضافة إلى الشاشة الرئيسية»، أو ابحث عن Glassform في أداة اختيار الأدوات في المشغّل واختر تصميمك.';

  @override
  String get addToHomeScreen => 'إضافة إلى الشاشة الرئيسية';

  @override
  String get addToHomeScreenFallback =>
      'المس الشاشة الرئيسية مطولًا، ثم انقر على «الأدوات» واختر Glassform. يمكنك اختيار هذا التصميم عند إضافتها.';

  @override
  String onHomeScreen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'على شاشتك الرئيسية ($count)',
      one: 'على شاشتك الرئيسية',
    );
    return '$_temp0';
  }

  @override
  String deleteDesignPlacedBody(String name) {
    return 'هل تريد حذف «$name»؟ إنه على شاشتك الرئيسية، وستعود تلك الأداة إلى المظهر الافتراضي. لا يمكن التراجع عن ذلك.';
  }

  @override
  String get installAvailableIos =>
      'هذه الأداة متاحة الآن. بعد الحفظ، أضف أداة Glassform من شاشتك الرئيسية، ثم المسها مطولًا وانقر على «تعديل الأداة» واختر تصميمك.';

  @override
  String get addToHomeScreenIos =>
      'المس الشاشة الرئيسية مطولًا، ثم انقر على «تعديل»، ثم «إضافة أداة»، واختر Glassform. بعد ذلك المس الأداة مطولًا وانقر على «تعديل الأداة» واختر هذا التصميم.';

  @override
  String get showSecondsIosNote =>
      'تظهر في معاينة التطبيق. لا يمكن لأدوات الشاشة الرئيسية في iPhone عرض الثواني.';

  @override
  String get weatherPlace => 'المكان';

  @override
  String get weatherChoosePlace => 'اختيار مكان';

  @override
  String get weatherPlaceNote =>
      'الطقس المباشر للمدينة التي تختارها. تُرسَل الإحداثيات العامة لتلك المدينة فقط إلى خدمة الطقس MET Norway، مرة واحدة تقريبًا في الساعة على الأكثر. لا يُستخدم إذن الموقع.';

  @override
  String get weatherAttribution => 'بيانات الطقس من MET Norway ‏(CC BY 4.0).';

  @override
  String get searchCities => 'البحث عن مدن';

  @override
  String get noCitiesFound => 'لا توجد مدن مطابقة';

  @override
  String get aboutWeatherCredit =>
      'بيانات الطقس من MET Norway، مرخّصة بموجب CC BY 4.0.';

  @override
  String get photosLabel => 'الصور';

  @override
  String get choosePhotos => 'اختيار الصور';

  @override
  String changePhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تغيير $count صورة',
      few: 'تغيير $count صور',
      two: 'تغيير الصورتين',
      one: 'تغيير الصورة',
    );
    return '$_temp0';
  }

  @override
  String get photoPrivacyNote =>
      'يستخدم أداة اختيار الصور في النظام: لا يتلقى Glassform إلا الصور التي تختارها، دون وصول إلى مكتبتك. تبقى النسخ على هذا الجهاز لأجل الأداة.';

  @override
  String get photoUnavailable => 'أدوات الصور غير متاحة على هذا الجهاز بعد.';

  @override
  String get calendarAccessTitle => 'الوصول إلى التقويم';

  @override
  String get calendarAccessExplain =>
      'لعرض أحداثك القادمة، تقرأ الأداة تقويماتك على هذا الجهاز. لا يخزّن Glassform تفاصيل الأحداث أبدًا ولا يرسلها إلى أي مكان. يمكنك إيقاف ذلك في أي وقت من إعدادات النظام.';

  @override
  String get calendarAccessGranted => 'مسموح. تظهر أحداثك القادمة في الأداة.';

  @override
  String get calendarAccessDenied =>
      'غير مسموح. تعرض الأداة التاريخ فقط. يمكنك السماح بالوصول من إعدادات النظام.';

  @override
  String get calendarAccessNeeded =>
      'مطلوب فقط لعرض الأحداث. يعمل عرضا «اليوم» و«الشهر» بدونه.';

  @override
  String get calendarAccessUnavailable =>
      'أحداث التقويم غير متاحة على هذا الجهاز بعد.';

  @override
  String get allowCalendarAccess => 'السماح بالوصول إلى التقويم';

  @override
  String get notNow => 'ليس الآن';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get placedTitle => 'على شاشتك الرئيسية';

  @override
  String get placedIosNote =>
      'لتغيير تصميم أداة، المسها مطولًا على الشاشة الرئيسية وانقر على «تعديل الأداة».';

  @override
  String get savedDesignsTitle => 'التصاميم المحفوظة';

  @override
  String get defaultLook => 'المظهر الافتراضي';

  @override
  String get changeDesign => 'تغيير';

  @override
  String chooseDesignFor(String kind) {
    return 'تصميم لـ$kind';
  }

  @override
  String get kindClock => 'ساعة زجاجية';

  @override
  String get kindDateTime => 'تاريخ ووقت زجاجي';

  @override
  String get kindBattery => 'بطارية زجاجية';

  @override
  String get kindWeather => 'طقس زجاجي';

  @override
  String get kindCalendar => 'تقويم زجاجي';

  @override
  String get kindPhoto => 'صورة زجاجية';

  @override
  String get catalogClockMinimalDigitalName => 'رقمية بسيطة';

  @override
  String get catalogClockMinimalDigitalDescription =>
      'عرض هادئ للوقت بخط رفيع.';

  @override
  String get catalogClockLargeDigitalName => 'رقمية كبيرة';

  @override
  String get catalogClockLargeDigitalDescription =>
      'ساعات ودقائق كبيرة وعريضة تُقرأ من آخر الغرفة.';

  @override
  String get catalogClockGlassDigitalName => 'رقمية زجاجية';

  @override
  String get catalogClockGlassDigitalDescription =>
      'الوقت على لوح مصنفر متدرّج.';

  @override
  String get catalogClockElegantName => 'ساعة أنيقة';

  @override
  String get catalogClockElegantDescription =>
      'وقت بخط مذيّل مع سطر تاريخ راقٍ.';

  @override
  String get catalogClockAnalogName => 'عقارب';

  @override
  String get catalogClockAnalogDescription => 'قرص نظيف بعقارب نحيلة.';

  @override
  String get catalogClockDateTimeName => 'التاريخ + الوقت';

  @override
  String get catalogClockDateTimeDescription => 'تاريخ اليوم فوق الوقت الحالي.';

  @override
  String get catalogClockWorldName => 'الساعة العالمية';

  @override
  String get catalogClockWorldDescription => 'وقتك إلى جانب المدن التي تهمّك.';

  @override
  String get catalogWeatherCurrentName => 'الطقس الحالي';

  @override
  String get catalogWeatherCurrentDescription =>
      'الحالة ودرجة الحرارة بنظرة واحدة.';

  @override
  String get catalogWeatherTemperatureName => 'الطقس + الحرارة';

  @override
  String get catalogWeatherTemperatureDescription =>
      'درجة حرارة كبيرة مع العظمى والصغرى لليوم.';

  @override
  String get catalogWeatherForecastName => 'التوقعات';

  @override
  String get catalogWeatherForecastDescription =>
      'الأيام الخمسة القادمة في صف واحد.';

  @override
  String get catalogWeatherMinimalName => 'طقس بسيط';

  @override
  String get catalogWeatherMinimalDescription => 'أيقونة ورقم فقط.';

  @override
  String get catalogWeatherSunName => 'الشروق والغروب';

  @override
  String get catalogWeatherSunDescription => 'متى يبدأ اليوم وينتهي.';

  @override
  String get catalogCalendarTodayName => 'اليوم';

  @override
  String get catalogCalendarTodayDescription => 'اليوم والتاريخ بتنسيق جميل.';

  @override
  String get catalogCalendarMonthName => 'الشهر';

  @override
  String get catalogCalendarMonthDescription => 'الشهر كاملًا مع إبراز اليوم.';

  @override
  String get catalogCalendarUpcomingName => 'الأحداث القادمة';

  @override
  String get catalogCalendarUpcomingDescription =>
      'أحداثك القادمة من تقويماتك.';

  @override
  String get catalogCalendarDateName => 'التقويم + التاريخ';

  @override
  String get catalogCalendarDateDescription =>
      'تاريخ اليوم بجانب أحداثك القادمة.';

  @override
  String get catalogBatteryPercentageName => 'نسبة البطارية';

  @override
  String get catalogBatteryPercentageDescription => 'الشحن المتبقي برقم واضح.';

  @override
  String get catalogBatteryRingName => 'حلقة البطارية';

  @override
  String get catalogBatteryRingDescription => 'الشحن مرسوم كحلقة متوهجة.';

  @override
  String get catalogBatteryChargingName => 'البطارية + الشحن';

  @override
  String get catalogBatteryChargingDescription => 'مستوى الشحن مع حالة الشحن.';

  @override
  String get catalogPhotoSingleName => 'صورة واحدة';

  @override
  String get catalogPhotoSingleDescription => 'صورة مفضلة في إطار زجاجي.';

  @override
  String get catalogPhotoCollageName => 'مجمّعة صور';

  @override
  String get catalogPhotoCollageDescription => 'أربع صور في شبكة ناعمة.';

  @override
  String get catalogQuoteDailyName => 'اقتباس اليوم';

  @override
  String get catalogQuoteDailyDescription => 'جملة تشجيع جديدة كل يوم.';

  @override
  String get catalogQuoteMinimalName => 'اقتباس بسيط';

  @override
  String get catalogQuoteMinimalDescription => 'كلمات فقط، لا شيء آخر.';

  @override
  String get catalogMusicNowPlayingName => 'قيد التشغيل';

  @override
  String get catalogMusicNowPlayingDescription =>
      'تفاصيل المقطع مع أزرار التشغيل.';

  @override
  String get catalogMusicAlbumArtName => 'غلاف الألبوم';

  @override
  String get catalogMusicAlbumArtDescription => 'الغلاف في الواجهة.';

  @override
  String get catalogFitnessStepsName => 'الخطوات';

  @override
  String get catalogFitnessStepsDescription => 'خطوات اليوم نحو هدفك.';

  @override
  String get catalogFitnessActivityName => 'ملخص النشاط';

  @override
  String get catalogFitnessActivityDescription =>
      'الخطوات والمسافة ودقائق النشاط معًا.';

  @override
  String get catalogSystemStorageName => 'التخزين';

  @override
  String get catalogSystemStorageDescription => 'كم تبقّى من مساحة على جهازك.';

  @override
  String get catalogSystemDeviceInfoName => 'معلومات الجهاز';

  @override
  String get catalogSystemDeviceInfoDescription =>
      'الطراز وإصدار النظام، مقروءان على الجهاز.';

  @override
  String get catalogSystemNetworkName => 'الشبكة';

  @override
  String get catalogSystemNetworkDescription => 'نوع الاتصال والإشارة.';

  @override
  String get catalogSystemMonitorName => 'مراقب النظام';

  @override
  String get catalogSystemMonitorDescription =>
      'استخدام الذاكرة، والمعالج حيث تسمح المنصة.';

  @override
  String get catalogUtilityCountdownName => 'العد التنازلي';

  @override
  String get catalogUtilityCountdownDescription =>
      'الأيام المتبقية حتى تاريخ مهم.';

  @override
  String get catalogUtilityCompassName => 'البوصلة';

  @override
  String get catalogUtilityCompassDescription => 'قرص بوصلة زجاجي.';

  @override
  String get catalogUtilityNotesName => 'الملاحظات';

  @override
  String get catalogUtilityNotesDescription =>
      'ملاحظة قصيرة مثبّتة على شاشتك الرئيسية.';

  @override
  String get catalogUtilityShortcutName => 'اختصار';

  @override
  String get catalogUtilityShortcutDescription => 'افتح Glassform بنقرة واحدة.';

  @override
  String get glassStyleFrost => 'صقيع';

  @override
  String get glassStyleClear => 'شفاف';

  @override
  String get glassStyleSmoke => 'دخان';

  @override
  String get glassStyleMilk => 'حليبي';

  @override
  String get glassStyleAurora => 'شفق';

  @override
  String get glassStyleEmber => 'جمر';

  @override
  String get glassStyleLagoon => 'بحيرة';

  @override
  String get samplePlace => 'لشبونة';

  @override
  String get sampleEvent1 => 'مراجعة التصميم';

  @override
  String get sampleEvent2 => 'غداء مع سام';

  @override
  String get sampleEvent3 => 'يوغا';

  @override
  String get sampleEvent4 => 'نادي القراءة';

  @override
  String get sampleQuote => 'الخطوات الصغيرة، كل يوم، تصنع الطريق.';

  @override
  String get sampleDevice => 'الهاتف';

  @override
  String get sampleNote => 'سقي النباتات\nالاتصال بأمي\nإنهاء الرسم';

  @override
  String get colorWhite => 'أبيض';

  @override
  String get colorLightGray => 'رمادي فاتح';

  @override
  String get colorGray => 'رمادي';

  @override
  String get colorCharcoal => 'فحمي';

  @override
  String get colorBlack => 'أسود';

  @override
  String get colorViolet => 'بنفسجي';

  @override
  String get colorBlue => 'أزرق';

  @override
  String get colorSky => 'أزرق سماوي';

  @override
  String get colorGreen => 'أخضر';

  @override
  String get colorLime => 'ليموني';

  @override
  String get colorYellow => 'أصفر';

  @override
  String get colorOrange => 'برتقالي';

  @override
  String get colorRed => 'أحمر';

  @override
  String get colorPink => 'وردي';

  @override
  String colorSwatchLabel(String setting, String color) {
    return '$setting: $color';
  }
}
