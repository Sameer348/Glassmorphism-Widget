import 'package:flutter/material.dart';

import '../../../core/constants/app_icons.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../data/preview_data.dart';
import '../../../l10n/app_localizations.dart';
import '../../../models/widget_options.dart';
import '../../../models/widget_size.dart';
import '../../../models/widget_style.dart';
import '../preview_environment.dart';
import '../widget_style_scope.dart';
import 'renderer_parts.dart';

String formatTemperature(
  BuildContext context,
  int celsius,
  TemperatureUnit unit,
) {
  final fahrenheit = switch (unit) {
    TemperatureUnit.fahrenheit => true,
    TemperatureUnit.celsius => false,
    // Locales that conventionally use Fahrenheit.
    TemperatureUnit.system => const {
      'US',
      'LR',
      'BS',
      'BZ',
      'KY',
      'PW',
    }.contains(Localizations.localeOf(context).countryCode),
  };
  final value = fahrenheit ? (celsius * 9 / 5 + 32).round() : celsius;
  return '$value°';
}

String conditionLabel(AppLocalizations l10n, WeatherCondition condition) =>
    switch (condition) {
      WeatherCondition.sunny => l10n.weatherSunny,
      WeatherCondition.partlyCloudy => l10n.weatherPartlyCloudy,
      WeatherCondition.cloudy => l10n.weatherCloudy,
      WeatherCondition.rain => l10n.weatherRain,
      WeatherCondition.snow => l10n.weatherSnow,
      WeatherCondition.storm => l10n.weatherStorm,
    };

class WeatherContent extends StatelessWidget {
  const WeatherContent({super.key, required this.options, required this.size});

  final WeatherOptions options;
  final WidgetSize size;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final data = PreviewEnvironment.dataOf(context);
    final l10n = context.l10n;
    final temp = formatTemperature(context, data.temperatureC, options.unit);
    final (outlined, filled) = AppIcons.weather(data.condition);

    if (style.layout.style == LayoutStyle.compact) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: style.crossAxis,
        children: [
          WidgetIcon(outlined, filled, size: 40),
          FlexText(temp, style.style(54, weight: FontWeight.w300)),
        ],
      );
    }

    final summary = Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: style.crossAxis,
      children: [
        FlexText(
          options.placeName.isEmpty ? data.place : options.placeName,
          style.style(15, weight: FontWeight.w600),
        ),
        FlexText(
          temp,
          style.style(
            style.layout.style == LayoutStyle.detailed ? 64 : 52,
            weight: FontWeight.w300,
          ),
        ),
        Flexible(
          child: Row(
            mainAxisAlignment: style.mainAxis,
            children: [
              WidgetIcon(outlined, filled, size: 18),
              if (style.showIcons) const SizedBox(width: 6),
              if (options.showCondition)
                Flexible(
                  child: FitText(
                    conditionLabel(l10n, data.condition),
                    style.style(13, secondary: true),
                  ),
                ),
            ],
          ),
        ),
        if (options.showHighLow)
          FlexText(
            l10n.previewHighLow(
              formatTemperature(context, data.highC, options.unit),
              formatTemperature(context, data.lowC, options.unit),
            ),
            style.style(13, secondary: true),
          ),
      ],
    );

    if (!options.showForecast || size == WidgetSize.small) return summary;

    final forecast = Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final day in data.forecast)
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(day.day, style: style.style(12, secondary: true)),
                  const SizedBox(height: 6),
                  Icon(
                    AppIcons.weather(day.condition).$1,
                    color: style.accent,
                    size: 20,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    formatTemperature(context, day.highC, options.unit),
                    style: style.style(14, weight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
      ],
    );

    if (size == WidgetSize.medium) {
      return Row(
        children: [
          Expanded(flex: 4, child: summary),
          const SizedBox(width: 12),
          Expanded(flex: 6, child: forecast),
        ],
      );
    }
    return Column(
      children: [
        Expanded(child: summary),
        const SizedBox(height: 16),
        forecast,
      ],
    );
  }
}

class SunriseSunsetContent extends StatelessWidget {
  const SunriseSunsetContent({super.key, required this.size});

  final WidgetSize size;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final data = PreviewEnvironment.dataOf(context);
    final l10n = context.l10n;
    Widget item(
      IconData outlined,
      IconData filled,
      String label,
      String time,
    ) => Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: style.crossAxis,
      children: [
        WidgetIcon(outlined, filled, size: 24),
        const SizedBox(height: 4),
        FlexText(label, style.style(13, secondary: true)),
        FlexText(time, style.style(30, tabular: true)),
      ],
    );
    final sunrise = item(
      Icons.wb_twilight_outlined,
      Icons.wb_twilight,
      l10n.previewSunrise,
      data.sunrise,
    );
    final sunset = item(
      Icons.nights_stay_outlined,
      Icons.nights_stay,
      l10n.previewSunset,
      data.sunset,
    );
    return size == WidgetSize.small
        ? Column(
            children: [
              Expanded(child: sunrise),
              Expanded(child: sunset),
            ],
          )
        : Row(
            children: [
              Expanded(child: sunrise),
              Expanded(child: sunset),
            ],
          );
  }
}
