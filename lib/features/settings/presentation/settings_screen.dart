import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../widgets/common/app_background.dart';
import '../../../widgets/common/section_header.dart';
import '../../../widgets/glass/glass_card.dart';
import 'reset_data_action.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return LayoutBuilder(
      builder: (context, constraints) {
        final padding = Breakpoints.pagePadding(constraints.maxWidth);
        return ContentWidth(
          maxWidth: 720,
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              padding,
              MediaQuery.paddingOf(context).top + 16,
              padding,
              MediaQuery.paddingOf(context).bottom + 24,
            ),
            children: [
              Semantics(
                header: true,
                child: Text(
                  l10n.navSettings,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
              SectionHeader(title: l10n.settingsGeneral),
              _Group(
                children: [
                  _Tile(
                    icon: Icons.palette_outlined,
                    title: l10n.themesTitle,
                    subtitle: l10n.themesSubtitle,
                    onTap: () => context.push(Routes.themes),
                  ),
                  _Tile(
                    icon: Icons.auto_awesome_outlined,
                    title: l10n.premiumTitle,
                    onTap: () => context.push(Routes.premium),
                  ),
                  _Tile(
                    icon: Icons.slideshow_outlined,
                    title: l10n.showIntroduction,
                    onTap: () => context.push(Routes.onboarding),
                  ),
                ],
              ),
              SectionHeader(title: l10n.settingsPrivacy),
              _Group(
                children: [
                  _Tile(
                    icon: Icons.shield_outlined,
                    title: l10n.privacyTitle,
                    subtitle: l10n.privacySubtitle,
                    onTap: () => context.go(Routes.privacy),
                  ),
                  _Tile(
                    icon: Icons.monitor_heart_outlined,
                    title: l10n.diagnosticsTitle,
                    subtitle: l10n.diagnosticsSubtitle,
                    onTap: () => context.go(Routes.diagnostics),
                  ),
                  _Tile(
                    icon: Icons.delete_sweep_outlined,
                    title: l10n.resetData,
                    subtitle: l10n.resetDataSubtitle,
                    onTap: () => confirmAndResetData(context, ref),
                  ),
                ],
              ),
              SectionHeader(title: l10n.settingsAbout),
              _Group(
                children: [
                  _Tile(
                    icon: Icons.info_outline_rounded,
                    title: l10n.aboutTitle,
                    onTap: () => context.go(Routes.about),
                  ),
                  _Tile(
                    icon: Icons.description_outlined,
                    title: l10n.licensesTitle,
                    onTap: () => context.go(Routes.licenses),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => GlassCard(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Column(children: children),
  );
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: Icon(icon),
    title: Text(title),
    subtitle: subtitle == null ? null : Text(subtitle!),
    trailing: const Icon(Icons.chevron_right_rounded),
    onTap: onTap,
  );
}
