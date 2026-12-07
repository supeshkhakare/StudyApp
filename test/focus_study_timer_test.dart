import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_study_app/view/screens/focus/focus_study_screen.dart';
import 'package:smart_study_app/view/screens/focus/widgets/focus_mascot.dart';

void main() {
  testWidgets('FocusStudyScreen timer interactions test', (WidgetTester tester) async {
    // Provide a taller screen size typical of modern mobile phones (800 x 900)
    tester.view.physicalSize = const Size(800, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      const MaterialApp(
        home: FocusStudyScreen(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    // Initial state: default 25:00
    expect(find.text('25:00'), findsOneWidget);
    expect(find.text('Ready to focus'), findsOneWidget);
    expect(find.text('Start Focusing'), findsOneWidget);
    expect(find.byType(FocusMascot), findsOneWidget);

    // 1. Test Duration Selector: Switch to 15m
    await tester.tap(find.text('15m'));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('15:00'), findsOneWidget);

    // Switch to 45m
    await tester.tap(find.text('45m'));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('45:00'), findsOneWidget);

    // Switch back to 25m
    await tester.tap(find.text('25m'));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('25:00'), findsOneWidget);

    // 2. Test Start & Countdown
    await tester.tap(find.text('Start Focusing'));
    await tester.pump();
    expect(find.text('Pause'), findsOneWidget);
    expect(find.text('Focusing...'), findsOneWidget);

    // Forward 2 seconds
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('24:58'), findsOneWidget);

    // 3. Test Pause
    await tester.tap(find.text('Pause'));
    await tester.pump();
    expect(find.text('Resume'), findsOneWidget);
    expect(find.text('Paused'), findsOneWidget);

    // Forward 2 seconds while paused — time shouldn't decrease
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('24:58'), findsOneWidget);

    // 4. Test Resume
    await tester.tap(find.text('Resume'));
    await tester.pump();
    expect(find.text('Pause'), findsOneWidget);
    expect(find.text('Focusing...'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    expect(find.text('24:56'), findsOneWidget);

    // 5. Test Reset Confirmation
    await tester.tap(find.byIcon(Icons.refresh_rounded));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Reset Timer?'), findsOneWidget);
    expect(find.text('Are you sure you want to reset the timer to 25:00?'), findsOneWidget);

    // Tap Cancel
    await tester.tap(find.text('Cancel'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('24:56'), findsOneWidget); // Kept remaining time

    // Tap Reset icon again and confirm Reset
    await tester.tap(find.byIcon(Icons.refresh_rounded));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('Reset'));
    await tester.pump(const Duration(milliseconds: 300));

    // Verify reset to 25:00 and Start Focusing
    expect(find.text('25:00'), findsOneWidget);
    expect(find.text('Ready to focus'), findsOneWidget);
    expect(find.text('Start Focusing'), findsOneWidget);
  });

  testWidgets('FocusStudyScreen custom duration dialog works', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      const MaterialApp(
        home: FocusStudyScreen(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    // Tap timer to open custom dialog
    await tester.tap(find.text('25:00'));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Set Custom Time'), findsOneWidget);

    // Enter 10 minutes and 30 seconds
    final textFields = find.byType(TextField);
    await tester.enterText(textFields.first, '10');
    await tester.enterText(textFields.last, '30');

    await tester.tap(find.text('Set Time'));
    await tester.pump(const Duration(milliseconds: 300));

    // Verify time updated to 10:30
    expect(find.text('10:30'), findsOneWidget);
  });
}
