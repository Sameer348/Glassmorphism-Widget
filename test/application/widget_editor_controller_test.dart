import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/data/theme_catalog.dart';
import 'package:glassform/features/installed_widgets/application/saved_configs_controller.dart';
import 'package:glassform/features/settings/application/appearance_controller.dart';
import 'package:glassform/features/widget_editor/application/widget_editor_controller.dart';
import 'package:glassform/models/widget_options.dart';
import 'package:glassform/models/widget_size.dart';

import '../helpers/test_harness.dart';

void main() {
  const session = EditorSession(definitionId: 'clock_minimal_digital');

  test('new design starts from catalog defaults with no changes', () async {
    final container = (await TestHarness.create()).container();
    final state = container.read(widgetEditorProvider(session));
    expect(state.config.widgetId, 'clock_minimal_digital');
    expect(state.isSaved, isFalse);
    expect(state.hasChanges, isFalse);
    expect(state.canSave, isTrue);
  });

  test('applies the default glass preset to plain widgets only', () async {
    final container = (await TestHarness.create()).container();
    final smoke = ThemeCatalog.byId('smoke');
    await container
        .read(appearanceProvider.notifier)
        .setDefaultGlassPreset(smoke);

    expect(
      container.read(widgetEditorProvider(session)).config.glass,
      smoke.style,
    );
    final signature = container.read(
      widgetEditorProvider(
        const EditorSession(definitionId: 'clock_glass_digital'),
      ),
    );
    expect(signature.config.glass.gradientEnabled, isTrue);
  });

  test('edits are tracked, saved, then clean', () async {
    final harness = await TestHarness.create();
    final container = harness.container();
    final sub = container.listen(widgetEditorProvider(session), (_, _) {});
    final controller = container.read(widgetEditorProvider(session).notifier);

    controller.updateGlass((g) => g.copyWith(opacity: 0.5));
    controller.setOptions(const WidgetOptions.clock(showSeconds: true));
    controller.setSize(WidgetSize.medium);
    controller.setSize(WidgetSize.large); // unsupported: ignored
    expect(sub.read().hasChanges, isTrue);
    expect(sub.read().config.size, WidgetSize.medium);

    final saved = await controller.save();
    expect(sub.read().hasChanges, isFalse);
    expect(sub.read().canSave, isFalse);

    final stored = await harness.repository.loadConfigurations();
    expect(stored.configs.single, saved);
    expect(stored.configs.single.glass.opacity, 0.5);
  });

  test('editing a saved design loads it and reset restores defaults', () async {
    final harness = await TestHarness.create();
    final container = harness.container();
    final first = container.read(widgetEditorProvider(session).notifier)
      ..updateLayout((l) => l.copyWith(padding: 24));
    final saved = await first.save();
    await container.read(savedConfigsProvider.future);

    final editing = EditorSession(
      definitionId: 'clock_minimal_digital',
      configId: saved.id,
    );
    final sub = container.listen(widgetEditorProvider(editing), (_, _) {});
    expect(sub.read().isSaved, isTrue);
    expect(sub.read().config.layout.padding, 24);

    container.read(widgetEditorProvider(editing).notifier).resetToDefaults();
    expect(sub.read().config.layout.padding, isNot(24));
    expect(sub.read().config.id, saved.id);
    expect(sub.read().hasChanges, isTrue);
  });
}
