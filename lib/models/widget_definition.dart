import 'package:flutter/foundation.dart';

import 'widget_capabilities.dart';
import 'widget_category.dart';
import 'widget_options.dart';
import 'widget_size.dart';
import 'widget_style.dart';
import 'widget_type.dart';

/// A catalog entry: what a widget is and how a new design of it starts.
///
/// [name] and [description] are English catalog data; Phase 13 resolves
/// them through localization by [id].
@immutable
class WidgetDefinition {
  const WidgetDefinition({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.type,
    required this.supportedSizes,
    this.isPremium = false,
    this.isFeatured = false,
    this.capabilities = WidgetCapabilities.all,
    this.glass = const GlassStyle(),
    this.colors = const WidgetColors(),
    this.typography = const WidgetTypography(),
    this.layout = const WidgetLayout(),
    this.options,
    this.requirement = WidgetRequirement.none,
  });

  final String id;
  final String name;
  final String description;
  final WidgetCategory category;
  final WidgetType type;

  /// Never empty; the first entry is the default size.
  final List<WidgetSize> supportedSizes;
  final bool isPremium;
  final bool isFeatured;
  final WidgetCapabilities capabilities;
  final GlassStyle glass;
  final WidgetColors colors;
  final WidgetTypography typography;
  final WidgetLayout layout;

  /// Overrides the type's default options when non-null.
  final WidgetOptions? options;

  /// Device data or permission the live widget needs, shown to the user
  /// before they add it. Previews never need it.
  final WidgetRequirement requirement;

  WidgetSize get defaultSize => supportedSizes.first;

  WidgetOptions get defaultOptions =>
      options ?? WidgetOptions.defaultsFor(type);
}

/// What a live widget needs from the device. Permissions are requested only
/// when the user enables a widget that needs one.
enum WidgetRequirement {
  none,

  /// Optional: manual place selection works without any permission.
  location,
  calendar,
  photos,
  health,

  /// Android only: notification access to read now-playing media.
  mediaAccess,
}
