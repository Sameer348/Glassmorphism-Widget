import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/utils/color_hex.dart';
import '../../../core/utils/debouncer.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/glass/glass_chip.dart';

/// Labelled group spacing for editor panels.
class EditorGroup extends StatelessWidget {
  const EditorGroup({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 10),
            child: Text(title, style: Theme.of(context).textTheme.labelLarge),
          ),
          child,
        ],
      ),
    );
  }
}

/// Row of swatches. Each swatch is announced by its color name ("Text:
/// White") with a full 48 dp touch target around the 36 dp circle.
class ColorSwatchPicker extends StatelessWidget {
  const ColorSwatchPicker({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.swatches = AppColors.widgetSwatches,
  });

  final String label;
  final Color value;
  final ValueChanged<Color> onChanged;
  final List<Color> swatches;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final selectedOpaque = value.withValues(alpha: 1);
    return EditorGroup(
      title: label,
      child: Wrap(
        children: [
          for (final swatch in swatches)
            Builder(
              builder: (context) {
                void select() => onChanged(swatch.withValues(alpha: value.a));
                final selected = swatch == selectedOpaque;
                return Semantics(
                  button: true,
                  selected: selected,
                  label: l10n.colorSwatchLabel(label, colorName(l10n, swatch)),
                  onTap: select,
                  excludeSemantics: true,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: select,
                    child: SizedBox.square(
                      dimension: 48,
                      child: Center(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: swatch,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: selected
                                  ? scheme.primary
                                  : scheme.onSurface.withValues(alpha: 0.2),
                              width: selected ? 3 : 1,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

/// Spoken name of an editor swatch; other colors fall back to their hex.
String colorName(AppLocalizations l10n, Color color) =>
    switch (color.withValues(alpha: 1).toARGB32()) {
      0xFFFFFFFF => l10n.colorWhite,
      0xFFE6E9F0 => l10n.colorLightGray,
      0xFFB8C0CC => l10n.colorGray,
      0xFF1C1F26 => l10n.colorCharcoal,
      0xFF000000 => l10n.colorBlack,
      0xFF8B6CFF => l10n.colorViolet,
      0xFF4F8DFF => l10n.colorBlue,
      0xFF38C6F4 => l10n.colorSky,
      0xFF3CCB8F => l10n.colorGreen,
      0xFFC6E85B => l10n.colorLime,
      0xFFFFD166 => l10n.colorYellow,
      0xFFFF9F45 => l10n.colorOrange,
      0xFFFF5C5C => l10n.colorRed,
      0xFFFF6FAE => l10n.colorPink,
      _ => colorToHex(color),
    };

/// A single-choice row of chips.
class ChoiceChips<T> extends StatelessWidget {
  const ChoiceChips({
    super.key,
    required this.label,
    required this.values,
    required this.selected,
    required this.labelOf,
    required this.onSelected,
  });

  final String label;
  final List<T> values;
  final T selected;
  final String Function(T value) labelOf;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    return EditorGroup(
      title: label,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final value in values)
            GlassChip(
              label: labelOf(value),
              selected: value == selected,
              onSelected: () => onSelected(value),
            ),
        ],
      ),
    );
  }
}

class ToggleRow extends StatelessWidget {
  const ToggleRow({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.description,
  });

  final String label;
  final String? description;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile.adaptive(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      title: Text(label),
      subtitle: description == null ? null : Text(description!),
      value: value,
      onChanged: onChanged,
    );
  }
}

/// Text field that reports edits after typing settles.
class DebouncedTextField extends StatefulWidget {
  const DebouncedTextField({
    super.key,
    required this.label,
    required this.initialValue,
    required this.onChanged,
    this.maxLength,
    this.maxLines = 1,
  });

  final String label;
  final String initialValue;
  final ValueChanged<String> onChanged;
  final int? maxLength;
  final int maxLines;

  @override
  State<DebouncedTextField> createState() => _DebouncedTextFieldState();
}

class _DebouncedTextFieldState extends State<DebouncedTextField> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialValue,
  );
  final Debouncer _debouncer = Debouncer(
    duration: const Duration(milliseconds: 300),
  );

  @override
  void dispose() {
    _debouncer.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: _controller,
        maxLength: widget.maxLength,
        maxLines: widget.maxLines,
        minLines: 1,
        decoration: InputDecoration(labelText: widget.label),
        onChanged: (value) => _debouncer.run(() => widget.onChanged(value)),
      ),
    );
  }
}
