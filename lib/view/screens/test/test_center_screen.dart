import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../data/models/subject_model.dart';
import '../../../view_model/providers/auth_provider.dart';
import '../../../view_model/providers/study_provider.dart';
import '../../widgets/gradient_header.dart';
import 'widgets/test_center_progress_card.dart';
import 'widgets/test_subject_card.dart';
import 'test_subject_details_screen.dart';

/// Test Center Screen matching reference screenshot:
/// - NextLearn Purple Gradient Header with user avatar, brand pill, chat/bell icons, and greeting
/// - Prominent Test Center progress panel with inset white card and circular/horizontal indicators
/// - "Choose Your Subject" header and vertically stacked white subject cards with pastel icons and chevrons
class TestCenterScreen extends StatefulWidget {
  const TestCenterScreen({super.key});

  @override
  State<TestCenterScreen> createState() => _TestCenterScreenState();
}

class _TestCenterScreenState extends State<TestCenterScreen> {
  // Pastel icon styling for subject list matching the reference
  static final List<Map<String, dynamic>> _subjectPalette = [
    {
      'icon': Icons.cloud_outlined,
      'color': const Color(0xFF7C3AED), // purple
      'bg': const Color(0xFFF3E8FF),
    },
    {
      'icon': Icons.science_outlined,
      'color': const Color(0xFF0284C7), // sky blue
      'bg': const Color(0xFFE0F2FE),
    },
    {
      'icon': Icons.code_rounded,
      'color': const Color(0xFFD97706), // warm amber
      'bg': const Color(0xFFFEF3C7),
    },
    {
      'icon': Icons.developer_board_rounded,
      'color': const Color(0xFF059669), // emerald green
      'bg': const Color(0xFFD1FAE5),
    },
    {
      'icon': Icons.dns_outlined,
      'color': const Color(0xFF2563EB), // ocean blue
      'bg': const Color(0xFFDBEAFE),
    },
    {
      'icon': Icons.alt_route_rounded,
      'color': const Color(0xFFEC4899), // pink
      'bg': const Color(0xFFFCE7F3),
    },
  ];

  static final List<String> _defaultFallbackSubjects = [
    'Cloud Computing',
    'Artificial Intelligence',
    'Software Engineering',
    'Internet of Things',
  ];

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
      final semester = authProvider.user?.semester ?? 6;
      studyProvider.initializeData(semester);
    }
  }

  IconData _getSubjectIcon(String name, IconData fallback) {
    final lower = name.toLowerCase();
    if (lower.contains('cloud')) return Icons.cloud_outlined;
    if (lower.contains('ai') || lower.contains('intelligence')) {
      return Icons.science_outlined;
    }
    if (lower.contains('software')) return Icons.code_rounded;
    if (lower.contains('iot') || lower.contains('things')) {
      return Icons.developer_board_rounded;
    }
    if (lower.contains('database') || lower.contains('dbms')) {
      return Icons.dns_outlined;
    }
    if (lower.contains('network')) return Icons.alt_route_rounded;
    return fallback;
  }

  @override
  Widget build(BuildContext context) {
    final authUser = context.watch<AuthProvider>().user;
    final semester = authUser?.semester ?? 6;
    final studyProvider = context.watch<StudyProvider>();

    final userSubjects = studyProvider.subjects;
    final bool useFallback = userSubjects.isEmpty;

    final int itemCount = useFallback ? _defaultFallbackSubjects.length : userSubjects.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // ── 1. Reusable NextLearn Gradient Header ────────────────────────
            const GradientHeader(
              showGreeting: true,
            ),

            const SizedBox(height: 20),

            // ── 2. Responsive Content Container ──────────────────────────────
            Center(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWideScreen = constraints.maxWidth > 768;
                  final horizontalPadding = isWideScreen ? 32.0 : 20.0;
                  final maxContentWidth = isWideScreen ? 680.0 : double.infinity;

                  return ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxContentWidth),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ── Test Center Progress Panel ─────────────────────
                          const TestCenterProgressCard(
                            percentage: 60,
                            completedTests: 6,
                            assignedTests: 10,
                          ),

                          const SizedBox(height: 28),

                          // ── Choose Your Subject Header ─────────────────────
                          Text(
                            'Choose Your Subject',
                            style: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFF0F172A),
                              letterSpacing: -0.3,
                            ),
                          ),

                          const SizedBox(height: 14),

                          // ── Subject Cards List ─────────────────────────────
                          if (studyProvider.isLoading && userSubjects.isEmpty)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 32),
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: Color(0xFF7C3AED),
                                ),
                              ),
                            )
                          else
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: itemCount,
                              itemBuilder: (context, index) {
                                final String title = useFallback
                                    ? _defaultFallbackSubjects[index]
                                    : userSubjects[index].name;

                                final int sem = useFallback
                                    ? semester
                                    : userSubjects[index].semester;

                                final style = _subjectPalette[index % _subjectPalette.length];
                                final icon = _getSubjectIcon(title, style['icon'] as IconData);

                                return TestSubjectCard(
                                  title: title,
                                  semesterText: 'Semester $sem',
                                  icon: icon,
                                  iconColor: style['color'] as Color,
                                  iconBgColor: style['bg'] as Color,
                                  onTap: () {
                                    final subjectModel = useFallback
                                        ? _makeFallbackSubject(
                                            title, semester)
                                        : userSubjects[index];

                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            TestSubjectDetailsScreen(
                                          subject: subjectModel,
                                          icon: icon,
                                          iconColor:
                                              style['color'] as Color,
                                          iconBgColor:
                                              style['bg'] as Color,
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),

                          const SizedBox(height: 100), // Bottom padding for navbar
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Helper to create a minimal [SubjectModel] from a display name when
/// real API data is not yet loaded (fallback mode).
SubjectModel _makeFallbackSubject(String name, int semester) {
  return SubjectModel(id: 0, name: name, semester: semester);
}
