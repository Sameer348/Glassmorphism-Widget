import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/core/extensions/catalog_l10n.dart';
import 'package:glassform/data/theme_catalog.dart';
import 'package:glassform/data/widget_catalog.dart';
import 'package:glassform/features/favorites/presentation/favorites_screen.dart';
import 'package:glassform/features/gallery/presentation/explore_screen.dart';
import 'package:glassform/features/home/presentation/home_screen.dart';
import 'package:glassform/features/installed_widgets/presentation/installed_screen.dart';
import 'package:glassform/features/onboarding/presentation/onboarding_screen.dart';
import 'package:glassform/features/premium/presentation/premium_screen.dart';
import 'package:glassform/features/settings/presentation/about_screen.dart';
import 'package:glassform/features/settings/presentation/diagnostics_screen.dart';
import 'package:glassform/features/settings/presentation/privacy_screen.dart';
import 'package:glassform/features/settings/presentation/settings_screen.dart';
import 'package:glassform/features/themes/presentation/themes_screen.dart';
import 'package:glassform/features/widget_details/presentation/widget_details_screen.dart';
import 'package:glassform/l10n/app_localizations.dart';
import 'package:glassform/models/widget_config_factory.dart';
import 'package:glassform/models/widget_style.dart';
import 'package:glassform/widgets/common/widget_preview_card.dart';
import 'package:glassform/widgets/preview/widget_preview.dart';

import '../helpers/surface.dart';
import '../helpers/test_harness.dart';

const _locales = AppLocalizations.supportedLocales;

void main() {
  test('ships English, Spanish, German, French and Arabic', () {
    expect(_locales.map((l) => l.languageCode).toSet(), {
      'en',
      'es',
      'de',
      'fr',
      'ar',
    });
  });

  for (final locale in _locales) {
    test('catalog and glass styles are translated ($locale)', () {
      final l10n = lookupAppLocalizations(locale);
      for (final definition in WidgetCatalog.all) {
        expect(
          definition.localizedNameOrNull(l10n),
          isNotNull,
          reason:
              '${definition.id} has no name key: add it to the ARB '
              'files and catalog_l10n.dart',
        );
        expect(definition.localizedDescriptionOrNull(l10n), isNotEmpty);
      }
      for (final preset in ThemeCatalog.presets) {
        expect(preset.localizedNameOrNull(l10n), isNotEmpty, reason: preset.id);
      }
      expect(l10n.widgetCount(3), contains('3'));
    });
  }

  // German is the longest language and Arabic is right-to-left: every
  // preview must still fit, at a large text size.
  for (final locale in const [Locale('de'), Locale('ar')]) {
    testWidgets('catalog previews fit ($locale)', (tester) async {
      for (final definition in WidgetCatalog.all) {
        for (final size in definition.supportedSizes) {
          for (final density in LayoutStyle.values) {
            final config = definition
                .createConfig(id: 't', now: kTestNow, size: size)
                .copyWith
                .layout(style: density)
                .copyWith
                .typography(scale: 1.4);
            await tester.pumpWidget(
              testApp(
                Center(
                  child: SizedBox(
                    width: 360,
                    child: WidgetPreview(
                      config: config,
                      quality: PreviewQuality.full,
                    ),
                  ),
                ),
                locale: locale,
              ),
            );
            expect(
              tester.takeException(),
              isNull,
              reason: '${definition.id} $size $density',
            );
          }
        }
      }
    });
  }

  final screens = <String, Widget Function()>{
    'home': () => const HomeScreen(),
    'explore': () => const ExploreScreen(),
    'favorites': () => const FavoritesScreen(),
    'installed': () => const InstalledScreen(),
    'settings': () => const SettingsScreen(),
    'themes': () => const ThemesScreen(),
    'premium': () => const PremiumScreen(),
    'privacy': () => const PrivacyScreen(),
    'about': () => const AboutScreen(),
    'diagnostics': () => const DiagnosticsScreen(),
    'onboarding': () => const OnboardingScreen(),
    'details': () => const WidgetDetailsScreen(widgetId: 'weather_forecast'),
  };
  for (final locale in _locales) {
    testWidgets('screens fit a small phone ($locale)', (tester) async {
      setSurface(tester, kSmallPhone);
      final harness = await TestHarness.create();
      for (final MapEntry(key: name, value: build) in screens.entries) {
        harness.locale = locale;
        await tester.pumpWidget(
          testApp(build(), overrides: harness.overrides, locale: locale),
        );
        await tester.pump(const Duration(milliseconds: 500));
        expect(tester.takeException(), isNull, reason: '$name in $locale');
      }
      // The screens really rendered in this language.
      await tester.pumpWidget(
        testApp(
          const SettingsScreen(),
          overrides: harness.overrides,
          locale: locale,
        ),
      );
      final l10n = lookupAppLocalizations(locale);
      expect(find.text(l10n.navSettings), findsOneWidget);
      expect(find.text(l10n.privacyTitle), findsOneWidget);
    });
  }

  testWidgets('Arabic lays out right to left', (tester) async {
    setSurface(tester, kPhone);
    final harness = await TestHarness.create();
    harness.locale = const Locale('ar');
    await tester.pumpWidget(
      testApp(
        Center(
          child: SizedBox(
            width: 200,
            child: WidgetPreviewCard(
              definition: WidgetCatalog.all.first,
              onTap: () {},
            ),
          ),
        ),
        overrides: harness.overrides,
        locale: const Locale('ar'),
      ),
    );
    await tester.pump();
    final card = tester.getRect(find.byType(WidgetPreviewCard));
    final heart = tester.getCenter(find.byIcon(Icons.favorite_border_rounded));
    expect(
      Directionality.of(tester.element(find.byType(WidgetPreviewCard))),
      TextDirection.rtl,
    );
    // The favorite button sits at the end corner, which is the left in RTL.
    expect(heart.dx, lessThan(card.center.dx));
    // Localized catalog text is shown.
    expect(find.text('رقمية بسيطة'), findsOneWidget);
  });
}
