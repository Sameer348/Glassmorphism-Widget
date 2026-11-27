import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/app_error.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/logging/app_logger.dart';
import '../../../models/widget_options.dart';
import '../../../repositories/native_widget_repository.dart';
import '../../../repositories/photo_repository.dart';
import '../../../widgets/common/state_views.dart';
import '../../../widgets/glass/glass_button.dart';
import 'editor_controls.dart';

/// "Choose photos" for photo widgets: opens the system picker, which needs
/// no photo-library permission.
class PhotoChooser extends ConsumerStatefulWidget {
  const PhotoChooser({
    super.key,
    required this.options,
    required this.onChanged,
  });

  final PhotoOptions options;
  final ValueChanged<WidgetOptions> onChanged;

  @override
  ConsumerState<PhotoChooser> createState() => _PhotoChooserState();
}

class _PhotoChooserState extends ConsumerState<PhotoChooser> {
  bool _busy = false;

  Future<void> _choose() async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      final names = await ref
          .read(photoRepositoryProvider)
          .pickPhotos(count: widget.options.photoCount);
      if (names.isNotEmpty) {
        widget.onChanged(widget.options.copyWith(photos: names));
      }
    } on AppError catch (error) {
      AppLogger.warning('Photos', 'Picking failed', error);
      messenger.showSnackBar(
        SnackBar(content: Text(ErrorView.messageFor(l10n, error))),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final available = ref.watch(photoDirectoryProvider).value != null;
    final chosen = widget.options.photos.length;
    return EditorGroup(
      title: l10n.photosLabel,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GlassButton(
            label: chosen == 0 ? l10n.choosePhotos : l10n.changePhotos(chosen),
            icon: Icons.photo_library_outlined,
            variant: GlassButtonVariant.glass,
            onPressed: available && !_busy ? _choose : null,
          ),
          const SizedBox(height: 8),
          Text(
            available ? l10n.photoPrivacyNote : l10n.photoUnavailable,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

/// Calendar access for event views. Explains first; the system prompt only
/// appears when the user taps "Allow".
class CalendarAccessControl extends ConsumerWidget {
  const CalendarAccessControl({super.key});

  Future<void> _request(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final proceed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.calendarAccessTitle),
        content: Text(l10n.calendarAccessExplain),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.notNow),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.continueLabel),
          ),
        ],
      ),
    );
    if (proceed != true) return;
    try {
      await ref.read(nativeWidgetRepositoryProvider).requestCalendarAccess();
    } on Object catch (error) {
      AppLogger.warning('Calendar', 'Permission request failed', error);
    }
    ref.invalidate(calendarAccessProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final access = ref.watch(calendarAccessProvider).value;
    final textTheme = Theme.of(context).textTheme;
    final (status, showButton) = switch (access) {
      CalendarAccess.granted => (l10n.calendarAccessGranted, false),
      CalendarAccess.denied => (l10n.calendarAccessDenied, false),
      CalendarAccess.notDetermined => (l10n.calendarAccessNeeded, true),
      CalendarAccess.unavailable ||
      null => (l10n.calendarAccessUnavailable, false),
    };
    return EditorGroup(
      title: l10n.calendarAccessTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(status, style: textTheme.bodyMedium),
          if (showButton) ...[
            const SizedBox(height: 10),
            GlassButton(
              label: l10n.allowCalendarAccess,
              icon: Icons.event_available_outlined,
              variant: GlassButtonVariant.glass,
              onPressed: () => _request(context, ref),
            ),
          ],
        ],
      ),
    );
  }
}
