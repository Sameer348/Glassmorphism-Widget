import 'package:flutter/material.dart';

/// Honors the system "Reduce Motion" (iOS) / "Remove animations" (Android)
/// setting: page transitions become a short cross-fade instead of a slide,
/// as iOS itself does. Placed above the Navigator (in `MaterialApp.builder`)
/// so every route picks it up.
///
/// Trade-off: the iOS edge swipe-back gesture comes with the sliding
/// transition, so it isn't available while Reduce Motion is on. Every
/// pushed screen has a visible Back button.
class ReducedMotion extends StatelessWidget {
  const ReducedMotion({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!MediaQuery.disableAnimationsOf(context)) return child;
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(
        pageTransitionsTheme: PageTransitionsTheme(
          builders: {
            for (final platform in TargetPlatform.values)
              platform: const FadePageTransitionsBuilder(),
          },
        ),
      ),
      child: child,
    );
  }
}

/// Cross-fades between pages without moving them.
class FadePageTransitionsBuilder extends PageTransitionsBuilder {
  const FadePageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => FadeTransition(opacity: animation, child: child);
}
