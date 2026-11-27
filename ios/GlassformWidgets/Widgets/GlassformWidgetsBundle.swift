import SwiftUI
import WidgetKit

@main
struct GlassformWidgetsBundle: WidgetBundle {
    var body: some Widget {
        ClockWidget()
        DateClockWidget()
        BatteryWidget()
        WeatherWidget()
        CalendarWidget()
        PhotoWidget()
    }
}
