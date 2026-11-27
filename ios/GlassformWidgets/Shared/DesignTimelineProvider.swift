import WidgetKit

struct DesignEntry: TimelineEntry {
    let date: Date
    let design: WidgetDesign
}

/// Clock timeline: one precomputed entry per minute for the next hour, then
/// one reload. iOS widgets can't tick every second, so seconds are not shown.
struct MinuteTimelineProvider<Intent: DesignChoosingIntent>: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> DesignEntry {
        DesignEntry(date: .now, design: Intent.widgetKind.defaultDesign)
    }

    func snapshot(for configuration: Intent, in context: Context) async -> DesignEntry {
        DesignEntry(date: .now, design: configuration.resolvedDesign)
    }

    func timeline(for configuration: Intent, in context: Context) async -> Timeline<DesignEntry> {
        let design = configuration.resolvedDesign
        let calendar = Calendar.current
        let start = calendar.dateInterval(of: .minute, for: .now)?.start ?? .now
        let entries = (0..<60).compactMap { offset in
            calendar.date(byAdding: .minute, value: offset, to: start)
                .map { DesignEntry(date: $0, design: design) }
        }
        return Timeline(entries: entries, policy: .atEnd)
    }
}
