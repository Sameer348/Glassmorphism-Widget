import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';

/// Sample values that drive previews. Previews never touch real device
/// data, so browsing and editing need no permissions and no network.
/// Phase 9 adds real providers behind the same shape for live widgets.
@immutable
class PreviewData {
  const PreviewData({
    required this.temperatureC,
    required this.highC,
    required this.lowC,
    required this.condition,
    required this.place,
    required this.forecast,
    required this.sunrise,
    required this.sunset,
    required this.events,
    required this.batteryLevel,
    required this.isCharging,
    required this.quote,
    required this.quoteAuthor,
    required this.trackTitle,
    required this.trackArtist,
    required this.steps,
    required this.activeMinutes,
    required this.distanceKm,
    required this.storageUsedGb,
    required this.storageTotalGb,
    required this.networkName,
    required this.networkSignal,
    required this.deviceName,
    required this.osVersion,
    required this.cpuLoad,
    required this.memoryLoad,
    required this.headingDegrees,
    required this.note,
  });

  final int temperatureC;
  final int highC;
  final int lowC;
  final WeatherCondition condition;
  final String place;
  final List<ForecastDay> forecast;
  final String sunrise;
  final String sunset;
  final List<SampleEvent> events;
  final double batteryLevel;
  final bool isCharging;
  final String quote;
  final String quoteAuthor;
  final String trackTitle;
  final String trackArtist;
  final int steps;
  final int activeMinutes;
  final double distanceKm;
  final double storageUsedGb;
  final double storageTotalGb;
  final String networkName;
  final double networkSignal;
  final String deviceName;
  final String osVersion;
  final double cpuLoad;
  final double memoryLoad;
  final double headingDegrees;
  final String note;

  static const PreviewData sample = PreviewData(
    temperatureC: 21,
    highC: 24,
    lowC: 15,
    condition: WeatherCondition.partlyCloudy,
    place: 'Lisbon',
    forecast: [
      ForecastDay('Mon', WeatherCondition.sunny, 24),
      ForecastDay('Tue', WeatherCondition.partlyCloudy, 22),
      ForecastDay('Wed', WeatherCondition.rain, 18),
      ForecastDay('Thu', WeatherCondition.cloudy, 19),
      ForecastDay('Fri', WeatherCondition.sunny, 23),
    ],
    sunrise: '06:42',
    sunset: '19:18',
    events: [
      SampleEvent('09:30', 'Design review'),
      SampleEvent('12:00', 'Lunch with Sam'),
      SampleEvent('16:15', 'Yoga'),
      SampleEvent('19:00', 'Book club'),
    ],
    batteryLevel: 0.76,
    isCharging: true,
    quote: 'Small steps, taken daily, become the path.',
    quoteAuthor: 'Glassform',
    trackTitle: 'Glass Horizon',
    trackArtist: 'The Quiet Hours',
    steps: 6842,
    activeMinutes: 38,
    distanceKm: 4.9,
    storageUsedGb: 82,
    storageTotalGb: 128,
    networkName: 'Wi-Fi',
    networkSignal: 0.8,
    deviceName: 'Phone',
    osVersion: '—',
    cpuLoad: 0.32,
    memoryLoad: 0.58,
    headingDegrees: 38,
    note: 'Water the plants\nCall mom\nFinish sketch',
  );
}

extension PreviewDataL10n on PreviewData {
  /// This sample with its text in [l10n]'s language. Forecast day names use
  /// the locale's own abbreviations (Monday to Friday).
  PreviewData localized(AppLocalizations l10n) {
    final days = DateFormat.E(l10n.localeName);
    return PreviewData(
      temperatureC: temperatureC,
      highC: highC,
      lowC: lowC,
      condition: condition,
      place: l10n.samplePlace,
      forecast: [
        for (final (i, day) in forecast.indexed)
          // 1 January 2024 was a Monday.
          ForecastDay(
            days.format(DateTime(2024, 1, 1 + i)),
            day.condition,
            day.highC,
          ),
      ],
      sunrise: sunrise,
      sunset: sunset,
      events: [
        for (final (i, title) in [
          l10n.sampleEvent1,
          l10n.sampleEvent2,
          l10n.sampleEvent3,
          l10n.sampleEvent4,
        ].indexed)
          SampleEvent(events[i].time, title),
      ],
      batteryLevel: batteryLevel,
      isCharging: isCharging,
      quote: l10n.sampleQuote,
      quoteAuthor: quoteAuthor,
      trackTitle: trackTitle,
      trackArtist: trackArtist,
      steps: steps,
      activeMinutes: activeMinutes,
      distanceKm: distanceKm,
      storageUsedGb: storageUsedGb,
      storageTotalGb: storageTotalGb,
      networkName: networkName,
      networkSignal: networkSignal,
      deviceName: l10n.sampleDevice,
      osVersion: osVersion,
      cpuLoad: cpuLoad,
      memoryLoad: memoryLoad,
      headingDegrees: headingDegrees,
      note: l10n.sampleNote,
    );
  }
}

enum WeatherCondition { sunny, partlyCloudy, cloudy, rain, snow, storm }

@immutable
class ForecastDay {
  const ForecastDay(this.day, this.condition, this.highC);

  final String day;
  final WeatherCondition condition;
  final int highC;
}

@immutable
class SampleEvent {
  const SampleEvent(this.time, this.title);

  final String time;
  final String title;
}
