import ImageIO
import SwiftUI
import UIKit
import WidgetKit

/// Photos picked in the app, read from the App Group. No photo-library
/// access. Photos change only when designs change, so the timeline never
/// refreshes on its own.
struct PhotoTimelineProvider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> DesignEntry {
        DesignEntry(date: .now, design: GlassWidgetKind.photo.defaultDesign)
    }

    func snapshot(for configuration: PhotoDesignIntent, in context: Context) async -> DesignEntry {
        DesignEntry(date: .now, design: configuration.resolvedDesign)
    }

    func timeline(for configuration: PhotoDesignIntent, in context: Context) async -> Timeline<DesignEntry> {
        Timeline(entries: [DesignEntry(date: .now, design: configuration.resolvedDesign)], policy: .never)
    }
}

struct PhotoWidget: Widget {
    var body: some WidgetConfiguration {
        AppIntentConfiguration(
            kind: GlassWidgetKind.photo.rawValue,
            intent: PhotoDesignIntent.self,
            provider: PhotoTimelineProvider()
        ) { entry in
            PhotoWidgetView(design: entry.design)
        }
        .configurationDisplayName("Glass Photo")
        .description("Photos you choose in Glassform.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
        .contentMarginsDisabled()
    }
}

struct PhotoWidgetView: View {
    let design: WidgetDesign
    @Environment(\.widgetFamily) private var family

    /// Original placeholder gradients, same as the Flutter preview.
    private static let placeholders: [[Color]] = [
        [Color(argb: 0xFFFFB38A), Color(argb: 0xFF8B6CFF)],
        [Color(argb: 0xFF38C6F4), Color(argb: 0xFF3CCB8F)],
        [Color(argb: 0xFFFF6FAE), Color(argb: 0xFFFFD166)],
        [Color(argb: 0xFF4F8DFF), Color(argb: 0xFF1C1F26)],
    ]

    private var maxPixels: CGFloat { family == .systemLarge ? 900 : 600 }

    var body: some View {
        let collage = design.photo.photoCount > 1
        ZStack(alignment: .bottom) {
            if collage {
                Grid(horizontalSpacing: 6, verticalSpacing: 6) {
                    GridRow { tile(0); tile(1) }
                    GridRow { tile(2); tile(3) }
                }
            } else {
                tile(0)
            }
            if design.photo.photos.isEmpty {
                Text("Choose photos in Glassform")
                    .font(design.font(size: 13))
                    .foregroundStyle(design.colors.text)
                    .padding(.bottom, 8)
            }
        }
        .padding(design.layout.padding)
        .glassContainer(design)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(
            design.photo.photos.isEmpty ? Text("Choose photos in Glassform") : Text("Glass Photo")
        )
    }

    private func tile(_ index: Int) -> some View {
        let image = index < design.photo.photos.count
            ? Self.load(design.photo.photos[index], maxPixels: collage(index) ? maxPixels / 2 : maxPixels)
            : nil
        return Group {
            if let image {
                Image(uiImage: image).resizable().scaledToFill()
            } else {
                LinearGradient(
                    colors: Self.placeholders[index % Self.placeholders.count],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                )
                .overlay(
                    Image(systemName: "mountain.2.fill")
                        .foregroundStyle(.white.opacity(0.55))
                        .accessibilityHidden(true)
                )
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private func collage(_ index: Int) -> Bool { design.photo.photoCount > 1 }

    /// Downsampled decode keeps the widget well inside its memory limit.
    static func load(_ name: String, maxPixels: CGFloat) -> UIImage? {
        guard let url = WidgetSharedData.photoURL(name),
              let source = CGImageSourceCreateWithURL(url as CFURL, nil) else { return nil }
        let options: [CFString: Any] = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceThumbnailMaxPixelSize: maxPixels,
        ]
        guard let cgImage = CGImageSourceCreateThumbnailAtIndex(source, 0, options as CFDictionary) else { return nil }
        return UIImage(cgImage: cgImage)
    }
}
