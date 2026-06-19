import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mixlayout/mixlayout.dart';

void main() {
  testWidgets('MixLayout app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MixLayoutApp());

    // Verify that the app loads without crashing
    // and shows the AppBar title.
    expect(find.text('MixLayout'), findsOneWidget);
  });
}
