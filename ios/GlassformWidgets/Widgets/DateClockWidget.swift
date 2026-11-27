import SwiftUI
import WidgetKit

struct DateClockWidget: Widget {
    var body: some WidgetConfiguration {
        AppIntentConfiguration(
            kind: GlassWidgetKind.dateClock.rawValue,
            intent: DateDesignIntent.self,
            provider: MinuteTimelineProvider<DateDesignIntent>()
        ) { entry in
            DateClockWidgetView(entry: entry)
        }
        .configurationDisplayName("Glass Date and Time")
        .description("Today's date with the time.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryRectangular])
        .contentMarginsDisabled()
    }
}

struct DateClockWidgetView: View {
    let entry: DesignEntry
    @Environment(\.widgetFamily) private var family

    private var design: WidgetDesign { entry.design }

    var body: some View {
        switch family {
        case .accessoryRectangular:
            VStack(alignment: .leading) {
                Text(entry.date.formatted(.dateTime.weekday(.wide).day().month(.wide)))
                    .font(.headline)
                Text(design.timeString(entry.date)).font(.title2)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .containerBackground(for: .widget) { Color.clear }
        case .systemMedium:
            HStack(spacing: 16) {
                dateColumn(daySize: 72)
                time(size: 44).frame(maxWidth: .infinity)
            }
            .padding(design.layout.padding)
            .glassContainer(design)
        default:
            VStack(alignment: design.horizontalAlignment, spacing: 2) {
                dateColumn(daySize: 56)
                time(size: 22)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: design.frameAlignment)
            .padding(design.layout.padding)
            .glassContainer(design)
        }
    }

    private func dateColumn(daySize: CGFloat) -> some View {
        VStack(alignment: design.horizontalAlignment, spacing: 0) {
            Text(entry.date.formatted(.dateTime.weekday(.abbreviated)).uppercased())
                .font(design.font(size: 13, weight: .bold))
                .foregroundStyle(design.colors.accent)
                .widgetAccentable()
            Text(entry.date.formatted(.dateTime.day()))
                .font(design.font(size: daySize, weight: .light))
                .foregroundStyle(design.colors.text)
            Text(entry.date.formatted(.dateTime.month(.wide)))
                .font(design.font(size: 14))
                .foregroundStyle(design.colors.secondaryText)
        }
        .lineLimit(1)
        .minimumScaleFactor(0.4)
        .frame(maxWidth: .infinity, alignment: design.frameAlignment)
    }

    private func time(size: CGFloat) -> some View {
        Text(design.timeString(entry.date))
            .font(design.font(size: size))
            .monospacedDigit()
            .foregroundStyle(design.colors.text)
            .lineLimit(1)
            .minimumScaleFactor(0.4)
    }
}
