import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../widgets/common/app_background.dart';
import '../../../widgets/glass/glass_button.dart';
import '../../../widgets/preview/preview_wallpaper.dart';
import '../../../widgets/preview/widget_preview.dart';
import '../../gallery/application/preview_config_provider.dart';
import '../application/onboarding_controller.dart';

class _OnboardingPage {
  const _OnboardingPage({
    required this.title,
    required this.body,
    required this.widgetId,
    this.icon,
  });

  final String title;
  final String body;
  final String widgetId;
  final IconData? icon;
}

/// Optional six-step introduction. Can be skipped at any point and asks
/// for no permissions.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await ref.read(onboardingCompletedProvider.notifier).complete();
    if (mounted) context.go(Routes.home);
  }

  void _next(int count) {
    if (_page >= count - 1) {
      _finish();
      return;
    }
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (reduceMotion) {
      _controller.jumpToPage(_page + 1);
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final pages = [
      _OnboardingPage(
        title: l10n.onboardingWelcomeTitle,
        body: l10n.onboardingWelcomeBody,
        widgetId: 'clock_glass_digital',
      ),
      _OnboardingPage(
        title: l10n.onboardingGlassTitle,
        body: l10n.onboardingGlassBody,
        widgetId: 'weather_current',
      ),
      _OnboardingPage(
        title: l10n.onboardingCustomizeTitle,
        body: l10n.onboardingCustomizeBody,
        widgetId: 'battery_ring',
      ),
      _OnboardingPage(
        title: l10n.onboardingInstallTitle,
        body: l10n.onboardingInstallBody,
        widgetId: 'calendar_today',
      ),
      _OnboardingPage(
        title: l10n.onboardingPrivacyTitle,
        body: l10n.onboardingPrivacyBody,
        widgetId: 'clock_analog',
        icon: Icons.shield_outlined,
      ),
      _OnboardingPage(
        title: l10n.onboardingReadyTitle,
        body: l10n.onboardingReadyBody,
        widgetId: 'quote_minimal',
      ),
    ];
    final isLast = _page == pages.length - 1;

    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: ContentWidth(
            maxWidth: 560,
            child: Column(
              children: [
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: TextButton(
                      onPressed: _finish,
                      child: Text(l10n.onboardingSkip),
                    ),
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: pages.length,
                    onPageChanged: (page) => setState(() => _page = page),
                    itemBuilder: (context, index) =>
                        _OnboardingPageView(page: pages[index]),
                  ),
                ),
                Semantics(
                  label: l10n.onboardingProgress(_page + 1, pages.length),
                  excludeSemantics: true,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (var i = 0; i < pages.length; i++)
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: i == _page ? 22 : 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary
                                .withValues(alpha: i == _page ? 1 : 0.3),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                  child: GlassButton(
                    label: isLast ? l10n.onboardingStart : l10n.onboardingNext,
                    expand: true,
                    onPressed: () => _next(pages.length),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingPageView extends ConsumerWidget {
  const _OnboardingPageView({required this.page});

  final _OnboardingPage page;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(previewConfigProvider(page.widgetId));
    final textTheme = Theme.of(context).textTheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        // With very large text, give the words the room, not the artwork.
        final largeText = MediaQuery.textScalerOf(context).scale(16) > 24;
        final art = constraints.maxHeight * (largeText ? 0.28 : 0.45);
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              SizedBox(
                height: art,
                child: AspectRatio(
                  aspectRatio: 1,
                  child: PreviewWallpaper(
                    borderRadius: BorderRadius.circular(36),
                    child: Padding(
                      padding: EdgeInsets.all(art * 0.16),
                      child: Center(
                        child: config == null
                            ? const SizedBox.shrink()
                            : WidgetPreview(
                                config: config,
                                quality: PreviewQuality.full,
                              ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              if (page.icon != null) ...[
                Icon(page.icon, color: Theme.of(context).colorScheme.primary),
                const SizedBox(height: 8),
              ],
              Semantics(
                header: true,
                child: Text(
                  page.title,
                  style: textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                page.body,
                style: textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }
}
