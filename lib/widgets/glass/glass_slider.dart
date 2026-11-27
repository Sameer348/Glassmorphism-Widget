import 'package:flutter/material.dart';

/// Labelled slider with a visible value readout.
class GlassSlider extends StatelessWidget {
  const GlassSlider({
    super.key,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.divisions,
    this.valueFormatter,
  });

  final String label;
  final double value;
  final double min;
  final double max;
  final int? divisions;
  final ValueChanged<double> onChanged;
  final String Function(double value)? valueFormatter;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final formatted = valueFormatter?.call(value) ?? value.toStringAsFixed(0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: [
                Expanded(child: Text(label, style: textTheme.labelLarge)),
                Text(formatted, style: textTheme.labelMedium),
              ],
            ),
          ),
        ),
        // Announced as one control: "<label>, <value>". The visible row
        // above already shows the value, so the slider has no value bubble.
        MergeSemantics(
          child: Semantics(
            label: label,
            child: Slider(
              value: value.clamp(min, max),
              min: min,
              max: max,
              divisions: divisions,
              semanticFormatterCallback: (v) =>
                  valueFormatter?.call(v) ?? v.toStringAsFixed(0),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
