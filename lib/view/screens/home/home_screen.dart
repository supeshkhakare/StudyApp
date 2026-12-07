import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../view_model/providers/auth_provider.dart';
import '../../../view_model/providers/study_provider.dart';
import '../../../view_model/providers/task_provider.dart';
import '../../../view_model/providers/nav_provider.dart';
import '../../../routes/app_routes.dart';
import '../../widgets/gradient_header.dart';
import 'widgets/overview_cards.dart';
import 'widgets/daily_tasks_card.dart';
import 'widgets/explore_card.dart';
import '../profile/profile_screen.dart';
import '../syllabus/semester_syllabus_screen.dart';

/// NextLearn Dashboard Screen
/// Exactly implements the reference design:
/// - Purple gradient header with user avatar, brand pill, chat/notification icons, greeting & subtitle
/// - Your Learning Overview: Enrolled Subjects card + Test Completion card in a horizontal row
/// - Daily Tasks: Revise a topic, Attempt a practice test, circular check controls, Today's Progress footer
/// - Explore: My Progress, Challenge Zone, AI Study Assistant, My Account
/// - Responsive layout adaptation for mobile, tablet, and desktop web
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();  
}

class _HomeScreenState extends State<HomeScreen> {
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

    final taskProvider = Provider.of<TaskProvider>(context, listen: false);
    if (taskProvider.tasks.isEmpty && !taskProvider.isLoading) {
      final userId = authProvider.user?.id ?? '';
      taskProvider.fetchTasks(userId);
    }
  }

  @override
  Widget build(BuildContext context) {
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

              // Constrained Content Area for Responsive Layout
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── 1. Your Learning Overview ─────────────────────
                        _buildSectionHeader(
                          title: 'Your Learning Overview',
                        ),
                        const SizedBox(height: 14),

                        Consumer<StudyProvider>(
                          builder: (context, studyProvider, child) {
                            final subjectCount = studyProvider.subjects.length;
                            final isLoading = studyProvider.isLoading && subjectCount == 0;

                            return Row(
                              children: [
                                Expanded(
                                  child: EnrolledSubjectsCard(
                                    subjectCount: subjectCount > 0 ? subjectCount : 6,
                                    isLoading: isLoading,
                                    onTap: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (_) => const SemesterSyllabusScreen(),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(width: 14),
                                const Expanded(
                                  child: TestCompletionCard(
                                    percentage: 60,
                                    completedTests: 6,
                                    assignedTests: 10,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),

                        const SizedBox(height: 28),

                        // ── 2. Daily Tasks ────────────────────────────────
                        _buildSectionHeader(
                          title: 'Daily\nTasks',
                          actionText: 'View all',
                          onActionTap: () {
                            // Switch to Planner
                            context.read<NavProvider>().setIndex(2);
                          },
                        ),
                        const SizedBox(height: 14),

                        const DailyTasksCard(),

                        const SizedBox(height: 28),

                        // ── 3. Explore ────────────────────────────────────
                        _buildSectionHeader(
                          title: 'Explore',
                        ),
                        const SizedBox(height: 14),

                        // Explore Cards
                        ExploreItemCard(
                          icon: Icons.bar_chart_rounded,
                          iconColor: const Color(0xFF7C3AED), // Purple
                          iconBgColor: const Color(0xFFF3E8FF), // Light purple
                          title: 'My Progress',
                          subtitle: 'View scores and learning progress',
                          onTap: () {
                            // Switch to Analytics tab (index 4)
                            context.read<NavProvider>().setIndex(4);
                          },
                        ),

                        ExploreItemCard(
                          icon: Icons.track_changes_rounded,
                          iconColor: const Color(0xFFD97706), // Amber
                          iconBgColor: const Color(0xFFFEF3C7), // Light amber
                          title: 'Challenge Zone',
                          subtitle: 'Problem of the Day & practice challenges', 
                          onTap: () {
                            Navigator.of(context).pushNamed(AppRoutes.potd);
                          },
                        ),

                        ExploreItemCard(
                          icon: Icons.lightbulb_outline_rounded,
                          iconColor: const Color(0xFF0284C7), // Sky blue
                          iconBgColor: const Color(0xFFE0F2FE), // Light sky blue
                          title: 'AI Study Assistant',
                          subtitle: 'Understand difficult concepts',
                          onTap: () {
                            Navigator.of(context).pushNamed(AppRoutes.chatbot);
                          },
                        ),

                        ExploreItemCard(
                          icon: Icons.timer_outlined,
                          iconColor: const Color(0xFFF43F5E), // Rose / Coral
                          iconBgColor: const Color(0xFFFFF1F2), // Light rose pastel
                          title: 'Focus Study',
                          subtitle: 'Stay focused with a study timer',
                          onTap: () {
                            Navigator.of(context).pushNamed(AppRoutes.focusStudy);
                          },
                        ),

                        ExploreItemCard(
                          icon: Icons.person_outline_rounded,
                          iconColor: const Color(0xFF10B981), // Emerald
                          iconBgColor: const Color(0xFFD1FAE5), // Light emerald
                          title: 'My Account',
                          subtitle: 'Manage your student profile', 
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const ProfileScreen(), 
                              ),
                            );
                          },
                        ),

                        // Clearance for bottom navigation bar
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

  Widget _buildSectionHeader({
    required String title,
    String? actionText,
    VoidCallback? onActionTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF0F172A),
            height: 1.15,
            letterSpacing: -0.4,
          ),
        ),
        if (actionText != null)
          GestureDetector(
            onTap: onActionTap,
            child: Text(
              actionText,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF475569),
              ),
            ),
          ),
      ],
    );
  }
}
