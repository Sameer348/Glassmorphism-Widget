import 'package:glassform/models/widget_config.dart';
import 'package:glassform/models/widget_type.dart';
import 'package:glassform/repositories/native_widget_repository.dart';

/// Records calls instead of talking to a platform channel.
class FakeNativeWidgetRepository implements NativeWidgetRepository {
  FakeNativeWidgetRepository({
    this.pinSupported = true,
    this.placed = const [],
    this.calendar = CalendarAccess.notDetermined,
    this.photoDir,
  });

  bool pinSupported;
  CalendarAccess calendar;
  String? photoDir;
  int calendarRequests = 0;
  bool assignable = true;
  final List<(int, String?)> assignments = [];

  @override
  bool get canAssignDesigns => assignable;

  @override
  Future<bool> assignDesign(int widgetId, String? designId) async {
    assignments.add((widgetId, designId));
    placed = [
      for (final w in placed)
        w.id == widgetId
            ? PlacedWidget(id: w.id, kind: w.kind, designId: designId)
            : w,
    ];
    return true;
  }

  List<PlacedWidget> placed;
  final List<List<WidgetConfig>> syncs = [];
  final List<(NativeWidgetKind, String?)> pinRequests = [];

  @override
  bool supports(WidgetType type) => NativeWidgetKind.forType(type) != null;

  @override
  Future<void> syncDesigns(List<WidgetConfig> configs) async =>
      syncs.add(configs);

  @override
  Future<List<PlacedWidget>> placedWidgets() async => placed;

  @override
  Future<bool> canRequestPin() async => pinSupported;

  @override
  Future<bool> requestPin(NativeWidgetKind kind, {String? designId}) async {
    pinRequests.add((kind, designId));
    return pinSupported;
  }

  @override
  Future<String?> photoDirectory() async => photoDir;

  @override
  Future<String?> importPhoto(String sourcePath) async => 'imported.jpg';

  @override
  Future<CalendarAccess> calendarAccess() async => calendar;

  @override
  Future<CalendarAccess> requestCalendarAccess() async {
    calendarRequests++;
    calendar = CalendarAccess.granted;
    return calendar;
  }
}
