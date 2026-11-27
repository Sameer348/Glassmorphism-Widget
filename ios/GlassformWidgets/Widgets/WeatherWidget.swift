import SwiftUI
import WidgetKit

struct WeatherEntry: TimelineEntry {
    let date: Date
    let design: WidgetDesign
    let weather: WeatherData?
}

/// Fetches (if due) when WidgetKit asks for a timeline, then asks again in
/// an hour. The fetch itself is skipped until MET's Expires time.
struct WeatherTimelineProvider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> WeatherEntry {
        WeatherEntry(date: .now, design: GlassWidgetKind.weather.defaultDesign, weather: nil)
    }

    func snapshot(for configuration: WeatherDesignIntent, in context: Context) async -> WeatherEntry {
        let design = configuration.resolvedDesign
        let options = design.weather
        let data = options.hasPlace ? WeatherService.cached(lat: options.latitude!, lon: options.longitude!) : nil
        return WeatherEntry(date: .now, design: design, weather: data)
    }

    func timeline(for configuration: WeatherDesignIntent, in context: Context) async -> Timeline<WeatherEntry> {
        let design = configuration.resolvedDesign
        let options = design.weather
        var data: WeatherData?
        if options.hasPlace {
            data = await WeatherService.load(lat: options.latitude!, lon: options.longitude!)
        }
        let entry = WeatherEntry(date: .now, design: design, weather: data)
        return Timeline(entries: [entry], policy: .after(.now.addingTimeInterval(3600)))
    }
}

struct WeatherWidget: Widget {
    var body: some WidgetConfiguration {
        AppIntentConfiguration(
            kind: GlassWidgetKind.weather.rawValue,
            intent: WeatherDesignIntent.self,
            provider: WeatherTimelineProvider()
        ) { entry in
            WeatherWidgetView(entry: entry)
        }
        .configurationDisplayName("Glass Weather")
        .description("Weather for a city you choose, from MET Norway.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryInline, .accessoryCircular])
        .contentMarginsDisabled()
    }
}

struct WeatherWidgetView: View {
    let entry: WeatherEntry
    @Environment(\.widgetFamily) private var family

    private var design: WidgetDesign { entry.design }
    private var options: WeatherOptions { design.weather }

    var body: some View {
        switch family {
        case .accessoryInline:
            Group {
                if let weather = entry.weather {
                    Label("\(options.temperature(weather.temperatureC)) \(options.placeName)",
                          systemImage: weather.condition.symbolName)
                } else {
                    Text("Glassform weather")
                }
            }
            .containerBackground(for: .widget) { Color.clear }
        case .accessoryCircular:
            VStack(spacing: 0) {
                Image(systemName: entry.weather?.condition.symbolName ?? "cloud")
                    .accessibilityLabel(entry.weather?.condition.label ?? "")
                Text(entry.weather.map { options.temperature($0.temperatureC) } ?? "--")
                    .font(.headline)
            }
            .containerBackground(for: .widget) { AccessoryWidgetBackground() }
        default:
            content
                .padding(design.layout.padding)
                .glassContainer(design)
        }
    }

    @ViewBuilder private var content: some View {
        if let weather = entry.weather {
            if design.layout.style == .compact {
                VStack(spacing: 4) {
                    Image(systemName: weather.condition.symbolName)
                        .font(.system(size: 36))
                        .foregroundStyle(design.colors.accent)
                        .widgetAccentable()
                        .accessibilityLabel(weather.condition.label)
                    Text(options.temperature(weather.temperatureC))
                        .font(design.font(size: 54, weight: .light))
                        .foregroundStyle(design.colors.text)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if family == .systemMedium && options.showForecast && weather.forecast.count >= 2 {
                HStack(spacing: 12) {
                    summary(weather).frame(maxWidth: .infinity)
                    forecast(weather).frame(maxWidth: .infinity)
                }
            } else {
                summary(weather)
            }
        } else {
            VStack(alignment: design.horizontalAlignment, spacing: 6) {
                if options.hasPlace {
                    Text(options.placeName)
                        .font(design.font(size: 15, weight: .bold))
                        .foregroundStyle(design.colors.text)
                }
                Text(statusText)
                    .font(design.font(size: 14))
                    .foregroundStyle(design.colors.secondaryText)
            }
            .multilineTextAlignment(design.textAlignment)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: design.frameAlignment)
        }
    }

    private var statusText: String {
        guard options.hasPlace else { return String(localized: "Choose a place in Glassform") }
        let failed = WeatherService.recentlyFailed(lat: options.latitude!, lon: options.longitude!)
        return failed ? String(localized: "Weather unavailable right now") : String(localized: "Updating…")
    }

    private func summary(_ weather: WeatherData) -> some View {
        let stale = Date().timeIntervalSince(weather.fetchedAt) > 3 * 3600
        return VStack(alignment: design.horizontalAlignment, spacing: 2) {
            Text(options.placeName)
                .font(design.font(size: 15, weight: .bold))
                .foregroundStyle(design.colors.text)
            Spacer(minLength: 0)
            Text(options.temperature(weather.temperatureC))
                .font(design.font(size: design.layout.style == .detailed ? 64 : 52, weight: .light))
                .foregroundStyle(design.colors.text)
            Spacer(minLength: 0)
            HStack(spacing: 6) {
                Image(systemName: weather.condition.symbolName)
                    .foregroundStyle(design.colors.accent)
                    .widgetAccentable()
                if options.showCondition {
                    Text(weather.condition.label).foregroundStyle(design.colors.secondaryText)
                }
            }
            .font(design.font(size: 13))
            // One element named after the condition, not the symbol.
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(weather.condition.label)
            if options.showHighLow {
                Text("H \(options.temperature(weather.highC))  L \(options.temperature(weather.lowC))")
                    .font(design.font(size: 13))
                    .foregroundStyle(design.colors.secondaryText)
                    .accessibilityLabel(Text("High \(options.temperature(weather.highC)), low \(options.temperature(weather.lowC))"))
            }
            if stale {
                Text("Updated \(weather.fetchedAt.formatted(date: .omitted, time: .shortened))")
                    .font(design.font(size: 11))
                    .foregroundStyle(design.colors.secondaryText)
            }
        }
        .lineLimit(1)
        .minimumScaleFactor(0.5)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: design.frameAlignment)
    }

    private func forecast(_ weather: WeatherData) -> some View {
        HStack(spacing: 0) {
            ForEach(weather.forecast.prefix(5), id: \.date) { day in
                VStack(spacing: 6) {
                    Text(day.date.formatted(.dateTime.weekday(.abbreviated)))
                        .font(design.font(size: 12))
                        .foregroundStyle(design.colors.secondaryText)
                    Image(systemName: day.condition.symbolName)
                        .foregroundStyle(design.colors.accent)
                    Text(options.temperature(day.highC))
                        .font(design.font(size: 14, weight: .bold))
                        .foregroundStyle(design.colors.text)
                }
                .frame(maxWidth: .infinity)
                // "Mon, Sunny, 24°" as one element.
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(Text(verbatim: [
                    day.date.formatted(.dateTime.weekday(.wide)),
                    day.condition.label,
                    options.temperature(day.highC),
                ].joined(separator: ", ")))
            }
        }
        .minimumScaleFactor(0.6)
    }
}
