import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'friendly_robot_widget.dart';

class ChatEmptyView extends StatelessWidget {
  const ChatEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 12),

            // Friendly Robot Illustration matching image 1
            const FriendlyRobotWidget(size: 230),

            const SizedBox(height: 20),

            // Welcome heading: "Hi! 👋"
            Row(
              mainAxisAlignment: MainAxisAlignment.center, 
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Hi!',
                  style: GoogleFonts.inter(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF1E1B4B),
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  '👋',
                  style: TextStyle(fontSize: 30),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // Main text: "How can I help you today?"
            Text(
              'How can I help you today?',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1E1B4B),
                letterSpacing: -0.3,
              ),
            ),

            const SizedBox(height: 12),

            // Supporting text: "Ask me anything about your studies, concepts, doubts, or exam preparation."
            Text(
              'Ask me anything about your studies,\nconcepts, doubts, or exam preparation.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF6B7280),
                height: 1.45,
              ),
            ),

            const SizedBox(height: 36),
          ],
        ),
      ),
    );
  }
}
