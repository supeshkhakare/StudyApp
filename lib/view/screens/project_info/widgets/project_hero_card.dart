import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'project_info_illustrations.dart';

/// Project Hero Card matching reference screenshot:
/// - College name in small uppercase text
/// - Project title: NextLearn (in vibrant blue/violet)
/// - Tagline: AI-Powered Personalized Learning and Exam Preparation Platform
/// - Description paragraph
/// - Graduation cap and blue books illustration on the right
class ProjectHeroCard extends StatelessWidget {
  const ProjectHeroCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x081E1B4B),
            blurRadius: 18,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // College Name in small uppercase
          Text(
            'GOVERNMENT COLLEGE OF\nENGINEERING, AMRAVATI',
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
              height: 1.3,
              color: const Color(0xFF64748B),
            ),
          ),

          const SizedBox(height: 8),

          // Title & Illustration Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // "NextLearn"
                    Text(
                      'NextLearn',
                      style: GoogleFonts.inter(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                        color: const Color(0xFF2563EB), // Vibrant blue
                      ),
                    ),
                    const SizedBox(height: 6),
                    // Tagline
                    Text(
                      'AI-Powered Personalized Learning and Exam Preparation Platform',
                      style: GoogleFonts.inter(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        height: 1.35,
                        color: const Color(0xFF0F172A),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Graduation Cap & Books Illustration
              const GraduationIllustrationWidget(
                width: 105,
                height: 90,
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Description Paragraph
          Text(
            'A smart and student-friendly platform to organize your syllabus, generate personalized study plans, access learning resources, and prepare for exams more effectively.',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w400,
              height: 1.45,
              color: const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}
