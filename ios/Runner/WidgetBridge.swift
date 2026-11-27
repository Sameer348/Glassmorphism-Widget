import EventKit
import Flutter
import ImageIO
import UIKit
import UniformTypeIdentifiers
import WidgetKit

/// iOS end of the `com.qurat.glassform/widgets` channel. Shares saved designs
/// with the widget extension through the App Group; nothing leaves the device.
final class WidgetBridge {
    static let channelName = "com.qurat.glassform/widgets"
    /// Must match the App Group in both targets' entitlements.
    static let appGroup = "group.com.qurat.glassform"

    private let channel: FlutterMethodChannel
    private var observer: NSObjectProtocol?

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(name: Self.channelName, binaryMessenger: messenger)
        channel.setMethodCallHandler { [weak self] call, result in
            self?.handle(call, result: result)
        }
        // The extension can't always read the battery itself; keep a fresh
        // snapshot whenever the app comes to the foreground.
        observer = NotificationCenter.default.addObserver(
            forName: UIApplication.didBecomeActiveNotification, object: nil, queue: .main
        ) { _ in
            Self.saveBatterySnapshot()
            WidgetCenter.shared.reloadTimelines(ofKind: "battery")
        }
    }

    deinit {
        if let observer { NotificationCenter.default.removeObserver(observer) }
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "syncDesigns":
            guard let args = call.arguments as? [String: Any],
                  let document = args["document"] as? String,
                  let data = document.data(using: .utf8)
            else {
                result(FlutterError(code: "bad_args", message: "Missing document", details: nil))
                return
            }
            guard let defaults = UserDefaults(suiteName: Self.appGroup) else {
                result(FlutterError(code: "no_app_group", message: "App Group unavailable", details: nil))
                return
            }
            Self.saveBatterySnapshot()
            // Unchanged designs (e.g. every app launch): only the battery
            // widget needs its fresh snapshot; skip reloading the rest.
            if defaults.data(forKey: "designs") == data {
                WidgetCenter.shared.reloadTimelines(ofKind: "battery")
                result(nil)
                return
            }
            defaults.set(data, forKey: "designs")
            Self.prunePhotos(keeping: Self.referencedPhotos(in: data))
            WidgetCenter.shared.reloadAllTimelines()
            result(nil)
        case "placedWidgets":
            WidgetCenter.shared.getCurrentConfigurations { outcome in
                let widgets = (try? outcome.get()) ?? []
                let placed: [[String: Any]] = widgets.enumerated().map { index, info in
                    // iOS doesn't expose a stable id; the chosen design lives in
                    // the widget's own configuration, so only the kind is reported.
                    ["appWidgetId": index, "kind": info.kind]
                }
                DispatchQueue.main.async { result(placed) }
            }
        case "photoDirectory":
            result(Self.photoDirectory()?.path)
        case "importPhoto":
            guard let args = call.arguments as? [String: Any], let path = args["path"] as? String else {
                result(FlutterError(code: "bad_args", message: "Missing path", details: nil))
                return
            }
            DispatchQueue.global(qos: .userInitiated).async {
                let name = Self.importPhoto(at: URL(fileURLWithPath: path))
                DispatchQueue.main.async {
                    if let name { result(name) }
                    else { result(FlutterError(code: "import_failed", message: "Could not import photo", details: nil)) }
                }
            }
        case "calendarAccess":
            result(Self.calendarAccess())
        case "requestCalendarAccess":
            EKEventStore().requestFullAccessToEvents { _, _ in
                DispatchQueue.main.async {
                    WidgetCenter.shared.reloadTimelines(ofKind: "calendar")
                    result(Self.calendarAccess())
                }
            }
        case "canRequestPin", "requestPin", "assignDesign":
            // iOS has no API for apps to place widgets or change their configuration.
            result(false)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    static func calendarAccess() -> String {
        switch EKEventStore.authorizationStatus(for: .event) {
        case .fullAccess: "granted"
        case .notDetermined: "notDetermined"
        default: "denied" // denied, restricted, write-only
        }
    }

    /// Photos for widgets, in the App Group so the extension can read them.
    static func photoDirectory() -> URL? {
        guard let container = FileManager.default
            .containerURL(forSecurityApplicationGroupIdentifier: appGroup) else { return nil }
        let directory = container.appendingPathComponent("widget_photos", isDirectory: true)
        try? FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        return directory
    }

    /// Re-encodes a picked image: downscaled to 1080 px, orientation applied,
    /// written as a new JPEG with no metadata (no EXIF, GPS or camera data).
    static func importPhoto(at source: URL) -> String? {
        guard let directory = photoDirectory(),
              let image = CGImageSourceCreateWithURL(source as CFURL, nil) else { return nil }
        let thumbnailOptions: [CFString: Any] = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceThumbnailMaxPixelSize: 1080,
        ]
        guard let cgImage = CGImageSourceCreateThumbnailAtIndex(image, 0, thumbnailOptions as CFDictionary)
        else { return nil }
        let name = UUID().uuidString.replacingOccurrences(of: "-", with: "").lowercased() + ".jpg"
        let target = directory.appendingPathComponent(name)
        guard let destination = CGImageDestinationCreateWithURL(
            target as CFURL, UTType.jpeg.identifier as CFString, 1, nil) else { return nil }
        // Only compression is set: no metadata dictionary is copied over.
        let properties: [CFString: Any] = [kCGImageDestinationLossyCompressionQuality: 0.85]
        CGImageDestinationAddImage(destination, cgImage, properties as CFDictionary)
        return CGImageDestinationFinalize(destination) ? name : nil
    }

    static func referencedPhotos(in document: Data) -> Set<String> {
        guard let root = try? JSONSerialization.jsonObject(with: document) as? [String: Any],
              let designs = root["designs"] as? [String: Any] else { return [] }
        var names = Set<String>()
        for case let design as [String: Any] in designs.values {
            let photos = (design["options"] as? [String: Any])?["photos"] as? [String] ?? []
            names.formUnion(photos)
        }
        return names
    }

    /// Deletes photo copies no saved design uses. Files younger than an hour
    /// are kept, since an unsaved editor draft may still use them.
    static func prunePhotos(keeping names: Set<String>) {
        guard let directory = photoDirectory(),
              let files = try? FileManager.default.contentsOfDirectory(
                at: directory, includingPropertiesForKeys: [.contentModificationDateKey])
        else { return }
        for file in files where !names.contains(file.lastPathComponent) {
            let modified = (try? file.resourceValues(forKeys: [.contentModificationDateKey]))?
                .contentModificationDate ?? .distantPast
            if Date().timeIntervalSince(modified) > 3600 { try? FileManager.default.removeItem(at: file) }
        }
    }

    static func saveBatterySnapshot() {
        let device = UIDevice.current
        device.isBatteryMonitoringEnabled = true
        guard device.batteryLevel >= 0,
              let defaults = UserDefaults(suiteName: appGroup)
        else { return }
        defaults.set(Double(device.batteryLevel), forKey: "battery.level")
        defaults.set(
            device.batteryState == .charging || device.batteryState == .full,
            forKey: "battery.charging"
        )
        defaults.set(Date().timeIntervalSince1970, forKey: "battery.date")
    }
}
