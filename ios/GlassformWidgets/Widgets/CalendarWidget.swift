import EventKit
import SwiftUI
import WidgetKit

struct CalendarEventItem: Identifiable {
    let id = UUID()
    let title: String
    let start: Date
    let isAllDay: Bool
    let color: Color?
}

struct CalendarEntry: TimelineEntry {
    let date: Date
    let design: WidgetDesign
    let events: [CalendarEventItem]
    let hasAccess: Bool
}

/// Reads upcoming events on the device. Only works after the user granted
/// calendar access in the app; nothing is stored or sent.
enum CalendarReader {
    static var hasAccess: Bool { EKEventStore.authorizationStatus(for: .event) == .fullAccess }

    static func upcoming(limit: Int, now: Date = .now) -> [CalendarEventItem] {
        guard hasAccess, limit > 0 else { return [] }
        let store = EKEventStore()
        let predicate = store.predicateForEvents(
            withStart: now, end: now.addingTimeInterval(7 * 24 * 3600), calendars: nil
        )
        // EventKit expands recurring events into occurrences.
        return store.events(matching: predicate)
            .filter { $0.endDate > now }
            .sorted { $0.startDate < $1.startDate }
            .prefix(limit)
            .map {
                CalendarEventItem(
                    title: ($0.title ?? "").isEmpty ? "—" : $0.title,
                    start: $0.startDate,
                    isAllDay: $0.isAllDay,
                    color: $0.calendar.map { Color(cgColor: $0.cgColor) }
                )
            }
    }
}

/// Refreshes every 30 minutes and at midnight, whichever comes first.
struct CalendarTimelineProvider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> CalendarEntry {
        CalendarEntry(date: .now, design: GlassWidgetKind.calendar.defaultDesign, events: [], hasAccess: true)
    }

    func snapshot(for configuration: CalendarDesignIntent, in context: Context) async -> CalendarEntry {
        let design = configuration.resolvedDesign
        return CalendarEntry(
            date: .now, design: design,
            events: CalendarReader.upcoming(limit: design.calendar.maxEvents + 2),
            hasAccess: CalendarReader.hasAccess
        )
    }

    func timeline(for configuration: CalendarDesignIntent, in context: Context) async -> Timeline<CalendarEntry> {
        let entry = await snapshot(for: configuration, in: context)
        let midnight = Calendar.current.startOfDay(for: .now.addingTimeInterval(24 * 3600))
        let next = min(midnight, Date.now.addingTimeInterval(30 * 60))
        return Timeline(entries: [entry], policy: .after(next))
    }
}

struct CalendarWidget: Widget {
    var body: some WidgetConfiguration {
        AppIntentConfiguration(
            kind: GlassWidgetKind.calendar.rawValue,
            intent: CalendarDesignIntent.self,
            provider: CalendarTimelineProvider()
        ) { entry in
            CalendarWidgetView(entry: entry)
        }
        .configurationDisplayName("Glass Calendar")
        .description("Today, the month, or your next events.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge, .accessoryRectangular])
        .contentMarginsDisabled()
    }
}

struct CalendarWidgetView: View {
    let entry: CalendarEntry
    @Environment(\.widgetFamily) private var family

    private var design: WidgetDesign { entry.design }

    var body: some View {
        switch family {
        case .accessoryRectangular:
            VStack(alignment: .leading, spacing: 2) {
                Text(entry.date.formatted(.dateTime.weekday(.wide).day().month(.abbreviated)))
                    .font(.headline)
                if let first = entry.events.first {
                    Text(first.title).lineLimit(1)
                    Text(timeLabel(first)).font(.caption)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .containerBackground(for: .widget) { Color.clear }
        default:
            content
                .padding(design.layout.padding)
                .glassContainer(design)
        }
    }

    @ViewBuilder private var content: some View {
        if design.layout.style == .detailed && family == .systemMedium {
            HStack(spacing: 16) {
                today.frame(maxWidth: .infinity)
                agenda(header: false).frame(maxWidth: .infinity)
            }
        } else {
            switch design.calendar.view {
            case .today: today
            case .month: month
            case .agenda: agenda(header: true)
            }
        }
    }

    private var today: some View {
        VStack(alignment: design.horizontalAlignment, spacing: 0) {
            Text(entry.date.formatted(.dateTime.weekday(.wide)).uppercased())
                .font(design.font(size: 13, weight: .bold))
                .foregroundStyle(design.colors.accent)
                .widgetAccentable()
            Text(entry.date.formatted(.dateTime.day()))
                .font(design.font(size: 76, weight: .light))
                .foregroundStyle(design.colors.text)
            Text(entry.date.formatted(.dateTime.month(.wide).year()))
                .font(design.font(size: 14))
                .foregroundStyle(design.colors.secondaryText)
        }
        .lineLimit(1)
        .minimumScaleFactor(0.4)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: design.frameAlignment)
    }

    private var month: some View {
        let calendar = Calendar.current
        let start = calendar.date(from: calendar.dateComponents([.year, .month], from: entry.date))!
        let days = calendar.range(of: .day, in: .month, for: start)!.count
        let firstWeekday = design.calendar.weekStartsMonday ? 2 : 1
        let leading = (calendar.component(.weekday, from: start) - firstWeekday + 7) % 7
        let cells: [Int?] = Array(repeating: nil, count: leading) + (1...days).map { $0 }
        let rows = stride(from: 0, to: cells.count, by: 7).map { Array(cells[$0..<min($0 + 7, cells.count)]) }
        let symbols = calendar.veryShortWeekdaySymbols
        let headers = (0..<7).map { symbols[(firstWeekday - 1 + $0) % 7] }
        let today = calendar.component(.day, from: entry.date)

        return VStack(alignment: .leading, spacing: 2) {
            Text(entry.date.formatted(.dateTime.month(.wide)))
                .font(design.font(size: 15, weight: .bold))
                .foregroundStyle(design.colors.accent)
            Grid(horizontalSpacing: 0, verticalSpacing: 0) {
                GridRow {
                    ForEach(headers.indices, id: \.self) { i in
                        Text(headers[i]).font(design.font(size: 10, weight: .bold))
                            .foregroundStyle(design.colors.secondaryText)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                }
                ForEach(rows.indices, id: \.self) { r in
                    GridRow {
                        ForEach(0..<7, id: \.self) { c in
                            let day = c < rows[r].count ? rows[r][c] : nil
                            Text(day.map(String.init) ?? "")
                                .font(design.font(size: 12, weight: day == today ? .bold : nil))
                                .foregroundStyle(design.colors.text)
                                .padding(3)
                                .background { if day == today { Circle().fill(design.colors.accent) } }
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                        }
                    }
                }
            }
        }
        .minimumScaleFactor(0.5)
    }

    private func agenda(header: Bool) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            if header {
                Text("Up next")
                    .font(design.font(size: 13, weight: .bold))
                    .foregroundStyle(design.colors.accent)
            }
            if !entry.hasAccess {
                Text("Allow calendar access in Glassform")
                    .font(design.font(size: 13)).foregroundStyle(design.colors.secondaryText)
            } else if entry.events.isEmpty {
                Text("No upcoming events")
                    .font(design.font(size: 13)).foregroundStyle(design.colors.secondaryText)
            } else {
                ForEach(entry.events.prefix(family == .systemLarge ? design.calendar.maxEvents + 2 : design.calendar.maxEvents)) { event in
                    HStack(spacing: 10) {
                        RoundedRectangle(cornerRadius: 2)
                            .fill(event.color ?? design.colors.accent)
                            .frame(width: 3, height: 28)
                        VStack(alignment: .leading, spacing: 0) {
                            Text(event.title)
                                .font(design.font(size: 14, weight: .medium))
                                .foregroundStyle(design.colors.text)
                            Text(timeLabel(event))
                                .font(design.font(size: 12))
                                .foregroundStyle(design.colors.secondaryText)
                        }
                        .lineLimit(1)
                    }
                }
            }
            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }

    private func timeLabel(_ event: CalendarEventItem) -> String {
        let calendar = Calendar.current
        let prefix: String
        if calendar.isDateInToday(event.start) || event.start < entry.date { prefix = "" }
        else if calendar.isDateInTomorrow(event.start) { prefix = String(localized: "Tomorrow") + " " }
        else { prefix = event.start.formatted(.dateTime.weekday(.abbreviated)) + " " }
        if event.isAllDay { return (prefix + String(localized: "All day")).trimmingCharacters(in: .whitespaces) }
        return prefix + event.start.formatted(date: .omitted, time: .shortened)
    }
}
