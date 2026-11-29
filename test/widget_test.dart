import 'package:flutter_test/flutter_test.dart';
import 'package:my_drive_app/main.dart';
import 'package:my_drive_app/screens/splash_screen.dart';

void main() {
  testWidgets('opens the welcome screen after the splash', (tester) async {
    await tester.pumpWidget(const MyDriveApp());
    expect(find.byType(SplashScreen), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to My Drive'), findsOneWidget);
    expect(find.text('Sign up'), findsOneWidget);
    expect(find.text('Log in'), findsOneWidget);
  });

  testWidgets('sign up options open the email sign-up form', (tester) async {
    await tester.pumpWidget(const MyDriveApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Sign up'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();

    expect(find.text('Continue in with Email'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Continue with Apple'), findsOneWidget);

    await tester.ensureVisible(find.text('Continue in with Email'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue in with Email'));
    await tester.pumpAndSettle();

    expect(find.text('Sign up'), findsOneWidget);
    expect(find.text('Your name'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });
}
