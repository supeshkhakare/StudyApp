import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_study_app/view/screens/test/widgets/test_center_progress_card.dart';
import 'package:smart_study_app/view/screens/test/widgets/test_subject_card.dart';

void main() {
  group('Test Center Widgets Test', () {
    testWidgets('TestCenterProgressCard displays percentage, progress bar, and metrics', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TestCenterProgressCard(
              percentage: 60,
              completedTests: 6,
              assignedTests: 10,
            ),
          ),
        ),
      );

      // Verify header in purple panel
      expect(find.text('Test Center'), findsOneWidget);
      expect(find.text('Track your test completion progress'), findsOneWidget);

      // Verify inset white card texts
      expect(find.text('Your Test Progress'), findsOneWidget);
      expect(find.text('60%'), findsNWidgets(2)); // Big text & circular center
      expect(find.text('6 of 10 assigned tests completed'), findsOneWidget);

      // Verify progress indicators
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('TestSubjectCard renders subject title, semester text, and triggers onTap', (tester) async {
      bool wasTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TestSubjectCard(
              title: 'Cloud Computing',
              semesterText: 'Semester 6',
              icon: Icons.cloud_outlined,
              iconColor: const Color(0xFF7C3AED),
              iconBgColor: const Color(0xFFF3E8FF),
              onTap: () {
                wasTapped = true;
              },
            ),
          ),
        ),
      );

      expect(find.text('Cloud Computing'), findsOneWidget);
      expect(find.text('Semester 6'), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right_rounded), findsOneWidget);

      await tester.tap(find.text('Cloud Computing'));
      expect(wasTapped, isTrue);
    });
  });
}
