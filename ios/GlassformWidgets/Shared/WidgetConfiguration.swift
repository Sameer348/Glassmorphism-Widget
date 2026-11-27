import SwiftUI

// Swift mirror of the Flutter `WidgetConfig` JSON contract (schema v1).
// Only fields iOS widgets render are modelled. Every field defaults to the
// same value as the Dart model, so partial or older documents still load.

struct GlassStyle: Equatable {
    var tint: Color = .white
    var opacity: Double = 0.16
    var borderEnabled = true
    var borderOpacity: Double = 0.22
    var borderWidth: Double = 1
    var gradientEnabled = false
    var gradientColor: Color = Color(argb: 0xFF8B6CFF)
}

struct WidgetColors: Equatable {
    var text: Color = .white
    var secondaryText: Color = Color(argb: 0xB3FFFFFF)
    var accent: Color = Color(argb: 0xFF8B6CFF)
}

enum WidgetFont: String { case system, serif, mono }
enum WidgetFontWeight: String { case light, regular, medium, bold }
enum WidgetAlignment: String { case start, center, end }
enum LayoutStyle: String { case compact, standard, detailed }
enum TimeFormat: String { case system, h12, h24 }
enum BatteryDisplay: String { case text, ring }
enum TemperatureUnit: String { case system, celsius, fahrenheit }

struct WidgetTypography: Equatable {
    var font: WidgetFont = .system
    var weight: WidgetFontWeight = .regular
    var scale: Double = 1
}

struct WidgetLayout: Equatable {
    var alignment: WidgetAlignment = .start
    var padding: Double = 16
    var style: LayoutStyle = .standard
}

struct ClockOptions: Equatable {
    var timeFormat: TimeFormat = .system
    var showDate = true
}

struct BatteryOptions: Equatable {
    var display: BatteryDisplay = .text
    var showChargingStatus = true
}

struct WeatherOptions: Equatable {
    var unit: TemperatureUnit = .system
    var showCondition = true
    var showForecast = false
    var showHighLow = true
    var placeName = ""
    var latitude: Double?
    var longitude: Double?

    var hasPlace: Bool {
        guard !placeName.isEmpty, let latitude, let longitude else { return false }
        return (-90...90).contains(latitude) && (-180...180).contains(longitude)
    }

    func temperature(_ celsius: Int) -> String {
        let fahrenheit: Bool = switch unit {
        case .fahrenheit: true
        case .celsius: false
        case .system: ["US", "LR", "BS", "BZ", "KY", "PW"].contains(Locale.current.region?.identifier ?? "")
        }
        return "\(fahrenheit ? Int((Double(celsius) * 9 / 5 + 32).rounded()) : celsius)°"
    }
}

enum CalendarView: String { case today, month, agenda }

struct CalendarOptions: Equatable {
    var view: CalendarView = .today
    var maxEvents = 3
    var weekStartsMonday = true
}

struct PhotoOptions: Equatable {
    var photoCount = 1
    var photos: [String] = []
}

struct WidgetDesign: Equatable, Identifiable {
    /// Saved design id, or nil for a built-in default look.
    var id: String?
    var widgetId: String
    var type: String
    var name: String
    var updatedAt: Date?
    var glass = GlassStyle()
    var colors = WidgetColors()
    var typography = WidgetTypography()
    var layout = WidgetLayout()
    var clock = ClockOptions()
    var battery = BatteryOptions()
    var weather = WeatherOptions()
    var calendar = CalendarOptions()
    var photo = PhotoOptions()
}

enum WidgetDesignParser {
    static let supportedSchemaVersion = 1

    /// Parses `{"schemaVersion": 1, "designs": {id: config}}` written by Flutter.
    static func parseDocument(_ data: Data?) -> [String: WidgetDesign] {
        guard let data,
              let root = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let designs = root["designs"] as? [String: Any]
        else { return [:] }
        var result: [String: WidgetDesign] = [:]
        for (key, value) in designs {
            if let json = value as? [String: Any], let design = parse(json) {
                result[key] = design
            }
        }
        return result
    }

    /// Returns nil for anything it cannot trust, including newer schemas.
    static func parse(_ json: [String: Any]) -> WidgetDesign? {
        guard let version = json["schemaVersion"] as? Int,
              (1...supportedSchemaVersion).contains(version),
              let id = json["id"] as? String, !id.isEmpty,
              let type = json["type"] as? String, !type.isEmpty
        else { return nil }
        let glass = json["glass"] as? [String: Any] ?? [:]
        let colors = json["colors"] as? [String: Any] ?? [:]
        let typography = json["typography"] as? [String: Any] ?? [:]
        let layout = json["layout"] as? [String: Any] ?? [:]
        let options = json["options"] as? [String: Any] ?? [:]
        let g = GlassStyle(), c = WidgetColors(), t = WidgetTypography(), l = WidgetLayout()
        return WidgetDesign(
            id: id,
            widgetId: json["widgetId"] as? String ?? "",
            type: type,
            name: json["name"] as? String ?? "",
            updatedAt: date(json["updatedAt"]),
            glass: GlassStyle(
                tint: color(glass["tint"]) ?? g.tint,
                opacity: number(glass["opacity"], g.opacity, 0...1),
                borderEnabled: glass["borderEnabled"] as? Bool ?? g.borderEnabled,
                borderOpacity: number(glass["borderOpacity"], g.borderOpacity, 0...1),
                borderWidth: number(glass["borderWidth"], g.borderWidth, 0...8),
                gradientEnabled: glass["gradientEnabled"] as? Bool ?? g.gradientEnabled,
                gradientColor: color(glass["gradientColor"]) ?? g.gradientColor
            ),
            colors: WidgetColors(
                text: color(colors["text"]) ?? c.text,
                secondaryText: color(colors["secondaryText"]) ?? c.secondaryText,
                accent: color(colors["accent"]) ?? c.accent
            ),
            typography: WidgetTypography(
                font: WidgetFont(rawValue: typography["font"] as? String ?? "") ?? t.font,
                weight: WidgetFontWeight(rawValue: typography["weight"] as? String ?? "") ?? t.weight,
                scale: number(typography["scale"], t.scale, 0.5...2)
            ),
            layout: WidgetLayout(
                alignment: WidgetAlignment(rawValue: layout["alignment"] as? String ?? "") ?? l.alignment,
                padding: number(layout["padding"], l.padding, 0...40),
                style: LayoutStyle(rawValue: layout["style"] as? String ?? "") ?? l.style
            ),
            clock: ClockOptions(
                timeFormat: TimeFormat(rawValue: options["timeFormat"] as? String ?? "") ?? .system,
                showDate: options["showDate"] as? Bool ?? true
            ),
            battery: BatteryOptions(
                display: BatteryDisplay(rawValue: options["display"] as? String ?? "") ?? .text,
                showChargingStatus: options["showChargingStatus"] as? Bool ?? true
            ),
            weather: WeatherOptions(
                unit: TemperatureUnit(rawValue: options["unit"] as? String ?? "") ?? .system,
                showCondition: options["showCondition"] as? Bool ?? true,
                showForecast: options["showForecast"] as? Bool ?? false,
                showHighLow: options["showHighLow"] as? Bool ?? true,
                placeName: options["placeName"] as? String ?? "",
                latitude: (options["latitude"] as? NSNumber)?.doubleValue,
                longitude: (options["longitude"] as? NSNumber)?.doubleValue
            ),
            calendar: CalendarOptions(
                view: CalendarView(rawValue: options["view"] as? String ?? "") ?? .today,
                maxEvents: min(max(options["maxEvents"] as? Int ?? 3, 1), 8),
                weekStartsMonday: options["weekStartsMonday"] as? Bool ?? true
            ),
            photo: PhotoOptions(
                photoCount: min(max(options["photoCount"] as? Int ?? 1, 1), 4),
                photos: (options["photos"] as? [String] ?? []).filter { !$0.isEmpty }
            )
        )
    }

    /// Parses `#AARRGGBB` or `#RRGGBB`.
    static func argb(_ value: String?) -> UInt32? {
        guard let value, value.hasPrefix("#") else { return nil }
        let hex = String(value.dropFirst())
        let full: String
        switch hex.count {
        case 6: full = "FF" + hex
        case 8: full = hex
        default: return nil
        }
        return UInt32(full, radix: 16)
    }

    /// Parses Dart ISO-8601 timestamps: UTC (`…Z`) or older offset-less
    /// local values, with any number of fractional digits.
    static func date(_ value: Any?) -> Date? {
        guard let text = value as? String, text.count >= 19 else { return nil }
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        formatter.timeZone = text.hasSuffix("Z") ? TimeZone(identifier: "UTC") : .current
        return formatter.date(from: String(text.prefix(19)))
    }

    private static func color(_ value: Any?) -> Color? {
        argb(value as? String).map(Color.init(argb:))
    }

    private static func number(_ value: Any?, _ fallback: Double, _ range: ClosedRange<Double>) -> Double {
        guard let number = value as? NSNumber else { return fallback }
        return min(max(number.doubleValue, range.lowerBound), range.upperBound)
    }
}

extension Color {
    init(argb: UInt32) {
        self.init(
            .sRGB,
            red: Double((argb >> 16) & 0xFF) / 255,
            green: Double((argb >> 8) & 0xFF) / 255,
            blue: Double(argb & 0xFF) / 255,
            opacity: Double((argb >> 24) & 0xFF) / 255
        )
    }
}
