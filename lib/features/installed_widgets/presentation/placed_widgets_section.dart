import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../l10n/app_localizations.dart';
import '../../../models/widget_config.dart';
import '../../../repositories/native_widget_repository.dart';
import '../../../widgets/common/section_header.dart';
import '../../../widgets/glass/glass_card.dart';
import '../application/native_widgets_controller.dart';
import '../application/saved_configs_controller.dart';

extension NativeWidgetKindLabel on NativeWidgetKind {
  String label(AppLocalizations l10n) => switch (this) {
    NativeWidgetKind.digitalClock => l10n.kindClock,
    NativeWidgetKind.dateClock => l10n.kindDateTime,
    NativeWidgetKind.battery => l10n.kindBattery,
    NativeWidgetKind.weather => l10n.kindWeather,
    NativeWidgetKind.calendar => l10n.kindCalendar,
    NativeWidgetKind.photo => l10n.kindPhoto,
  };

  IconData get icon => switch (this) {
    NativeWidgetKind.digitalClock => Icons.schedule_rounded,
    NativeWidgetKind.dateClock => Icons.today_rounded,
    NativeWidgetKind.battery => Icons.battery_5_bar_rounded,
    NativeWidgetKind.weather => Icons.wb_sunny_outlined,
    NativeWidgetKind.calendar => Icons.calendar_month_rounded,
    NativeWidgetKind.photo => Icons.photo_outlined,
  };
}

/// Widgets currently on the Home Screen and which design each shows.
/// Android can switch designs from here; iOS explains Edit Widget instead.
class PlacedWidgetsSection extends ConsumerWidget {
  const PlacedWidgetsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final placed = ref.watch(placedWidgetsProvider).value ?? const [];
    if (placed.isEmpty) return const SizedBox.shrink();
    final canAssign = ref
        .watch(nativeWidgetRepositoryProvider)
        .canAssignDesigns;
    final designs = ref.watch(savedConfigsProvider).value?.configs ?? const [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.placedTitle),
        if (!canAssign)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              l10n.placedIosNote,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        for (final widget in placed)
          if (widget.kind case final kind?)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _PlacedTile(
                widget: widget,
                kind: kind,
                design: designs
                    .where((d) => d.id == widget.designId)
                    .firstOrNull,
                canAssign: canAssign,
                compatible: designs
                    .where((d) => NativeWidgetKind.forType(d.type) == kind)
                    .toList(),
              ),
            ),
        SectionHeader(title: l10n.savedDesignsTitle),
      ],
    );
  }
}

class _PlacedTile extends ConsumerWidget {
  const _PlacedTile({
    required this.widget,
    required this.kind,
    required this.design,
    required this.canAssign,
    required this.compatible,
  });

  final PlacedWidget widget;
  final NativeWidgetKind kind;
  final WidgetConfig? design;
  final bool canAssign;
  final List<WidgetConfig> compatible;

  Future<void> _change(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    // Sentinel distinguishes "default look" from "dismissed".
    const defaultLook = '';
    final chosen = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            ListTile(
              title: Text(l10n.chooseDesignFor(kind.label(l10n))),
              titleTextStyle: Theme.of(context).textTheme.titleMedium,
            ),
            for (final option in compatible)
              ListTile(
                leading: Icon(kind.icon),
                title: Text(option.name),
                selected: option.id == widget.designId,
                trailing: option.id == widget.designId
                    ? const Icon(Icons.check_rounded)
                    : null,
                onTap: () => Navigator.of(context).pop(option.id),
              ),
            ListTile(
              leading: const Icon(Icons.auto_awesome_outlined),
              title: Text(l10n.defaultLook),
              selected: widget.designId == null,
              onTap: () => Navigator.of(context).pop(defaultLook),
            ),
          ],
        ),
      ),
    );
    if (chosen == null) return;
    await ref
        .read(nativeWidgetRepositoryProvider)
        .assignDesign(widget.id, chosen == defaultLook ? null : chosen);
    ref.invalidate(placedWidgetsProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    // iOS doesn't report which design a widget shows.
    final subtitle = !canAssign ? null : design?.name ?? l10n.defaultLook;
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      semanticLabel: [kind.label(l10n), ?subtitle].join(', '),
      child: Row(
        children: [
          // Read once through the card's label above.
          Expanded(
            child: ExcludeSemantics(
              child: Row(
                children: [
                  Icon(kind.icon, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(kind.label(l10n), style: textTheme.titleSmall),
                        if (subtitle != null)
                          Text(subtitle, style: textTheme.bodySmall),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (canAssign)
            TextButton(
              onPressed: () => _change(context, ref),
              child: Text(l10n.changeDesign),
            ),
        ],
      ),
    );
  }
}
