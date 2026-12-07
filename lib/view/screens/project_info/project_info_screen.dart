import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'widgets/project_info_header.dart';
import 'widgets/project_hero_card.dart';
import 'widgets/institution_card.dart';
import 'widgets/faculty_card.dart';
import 'widgets/project_team_card.dart';
import '../../../../routes/app_routes.dart';

/// Project Information Screen
/// Exactly recreates the reference screenshot:
/// - Compact top header with College Logo placeholder, "ACADEMIC MAJOR PROJECT", "2026 – 2027", and "INFORMATION TECHNOLOGY" badge
/// - Project Hero Card with college name, NextLearn title, tagline, description, and graduation cap illustration
/// - Institution Card with pastel purple bank icon, "INSTITUTION", college name, and IT department
/// - Faculty Card with pastel purple users icon, "FACULTY", and aligned Project Guide, HOD, and Major Project Head rows
/// - Project Team Card with 2x2 grid of Swanand Hatwar (Leader), Supesh Khakare, Disha Agrawal, and Gunjan Tehare
/// - Bottom highlight card with lightbulb and project mission statement
/// - Fixed bottom purple gradient "Proceed →" button
class ProjectInfoScreen extends StatelessWidget {
  final VoidCallback? onProceed;

  const ProjectInfoScreen({
    super.key,
    this.onProceed,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC), // Very soft lavender-gray / off-white
      body: SafeArea(
        child: Column(
          children: [
            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.only(top: 4, bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: const [
                    // 1. Compact Header
                    ProjectInfoHeader(),

                    // 2. Project Hero Card
                    ProjectHeroCard(),

                    // 3. Institution Card
                    InstitutionCard(),

                    // 4. Faculty Card
                    FacultyCard(),

                    // 5. Project Team Card (with Mission highlight at bottom)
                    ProjectTeamCard(),
                  ],
                ),
              ),
            ),

            // Fixed Bottom Proceed Button
            _buildProceedButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildProceedButton(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 10,
        bottom: MediaQuery.of(context).padding.bottom > 0 ? 12 : 16,
      ),
      decoration: const BoxDecoration(
        color: Colors.transparent,
      ),
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFF5B4DF5), // Vibrant violet
              Color(0xFF4F46E5), // Indigo
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: Color(0x334F46E5),
              blurRadius: 14,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              if (onProceed != null) {
                onProceed!();
              } else {
                Navigator.of(context).pushReplacementNamed(AppRoutes.login);
              }
            },
            borderRadius: BorderRadius.circular(18),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Proceed',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
