import SwiftUI
import WidgetKit

struct ClockWidget: Widget {
    var body: some WidgetConfiguration {
        AppIntentConfiguration(
            kind: GlassWidgetKind.digitalClock.rawValue,
            intent: ClockDesignIntent.self,
            provider: MinuteTimelineProvider<ClockDesignIntent>()
        ) { entry in
            ClockWidgetView(entry: entry)
        }
        .configurationDisplayName("Glass Clock")
        .description("The time on glass, styled in Glassform.")
        .supportedFamilies([
            .systemSmall, .systemMedium, .systemLarge,
            .accessoryInline, .accessoryRectangular, .accessoryCircular,
        ])
        .contentMarginsDisabled()
    }
}

struct ClockWidgetView: View {
    let entry: DesignEntry
    @Environment(\.widgetFamily) private var family

    private var design: WidgetDesign { entry.design }

    var body: some View {
        switch family {
        case .accessoryInline:
            Text(design.timeString(entry.date))
                .containerBackground(for: .widget) { Color.clear }
        case .accessoryCircular:
            Text(design.timeString(entry.date))
                .font(.system(size: 15, weight: .semibold))
                .minimumScaleFactor(0.5)
                .containerBackground(for: .widget) { AccessoryWidgetBackground() }
        case .accessoryRectangular:
            VStack(alignment: .leading) {
                Text(design.timeString(entry.date)).font(.system(size: 30, weight: .semibold))
                Text(entry.date.formatted(.dateTime.weekday(.wide).day().month(.wide)))
                    .font(.caption)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .containerBackground(for: .widget) { Color.clear }
        default:
            homeScreen.glassContainer(design)
        }
    }

    private var timeSize: CGFloat {
        switch family {
        case .systemMedium: 64
        case .systemLarge: 96
        default: 46
        }
    }

    private var homeScreen: some View {
        let elegant = design.type == "clock"
        return VStack(alignment: design.horizontalAlignment, spacing: 4) {
            if elegant {
                Text(entry.date.formatted(.dateTime.weekday(.wide)).uppercased())
                    .font(design.font(size: 12, weight: .bold))
                    .foregroundStyle(design.colors.accent)
                    .widgetAccentable()
            }
            Text(design.timeString(entry.date))
                .font(design.font(size: elegant ? timeSize * 0.9 : timeSize))
                .monospacedDigit()
                .foregroundStyle(design.colors.text)
            if design.clock.showDate && (elegant || design.layout.style != .compact) {
                Text(
                    elegant
                        ? entry.date.formatted(.dateTime.day().month(.wide).year())
                        : entry.date.formatted(.dateTime.weekday(.wide).day().month(.wide))
                )
                .font(design.font(size: 15))
                .foregroundStyle(design.colors.secondaryText)
            }
        }
        .lineLimit(1)
        .minimumScaleFactor(0.4)
        .multilineTextAlignment(design.textAlignment)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: design.frameAlignment)
        .padding(design.layout.padding)
    }
}
