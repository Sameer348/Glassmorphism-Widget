import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../models/widget_options.dart';
import '../../../widgets/glass/glass_button.dart';
import '../../../widgets/glass/glass_slider.dart';
import '../../../widgets/preview/renderers/info_renderers.dart';
import 'data_access_controls.dart';
import 'editor_controls.dart';
import 'place_picker.dart';

/// Data controls for each options family. Exhaustive over the sealed
/// [WidgetOptions] union, so a new family must add its editor here.
class OptionsEditor extends StatelessWidget {
  const OptionsEditor({
    super.key,
    required this.options,
    required this.onChanged,
  });

  final WidgetOptions options;
  final ValueChanged<WidgetOptions> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final children = switch (options) {
      final ClockOptions o => [
        ChoiceChips(
          label: l10n.timeFormat,
          values: TimeFormat.values,
          selected: o.timeFormat,
          labelOf: (f) => switch (f) {
            TimeFormat.system => l10n.followSystem,
            TimeFormat.h12 => l10n.time12h,
            TimeFormat.h24 => l10n.time24h,
          },
          onSelected: (f) => onChanged(o.copyWith(timeFormat: f)),
        ),
        ToggleRow(
          label: l10n.showSeconds,
          description: Theme.of(context).platform == TargetPlatform.iOS
              ? l10n.showSecondsIosNote
              : null,
          value: o.showSeconds,
          onChanged: (v) => onChanged(o.copyWith(showSeconds: v)),
        ),
        ToggleRow(
          label: l10n.showDate,
          value: o.showDate,
          onChanged: (v) => onChanged(o.copyWith(showDate: v)),
        ),
      ],
      final WeatherOptions o => [
        ChoiceChips(
          label: l10n.temperatureUnit,
          values: TemperatureUnit.values,
          selected: o.unit,
          labelOf: (u) => switch (u) {
            TemperatureUnit.system => l10n.followSystem,
            TemperatureUnit.celsius => l10n.celsius,
            TemperatureUnit.fahrenheit => l10n.fahrenheit,
          },
          onSelected: (u) => onChanged(o.copyWith(unit: u)),
        ),
        ToggleRow(
          label: l10n.showCondition,
          value: o.showCondition,
          onChanged: (v) => onChanged(o.copyWith(showCondition: v)),
        ),
        ToggleRow(
          label: l10n.showHighLow,
          value: o.showHighLow,
          onChanged: (v) => onChanged(o.copyWith(showHighLow: v)),
        ),
        ToggleRow(
          label: l10n.showForecast,
          value: o.showForecast,
          onChanged: (v) => onChanged(o.copyWith(showForecast: v)),
        ),
        _PlaceRow(options: o, onChanged: onChanged),
        _Note(l10n.weatherPlaceNote),
        _Note(l10n.weatherAttribution),
      ],
      final CalendarOptions o => [
        ChoiceChips(
          label: l10n.calendarView,
          values: CalendarView.values,
          selected: o.view,
          labelOf: (v) => switch (v) {
            CalendarView.today => l10n.calendarToday,
            CalendarView.month => l10n.calendarMonth,
            CalendarView.agenda => l10n.calendarAgenda,
          },
          onSelected: (v) => onChanged(o.copyWith(view: v)),
        ),
        GlassSlider(
          label: l10n.maxEvents,
          value: o.maxEvents.toDouble(),
          min: 1,
          max: 5,
          divisions: 4,
          onChanged: (v) => onChanged(o.copyWith(maxEvents: v.round())),
        ),
        ToggleRow(
          label: l10n.weekStartsMonday,
          value: o.weekStartsMonday,
          onChanged: (v) => onChanged(o.copyWith(weekStartsMonday: v)),
        ),
        // Only event views need calendar access.
        if (o.view == CalendarView.agenda) const CalendarAccessControl(),
      ],
      final BatteryOptions o => [
        ChoiceChips(
          label: l10n.batteryDisplay,
          values: BatteryDisplay.values,
          selected: o.display,
          labelOf: (d) => switch (d) {
            BatteryDisplay.text => l10n.batteryText,
            BatteryDisplay.ring => l10n.batteryRing,
          },
          onSelected: (d) => onChanged(o.copyWith(display: d)),
        ),
        ToggleRow(
          label: l10n.showChargingStatus,
          value: o.showChargingStatus,
          onChanged: (v) => onChanged(o.copyWith(showChargingStatus: v)),
        ),
      ],
      final PhotoOptions o => [
        ChoiceChips(
          label: l10n.photoLayout,
          values: const [1, 4],
          selected: o.photoCount,
          labelOf: (c) => c == 1 ? l10n.photoSingle : l10n.photoCollage,
          // Changing the layout keeps already chosen photos that still fit.
          onSelected: (c) => onChanged(
            o.copyWith(photoCount: c, photos: o.photos.take(c).toList()),
          ),
        ),
        PhotoChooser(options: o, onChanged: onChanged),
      ],
      final QuoteOptions o => [
        ToggleRow(
          label: l10n.showAuthor,
          value: o.showAuthor,
          onChanged: (v) => onChanged(o.copyWith(showAuthor: v)),
        ),
        ToggleRow(
          label: l10n.rotateDaily,
          value: o.rotateDaily,
          onChanged: (v) => onChanged(o.copyWith(rotateDaily: v)),
        ),
      ],
      final MusicOptions o => [
        ToggleRow(
          label: l10n.showArtwork,
          value: o.showArtwork,
          onChanged: (v) => onChanged(o.copyWith(showArtwork: v)),
        ),
        ToggleRow(
          label: l10n.showControls,
          value: o.showControls,
          onChanged: (v) => onChanged(o.copyWith(showControls: v)),
        ),
      ],
      final FitnessOptions o => [
        GlassSlider(
          label: l10n.dailyGoal,
          value: o.dailyGoal.toDouble(),
          min: 2000,
          max: 20000,
          divisions: 36,
          valueFormatter: (v) =>
              NumberFormat.decimalPattern(context.localeTag).format(v.round()),
          onChanged: (v) => onChanged(o.copyWith(dailyGoal: v.round())),
        ),
        ToggleRow(
          label: l10n.showProgress,
          value: o.showProgress,
          onChanged: (v) => onChanged(o.copyWith(showProgress: v)),
        ),
      ],
      final SystemOptions o => [
        ToggleRow(
          label: l10n.showLabels,
          value: o.showLabels,
          onChanged: (v) => onChanged(o.copyWith(showLabels: v)),
        ),
      ],
      final CountdownOptions o => [
        DebouncedTextField(
          label: l10n.countdownTitle,
          initialValue: o.title,
          maxLength: 30,
          onChanged: (v) => onChanged(o.copyWith(title: v.trim())),
        ),
        _CountdownDatePicker(options: o, onChanged: onChanged),
      ],
      final CompassOptions o => [
        ToggleRow(
          label: l10n.showDegrees,
          value: o.showDegrees,
          onChanged: (v) => onChanged(o.copyWith(showDegrees: v)),
        ),
      ],
      final NotesOptions o => [
        DebouncedTextField(
          label: l10n.noteText,
          initialValue: o.text,
          maxLength: 200,
          maxLines: 5,
          onChanged: (v) => onChanged(o.copyWith(text: v)),
        ),
      ],
      final ShortcutOptions o => [
        DebouncedTextField(
          label: l10n.shortcutLabel,
          initialValue: o.label,
          maxLength: 24,
          onChanged: (v) => onChanged(o.copyWith(label: v.trim())),
        ),
      ],
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
  }
}

class _PlaceRow extends StatelessWidget {
  const _PlaceRow({required this.options, required this.onChanged});

  final WeatherOptions options;
  final ValueChanged<WidgetOptions> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final chosen = options.placeName.isNotEmpty;
    return EditorGroup(
      title: l10n.weatherPlace,
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: GlassButton(
          label: chosen
              ? '${options.placeName}, ${options.placeCountry}'
              : l10n.weatherChoosePlace,
          icon: Icons.place_outlined,
          variant: GlassButtonVariant.glass,
          onPressed: () async {
            final place = await showPlacePicker(context);
            if (place == null) return;
            onChanged(
              options.copyWith(
                placeName: place.name,
                placeCountry: place.country,
                latitude: place.latitude,
                longitude: place.longitude,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
    child: Text(text, style: Theme.of(context).textTheme.bodySmall),
  );
}

class _CountdownDatePicker extends StatelessWidget {
  const _CountdownDatePicker({required this.options, required this.onChanged});

  final CountdownOptions options;
  final ValueChanged<WidgetOptions> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final now = DateTime.now();
    final target = CountdownContent.resolveTarget(options.targetDate, now);
    return EditorGroup(
      title: l10n.countdownDate,
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: GlassButton(
          label: DateFormat.yMMMMd(context.localeTag).format(target),
          icon: Icons.event_rounded,
          variant: GlassButtonVariant.glass,
          onPressed: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: target.isBefore(now) ? now : target,
              firstDate: DateTime(now.year, now.month, now.day),
              lastDate: DateTime(now.year + 20),
            );
            if (picked == null) return;
            onChanged(
              options.copyWith(
                targetDate: DateFormat('yyyy-MM-dd').format(picked),
              ),
            );
          },
        ),
      ),
    );
  }
}
