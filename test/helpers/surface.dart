import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Sets a logical test surface size, reset automatically after the test.
void setSurface(WidgetTester tester, Size logicalSize) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = logicalSize;
  addTearDown(tester.view.reset);
}

const Size kPhone = Size(390, 844);
const Size kSmallPhone = Size(320, 568);
const Size kTablet = Size(1024, 1366);
