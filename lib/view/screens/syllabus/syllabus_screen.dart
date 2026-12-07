import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../view_model/providers/auth_provider.dart';
import '../../../view_model/providers/study_provider.dart';
import '../../../core/utils/url_launcher_util.dart';
import '../../widgets/gradient_header.dart';
import 'widgets/recommended_video_card.dart';
import 'widgets/learning_resource_card.dart';
import 'crt_study_resources_screen.dart';
import 'semester_syllabus_screen.dart';
import 'crt_video_library_screen.dart';
import '../test/test_center_screen.dart';

/// NextLearn Learning Screen
/// Redesigned to strictly match the reference UI:
/// - Purple Gradient Header with user avatar, brand pill, chat/notification icons, greeting & subtitle
/// - "Recommended Videos for Semester X" section with "See all" and subtitle
/// - Prominent Recommended Video Card matching the cloud computing card
/// - Vertically stacked Resource Cards:
///    1. Study Material E-Books (with 0% circular progress ring)
///    2. Online Tests (with 10% orange circular progress ring)
///    3. CRT Videos (with 0% circular progress ring)
///    4. GA Updates (with green right-chevron pill)
///    5. CRT Study Resources (with expandable bottom dropdown chevron)
class SyllabusScreen extends StatefulWidget {
  const SyllabusScreen({Key? key}) : super(key: key);

  @override
  State<SyllabusScreen> createState() => _SyllabusScreenState();
}

class _SyllabusScreenState extends State<SyllabusScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAndFetchData();
    });
  }

  void _checkAndFetchData() {
    final studyProvider = Provider.of<StudyProvider>(context, listen: false);
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    if (studyProvider.subjects.isEmpty && !studyProvider.isLoading) {
      final semester = authProvider.user?.semester ?? 1;
      studyProvider.initializeData(semester);
    }
  }

  @override
  Widget build(BuildContext context) {
    final semester = context.select<AuthProvider, int>(
      (auth) => auth.user?.semester ?? 6,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWideScreen = constraints.maxWidth > 768;
        final horizontalPadding = isWideScreen ? 32.0 : 20.0;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Purple Gradient Header ─────────────────────────────────
              const GradientHeader(
                showGreeting: true,
              ),

              const SizedBox(height: 24),

              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Recommended Videos Section Header ──────────────
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Recommended Videos for\nSemester $semester',
                                    style: GoogleFonts.inter(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w800,
                                      color: const Color(0xFF0F172A),
                                      height: 1.2,
                                      letterSpacing: -0.4,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Based on your current curriculum',
                                    style: GoogleFonts.inter(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFF64748B),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('All videos list coming soon!'),
                                    duration: Duration(seconds: 1),
                                  ),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(top: 4, left: 8),
                                child: Text(
                                  'See\nall',
                                  textAlign: TextAlign.right,
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xFF7C3AED), // Purple
                                    height: 1.2,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // ── Recommended Video Card ─────────────────────────
                        Consumer<StudyProvider>(
                          builder: (context, studyProvider, child) {
                            if (studyProvider.isLoading && studyProvider.recommendedVideos.isEmpty) {
                              return Container(
                                height: 260,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: const Center(
                                  child: CircularProgressIndicator(
                                    color: Color(0xFF7C3AED),
                                  ),
                                ),
                              );
                            }

                            final firstVideo = studyProvider.recommendedVideos.isNotEmpty
                                ? studyProvider.recommendedVideos.first
                                : null;

                            final videoTitle = firstVideo?.title ??
                                'Cloud Computing In 6 Minutes | What Is Cloud Computing? | Cloud...';
                            final duration = firstVideo?.duration ?? '06:24';
                            final youtubeUrl = firstVideo?.youtubeUrl ??
                                'https://www.youtube.com/watch?v=M988_fsOSWo';

                            return RecommendedVideoCard(
                              title: videoTitle,
                              category: 'Cloud Computing',
                              duration: duration,
                              views: '2M+ VIEWS',
                              providerName: 'simplilearn',
                              onTap: () {
                                UrlLauncherUtil.launchYouTubeVideo(youtubeUrl);
                              },
                            );
                          },
                        ),

                        const SizedBox(height: 24),

                        // ── 1. Study Material E-Books Card ─────────────────
                        LearningResourceCard(
                          iconWidget: const Icon(
                            Icons.auto_stories_rounded,
                            color: Color(0xFF3B82F6), // Blue
                            size: 26,
                          ),
                          iconBgColor: const Color(0xFFEFF6FF), // Soft light blue 
                          title: 'Study Material & Syllabus ',
                          subtitle: 'Core Learning',
                          trailingWidget: const CircularPercentageBadge(  
                            percentage: 0, 
                          ),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const SemesterSyllabusScreen(),   
                              ),
                            );
                          },
                        ),

                        // ── 2. Online Tests Card ───────────────────────────  
                        LearningResourceCard(
                          iconWidget: const Icon(
                            Icons.checklist_rounded,
                            color: Color(0xFF4F46E5), // Indigo
                            size: 26,
                          ),
                          iconBgColor: const Color(0xFFEEF2FF), // Soft indigo  
                          title: 'Online Tests/Quiz',
                          subtitle: 'Practice/Sectional Tests',
                          subtitleDotColor: const Color(0xFF8B5CF6), // Purple dot 
                          trailingWidget: const CircularPercentageBadge(
                            percentage: 10,
                            progressColor: Color(0xFFF97316), // Orange
                          ),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const TestCenterScreen(),  
                              ),
                            );
                          },
                        ),

                        // ── 3. CRT Videos Card ─────────────────────────────
                        LearningResourceCard(
                          iconWidget: const Icon(
                            Icons.video_library_rounded,
                            color: Color(0xFF6366F1), // Royal blue/purple
                            size: 26,
                          ),
                          iconBgColor: const Color(0xFFF5F3FF), // Lavender
                          title: 'YT Videos',
                          subtitle: 'Learn by watching videos of c...',
                          subtitleDotColor: const Color(0xFF06B6D4), // Cyan dot
                          trailingWidget: const CircularPercentageBadge(
                            percentage: 0,
                          ),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const CrtVideoLibraryScreen(),
                              ),
                            );
                          },
                        ),

                        // ── 4. CRT Study Resources Card ────────────────────  
                        LearningResourceCard(
                          iconWidget: const Icon(
                            Icons.assignment_outlined,
                            color: Color(0xFF6366F1),
                            size: 26,
                          ),
                          iconBgColor: const Color(0xFFEFF6FF),
                          title: ' Study\nResources',
                          subtitle: 'Curriculum & Guides',
                          trailingWidget: const ActionBadgeButton(
                            icon: Icons.chevron_right_rounded,
                            iconColor: Color(0xFF64748B),
                            bgColor: Color(0xFFF1F5F9), // Light slate
                          ),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const CrtStudyResourcesScreen(),
                              ),
                            );
                          },
                        ),

                        // Clearance for bottom nav
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
