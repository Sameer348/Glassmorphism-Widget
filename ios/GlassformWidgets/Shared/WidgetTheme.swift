import SwiftUI
import WidgetKit

/// The widget's glass surface, mirroring Flutter's `GlassWidgetFrame`: a
/// diagonal gradient from the tint (opacity x1.4) to the tint or gradient
/// color (opacity x0.8) with a white border.
///
/// iOS widgets can't see the wallpaper, so the gradient sits on a base
/// matching the app's backdrop. In iOS 26's tinted and clear Home Screen
/// styles, the system removes this background and renders its own glass.
struct GlassBackground: View {
    let glass: GlassStyle
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        let base = colorScheme == .dark ? Color(argb: 0xFF151933) : Color(argb: 0xFFE7EAF7)
        ZStack {
            base
            LinearGradient(
                colors: [
                    glass.tint.opacity(min(glass.opacity * 1.4, 1)),
                    (glass.gradientEnabled ? glass.gradientColor : glass.tint)
                        .opacity(min(glass.opacity * 0.8, 1)),
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            if glass.borderEnabled {
                // The system owns the widget's corner shape; follow it.
                ContainerRelativeShape()
                    .strokeBorder(Color.white.opacity(glass.borderOpacity), lineWidth: glass.borderWidth)
            }
        }
    }
}

extension WidgetDesign {
    func font(size: CGFloat, weight override: WidgetFontWeight? = nil) -> Font {
        let design: Font.Design = switch typography.font {
        case .system: .default
        case .serif: .serif
        case .mono: .monospaced
        }
        let weight: Font.Weight = switch override ?? typography.weight {
        case .light: .light
        case .regular: .regular
        case .medium: .medium
        case .bold: .bold
        }
        return .system(size: size * typography.scale, weight: weight, design: design)
    }

    var horizontalAlignment: HorizontalAlignment {
        switch layout.alignment {
        case .start: .leading
        case .center: .center
        case .end: .trailing
        }
    }

    var frameAlignment: Alignment {
        switch layout.alignment {
        case .start: .leading
        case .center: .center
        case .end: .trailing
        }
    }

    var textAlignment: TextAlignment {
        switch layout.alignment {
        case .start: .leading
        case .center: .center
        case .end: .trailing
        }
    }

    /// Time string honouring the design's 12/24-hour choice.
    func timeString(_ date: Date) -> String {
        let formatter = DateFormatter()
        switch clock.timeFormat {
        case .system: formatter.setLocalizedDateFormatFromTemplate("jmm")
        case .h12: formatter.setLocalizedDateFormatFromTemplate("hmm")
        case .h24: formatter.setLocalizedDateFormatFromTemplate("HHmm")
        }
        return formatter.string(from: date)
    }
}

extension View {
    /// Applies the design's glass as the widget's container background.
    func glassContainer(_ design: WidgetDesign) -> some View {
        containerBackground(for: .widget) { GlassBackground(glass: design.glass) }
    }
}
