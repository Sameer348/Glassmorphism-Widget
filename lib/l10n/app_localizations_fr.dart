// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Glassform';

  @override
  String get navHome => 'Accueil';

  @override
  String get navExplore => 'Explorer';

  @override
  String get navFavorites => 'Favoris';

  @override
  String get navInstalled => 'Installés';

  @override
  String get navSettings => 'Réglages';

  @override
  String get loading => 'Chargement';

  @override
  String get retry => 'Réessayer';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get delete => 'Supprimer';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get discard => 'Abandonner';

  @override
  String get seeAll => 'Tout voir';

  @override
  String get goHome => 'Retour à l’accueil';

  @override
  String get learnMore => 'En savoir plus';

  @override
  String get browseWidgets => 'Parcourir les widgets';

  @override
  String get errorTitle => 'Un problème est survenu';

  @override
  String get errorStorage =>
      'Impossible de lire ou d’enregistrer vos données sur cet appareil. Veuillez réessayer.';

  @override
  String get errorConfiguration => 'Impossible d’ouvrir ce design de widget.';

  @override
  String get errorNetwork =>
      'Vous semblez être hors ligne. Tout le reste continue de fonctionner.';

  @override
  String get errorPermission =>
      'Cette fonction nécessite une autorisation. Vous pouvez la modifier dans les réglages du système.';

  @override
  String get errorGeneric => 'Veuillez réessayer.';

  @override
  String get notFoundTitle => 'Introuvable';

  @override
  String get notFoundBody => 'Cette page ou ce widget n’existe pas.';

  @override
  String get categoryClock => 'Horloge';

  @override
  String get categoryWeather => 'Météo';

  @override
  String get categoryCalendar => 'Calendrier';

  @override
  String get categoryBattery => 'Batterie';

  @override
  String get categoryPhoto => 'Photo';

  @override
  String get categoryQuote => 'Citation';

  @override
  String get categoryMusic => 'Musique';

  @override
  String get categoryFitness => 'Activité';

  @override
  String get categorySystem => 'Système';

  @override
  String get categoryUtility => 'Utilitaires';

  @override
  String get sizeSmall => 'Petit';

  @override
  String get sizeMedium => 'Moyen';

  @override
  String get sizeLarge => 'Grand';

  @override
  String get sizeLabel => 'Taille';

  @override
  String get badgePremium => 'Premium';

  @override
  String get badgeLocked => 'Verrouillé';

  @override
  String get badgeFree => 'Gratuit';

  @override
  String get requirementLocation =>
      'La météo en direct concerne une ville que vous choisissez. Seules les coordonnées publiques de cette ville sont envoyées à MET Norway ; aucune autorisation de localisation n’est utilisée.';

  @override
  String get requirementCalendar =>
      'Peut afficher vos prochains événements. L’accès au calendrier n’est demandé que si vous choisissez la vue Agenda et touchez Autoriser. Les événements sont lus sur cet appareil et ne sont jamais envoyés.';

  @override
  String get requirementPhotos =>
      'Affiche les photos que vous choisissez avec le sélecteur de photos du système. Aucune autorisation d’accès à la photothèque n’est nécessaire, et les photos restent sur cet appareil.';

  @override
  String get requirementHealth =>
      'Affiche les pas du service de santé de votre appareil. L’accès n’est demandé qu’à l’ajout de ce widget, et les données ne quittent jamais votre appareil.';

  @override
  String get requirementMediaIos =>
      'iOS ne permet pas aux widgets de lire ce que les autres apps diffusent : sur iPhone, ce widget n’affiche donc qu’un aperçu du design.';

  @override
  String get requirementMediaAndroid =>
      'Pour savoir ce qui est en lecture, l’accès aux notifications est nécessaire ; vous pouvez l’accorder ou le refuser. Rien n’est enregistré ni envoyé.';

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
  String get greetingMorning => 'Bonjour';

  @override
  String get greetingAfternoon => 'Bon après-midi';

  @override
  String get greetingEvening => 'Bonsoir';

  @override
  String get homeSubtitle => 'Créez des widgets qui ressemblent à du verre.';

  @override
  String get homeFeatured => 'À la une';

  @override
  String get homeRecent => 'Consultés récemment';

  @override
  String get homeFavorites => 'Vos favoris';

  @override
  String get homeCategories => 'Catégories';

  @override
  String get homeRecommended => 'Recommandés';

  @override
  String get premiumBannerTitle => 'Glassform Premium';

  @override
  String get premiumBannerBody =>
      'Plus de widgets, de styles de verre et de réglages. Les widgets gratuits restent gratuits.';

  @override
  String get themesTitle => 'Thèmes';

  @override
  String get themesSubtitle =>
      'Apparence, couleur d’accent et verre par défaut';

  @override
  String get searchHint => 'Rechercher des widgets';

  @override
  String get filterAll => 'Tous';

  @override
  String get filterFreeOnly => 'Gratuits uniquement';

  @override
  String get exploreEmptyTitle => 'Aucun widget trouvé';

  @override
  String get exploreEmptyBody => 'Essayez une autre recherche ou catégorie.';

  @override
  String get addFavorite => 'Ajouter aux favoris';

  @override
  String get removeFavorite => 'Retirer des favoris';

  @override
  String get customize => 'Personnaliser';

  @override
  String get unlockWithPremium => 'Débloquer avec Premium';

  @override
  String previewOf(String name) {
    return 'Aperçu de $name';
  }

  @override
  String get installTitle => 'Comment l’ajouter';

  @override
  String get installStepChoose => 'Choisissez un widget qui vous plaît.';

  @override
  String get installStepCustomize =>
      'Personnalisez les couleurs, le verre et la mise en page.';

  @override
  String get installStepSave => 'Enregistrez votre design.';

  @override
  String get installStepAddIos =>
      'Maintenez le doigt sur l’écran d’accueil, touchez Modifier, puis Ajouter un widget, et choisissez Glassform.';

  @override
  String get installStepAddAndroid =>
      'Maintenez le doigt sur l’écran d’accueil, touchez Widgets et choisissez Glassform.';

  @override
  String get installComingSoon =>
      'Les widgets d’écran d’accueil pour ce design arriveront dans une prochaine mise à jour. Les designs que vous enregistrez maintenant seront prêts.';

  @override
  String get editorAppearance => 'Apparence';

  @override
  String get editorColors => 'Couleurs';

  @override
  String get editorGlass => 'Verre';

  @override
  String get editorTypography => 'Typographie';

  @override
  String get editorLayout => 'Mise en page';

  @override
  String get editorData => 'Données';

  @override
  String get editorAdvanced => 'Avancé';

  @override
  String get glassStyles => 'Styles de verre';

  @override
  String get colorText => 'Texte';

  @override
  String get colorSecondaryText => 'Texte secondaire';

  @override
  String get colorAccent => 'Accent';

  @override
  String get colorTint => 'Teinte du verre';

  @override
  String get colorGradient => 'Couleur du dégradé';

  @override
  String get gradient => 'Dégradé';

  @override
  String get glassOpacity => 'Opacité';

  @override
  String get glassBlur => 'Flou';

  @override
  String get glassCornerRadius => 'Arrondi des coins';

  @override
  String get glassBorder => 'Bordure';

  @override
  String get glassBorderOpacity => 'Opacité de la bordure';

  @override
  String get glassBorderWidth => 'Épaisseur de la bordure';

  @override
  String get glassShadow => 'Ombre';

  @override
  String get glassShadowOpacity => 'Intensité de l’ombre';

  @override
  String get fontLabel => 'Police';

  @override
  String get fontSystem => 'Système';

  @override
  String get fontSerif => 'Serif';

  @override
  String get fontMono => 'Mono';

  @override
  String get fontWeightLabel => 'Graisse';

  @override
  String get weightLight => 'Fine';

  @override
  String get weightRegular => 'Normale';

  @override
  String get weightMedium => 'Moyenne';

  @override
  String get weightBold => 'Grasse';

  @override
  String get fontSizeLabel => 'Taille du texte';

  @override
  String get alignmentLabel => 'Alignement';

  @override
  String get alignStart => 'Début';

  @override
  String get alignCenter => 'Centre';

  @override
  String get alignEnd => 'Fin';

  @override
  String get densityLabel => 'Densité';

  @override
  String get densityCompact => 'Compacte';

  @override
  String get densityStandard => 'Standard';

  @override
  String get densityDetailed => 'Détaillée';

  @override
  String get iconStyleLabel => 'Icônes';

  @override
  String get iconOutlined => 'Contour';

  @override
  String get iconFilled => 'Pleines';

  @override
  String get iconHidden => 'Masquées';

  @override
  String get paddingLabel => 'Marge intérieure';

  @override
  String get designName => 'Nom du design';

  @override
  String get resetToDefaults => 'Rétablir les valeurs par défaut';

  @override
  String get resetToDefaultsBody =>
      'Restaurer l’apparence d’origine de ce widget ? Le nom du design est conservé.';

  @override
  String schemaInfo(int version) {
    return 'Format de configuration v$version';
  }

  @override
  String get premiumRequiredToSave =>
      'Ce widget est Premium. Vous pouvez essayer toutes les options ; l’enregistrement nécessite Premium.';

  @override
  String get designSaved => 'Design enregistré';

  @override
  String get discardTitle => 'Abandonner les modifications ?';

  @override
  String get discardBody =>
      'Vos modifications non enregistrées seront perdues.';

  @override
  String get followSystem => 'Système';

  @override
  String get timeFormat => 'Format de l’heure';

  @override
  String get time12h => '12 heures';

  @override
  String get time24h => '24 heures';

  @override
  String get showSeconds => 'Afficher les secondes';

  @override
  String get showDate => 'Afficher la date';

  @override
  String get temperatureUnit => 'Unité de température';

  @override
  String get celsius => 'Celsius';

  @override
  String get fahrenheit => 'Fahrenheit';

  @override
  String get showCondition => 'Afficher le temps';

  @override
  String get showHighLow => 'Afficher max. et min.';

  @override
  String get showForecast => 'Afficher les prévisions';

  @override
  String get calendarView => 'Vue';

  @override
  String get calendarToday => 'Aujourd’hui';

  @override
  String get calendarMonth => 'Mois';

  @override
  String get calendarAgenda => 'Agenda';

  @override
  String get maxEvents => 'Événements affichés';

  @override
  String get weekStartsMonday => 'La semaine commence le lundi';

  @override
  String get batteryDisplay => 'Affichage';

  @override
  String get batteryText => 'Nombre';

  @override
  String get batteryRing => 'Anneau';

  @override
  String get showChargingStatus => 'Afficher l’état de charge';

  @override
  String get photoLayout => 'Mise en page';

  @override
  String get photoSingle => 'Une photo';

  @override
  String get photoCollage => 'Collage';

  @override
  String get showAuthor => 'Afficher l’auteur';

  @override
  String get rotateDaily => 'Une nouvelle citation chaque jour';

  @override
  String get showArtwork => 'Afficher la pochette';

  @override
  String get showControls => 'Afficher les commandes';

  @override
  String get dailyGoal => 'Objectif de pas quotidien';

  @override
  String get showProgress => 'Afficher la progression';

  @override
  String get showLabels => 'Afficher les libellés';

  @override
  String get countdownTitle => 'Titre';

  @override
  String get countdownDate => 'Date';

  @override
  String get showDegrees => 'Afficher les degrés';

  @override
  String get noteText => 'Note';

  @override
  String get shortcutLabel => 'Libellé';

  @override
  String get favoritesEmptyTitle => 'Aucun favori pour l’instant';

  @override
  String get favoritesEmptyBody =>
      'Touchez le cœur d’un widget pour le garder ici.';

  @override
  String get installedSubtitle =>
      'Vos designs de widgets enregistrés, stockés sur cet appareil.';

  @override
  String get installedEmptyTitle => 'Aucun design enregistré';

  @override
  String get installedEmptyBody =>
      'Personnalisez un widget et enregistrez-le pour le voir ici.';

  @override
  String lastEdited(String date) {
    return 'Modifié le $date';
  }

  @override
  String get deleteDesign => 'Supprimer le design';

  @override
  String deleteDesignBody(String name) {
    return 'Supprimer « $name » ? Cette action est irréversible.';
  }

  @override
  String unreadableDesigns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count designs enregistrés ont été créés avec une version plus récente de Glassform et ne peuvent pas être ouverts ici. Ils sont conservés en toute sécurité.',
      one: '1 design enregistré a été créé avec une version plus récente de Glassform et ne peut pas être ouvert ici. Il est conservé en toute sécurité.',
    );
    return '$_temp0';
  }

  @override
  String get appearanceMode => 'Apparence';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get accentColor => 'Couleur d’accent';

  @override
  String accentNamed(String palette) {
    String _temp0 = intl.Intl.selectLogic(palette, {
      'purple': 'Violet',
      'blue': 'Bleu',
      'pink': 'Rose',
      'green': 'Vert',
      'orange': 'Orange',
      'red': 'Rouge',
      'neutral': 'Neutre',
      'other': 'Accent',
    });
    return '$_temp0';
  }

  @override
  String get defaultGlassStyle => 'Style de verre par défaut';

  @override
  String get defaultGlassStyleBody =>
      'Les nouveaux designs commencent avec ce style. Vous pouvez le modifier pour chaque widget dans l’éditeur.';

  @override
  String get premiumTitle => 'Premium';

  @override
  String get premiumHeadline => 'À votre image';

  @override
  String get premiumActive => 'Premium est actif';

  @override
  String get premiumFreeForever =>
      'Tous les widgets gratuits restent gratuits. Premium en ajoute d’autres.';

  @override
  String get premiumBenefitWidgets =>
      'Widgets Premium comme Horloge mondiale, Prévisions et Collage photo';

  @override
  String get premiumBenefitStyles =>
      'Styles de verre en plus : Aurore, Braise et Lagon';

  @override
  String get premiumBenefitCustomization =>
      'Enregistrez des designs Premium avec toutes les personnalisations';

  @override
  String get premiumBenefitSupport =>
      'Soutenez une app sans publicité ni pistage';

  @override
  String premiumBuy(String price) {
    return 'Débloquer Premium · $price';
  }

  @override
  String get premiumOneTime => 'Achat unique. Sans abonnement.';

  @override
  String get premiumUnavailable =>
      'La boutique n’est pas disponible pour le moment. Vérifiez votre connexion et réessayez.';

  @override
  String get premiumRetry => 'Réessayer';

  @override
  String get premiumPending =>
      'Votre achat est en attente. Premium sera débloqué dès que la boutique l’aura confirmé.';

  @override
  String get premiumPurchaseFailed =>
      'L’achat n’a pas abouti. Vous n’avez pas été débité.';

  @override
  String get premiumUnlocked => 'Premium débloqué';

  @override
  String get restorePurchases => 'Restaurer les achats';

  @override
  String get nothingToRestore => 'Aucun achat à restaurer';

  @override
  String get premiumNoAds =>
      'Glassform n’a pas de publicité, ni maintenant ni plus tard.';

  @override
  String get settingsGeneral => 'Général';

  @override
  String get settingsPrivacy => 'Confidentialité et données';

  @override
  String get settingsAbout => 'À propos';

  @override
  String get showIntroduction => 'Revoir l’introduction';

  @override
  String get privacyTitle => 'Confidentialité';

  @override
  String get privacySubtitle => 'Sans publicité, sans pistage, sans compte';

  @override
  String get resetData => 'Réinitialiser les données';

  @override
  String get resetDataSubtitle =>
      'Effacer de cet appareil les designs enregistrés, les favoris et les réglages.';

  @override
  String get resetDataBody =>
      'Cela efface de cet appareil tous les designs enregistrés, les favoris, les widgets consultés récemment, les réglages et le journal de diagnostic. Cette action est irréversible.';

  @override
  String get aboutTitle => 'À propos';

  @override
  String get licensesTitle => 'Licences open source';

  @override
  String get aboutTagline => 'Des widgets effet verre, conçus par vous.';

  @override
  String get aboutBody =>
      'Glassform vous permet de créer des widgets translucides avec vos propres couleurs, votre verre et votre typographie. L’app fonctionne hors ligne, ne nécessite aucun compte et ne contient ni publicité ni pistage.';

  @override
  String get privacyIntro =>
      'Glassform est conçu pour fonctionner entièrement sur votre appareil. Voici exactement ce que fait cette version.';

  @override
  String get privacyNoAdsTitle => 'Pas de publicité';

  @override
  String get privacyNoAdsBody =>
      'L’app ne contient aucune publicité ni aucun SDK publicitaire.';

  @override
  String get privacyNoTrackingTitle => 'Ni statistiques ni pistage';

  @override
  String get privacyNoTrackingBody =>
      'Aucune statistique, télémétrie, aucun rapport de plantage, identifiant publicitaire ou pistage d’aucune sorte. En cas de problème, l’erreur est notée dans un petit journal sur cet appareil, que vous pouvez consulter, copier ou effacer dans Réglages → Diagnostic. Glassform ne l’envoie jamais nulle part.';

  @override
  String get privacyNoAccountTitle => 'Pas de compte';

  @override
  String get privacyNoAccountBody =>
      'Vous n’avez jamais besoin de vous inscrire ni de vous connecter.';

  @override
  String get privacyLocalTitle => 'Stocké sur votre appareil';

  @override
  String get privacyLocalBody =>
      'Les designs de widgets, les favoris, les widgets consultés récemment et les réglages d’apparence sont stockés uniquement sur cet appareil. La sauvegarde système de votre téléphone peut les inclure si vous l’avez activée.';

  @override
  String get privacyNetworkTitle => 'La météo est le seul usage du réseau';

  @override
  String get privacyNetworkBody =>
      'Les widgets météo récupèrent les prévisions de MET Norway (api.met.no) pour la ville que vous choisissez. Seules les coordonnées de cette ville, arrondies à environ 1 km, et le nom de l’app sont envoyés, au plus une fois par heure environ, sans rien qui vous identifie. Tout le reste fonctionne hors ligne.';

  @override
  String get privacyPermissionsTitle =>
      'Des autorisations seulement si nécessaire';

  @override
  String get privacyPermissionsBody =>
      'Glassform ne demande l’accès au calendrier que si vous choisissez d’afficher des événements, et ne demande rien d’autre. Les photos sont choisies avec le sélecteur du système, qui ne nécessite aucune autorisation, et la météo utilise une ville que vous choisissez plutôt que votre position. Si vous refusez, le reste de l’app continue de fonctionner.';

  @override
  String get privacyPurchasesTitle => 'Achats';

  @override
  String get privacyPurchasesBody =>
      'Premium s’achète via l’App Store ou Google Play, selon leurs propres conditions de confidentialité. Glassform ne voit jamais vos informations de paiement ni votre compte de la boutique. L’app sait seulement si vous possédez Premium et s’en souvient sur cet appareil. Glassform n’interroge la boutique sur les prix ou les achats que lorsque vous ouvrez la page Premium, achetez ou restaurez. Sur iPhone, le service App Store du système démarre avec l’app, comme pour toute app proposant des achats intégrés.';

  @override
  String get privacyManageData => 'Gérer vos données';

  @override
  String get diagnosticsTitle => 'Diagnostic';

  @override
  String get diagnosticsSubtitle => 'Erreurs notées sur cet appareil';

  @override
  String get diagnosticsIntro =>
      'En cas de problème, Glassform note l’erreur ici pour que vous puissiez la signaler au développeur si vous le souhaitez. Le journal reste sur cet appareil et n’est jamais envoyé automatiquement. Il ne contient aucun contenu personnel : les textes que vous avez écrits, les lieux, les événements et les noms de fichiers sont supprimés. Il conserve les 50 dernières entrées pendant 30 jours au maximum.';

  @override
  String get diagnosticsEmpty => 'Aucune erreur enregistrée';

  @override
  String get diagnosticsCopy => 'Copier le rapport';

  @override
  String get diagnosticsCopied => 'Rapport copié. Collez-le où vous voulez.';

  @override
  String get diagnosticsClear => 'Effacer le journal';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingStart => 'Commencer';

  @override
  String onboardingProgress(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String get onboardingWelcomeTitle => 'Bienvenue dans Glassform';

  @override
  String get onboardingWelcomeBody =>
      'De beaux widgets translucides pour votre écran d’accueil.';

  @override
  String get onboardingGlassTitle => 'Fait de verre';

  @override
  String get onboardingGlassBody =>
      'Un flou doux, des teintes délicates et des bordures fines qui laissent briller votre fond d’écran.';

  @override
  String get onboardingCustomizeTitle => 'À votre image';

  @override
  String get onboardingCustomizeBody =>
      'Réglez couleurs, opacité, flou, polices et mise en page, avec un aperçu en direct.';

  @override
  String get onboardingInstallTitle => 'Ajoutez-le à l’écran d’accueil';

  @override
  String get onboardingInstallBody =>
      'Enregistrez un design, puis ajoutez-le depuis le sélecteur de widgets de votre écran d’accueil, comme d’habitude sur votre téléphone.';

  @override
  String get onboardingPrivacyTitle => 'Confidentiel par conception';

  @override
  String get onboardingPrivacyBody =>
      'Sans publicité, sans pistage, sans compte. Vos designs restent sur cet appareil, et les autorisations ne sont demandées que lorsqu’un widget en a besoin.';

  @override
  String get onboardingReadyTitle => 'Prêt quand vous l’êtes';

  @override
  String get onboardingReadyBody => 'Explorez la galerie et commencez à créer.';

  @override
  String get previewLocalTime => 'Local';

  @override
  String get weatherSunny => 'Ensoleillé';

  @override
  String get weatherPartlyCloudy => 'Partiellement nuageux';

  @override
  String get weatherCloudy => 'Nuageux';

  @override
  String get weatherRain => 'Pluie';

  @override
  String get weatherSnow => 'Neige';

  @override
  String get weatherStorm => 'Orage';

  @override
  String previewHighLow(String high, String low) {
    return 'Max $high  Min $low';
  }

  @override
  String get previewSunrise => 'Lever du soleil';

  @override
  String get previewSunset => 'Coucher du soleil';

  @override
  String get previewUpNext => 'À venir';

  @override
  String get previewCharging => 'En charge';

  @override
  String get previewOnBattery => 'Sur batterie';

  @override
  String previewStepsGoal(int goal) {
    return 'sur $goal pas';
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
  String get previewActive => 'Actif';

  @override
  String get previewStorage => 'Stockage';

  @override
  String previewGbFree(int gb) {
    return '$gb Go libres';
  }

  @override
  String previewGbUsedOf(int used, int total) {
    return '$used sur $total Go';
  }

  @override
  String get previewConnected => 'Connecté';

  @override
  String get previewSystem => 'Système';

  @override
  String get previewMemory => 'Mémoire';

  @override
  String get previewCpu => 'Processeur';

  @override
  String get previewCountdownDefault => 'Nouvel An';

  @override
  String previewDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'jours restants',
      one: 'jour restant',
    );
    return '$_temp0';
  }

  @override
  String get previewNote => 'Note';

  @override
  String get installAvailableAndroid =>
      'Ce widget est disponible. Après l’enregistrement, touchez Ajouter à l’écran d’accueil, ou cherchez Glassform dans le sélecteur de widgets de votre lanceur et choisissez votre design.';

  @override
  String get addToHomeScreen => 'Ajouter à l’écran d’accueil';

  @override
  String get addToHomeScreenFallback =>
      'Maintenez le doigt sur l’écran d’accueil, touchez Widgets et choisissez Glassform. Vous pourrez choisir ce design en l’ajoutant.';

  @override
  String onHomeScreen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sur votre écran d’accueil ($count)',
      one: 'Sur votre écran d’accueil',
    );
    return '$_temp0';
  }

  @override
  String deleteDesignPlacedBody(String name) {
    return 'Supprimer « $name » ? Il se trouve sur votre écran d’accueil ; ce widget reprendra l’apparence par défaut. Cette action est irréversible.';
  }

  @override
  String get installAvailableIos =>
      'Ce widget est disponible. Après l’enregistrement, ajoutez un widget Glassform depuis l’écran d’accueil, maintenez le doigt dessus, touchez Modifier le widget et choisissez votre design.';

  @override
  String get addToHomeScreenIos =>
      'Maintenez le doigt sur l’écran d’accueil, touchez Modifier, puis Ajouter un widget, et choisissez Glassform. Maintenez ensuite le doigt sur le widget, touchez Modifier le widget et choisissez ce design.';

  @override
  String get showSecondsIosNote =>
      'Affichées dans l’aperçu de l’app. Les widgets de l’écran d’accueil de l’iPhone ne peuvent pas afficher les secondes.';

  @override
  String get weatherPlace => 'Lieu';

  @override
  String get weatherChoosePlace => 'Choisir un lieu';

  @override
  String get weatherPlaceNote =>
      'La météo en direct concerne la ville que vous choisissez. Seules les coordonnées publiques de cette ville sont envoyées à MET Norway, le service météo, au plus une fois par heure environ. Aucune autorisation de localisation n’est utilisée.';

  @override
  String get weatherAttribution => 'Données météo de MET Norway (CC BY 4.0).';

  @override
  String get searchCities => 'Rechercher une ville';

  @override
  String get noCitiesFound => 'Aucune ville correspondante';

  @override
  String get aboutWeatherCredit =>
      'Données météo de MET Norway, sous licence CC BY 4.0.';

  @override
  String get photosLabel => 'Photos';

  @override
  String get choosePhotos => 'Choisir des photos';

  @override
  String changePhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Changer les $count photos',
      one: 'Changer la photo',
    );
    return '$_temp0';
  }

  @override
  String get photoPrivacyNote =>
      'Utilise le sélecteur de photos du système : Glassform ne reçoit que les photos que vous choisissez, sans accès à votre photothèque. Les copies restent sur cet appareil pour le widget.';

  @override
  String get photoUnavailable =>
      'Les widgets photo ne sont pas encore disponibles sur cet appareil.';

  @override
  String get calendarAccessTitle => 'Accès au calendrier';

  @override
  String get calendarAccessExplain =>
      'Pour afficher vos prochains événements, le widget lit vos calendriers sur cet appareil. Glassform n’enregistre jamais le détail des événements et ne l’envoie nulle part. Vous pouvez désactiver cet accès à tout moment dans les réglages du système.';

  @override
  String get calendarAccessGranted =>
      'Autorisé. Vos prochains événements s’affichent dans le widget.';

  @override
  String get calendarAccessDenied =>
      'Non autorisé. Le widget affiche seulement la date. Vous pouvez autoriser l’accès dans les réglages du système.';

  @override
  String get calendarAccessNeeded =>
      'Nécessaire uniquement pour afficher les événements. Les vues Aujourd’hui et Mois fonctionnent sans.';

  @override
  String get calendarAccessUnavailable =>
      'Les événements du calendrier ne sont pas encore disponibles sur cet appareil.';

  @override
  String get allowCalendarAccess => 'Autoriser l’accès au calendrier';

  @override
  String get notNow => 'Plus tard';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get placedTitle => 'Sur votre écran d’accueil';

  @override
  String get placedIosNote =>
      'Pour changer le design d’un widget, maintenez le doigt dessus sur l’écran d’accueil et touchez Modifier le widget.';

  @override
  String get savedDesignsTitle => 'Designs enregistrés';

  @override
  String get defaultLook => 'Apparence par défaut';

  @override
  String get changeDesign => 'Changer';

  @override
  String chooseDesignFor(String kind) {
    return 'Design pour $kind';
  }

  @override
  String get kindClock => 'Horloge en verre';

  @override
  String get kindDateTime => 'Date et heure en verre';

  @override
  String get kindBattery => 'Batterie en verre';

  @override
  String get kindWeather => 'Météo en verre';

  @override
  String get kindCalendar => 'Calendrier en verre';

  @override
  String get kindPhoto => 'Photo en verre';

  @override
  String get catalogClockMinimalDigitalName => 'Numérique minimal';

  @override
  String get catalogClockMinimalDigitalDescription =>
      'Un affichage de l’heure discret, au trait fin.';

  @override
  String get catalogClockLargeDigitalName => 'Numérique grand format';

  @override
  String get catalogClockLargeDigitalDescription =>
      'De grandes heures et minutes, lisibles de l’autre bout de la pièce.';

  @override
  String get catalogClockGlassDigitalName => 'Numérique en verre';

  @override
  String get catalogClockGlassDigitalDescription =>
      'L’heure sur un panneau dépoli en dégradé.';

  @override
  String get catalogClockElegantName => 'Horloge élégante';

  @override
  String get catalogClockElegantDescription =>
      'Une heure à empattements avec une ligne de date raffinée.';

  @override
  String get catalogClockAnalogName => 'Analogique';

  @override
  String get catalogClockAnalogDescription =>
      'Un cadran épuré aux aiguilles fines.';

  @override
  String get catalogClockDateTimeName => 'Date + heure';

  @override
  String get catalogClockDateTimeDescription =>
      'La date du jour au-dessus de l’heure actuelle.';

  @override
  String get catalogClockWorldName => 'Horloge mondiale';

  @override
  String get catalogClockWorldDescription =>
      'Votre heure à côté des villes qui comptent pour vous.';

  @override
  String get catalogWeatherCurrentName => 'Météo actuelle';

  @override
  String get catalogWeatherCurrentDescription =>
      'Le temps et la température en un coup d’œil.';

  @override
  String get catalogWeatherTemperatureName => 'Météo + température';

  @override
  String get catalogWeatherTemperatureDescription =>
      'Une grande température avec le max. et le min. du jour.';

  @override
  String get catalogWeatherForecastName => 'Prévisions';

  @override
  String get catalogWeatherForecastDescription =>
      'Les cinq prochains jours sur une ligne.';

  @override
  String get catalogWeatherMinimalName => 'Météo minimale';

  @override
  String get catalogWeatherMinimalDescription =>
      'Juste une icône et un nombre.';

  @override
  String get catalogWeatherSunName => 'Lever et coucher du soleil';

  @override
  String get catalogWeatherSunDescription =>
      'Quand la journée commence et se termine.';

  @override
  String get catalogCalendarTodayName => 'Aujourd’hui';

  @override
  String get catalogCalendarTodayDescription =>
      'Le jour et la date, joliment mis en page.';

  @override
  String get catalogCalendarMonthName => 'Mois';

  @override
  String get catalogCalendarMonthDescription =>
      'Le mois entier, avec aujourd’hui mis en évidence.';

  @override
  String get catalogCalendarUpcomingName => 'Événements à venir';

  @override
  String get catalogCalendarUpcomingDescription =>
      'Vos prochains événements, depuis vos calendriers.';

  @override
  String get catalogCalendarDateName => 'Calendrier + date';

  @override
  String get catalogCalendarDateDescription =>
      'La date du jour à côté de vos prochains événements.';

  @override
  String get catalogBatteryPercentageName => 'Pourcentage de batterie';

  @override
  String get catalogBatteryPercentageDescription =>
      'La charge restante en un nombre net.';

  @override
  String get catalogBatteryRingName => 'Anneau de batterie';

  @override
  String get catalogBatteryRingDescription =>
      'La charge dessinée comme un anneau lumineux.';

  @override
  String get catalogBatteryChargingName => 'Batterie + charge';

  @override
  String get catalogBatteryChargingDescription =>
      'Niveau de charge avec l’état de charge.';

  @override
  String get catalogPhotoSingleName => 'Photo unique';

  @override
  String get catalogPhotoSingleDescription =>
      'Une photo préférée encadrée de verre.';

  @override
  String get catalogPhotoCollageName => 'Collage photo';

  @override
  String get catalogPhotoCollageDescription =>
      'Quatre photos dans une grille douce.';

  @override
  String get catalogQuoteDailyName => 'Citation du jour';

  @override
  String get catalogQuoteDailyDescription =>
      'Une nouvelle phrase d’encouragement chaque jour.';

  @override
  String get catalogQuoteMinimalName => 'Citation minimale';

  @override
  String get catalogQuoteMinimalDescription => 'Des mots, rien d’autre.';

  @override
  String get catalogMusicNowPlayingName => 'En cours de lecture';

  @override
  String get catalogMusicNowPlayingDescription =>
      'Les détails du morceau avec les commandes de lecture.';

  @override
  String get catalogMusicAlbumArtName => 'Pochette d’album';

  @override
  String get catalogMusicAlbumArtDescription => 'La pochette au premier plan.';

  @override
  String get catalogFitnessStepsName => 'Pas';

  @override
  String get catalogFitnessStepsDescription =>
      'Vos pas du jour vers votre objectif.';

  @override
  String get catalogFitnessActivityName => 'Résumé d’activité';

  @override
  String get catalogFitnessActivityDescription =>
      'Pas, distance et minutes actives réunis.';

  @override
  String get catalogSystemStorageName => 'Stockage';

  @override
  String get catalogSystemStorageDescription =>
      'L’espace restant sur votre appareil.';

  @override
  String get catalogSystemDeviceInfoName => 'Infos de l’appareil';

  @override
  String get catalogSystemDeviceInfoDescription =>
      'Modèle et version du système, lus sur l’appareil.';

  @override
  String get catalogSystemNetworkName => 'Réseau';

  @override
  String get catalogSystemNetworkDescription => 'Type de connexion et signal.';

  @override
  String get catalogSystemMonitorName => 'Moniteur système';

  @override
  String get catalogSystemMonitorDescription =>
      'Utilisation de la mémoire et du processeur, si la plateforme le permet.';

  @override
  String get catalogUtilityCountdownName => 'Compte à rebours';

  @override
  String get catalogUtilityCountdownDescription =>
      'Les jours restants avant une date importante.';

  @override
  String get catalogUtilityCompassName => 'Boussole';

  @override
  String get catalogUtilityCompassDescription =>
      'Un cadran de boussole en verre.';

  @override
  String get catalogUtilityNotesName => 'Notes';

  @override
  String get catalogUtilityNotesDescription =>
      'Une courte note épinglée sur votre écran d’accueil.';

  @override
  String get catalogUtilityShortcutName => 'Raccourci';

  @override
  String get catalogUtilityShortcutDescription =>
      'Ouvrez Glassform d’un toucher.';

  @override
  String get glassStyleFrost => 'Givre';

  @override
  String get glassStyleClear => 'Transparent';

  @override
  String get glassStyleSmoke => 'Fumée';

  @override
  String get glassStyleMilk => 'Lait';

  @override
  String get glassStyleAurora => 'Aurore';

  @override
  String get glassStyleEmber => 'Braise';

  @override
  String get glassStyleLagoon => 'Lagon';

  @override
  String get samplePlace => 'Lisbonne';

  @override
  String get sampleEvent1 => 'Revue de design';

  @override
  String get sampleEvent2 => 'Déjeuner avec Sam';

  @override
  String get sampleEvent3 => 'Yoga';

  @override
  String get sampleEvent4 => 'Club de lecture';

  @override
  String get sampleQuote =>
      'De petits pas, faits chaque jour, deviennent le chemin.';

  @override
  String get sampleDevice => 'Téléphone';

  @override
  String get sampleNote =>
      'Arroser les plantes\nAppeler maman\nFinir le croquis';

  @override
  String get colorWhite => 'Blanc';

  @override
  String get colorLightGray => 'Gris clair';

  @override
  String get colorGray => 'Gris';

  @override
  String get colorCharcoal => 'Anthracite';

  @override
  String get colorBlack => 'Noir';

  @override
  String get colorViolet => 'Violet';

  @override
  String get colorBlue => 'Bleu';

  @override
  String get colorSky => 'Bleu ciel';

  @override
  String get colorGreen => 'Vert';

  @override
  String get colorLime => 'Citron vert';

  @override
  String get colorYellow => 'Jaune';

  @override
  String get colorOrange => 'Orange';

  @override
  String get colorRed => 'Rouge';

  @override
  String get colorPink => 'Rose';

  @override
  String colorSwatchLabel(String setting, String color) {
    return '$setting : $color';
  }
}
