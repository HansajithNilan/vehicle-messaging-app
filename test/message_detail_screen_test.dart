import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_drive_app/modules/messages/screens/message_detail_screen.dart';

void main() {
  testWidgets('uses a prominent accessible back button', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: MessageDetailScreen(registration: 'YU19 WUE')),
    );

    final button = tester.widget<IconButton>(find.byType(IconButton));
    final icon = tester.widget<Icon>(find.byIcon(Icons.arrow_back));

    expect(button.constraints?.minWidth, 44);
    expect(button.constraints?.minHeight, 44);
    expect(icon.size, 26);
  });
}
