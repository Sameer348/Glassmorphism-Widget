import 'package:flutter/widgets.dart';

import '../../models/widget_config.dart';
import '../../models/widget_options.dart';
import '../../models/widget_type.dart';
import 'renderers/calendar_renderers.dart';
import 'renderers/clock_renderers.dart';
import 'renderers/device_renderers.dart';
import 'renderers/info_renderers.dart';
import 'renderers/weather_renderers.dart';

/// Maps a config to its content renderer.
///
/// The switch is exhaustive over [WidgetType], so adding a type will not
/// compile until it has a renderer. If a stored config carries options of a
/// different family than its type expects, the type's defaults are used.
class WidgetRenderer extends StatelessWidget {
  const WidgetRenderer({super.key, required this.config});

  final WidgetConfig config;

  T _opts<T extends WidgetOptions>() {
    final options = config.options;
    return options is T ? options : WidgetOptions.defaultsFor(config.type) as T;
  }

  @override
  Widget build(BuildContext context) {
    final size = config.size;
    return switch (config.type) {
      WidgetType.digitalClock => DigitalClockContent(
        options: _opts<ClockOptions>(),
        size: size,
      ),
      WidgetType.clock => ElegantClockContent(
        options: _opts<ClockOptions>(),
        size: size,
      ),
      WidgetType.date => DateTimeContent(
        options: _opts<ClockOptions>(),
        size: size,
      ),
      WidgetType.analogClock => AnalogClockContent(
        options: _opts<ClockOptions>(),
      ),
      WidgetType.worldClock => WorldClockContent(
        options: _opts<ClockOptions>(),
        size: size,
      ),
      WidgetType.weather => WeatherContent(
        options: _opts<WeatherOptions>(),
        size: size,
      ),
      WidgetType.sunriseSunset => SunriseSunsetContent(size: size),
      WidgetType.calendar => CalendarContent(
        options: _opts<CalendarOptions>(),
        size: size,
      ),
      WidgetType.battery => BatteryContent(
        options: _opts<BatteryOptions>(),
        size: size,
      ),
      WidgetType.photo => PhotoContent(options: _opts<PhotoOptions>()),
      WidgetType.quote => QuoteContent(
        options: _opts<QuoteOptions>(),
        size: size,
      ),
      WidgetType.music => MusicContent(
        options: _opts<MusicOptions>(),
        size: size,
      ),
      WidgetType.steps => StepsContent(
        options: _opts<FitnessOptions>(),
        size: size,
      ),
      WidgetType.storage => StorageContent(
        options: _opts<SystemOptions>(),
        size: size,
      ),
      WidgetType.network => NetworkContent(options: _opts<SystemOptions>()),
      WidgetType.deviceInfo => DeviceInfoContent(
        options: _opts<SystemOptions>(),
      ),
      WidgetType.system => SystemMonitorContent(
        options: _opts<SystemOptions>(),
      ),
      WidgetType.countdown => CountdownContent(
        options: _opts<CountdownOptions>(),
      ),
      WidgetType.compass => CompassContent(options: _opts<CompassOptions>()),
      WidgetType.notes => NotesContent(
        options: _opts<NotesOptions>(),
        size: size,
      ),
      WidgetType.shortcut => ShortcutContent(options: _opts<ShortcutOptions>()),
    };
  }
}
