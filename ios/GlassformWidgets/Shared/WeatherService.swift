import Foundation

/// Conditions Glassform draws; mirrors Dart and Kotlin.
enum WeatherCondition: String, Codable {
    case sunny, partlyCloudy, cloudy, rain, snow, storm

    /// Maps a MET Norway `symbol_code` such as `lightrainshowers_day`.
    init(metSymbol: String?) {
        let s = metSymbol?.split(separator: "_").first.map(String.init) ?? ""
        if s.contains("thunder") { self = .storm }
        else if s.contains("snow") || s.contains("sleet") { self = .snow }
        else if s.contains("rain") { self = .rain }
        else if s == "clearsky" { self = .sunny }
        else if s == "fair" || s == "partlycloudy" { self = .partlyCloudy }
        else { self = .cloudy }
    }

    var symbolName: String {
        switch self {
        case .sunny: "sun.max.fill"
        case .partlyCloudy: "cloud.sun.fill"
        case .cloudy: "cloud.fill"
        case .rain: "cloud.rain.fill"
        case .snow: "cloud.snow.fill"
        case .storm: "cloud.bolt.rain.fill"
        }
    }

    var label: String {
        switch self {
        case .sunny: String(localized: "Sunny")
        case .partlyCloudy: String(localized: "Partly cloudy")
        case .cloudy: String(localized: "Cloudy")
        case .rain: String(localized: "Rain")
        case .snow: String(localized: "Snow")
        case .storm: String(localized: "Storm")
        }
    }
}

struct ForecastDay: Codable, Equatable {
    let date: Date
    let condition: WeatherCondition
    let highC: Int
}

struct WeatherData: Codable, Equatable {
    let temperatureC: Int
    let highC: Int
    let lowC: Int
    let condition: WeatherCondition
    let forecast: [ForecastDay]
    let fetchedAt: Date
}

/// Parses MET Norway's `locationforecast/2.0/compact` response.
enum MetNorwayParser {
    static func parse(_ data: Data, calendar: Calendar = .current, fetchedAt: Date) -> WeatherData? {
        guard let root = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let series = (root["properties"] as? [String: Any])?["timeseries"] as? [[String: Any]]
        else { return nil }
        let iso = ISO8601DateFormatter()
        struct Point { let time: Date; let temp: Double; let symbol: String? }
        let points: [Point] = series.compactMap { entry in
            guard let time = (entry["time"] as? String).flatMap(iso.date(from:)),
                  let body = entry["data"] as? [String: Any],
                  let temp = ((body["instant"] as? [String: Any])?["details"] as? [String: Any])?["air_temperature"] as? Double
            else { return nil }
            let symbol = ["next_1_hours", "next_6_hours", "next_12_hours"].lazy.compactMap { key in
                ((body[key] as? [String: Any])?["summary"] as? [String: Any])?["symbol_code"] as? String
            }.first
            return Point(time: time, temp: temp, symbol: symbol)
        }
        guard let now = points.first else { return nil }
        let next24 = points.filter { $0.time <= now.time.addingTimeInterval(24 * 3600) }
        var days: [Date: [Point]] = [:]
        var order: [Date] = []
        for point in points {
            let day = calendar.startOfDay(for: point.time)
            if days[day] == nil { order.append(day) }
            days[day, default: []].append(point)
        }
        let forecast = order.prefix(5).compactMap { day -> ForecastDay? in
            guard let dayPoints = days[day], let high = dayPoints.map(\.temp).max() else { return nil }
            let noon = calendar.date(byAdding: .hour, value: 12, to: day) ?? day
            let closest = dayPoints.min { abs($0.time.timeIntervalSince(noon)) < abs($1.time.timeIntervalSince(noon)) }
            return ForecastDay(date: day, condition: WeatherCondition(metSymbol: closest?.symbol), highC: Int(high.rounded()))
        }
        return WeatherData(
            temperatureC: Int(now.temp.rounded()),
            highC: Int((next24.map(\.temp).max() ?? now.temp).rounded()),
            lowC: Int((next24.map(\.temp).min() ?? now.temp).rounded()),
            condition: WeatherCondition(metSymbol: now.symbol),
            forecast: forecast,
            fetchedAt: fetchedAt
        )
    }
}

/// The widget extension's only network client: MET Norway forecasts for a
/// chosen city. Sends only the city's coordinates rounded to 2 decimals and
/// the User-Agent MET requires. No identifiers, no cookies. Cached in the
/// App Group and not re-requested before MET's `Expires` time and at least
/// an hour.
enum WeatherService {
    // TODO(release): replace the placeholder contact URL (see DEVELOPMENT.md).
    static let userAgent = "Glassform/1.0 (+https://example.com/glassform)"
    private static let endpoint = "https://api.met.no/weatherapi/locationforecast/2.0/compact"
    private static let minInterval: TimeInterval = 3600

    private struct CacheEntry: Codable {
        let data: WeatherData
        let expiresAt: Date
        let lastModified: String?
    }

    static func round(_ value: Double) -> Double { (value * 100).rounded() / 100 }

    private static func key(_ lat: Double, _ lon: Double) -> String {
        String(format: "weather.%.2f,%.2f", lat, lon)
    }

    private static func entry(_ lat: Double, _ lon: Double) -> CacheEntry? {
        guard let raw = WidgetSharedData.defaults?.data(forKey: key(lat, lon)) else { return nil }
        return try? JSONDecoder().decode(CacheEntry.self, from: raw)
    }

    static func cached(lat: Double, lon: Double) -> WeatherData? {
        entry(round(lat), round(lon))?.data
    }

    /// True when the last attempt for this place failed recently and there
    /// is nothing cached to show.
    static func recentlyFailed(lat: Double, lon: Double) -> Bool {
        guard let at = WidgetSharedData.defaults?.object(forKey: failureKey(round(lat), round(lon))) as? Date
        else { return false }
        return Date().timeIntervalSince(at) < 2 * 3600
    }

    private static func failureKey(_ lat: Double, _ lon: Double) -> String { "failed." + key(lat, lon) }

    private static func recordFailure(_ lat: Double, _ lon: Double) {
        WidgetSharedData.defaults?.set(Date(), forKey: failureKey(lat, lon))
    }

    /// Fresh-enough data, fetching only when due. Never throws; on failure
    /// returns whatever is cached.
    static func load(lat: Double, lon: Double) async -> WeatherData? {
        let rLat = round(lat), rLon = round(lon)
        let previous = entry(rLat, rLon)
        let now = Date()
        if let previous, now < max(previous.expiresAt, previous.data.fetchedAt.addingTimeInterval(minInterval)) {
            return previous.data
        }
        guard let url = URL(string: String(format: "%@?lat=%.2f&lon=%.2f", endpoint, rLat, rLon)) else {
            return previous?.data
        }
        var request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 10)
        request.setValue(userAgent, forHTTPHeaderField: "User-Agent")
        if let lastModified = previous?.lastModified {
            request.setValue(lastModified, forHTTPHeaderField: "If-Modified-Since")
        }
        let session = URLSession(configuration: .ephemeral) // no cookies or disk cache
        guard let (body, response) = try? await session.data(for: request),
              let http = response as? HTTPURLResponse
        else { recordFailure(rLat, rLon); return previous?.data }

        let expires = (http.value(forHTTPHeaderField: "Expires")).flatMap(httpDate) ?? now.addingTimeInterval(minInterval)
        let data: WeatherData
        switch http.statusCode {
        case 304:
            guard let previous else { return nil }
            data = WeatherData(
                temperatureC: previous.data.temperatureC, highC: previous.data.highC,
                lowC: previous.data.lowC, condition: previous.data.condition,
                forecast: previous.data.forecast, fetchedAt: now
            )
        case 200:
            guard let parsed = MetNorwayParser.parse(body, fetchedAt: now) else {
                recordFailure(rLat, rLon)
                return previous?.data
            }
            data = parsed
        default:
            // 403 (bad User-Agent), 429, 5xx: keep cached data, retry next refresh.
            recordFailure(rLat, rLon)
            return previous?.data
        }
        let entry = CacheEntry(
            data: data, expiresAt: expires,
            lastModified: http.value(forHTTPHeaderField: "Last-Modified") ?? previous?.lastModified
        )
        if let encoded = try? JSONEncoder().encode(entry) {
            WidgetSharedData.defaults?.set(encoded, forKey: key(rLat, rLon))
        }
        WidgetSharedData.defaults?.removeObject(forKey: failureKey(rLat, rLon))
        return data
    }

    private static func httpDate(_ text: String) -> Date? {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(identifier: "GMT")
        formatter.dateFormat = "EEE, dd MMM yyyy HH:mm:ss zzz"
        return formatter.date(from: text)
    }
}
