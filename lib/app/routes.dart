import '../models/widget_category.dart';
import '../models/widget_size.dart';

/// Route paths in one place: no magic strings in screens. These paths are
/// also the future deep-link surface.
abstract final class Routes {
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String explore = '/explore';
  static const String favorites = '/favorites';
  static const String installed = '/installed';
  static const String settings = '/settings';
  static const String themes = '/themes';
  static const String premium = '/premium';
  static const String about = '/settings/about';
  static const String privacy = '/settings/privacy';
  static const String licenses = '/settings/licenses';
  static const String diagnostics = '/settings/diagnostics';

  static String widget(String id) => '/widget/${Uri.encodeComponent(id)}';

  static String editWidget(String id, {String? configId, WidgetSize? size}) =>
      Uri(
        path: '/widget/${Uri.encodeComponent(id)}/edit',
        queryParameters: {'config': ?configId, 'size': ?size?.name},
      ).toString();

  static String exploreCategory(WidgetCategory category) => Uri(
    path: explore,
    queryParameters: {'category': category.name},
  ).toString();
}
