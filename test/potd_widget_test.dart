import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_study_app/view/screens/potd/widgets/potd_header.dart';
import 'package:smart_study_app/view/screens/potd/widgets/potd_stats_cards.dart';
import 'package:smart_study_app/view/screens/potd/widgets/potd_option_tile.dart';
import 'package:smart_study_app/view/screens/potd/widgets/potd_submit_button.dart';

void main() {
  group('Problem of the Day (POTD) Widget Tests', () {
    testWidgets('POTDHeader renders title, subtitle, and daily badge', (tester) async {
      bool backTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: POTDHeader(
              onBack: () => backTapped = true,
            ),
          ),
        ),
      );

      expect(find.text('NEXTLEARN POTD'), findsOneWidget);
      expect(find.text('Problem of the Day'), findsOneWidget);
      expect(find.text('DAILY'), findsOneWidget);
      expect(find.text('One challenge a day. One step ahead.'), findsOneWidget);
      expect(find.byIcon(Icons.bolt_rounded), findsOneWidget);

      await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
      expect(backTapped, isTrue);
    });

    testWidgets('POTDStatsCards displays streak and solved challenge counters', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: POTDStatsCards(
              streakDays: 5,
              solvedCount: 12,
            ),
          ),
        ),
      );

      expect(find.text('STREAK'), findsOneWidget);
      expect(find.text('5 days'), findsOneWidget);
      expect(find.text('Current streak'), findsOneWidget);

      expect(find.text('SOLVED'), findsOneWidget);
      expect(find.text('12'), findsOneWidget);
      expect(find.text('Solved challenges'), findsOneWidget);
    });

    testWidgets('POTDOptionTile renders option text, letter, and handles tap feedback', (tester) async {
      bool optionTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: POTDOptionTile(
              letter: 'A',
              text: 'Software as a Service',
              isSelected: true,
              onTap: () => optionTapped = true,
            ),
          ),
        ),
      );

      expect(find.text('A'), findsOneWidget);
      expect(find.text('Software as a Service'), findsOneWidget);
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);

      await tester.tap(find.text('Software as a Service'));
      expect(optionTapped, isTrue);
    });

    testWidgets('POTDSubmitButton renders disabled state and enabled state correctly', (tester) async {
      bool submitTapped = false;

      // 1. Disabled state when no option selected
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: POTDSubmitButton(
              isEnabled: false,
              isLoading: false,
              isSubmitted: false,
              onSubmit: () => submitTapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Select an answer to continue'), findsOneWidget);
      await tester.tap(find.text('Select an answer to continue'));
      expect(submitTapped, isFalse);

      // 2. Enabled state
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: POTDSubmitButton(
              isEnabled: true,
              isLoading: false,
              isSubmitted: false,
              onSubmit: () => submitTapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Submit Answer'), findsOneWidget);
      await tester.tap(find.text('Submit Answer'));
      expect(submitTapped, isTrue);
    });
  });
}
