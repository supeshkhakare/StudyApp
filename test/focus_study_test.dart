import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_study_app/view/screens/focus/focus_study_screen.dart';
import 'package:smart_study_app/view/screens/focus/widgets/focus_mascot.dart';

void main() {
  testWidgets('FocusStudyScreen renders all reference UI elements', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: FocusStudyScreen(),
      ),
    );

    // Verify Header
    expect(find.text('Focus Study'), findsOneWidget);
    expect(find.text('One session at a time'), findsOneWidget);
    expect(find.text('FOCUS MODE'), findsOneWidget);

    // Verify Duration chips
    expect(find.text('DURATION'), findsOneWidget);
    expect(find.text('15m'), findsOneWidget);
    expect(find.text('25m'), findsOneWidget);
    expect(find.text('45m'), findsOneWidget);
    expect(find.text('60m'), findsOneWidget);

    // Verify Timer card details
    expect(find.text('Study'), findsOneWidget);
    expect(find.text('TIMER'), findsOneWidget);
    expect(find.text('25:00'), findsOneWidget);
    expect(find.text('Ready to focus'), findsOneWidget);

    // Verify FocusControlsRow contains ONLY the mascot
    expect(find.byType(FocusMascot), findsOneWidget);

    // Verify Action buttons
    expect(find.text('Start Focusing'), findsOneWidget);
    expect(find.byIcon(Icons.refresh_rounded), findsOneWidget);

    // Verify Tip card
    expect(find.text('Focus Tip'), findsOneWidget);
    expect(find.text('ADVICE'), findsOneWidget);
    expect(
      find.text('Put your phone on silent and focus on one task at a time.'),
      findsOneWidget,
    );
  });
}
