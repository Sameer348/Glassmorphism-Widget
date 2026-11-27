import AppIntents
import WidgetKit

/*
 * Widget configuration. Each widget kind has an intent with one optional
 * "Design" parameter holding a saved design id. Options are built from the
 * designs Flutter shared through the App Group.
 *
 * A plain String parameter is used rather than an AppEntity: entity lookup
 * failed to resolve stored choices ("not a registered AppEntity identifier")
 * in our extension setup, while string options persist reliably.
 */

/// A widget configuration that picks a design for one widget kind.
protocol DesignChoosingIntent: WidgetConfigurationIntent {
    static var widgetKind: GlassWidgetKind { get }
    var designId: String? { get }
}

extension DesignChoosingIntent {
    var resolvedDesign: WidgetDesign {
        WidgetSharedData.resolve(designId: designId, kind: Self.widgetKind)
    }
}

enum DesignOptions {
    /// Menu entries for [kind]. The edit time is part of the title because the
    /// widget's design menu shows titles only, and designs can share a name.
    static func items(for kind: GlassWidgetKind) -> IntentItemCollection<String> {
        let items = WidgetSharedData.designs(for: kind).compactMap { design -> IntentItem<String>? in
            guard let id = design.id else { return nil }
            let name = design.name.isEmpty ? design.widgetId : design.name
            let title: String
            if let edited = design.updatedAt?.formatted(date: .abbreviated, time: .shortened) {
                title = "\(name) · \(edited)"
            } else {
                title = name
            }
            return IntentItem(id, title: "\(title)")
        }
        return IntentItemCollection(sections: [IntentItemSection(items: items)])
    }
}

// One options provider per kind, so each widget only offers designs it can show.
struct ClockDesignOptions: DynamicOptionsProvider {
    func results() async throws -> IntentItemCollection<String> { DesignOptions.items(for: .digitalClock) }
}

struct DateDesignOptions: DynamicOptionsProvider {
    func results() async throws -> IntentItemCollection<String> { DesignOptions.items(for: .dateClock) }
}

struct BatteryDesignOptions: DynamicOptionsProvider {
    func results() async throws -> IntentItemCollection<String> { DesignOptions.items(for: .battery) }
}

struct WeatherDesignOptions: DynamicOptionsProvider {
    func results() async throws -> IntentItemCollection<String> { DesignOptions.items(for: .weather) }
}

struct CalendarDesignOptions: DynamicOptionsProvider {
    func results() async throws -> IntentItemCollection<String> { DesignOptions.items(for: .calendar) }
}

struct PhotoDesignOptions: DynamicOptionsProvider {
    func results() async throws -> IntentItemCollection<String> { DesignOptions.items(for: .photo) }
}

struct ClockDesignIntent: DesignChoosingIntent {
    static var title: LocalizedStringResource = "Choose Design"
    static var description = IntentDescription("Show one of your saved Glassform designs.")
    static let widgetKind = GlassWidgetKind.digitalClock

    @Parameter(title: "Design", optionsProvider: ClockDesignOptions())
    var designId: String?

    init() {}
}

struct DateDesignIntent: DesignChoosingIntent {
    static var title: LocalizedStringResource = "Choose Design"
    static var description = IntentDescription("Show one of your saved Glassform designs.")
    static let widgetKind = GlassWidgetKind.dateClock

    @Parameter(title: "Design", optionsProvider: DateDesignOptions())
    var designId: String?

    init() {}
}

struct BatteryDesignIntent: DesignChoosingIntent {
    static var title: LocalizedStringResource = "Choose Design"
    static var description = IntentDescription("Show one of your saved Glassform designs.")
    static let widgetKind = GlassWidgetKind.battery

    @Parameter(title: "Design", optionsProvider: BatteryDesignOptions())
    var designId: String?

    init() {}
}

struct WeatherDesignIntent: DesignChoosingIntent {
    static var title: LocalizedStringResource = "Choose Design"
    static var description = IntentDescription("Show one of your saved Glassform weather designs.")
    static let widgetKind = GlassWidgetKind.weather

    @Parameter(title: "Design", optionsProvider: WeatherDesignOptions())
    var designId: String?

    init() {}
}

struct CalendarDesignIntent: DesignChoosingIntent {
    static var title: LocalizedStringResource = "Choose Design"
    static var description = IntentDescription("Show one of your saved Glassform calendar designs.")
    static let widgetKind = GlassWidgetKind.calendar

    @Parameter(title: "Design", optionsProvider: CalendarDesignOptions())
    var designId: String?

    init() {}
}

struct PhotoDesignIntent: DesignChoosingIntent {
    static var title: LocalizedStringResource = "Choose Design"
    static var description = IntentDescription("Show one of your saved Glassform photo designs.")
    static let widgetKind = GlassWidgetKind.photo

    @Parameter(title: "Design", optionsProvider: PhotoDesignOptions())
    var designId: String?

    init() {}
}
