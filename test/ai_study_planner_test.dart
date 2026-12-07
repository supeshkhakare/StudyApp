import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_study_app/data/models/generated_study_plan_model.dart';
import 'package:smart_study_app/view/screens/planner/study_plan_result_screen.dart';
import 'package:smart_study_app/view/screens/planner/widgets/duration_selector.dart';
import 'package:smart_study_app/view/screens/planner/widgets/generation_timeline.dart';
import 'package:smart_study_app/view/screens/planner/widgets/generation_tip_card.dart';
import 'package:smart_study_app/view/screens/planner/widgets/plan_loading_app_bar.dart';
import 'package:smart_study_app/view/screens/planner/widgets/plan_result_header.dart';
import 'package:smart_study_app/view/screens/planner/widgets/planner_action_button.dart';
import 'package:smart_study_app/view/screens/planner/widgets/study_plan_summary_card.dart';
import 'package:smart_study_app/view/screens/planner/widgets/study_sprint_card.dart';
import 'package:smart_study_app/view/screens/planner/widgets/subject_selection_card.dart';
import 'package:smart_study_app/view/screens/planner/widgets/subject_time_distribution_card.dart';

void main() {
  group('AI Study Planner Widgets & Results Test', () {
    testWidgets('SubjectSelectionCard toggles selection state and shows correct icon', (tester) async {
      bool isSelected = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) {
                return SubjectSelectionCard(
                  title: 'Cloud Computing',
                  isSelected: isSelected,
                  icon: Icons.cloud_outlined,
                  iconColor: const Color(0xFFD97706),
                  iconBgColor: const Color(0xFFFEF3C7),
                  onChanged: (val) {
                    setState(() {
                      isSelected = val ?? false;
                    });
                  },
                );
              },
            ),
          ),
        ),
      );

      expect(find.text('Cloud Computing'), findsOneWidget);
      expect(find.byIcon(Icons.check_rounded), findsNothing);

      await tester.tap(find.text('Cloud Computing'));
      await tester.pumpAndSettle();

      expect(isSelected, isTrue);
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    });

    testWidgets('DurationSelector updates duration input and triggers quick chip updates', (tester) async {
      final controller = TextEditingController(text: '15');
      String selectedUnit = 'Days';

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) {
                return DurationSelector(
                  controller: controller,
                  selectedUnit: selectedUnit,
                  onUnitChanged: (unit) => setState(() => selectedUnit = unit),
                  onDurationChanged: (_) => setState(() {}),
                );
              },
            ),
          ),
        ),
      );

      expect(find.text('7 Days'), findsOneWidget);
      expect(find.text('15 Days'), findsOneWidget);
      expect(find.text('1 Month'), findsOneWidget);
      expect(find.text('3 Months'), findsOneWidget);

      await tester.tap(find.text('1 Month'));
      await tester.pumpAndSettle();

      expect(controller.text, '1');
      expect(selectedUnit, 'Months');
    });

    testWidgets('PlannerActionButton responds correctly to enabled and loading state', (tester) async {
      bool wasPressed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PlannerActionButton(
              label: 'Generate Study Plan',
              isEnabled: true,
              isLoading: false,
              onPressed: () {
                wasPressed = true;
              },
            ),
          ),
        ),
      );

      expect(find.text('Generate Study Plan'), findsOneWidget);
      await tester.tap(find.text('Generate Study Plan'));
      expect(wasPressed, isTrue);
    });

    testWidgets('PlanLoadingAppBar renders back button and Live AI pill badge', (tester) async {
      bool backPressed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PlanLoadingAppBar(
              onBack: () => backPressed = true,
            ),
          ),
        ),
      );

      expect(find.text('Live AI'), findsOneWidget);
      expect(find.byIcon(Icons.arrow_back_rounded), findsOneWidget);

      await tester.tap(find.byIcon(Icons.arrow_back_rounded));
      expect(backPressed, isTrue);
    });

    testWidgets('GenerationTimeline displays steps with status', (tester) async {
      final steps = [
        TimelineStepData(
          title: 'Reading syllabus for 3 subjects',
          subtitle: 'Extracting topics and units from PDFs...',
          status: TimelineStepStatus.completed,
        ),
        TimelineStepData(
          title: 'Estimating study time',
          subtitle: 'Analyzing subject complexity...',
          status: TimelineStepStatus.inProgress,
        ),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: GenerationTimeline(steps: steps),
          ),
        ),
      );

      expect(find.text('Reading syllabus for 3 subjects'), findsOneWidget);
      expect(find.text('Estimating study time'), findsOneWidget);
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    });

    testWidgets('GenerationTipCard renders bulb icon and tip content', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: GenerationTipCard(),
          ),
        ),
      );

      expect(find.text('Tip'), findsOneWidget);
      expect(find.textContaining('We analyze your syllabus PDFs'), findsOneWidget);
      expect(find.byIcon(Icons.lightbulb_outline_rounded), findsOneWidget);
    });

    testWidgets('StudyPlanResultScreen renders header, summary card, distribution, and sprints', (tester) async {
      final plan = GeneratedStudyPlan.create(
        subjects: ['Cloud Computing', 'Artificial Intelligence', 'Software Engineering'],
        duration: '15',
        durationUnit: 'Days',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: StudyPlanResultScreen(plan: plan),
        ),
      );

      // Verify Header
      expect(find.text('Your Study Plan'), findsOneWidget);
      expect(find.textContaining("Here's your personalized roadmap"), findsOneWidget);

      // Verify Summary Card
      expect(find.text('15 Days Plan'), findsOneWidget);
      expect(find.text('3 Subjects'), findsOneWidget);
      expect(find.text('Total Study Time'), findsOneWidget);
      expect(find.text('Daily Average'), findsOneWidget);

      // Verify Subject-wise Time Distribution
      expect(find.text('Subject-wise Time Distribution'), findsOneWidget);
      expect(find.text('Cloud Computing'), findsWidgets);
      expect(find.text('Artificial Intelligence'), findsWidgets);
      expect(find.text('Software Engineering'), findsWidgets);

      // Verify Sprints
      expect(find.text('Study Sprints'), findsOneWidget);
      expect(find.text('Sprint 1'), findsOneWidget);
      expect(find.text('Sprint 2'), findsOneWidget);
      expect(find.text('Sprint 3'), findsOneWidget);
    });
  });
}
