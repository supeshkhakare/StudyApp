import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../data/models/potd_model.dart';
import '../../../view_model/providers/auth_provider.dart';
import '../../../view_model/providers/nav_provider.dart';
import '../../../view_model/providers/potd_provider.dart';
import '../../../view_model/providers/study_provider.dart';
import '../../widgets/custom_bottom_nav_bar.dart';
import 'widgets/potd_header.dart';
import 'widgets/potd_stats_cards.dart';
import 'widgets/potd_question_card.dart';

/// Dedicated Problem of the Day (POTD) Screen matching the reference design:
/// - Light lavender-gray background (#F8FAFC / AppColors.bgPrimary)
/// - Compact top navigation header with Back button, "NEXTLEARN POTD" centered title
/// - Header Card: Lightning bolt in rounded lavender container, "Problem of the Day", "DAILY" badge, subtitle
/// - Side-by-side Progress Cards: Streak and Solved challenges
/// - "TODAY'S CHALLENGE" section header with right-aligned subject pill badge
/// - Main Question Card with subject icon & label, bold question, vertically stacked options A-D, and Submit button
/// - Integrated with shared bottom navigation bar (matching Dashboard, Learning, Planner, Test, Analytics)
/// - Responsive layout support for Mobile, Tablet, and Desktop Web (max-width bounded)
class POTDScreen extends StatefulWidget {
  const POTDScreen({super.key});

  @override
  State<POTDScreen> createState() => _POTDScreenState();
}

class _POTDScreenState extends State<POTDScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  void _loadData() {
    final authProvider = context.read<AuthProvider>();
    final user = authProvider.user;
    final semester = user?.semester ?? 1;
    final userId = user?.id ?? '';

    context.read<POTDProvider>().initialize(semester, userId);

    final studyProvider = context.read<StudyProvider>();
    if (studyProvider.subjects.isEmpty && !studyProvider.isLoading) {
      studyProvider.initializeData(semester);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: 0, // Dashboard tab context
        onTap: (index) {
          context.read<NavProvider>().setIndex(index);
          Navigator.of(context).pop();
        },
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Responsive width clamping for web and tablets
            final maxWidth = constraints.maxWidth > 640 ? 560.0 : double.infinity;

            return Center(
              child: SizedBox(
                width: maxWidth,
                child: Consumer<POTDProvider>(
                  builder: (context, potdProvider, _) {
                    final potd = potdProvider.currentPOTD;
                    final isLoading = potdProvider.isLoading && potd == null;
                    final errorMessage = potdProvider.errorMessage;

                    return RefreshIndicator(
                      color: AppColors.primary,
                      onRefresh: () async {
                        final user = context.read<AuthProvider>().user;
                        await potdProvider.initialize(
                          user?.semester ?? 1,
                          user?.id ?? '',
                        );
                      },
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(
                          parent: BouncingScrollPhysics(),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // ── 1. Compact Header ─────────────────────────────────
                            POTDHeader(
                              onBack: () => Navigator.of(context).maybePop(),
                            ),

                            const SizedBox(height: 16),

                            // ── 2. Daily Progress Cards (Streak & Solved) ─────────
                            POTDStatsCards(
                              streakDays: potdProvider.streakCount,
                              solvedCount: potdProvider.solvedCount,
                              isLoading: potdProvider.isLoading,
                            ),

                            const SizedBox(height: 24),

                            // ── 3. Today's Challenge Heading & Subject Badge ──────
                            _buildChallengeSectionHeader(potd),

                            const SizedBox(height: 14),

                            // ── 4. Main Question Card / Loading / Error State ─────
                            if (isLoading)
                              _buildLoadingPlaceholder()
                            else if (potd != null)
                              POTDQuestionCard(potd: potd)
                            else if (errorMessage != null)
                              _buildErrorState(errorMessage)
                            else
                              _buildEmptyState(),

                            const SizedBox(height: 32),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ── Today's Challenge Section Header ───────────────────────────────────────
  Widget _buildChallengeSectionHeader(POTDModel? potd) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "TODAY'S CHALLENGE",
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
            color: const Color(0xFF64748B),
          ),
        ),

        // Subject Badge
        Consumer<StudyProvider>(
          builder: (context, studyProvider, _) {
            String subjectName = 'Daily Challenge';
            if (potd?.subjectId != null) {
              final subject = studyProvider.subjects
                  .where((s) => s.id == potd!.subjectId)
                  .firstOrNull;
              if (subject != null) {
                subjectName = subject.name;
              }
            }

            return Flexible(
              child: Container(
                margin: const EdgeInsets.only(left: 8),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.02),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Color(0xFF635BFF),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        subjectName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF334155),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // ── Loading Skeleton / Shimmer ─────────────────────────────────────────────
  Widget _buildLoadingPlaceholder() {
    return Container(
      width: double.infinity,
      height: 320,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              color: AppColors.primary,
              strokeWidth: 2.8,
            ),
            SizedBox(height: 16),
            Text(
              "Loading today's challenge...",
              style: TextStyle(
                color: Color(0xFF64748B),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Error State ────────────────────────────────────────────────────────────
  Widget _buildErrorState(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Icon(
            Icons.wifi_off_rounded,
            size: 48,
            color: Color(0xFFEF4444),
          ),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _loadData,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: const Text('Try Again'),
          ),
        ],
      ),
    );
  }

  // ── Empty State ────────────────────────────────────────────────────────────
  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Icon(
            Icons.check_circle_outline_rounded,
            size: 52,
            color: Color(0xFF10B981),
          ),
          const SizedBox(height: 12),
          Text(
            "No challenges available today",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "Check back tomorrow for a new problem of the day!",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
