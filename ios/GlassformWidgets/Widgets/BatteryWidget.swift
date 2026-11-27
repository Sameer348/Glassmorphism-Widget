import SwiftUI
import UIKit
import WidgetKit

struct BatteryEntry: TimelineEntry {
    let date: Date
    let design: WidgetDesign
    /// Nil when no reading is available yet.
    let reading: BatteryReading?
}

struct BatteryReading {
    let level: Double
    let isCharging: Bool
    /// False when it comes from the app's last saved snapshot.
    let isLive: Bool
    let measuredAt: Date
}

/// Reads battery state on demand: live from UIDevice when the extension can,
/// otherwise the snapshot the app saves each time it is opened.
enum BatteryReader {
    static func read() -> BatteryReading? {
        let device = UIDevice.current
        device.isBatteryMonitoringEnabled = true
        let level = Double(device.batteryLevel)
        if level >= 0 {
            let charging = device.batteryState == .charging || device.batteryState == .full
            return BatteryReading(level: level, isCharging: charging, isLive: true, measuredAt: .now)
        }
        guard let snapshot = WidgetSharedData.battery() else { return nil }
        return BatteryReading(
            level: snapshot.level, isCharging: snapshot.isCharging,
            isLive: false, measuredAt: snapshot.date
        )
    }
}

/// Refreshes every 30 minutes; never monitors continuously.
struct BatteryTimelineProvider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> BatteryEntry {
        BatteryEntry(
            date: .now, design: GlassWidgetKind.battery.defaultDesign,
            reading: BatteryReading(level: 0.76, isCharging: true, isLive: true, measuredAt: .now)
        )
    }

    func snapshot(for configuration: BatteryDesignIntent, in context: Context) async -> BatteryEntry {
        BatteryEntry(date: .now, design: configuration.resolvedDesign, reading: BatteryReader.read())
    }

    func timeline(for configuration: BatteryDesignIntent, in context: Context) async -> Timeline<BatteryEntry> {
        let entry = await snapshot(for: configuration, in: context)
        return Timeline(entries: [entry], policy: .after(.now.addingTimeInterval(30 * 60)))
    }
}

struct BatteryWidget: Widget {
    var body: some WidgetConfiguration {
        AppIntentConfiguration(
            kind: GlassWidgetKind.battery.rawValue,
            intent: BatteryDesignIntent.self,
            provider: BatteryTimelineProvider()
        ) { entry in
            BatteryWidgetView(entry: entry)
        }
        .configurationDisplayName("Glass Battery")
        .description("Battery level and charging status.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryCircular])
        .contentMarginsDisabled()
    }
}

struct BatteryWidgetView: View {
    let entry: BatteryEntry
    @Environment(\.widgetFamily) private var family

    private var design: WidgetDesign { entry.design }
    private var level: Double { entry.reading?.level ?? 0 }
    private var percent: String {
        entry.reading.map { "\(Int(($0.level * 100).rounded()))%" } ?? "--%"
    }

    private var symbol: String {
        guard let reading = entry.reading else { return "battery.0percent" }
        if reading.isCharging { return "battery.100percent.bolt" }
        switch reading.level {
        case 0.88...: return "battery.100percent"
        case 0.63...: return "battery.75percent"
        case 0.38...: return "battery.50percent"
        case 0.13...: return "battery.25percent"
        default: return "battery.0percent"
        }
    }

    /// Charging state, or when a reading came from the app's last snapshot.
    private var statusText: String? {
        guard let reading = entry.reading else { return String(localized: "Open Glassform to update") }
        if !reading.isLive {
            let time = reading.measuredAt.formatted(date: .omitted, time: .shortened)
            return String(localized: "As of \(time)")
        }
        guard design.battery.showChargingStatus else { return nil }
        return reading.isCharging ? String(localized: "Charging") : String(localized: "On battery")
    }

    var body: some View {
        switch family {
        case .accessoryCircular:
            Gauge(value: level) {
                Image(systemName: symbol)
            } currentValueLabel: {
                Text(entry.reading.map { "\(Int(($0.level * 100).rounded()))" } ?? "--")
            }
            .gaugeStyle(.accessoryCircular)
            .containerBackground(for: .widget) { AccessoryWidgetBackground() }
        default:
            Group {
                if design.battery.display == .ring { ring } else { text }
            }
            .padding(design.layout.padding)
            .glassContainer(design)
            .accessibilityElement(children: .combine)
            .accessibilityLabel("Battery \(percent)")
            .accessibilityValue(statusText ?? "")
        }
    }

    private var text: some View {
        VStack(alignment: design.horizontalAlignment, spacing: 6) {
            Image(systemName: symbol)
                .font(.system(size: 24))
                .foregroundStyle(design.colors.accent)
                .widgetAccentable()
            Spacer(minLength: 0)
            Text(percent)
                .font(design.font(size: 52))
                .monospacedDigit()
                .foregroundStyle(design.colors.text)
                .minimumScaleFactor(0.4)
            if design.layout.style == .detailed {
                GeometryReader { proxy in
                    ZStack(alignment: .leading) {
                        Capsule().fill(design.colors.text.opacity(0.14))
                        Capsule().fill(design.colors.accent)
                            .frame(width: proxy.size.width * level)
                    }
                }
                .frame(height: 8)
            }
            if let statusText {
                Text(statusText)
                    .font(design.font(size: 13))
                    .foregroundStyle(design.colors.secondaryText)
                    .minimumScaleFactor(0.6)
            }
        }
        .lineLimit(1)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: design.frameAlignment)
    }

    private var ring: some View {
        ZStack {
            Circle().stroke(design.colors.text.opacity(0.14), lineWidth: 11)
            Circle()
                .trim(from: 0, to: level)
                .stroke(design.colors.accent, style: StrokeStyle(lineWidth: 11, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .widgetAccentable()
            VStack(spacing: 0) {
                if entry.reading?.isCharging == true {
                    Image(systemName: "bolt.fill").foregroundStyle(design.colors.accent)
                }
                Text(percent)
                    .font(design.font(size: 28, weight: .medium))
                    .foregroundStyle(design.colors.text)
                    .minimumScaleFactor(0.5)
            }
        }
        .padding(6)
    }
}
