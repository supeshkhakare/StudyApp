import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_study_app/view/screens/chatbot/chatbot_screen.dart';
import 'package:smart_study_app/view/screens/chatbot/widgets/friendly_robot_widget.dart';

void main() {
  testWidgets('ChatbotScreen empty state renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ChatbotScreen(),
      ),
    );

    // Verify AppBar elements
    expect(find.text('AI Study Assistant'), findsOneWidget);
    expect(find.text('Powered by Gemini'), findsOneWidget);
    expect(find.byType(FriendlyRobotWidget), findsOneWidget);

    // Verify Empty state greetings
    expect(find.text('Hi!'), findsOneWidget);
    expect(find.text('How can I help you today?'), findsOneWidget);

    // Verify input bar
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Type a message...'), findsOneWidget);
  });

  testWidgets('ChatbotScreen sends message and displays response', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ChatbotScreen(),
      ),
    );

    // Enter message
    await tester.enterText(find.byType(TextField), 'Explain cloud computing in simple words');
    await tester.tap(find.byIcon(Icons.send_rounded));
    await tester.pump();

    // Verify user message appears
    expect(find.text('Explain cloud computing in simple words'), findsOneWidget);  

    // Wait for simulated response and typing animation
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    // Verify AI response appears (AI bubble uses RichText for formatted markdown)
    expect(
      find.byWidgetPredicate(
        (widget) => widget is RichText && widget.text.toPlainText().contains('Cloud computing means using computing resources'),
      ),
      findsOneWidget,
    );
  });
}
