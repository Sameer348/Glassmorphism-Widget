import Foundation

/// Native widget kinds. Raw values match `NativeWidgetKind` in Dart and the
/// WidgetKit `kind` strings.
enum GlassWidgetKind: String, CaseIterable {
    case digitalClock, dateClock, battery, weather, calendar, photo

    var types: Set<String> {
        switch self {
        case .digitalClock: return ["digitalClock", "clock"]
        case .dateClock: return ["date"]
        case .battery: return ["battery"]
        case .weather: return ["weather"]
        case .calendar: return ["calendar"]
        case .photo: return ["photo"]
        }
    }

    func accepts(_ design: WidgetDesign) -> Bool { types.contains(design.type) }

    /// Look used until the user picks a saved design; mirrors the catalog.
    var defaultDesign: WidgetDesign {
        switch self {
        case .digitalClock:
            return WidgetDesign(
                id: nil, widgetId: "clock_minimal_digital", type: "digitalClock",
                name: "Minimal Digital",
                typography: WidgetTypography(weight: .light),
                layout: WidgetLayout(alignment: .center, style: .compact),
                clock: ClockOptions(showDate: false)
            )
        case .dateClock:
            return WidgetDesign(id: nil, widgetId: "clock_date_time", type: "date", name: "Date + Time")
        case .battery:
            return WidgetDesign(
                id: nil, widgetId: "battery_charging", type: "battery",
                name: "Battery + Charging",
                layout: WidgetLayout(style: .detailed)
            )
        case .weather:
            // No place yet: the widget asks the user to choose one in the app.
            return WidgetDesign(id: nil, widgetId: "weather_current", type: "weather", name: "Current Weather")
        case .calendar:
            return WidgetDesign(
                id: nil, widgetId: "calendar_today", type: "calendar", name: "Today",
                layout: WidgetLayout(alignment: .center)
            )
        case .photo:
            // No photos yet: shows a prompt to choose them in the app.
            return WidgetDesign(id: nil, widgetId: "photo_single", type: "photo", name: "Single Photo")
        }
    }
}

/// Last battery reading saved by the app, for when the extension can't read it.
struct BatterySnapshot {
    var level: Double
    var isCharging: Bool
    var date: Date
}

/// Data shared between the app and the widget extension through the App
/// Group container. Stays on this device.
enum WidgetSharedData {
    /// Must match the App Group in both targets' entitlements.
    static let appGroup = "group.com.qurat.glassform"

    private static let designsKey = "designs"
    private static let batteryLevelKey = "battery.level"
    private static let batteryChargingKey = "battery.charging"
    private static let batteryDateKey = "battery.date"

    static var defaults: UserDefaults? { UserDefaults(suiteName: appGroup) }

    static func saveDesignsDocument(_ data: Data) {
        defaults?.set(data, forKey: designsKey)
    }

    static func designs() -> [String: WidgetDesign] {
        WidgetDesignParser.parseDocument(defaults?.data(forKey: designsKey))
    }

    static func designs(for kind: GlassWidgetKind) -> [WidgetDesign] {
        designs().values.filter(kind.accepts)
            .sorted { ($0.updatedAt ?? .distantPast) > ($1.updatedAt ?? .distantPast) }
    }

    /// The chosen design if it still exists and fits [kind]; otherwise the default look.
    static func resolve(designId: String?, kind: GlassWidgetKind) -> WidgetDesign {
        guard let designId, let design = designs()[designId], kind.accepts(design) else {
            return kind.defaultDesign
        }
        return design
    }

    static func saveBattery(_ snapshot: BatterySnapshot) {
        defaults?.set(snapshot.level, forKey: batteryLevelKey)
        defaults?.set(snapshot.isCharging, forKey: batteryChargingKey)
        defaults?.set(snapshot.date.timeIntervalSince1970, forKey: batteryDateKey)
    }

    /// Photos picked in the app, stored in the App Group.
    static func photoURL(_ name: String) -> URL? {
        guard !name.isEmpty, !name.contains("/"), !name.contains(".."),
              let container = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: appGroup)
        else { return nil }
        return container.appendingPathComponent("widget_photos/\(name)")
    }

    static func battery() -> BatterySnapshot? {
        guard let defaults, defaults.object(forKey: batteryLevelKey) != nil else { return nil }
        return BatterySnapshot(
            level: defaults.double(forKey: batteryLevelKey),
            isCharging: defaults.bool(forKey: batteryChargingKey),
            date: Date(timeIntervalSince1970: defaults.double(forKey: batteryDateKey))
        )
    }
}
