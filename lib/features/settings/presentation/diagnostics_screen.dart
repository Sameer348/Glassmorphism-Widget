import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/diagnostics/diagnostics_log.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/logging/app_logger.dart';
import '../../../widgets/common/app_background.dart';
import '../../../widgets/glass/glass_button.dart';
import '../../../widgets/glass/glass_card.dart';
import '../application/diagnostics_controller.dart';

/// Shows the on-device diagnostics log. The user decides whether to copy
/// it; Glassform never sends it anywhere.
class DiagnosticsScreen extends ConsumerWidget {
  const DiagnosticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final entries = ref.watch(diagnosticEntriesProvider);
    final log = ref.watch(diagnosticsLogProvider);
    return GlassScaffold(
      appBar: AppBar(title: Text(l10n.diagnosticsTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            children: [
              Text(l10n.diagnosticsIntro, style: textTheme.bodyMedium),
              const SizedBox(height: 16),
              if (entries.isEmpty)
                GlassCard(
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle_outline_rounded,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          l10n.diagnosticsEmpty,
                          style: textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                )
              else ...[
                Row(
                  children: [
                    Expanded(
                      child: GlassButton(
                        label: l10n.diagnosticsCopy,
                        icon: Icons.copy_rounded,
                        onPressed: () async {
                          final messenger = ScaffoldMessenger.of(context);
                          final text = l10n.diagnosticsCopied;
                          await Clipboard.setData(
                            ClipboardData(
                              text: log.report(
                                platform: defaultTargetPlatform.name,
                              ),
                            ),
                          );
                          messenger.showSnackBar(SnackBar(content: Text(text)));
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GlassButton(
                        label: l10n.diagnosticsClear,
                        icon: Icons.delete_outline_rounded,
                        variant: GlassButtonVariant.glass,
                        onPressed: log.clear,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                for (final entry in entries)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _EntryCard(entry: entry),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _EntryCard extends StatelessWidget {
  const _EntryCard({required this.entry});

  final DiagnosticEntry entry;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final isError = entry.level == LogLevel.error;
    final time = DateFormat.yMMMd(context.localeTag)
        .add_jm()
        .format(entry.time);
    final mono = textTheme.bodySmall?.copyWith(fontFamily: 'monospace');
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isError ? Icons.error_outline_rounded : Icons.warning_amber,
                size: 18,
                color: isError ? scheme.error : scheme.tertiary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${entry.tag} · $time',
                  style: textTheme.labelMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(entry.message, style: textTheme.bodyMedium),
          if (entry.error != null) ...[
            const SizedBox(height: 4),
            Text(entry.error!, style: mono),
          ],
          for (final frame in entry.frames) Text('  $frame', style: mono),
        ],
      ),
    );
  }
}
