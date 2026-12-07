import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_study_app/view/screens/project_info/project_info_screen.dart';

void main() {
  testWidgets('ProjectInfoScreen renders all reference content accurately', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      const MaterialApp(
        home: ProjectInfoScreen(),
      ),
    );

    // 1. Header
    expect(find.textContaining('ACADEMIC MAJOR'), findsOneWidget);
    expect(find.text('2026 – 2027'), findsOneWidget);
    expect(find.textContaining('INFORMATION'), findsOneWidget);

    // 2. Project Hero Card
    expect(find.textContaining('GOVERNMENT COLLEGE OF'), findsOneWidget);
    expect(find.text('NextLearn'), findsOneWidget);
    expect(
      find.text('AI-Powered Personalized Learning and Exam Preparation Platform'),
      findsOneWidget,
    );
    expect(
      find.textContaining('A smart and student-friendly platform to organize your syllabus'),
      findsOneWidget,
    );

    // 3. Institution Card
    expect(find.text('INSTITUTION'), findsOneWidget);
    expect(
      find.text('Government College of Engineering, Amravati'),
      findsOneWidget,
    );
    expect(
      find.text('Department of Information Technology'),
      findsOneWidget,
    );

    // 4. Faculty Card
    expect(find.text('FACULTY'), findsOneWidget);
    expect(find.text('Project Guide'), findsOneWidget);
    expect(find.text('Dr. K. N. Tayade'), findsOneWidget);
    expect(find.text('HOD IT Department'), findsOneWidget);
    expect(find.text('Dr. B. V. Wakode'), findsOneWidget);
    expect(find.text('Major Project Head'), findsOneWidget);
    expect(find.text('Dr. P. B. Ambhore'), findsOneWidget);

    // 5. Project Team Card
    expect(find.text('PROJECT TEAM'), findsOneWidget);
    expect(find.text('Swanand Hatwar'), findsOneWidget);
    expect(find.text('Roll No. 23007058'), findsOneWidget);
    expect(find.text('TEAM LEADER'), findsOneWidget);

    expect(find.text('Supesh Khakare'), findsOneWidget);
    expect(find.text('Roll No. 23007057'), findsOneWidget);

    expect(find.text('Disha Agrawal'), findsOneWidget);
    expect(find.text('Roll No. 23007015'), findsOneWidget);

    expect(find.text('Gunjan Tehare'), findsOneWidget);
    expect(find.text('Roll No. 23007016'), findsOneWidget);

    // 6. Mission Card
    expect(
      find.text('Our project aims to make exam preparation simpler, smarter, and more effective for every student.'),
      findsOneWidget,
    );

    // 7. Proceed Button
    expect(find.text('Proceed'), findsOneWidget);
    expect(find.byIcon(Icons.arrow_forward_rounded), findsOneWidget);
  });
}
