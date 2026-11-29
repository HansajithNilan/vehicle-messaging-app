import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_drive_app/modules/messages/screens/messages_screen.dart';

void main() {
  testWidgets('renders the Figma message list without comment markers', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(301, 667);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: MessagesScreen()));

    expect(find.text('Messages'), findsOneWidget);
    expect(find.text('YU19 WUE'), findsOneWidget);
    expect(find.text('YU31 DSA'), findsOneWidget);
    expect(find.text('DS21 DDE'), findsOneWidget);
    expect(find.text('AB12 CDE'), findsOneWidget);
    expect(find.text('M'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
