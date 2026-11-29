import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_drive_app/screens/home_screen.dart';

void main() {
  testWidgets('shows message options after registration entry is submitted', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: HomeScreen(
          registrationNumber: 'GU21FYE',
          vehicleMake: 'Ford Fiesta',
        ),
      ),
    );

    expect(find.text('What would you like to say?'), findsNothing);

    await tester.enterText(find.byType(TextField), 'AB12 CDE');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(find.text('What would you like to say?'), findsOneWidget);
    expect(find.text("You're blocking me in"), findsOneWidget);
    expect(find.text('Your lights are on'), findsOneWidget);
    expect(find.text('There may be an issue with your car'), findsOneWidget);
    expect(find.text('Write a custom message'), findsOneWidget);
  });
}
