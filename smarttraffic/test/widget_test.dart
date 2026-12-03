import 'package:flutter_test/flutter_test.dart';
import 'package:smarttraffic/main.dart';
// optional minimal screen

void main() {
  testWidgets('App renders and navigates correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget( SmartTrafficApp());

    // Verify that DashboardScreen is shown
    expect(find.text('Welcome to Dashboard'), findsOneWidget);
    expect(find.text('Login'), findsNothing); // Login screen not shown

    // If you had buttons or icons, you could tap them here
    // Example:
    // await tester.tap(find.byType(ElevatedButton));
    // await tester.pump();
  });
}
