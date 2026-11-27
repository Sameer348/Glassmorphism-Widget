import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/errors/app_error.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../core/logging/app_logger.dart';
import '../../../models/widget_size.dart';
import '../../../widgets/common/app_background.dart';
import '../../../widgets/common/confirm_dialog.dart';
import '../../../widgets/common/state_views.dart';
import '../../../widgets/glass/glass_button.dart';
import '../../../widgets/glass/glass_chip.dart';
import '../../../widgets/glass/glass_container.dart';
import '../../../widgets/preview/preview_wallpaper.dart';
import '../../../widgets/preview/widget_preview.dart';
import '../../gallery/application/catalog_providers.dart';
import '../../installed_widgets/application/native_widgets_controller.dart';
import '../../installed_widgets/application/saved_configs_controller.dart';
import '../../installed_widgets/presentation/add_to_home_screen.dart';
import '../../premium/application/premium_controller.dart';
import '../application/widget_editor_controller.dart';
import 'editor_sections.dart';

class WidgetEditorScreen extends ConsumerWidget {
  const WidgetEditorScreen({
    super.key,
    required this.widgetId,
    this.configId,
    this.initialSize,
  });

  final String widgetId;
  final String? configId;
  final WidgetSize? initialSize;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    if (ref.watch(widgetDefinitionProvider(widgetId)) == null) {
      return GlassScaffold(
        appBar: AppBar(),
        body: EmptyView(
          icon: Icons.widgets_outlined,
          title: l10n.notFoundTitle,
          message: l10n.notFoundBody,
          actionLabel: l10n.goHome,
          onAction: () => context.go(Routes.home),
        ),
      );
    }
    final session = EditorSession(
      definitionId: widgetId,
      configId: configId,
      initialSize: initialSize,
    );
    if (configId == null) return _EditorBody(session: session);

    // Editing a saved design: wait for saved designs to load first.
    return ref
        .watch(savedConfigsProvider)
        .when(
          data: (_) => _EditorBody(session: session),
          loading: () => const GlassScaffold(body: LoadingView()),
          error: (error, _) => GlassScaffold(
            appBar: AppBar(),
            body: ErrorView(
              error: error,
              onRetry: () => ref.invalidate(savedConfigsProvider),
            ),
          ),
        );
  }
}

class _EditorBody extends ConsumerStatefulWidget {
  const _EditorBody({required this.session});

  final EditorSession session;

  @override
  ConsumerState<_EditorBody> createState() => _EditorBodyState();
}

class _EditorBodyState extends ConsumerState<_EditorBody> {
  EditorSection _section = EditorSection.appearance;
  bool _saving = false;

  Future<void> _save() async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final state = ref.read(widgetEditorProvider(widget.session));
    final isIos = Theme.of(context).platform == TargetPlatform.iOS;
    if (state.definition.isPremium && !ref.read(isPremiumProvider)) {
      messenger.showSnackBar(
        SnackBar(
          // With an action, Flutter keeps a snack bar up until it's tapped;
          // these are hints, so let them time out.
          persist: false,
          content: Text(l10n.premiumRequiredToSave),
          action: SnackBarAction(
            label: l10n.learnMore,
            onPressed: () => context.push(Routes.premium),
          ),
        ),
      );
      return;
    }
    setState(() => _saving = true);
    try {
      final saved = await ref
          .read(widgetEditorProvider(widget.session).notifier)
          .save();
      // Android can place it directly; iOS gets instructions instead.
      final canPin =
          ref.read(homeScreenSupportProvider(saved.type)) &&
          (isIos || await ref.read(canRequestPinProvider.future));
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          persist: false,
          content: Text(l10n.designSaved),
          action: canPin
              ? SnackBarAction(
                  label: l10n.addToHomeScreen,
                  onPressed: () => addToHomeScreen(context, ref, saved),
                )
              : null,
        ),
      );
    } on AppError catch (error) {
      AppLogger.error('Editor', 'Save failed', error);
      messenger.showSnackBar(
        SnackBar(content: Text(ErrorView.messageFor(l10n, error))),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _confirmDiscard() async {
    final l10n = context.l10n;
    final discard = await confirmDialog(
      context,
      title: l10n.discardTitle,
      message: l10n.discardBody,
      confirmLabel: l10n.discard,
      destructive: true,
    );
    if (discard && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(widgetEditorProvider(widget.session));
    final sections = sectionsFor(state);
    if (!sections.contains(_section)) _section = sections.first;

    return PopScope(
      canPop: !state.hasChanges,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmDiscard();
      },
      child: GlassScaffold(
        body: SafeArea(
          bottom: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final wide =
                  Breakpoints.of(constraints.maxWidth) == WindowClass.expanded;
              final topBar = _TopBar(
                title: state.config.name,
                canSave: state.canSave && !_saving,
                onSave: _save,
              );
              final preview = _EditorPreview(session: widget.session);
              final controls = _ControlsPanel(
                session: widget.session,
                sections: sections,
                selected: _section,
                onSection: (section) => setState(() => _section = section),
              );
              if (wide) {
                return Column(
                  children: [
                    topBar,
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: preview,
                            ),
                          ),
                          SizedBox(width: 440, child: controls),
                        ],
                      ),
                    ),
                  ],
                );
              }
              return Column(
                children: [
                  topBar,
                  SizedBox(
                    height: (constraints.maxHeight * 0.36).clamp(200, 380),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: preview,
                    ),
                  ),
                  Expanded(child: controls),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.title,
    required this.canSave,
    required this.onSave,
  });

  final String title;
  final bool canSave;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 12, 8),
      child: Row(
        children: [
          const BackButton(),
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),
          GlassButton(
            label: l10n.save,
            icon: Icons.check_rounded,
            onPressed: canSave ? onSave : null,
          ),
        ],
      ),
    );
  }
}

class _EditorPreview extends ConsumerWidget {
  const _EditorPreview({required this.session});

  final EditorSession session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(
      widgetEditorProvider(session).select((state) => state.config),
    );
    return PreviewWallpaper(
      borderRadius: BorderRadius.circular(28),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: WidgetPreview(
            config: config,
            quality: PreviewQuality.full,
            semanticLabel: context.l10n.previewOf(config.name),
          ),
        ),
      ),
    );
  }
}

class _ControlsPanel extends StatelessWidget {
  const _ControlsPanel({
    required this.session,
    required this.sections,
    required this.selected,
    required this.onSection,
  });

  final EditorSession session;
  final List<EditorSection> sections;
  final EditorSection selected;
  final ValueChanged<EditorSection> onSection;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      child: GlassContainer(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        shadow: false,
        child: Column(
          children: [
            SizedBox(
              height: 68,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                itemCount: sections.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) => GlassChip(
                  label: sections[index].label(l10n),
                  selected: sections[index] == selected,
                  onSelected: () => onSection(sections[index]),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                key: PageStorageKey(selected),
                padding: EdgeInsets.fromLTRB(
                  16,
                  12,
                  16,
                  MediaQuery.paddingOf(context).bottom + 24,
                ),
                children: [
                  EditorSectionPanel(session: session, section: selected),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
