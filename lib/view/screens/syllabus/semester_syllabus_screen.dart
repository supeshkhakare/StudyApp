import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/url_launcher_util.dart';
import '../../../data/models/subject_model.dart';
import '../../../view_model/providers/auth_provider.dart';
import '../../../view_model/providers/study_provider.dart';

/// Configurable mapping of Subject names (lowercase keys) to Google Drive PYQ Notes URLs.
/// Users can easily add or update their Google Drive links here.
class PyqNotesConfig {
  static final Map<String, String> googleDriveLinks = {
    // Example format:
    // 'cloud computing': 'https://drive.google.com/drive/folders/your_cloud_folder_id',
    // 'software construction & development strategy': 'https://drive.google.com/drive/folders/your_software_folder_id',
    // 'machine learning': 'https://drive.google.com/drive/folders/your_ml_folder_id',
    // 'database management systems': 'https://drive.google.com/drive/folders/your_dbms_folder_id',
    // 'computer networks': 'https://drive.google.com/drive/folders/your_cn_folder_id',
    // 'operating systems': 'https://drive.google.com/drive/folders/your_os_folder_id',
  };

  /// Retrieves the Google Drive link configured for [subjectName], or null if unconfigured.
  static String? getUrlForSubject(String subjectName) {
    final key = subjectName.trim().toLowerCase();
    if (googleDriveLinks.containsKey(key)) {
      final link = googleDriveLinks[key];
      if (link != null && link.trim().isNotEmpty) {
        return link.trim();
      }
    }
    // Partial substring match fallback if full key doesn't match
    for (var entry in googleDriveLinks.entries) {
      if (entry.key.isNotEmpty && key.contains(entry.key)) {
        if (entry.value.trim().isNotEmpty) {
          return entry.value.trim();
        }
      }
    }
    return null;
  }
}

/// Subject Card styling configuration matching Image 1
class _SubjectStyle {
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;

  const _SubjectStyle({
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
  });
}

/// Semester Syllabus Screen matching Image 1:
/// - Header: "Semester X" bold title with purple refresh icon on the right
/// - Vertically stacked subject cards:
///     - Soft rounded white container with shadow
///     - Pastel rounded icon container matching each subject
///     - Bold subject name
///     - Purple right chevron arrow
/// - Tapping any subject card opens the modal bottom sheet matching Image 2
class SemesterSyllabusScreen extends StatefulWidget {
  final int? semester;

  const SemesterSyllabusScreen({super.key, this.semester});

  @override
  State<SemesterSyllabusScreen> createState() => _SemesterSyllabusScreenState();
}

class _SemesterSyllabusScreenState extends State<SemesterSyllabusScreen> {
  // Palette matching Image 1 exactly:
  // 1. Cloud Computing: Cloud icon, Purple/violet (#7C3AED) on lavender (#F3E8FF)
  // 2. Software Construction: Code </> icon, Amber/Orange (#D97706) on light peach (#FEF3C7)
  // 3. Machine Learning: Brain / Science icon, Blue (#2563EB) on light sky (#DBEAFE)
  // 4. Database Management Systems: Database icon, Emerald green (#059669) on light mint (#D1FAE5)
  // 5. Computer Networks: Hub / Network share icon, Rose/Pink (#E11D48) on light pink (#FFE4E6)
  // 6. Operating Systems: Settings / Gear icon, Royal Blue (#3B82F6) on soft blue (#EFF6FF)
  static _SubjectStyle _getStyleForSubject(String name, int index) {
    final lower = name.toLowerCase();

    if (lower.contains('cloud')) {
      return const _SubjectStyle(
        icon: Icons.cloud_outlined,
        iconColor: Color(0xFF7C3AED),
        iconBgColor: Color(0xFFF3E8FF),
      );
    } else if (lower.contains('software') || lower.contains('construction') || lower.contains('development')) {
      return const _SubjectStyle(
        icon: Icons.code_rounded,
        iconColor: Color(0xFFD97706),
        iconBgColor: Color(0xFFFEF3C7),
      );
    } else if (lower.contains('machine') || lower.contains('learning') || lower.contains('ai')) {
      return const _SubjectStyle(
        icon: Icons.psychology_outlined,
        iconColor: Color(0xFF2563EB),
        iconBgColor: Color(0xFFDBEAFE),
      );
    } else if (lower.contains('database') || lower.contains('dbms')) {
      return const _SubjectStyle(
        icon: Icons.storage_rounded,
        iconColor: Color(0xFF059669),
        iconBgColor: Color(0xFFD1FAE5),
      );
    } else if (lower.contains('network')) {
      return const _SubjectStyle(
        icon: Icons.hub_outlined,
        iconColor: Color(0xFFE11D48),
        iconBgColor: Color(0xFFFFE4E6),
      );
    } else if (lower.contains('operating') || lower.contains('system')) {
      return const _SubjectStyle(
        icon: Icons.settings_outlined,
        iconColor: Color(0xFF3B82F6),
        iconBgColor: Color(0xFFEFF6FF),
      );
    }

    // Fallback cyclic styles
    final fallbackStyles = [
      const _SubjectStyle(
        icon: Icons.cloud_outlined,
        iconColor: Color(0xFF7C3AED),
        iconBgColor: Color(0xFFF3E8FF),
      ),
      const _SubjectStyle(
        icon: Icons.code_rounded,
        iconColor: Color(0xFFD97706),
        iconBgColor: Color(0xFFFEF3C7),
      ),
      const _SubjectStyle(
        icon: Icons.psychology_outlined,
        iconColor: Color(0xFF2563EB),
        iconBgColor: Color(0xFFDBEAFE),
      ),
      const _SubjectStyle(
        icon: Icons.storage_rounded,
        iconColor: Color(0xFF059669),
        iconBgColor: Color(0xFFD1FAE5),
      ),
      const _SubjectStyle(
        icon: Icons.hub_outlined,
        iconColor: Color(0xFFE11D48),
        iconBgColor: Color(0xFFFFE4E6),
      ),
      const _SubjectStyle(
        icon: Icons.settings_outlined,
        iconColor: Color(0xFF3B82F6),
        iconBgColor: Color(0xFFEFF6FF),
      ),
    ];

    return fallbackStyles[index % fallbackStyles.length];
  }

  // Fallback subjects matching Image 1 in case backend data is empty
  static final List<String> _defaultFallbackSubjectNames = [
    'Cloud Computing',
    'Software Construction &\nDevelopment Strategy',
    'Machine Learning',
    'Database Management\nSystems',
    'Computer Networks',
    'Operating Systems',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _refreshData();
    });
  }

  void _refreshData() {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final studyProvider = Provider.of<StudyProvider>(context, listen: false);
    final targetSem = widget.semester ?? authProvider.user?.semester ?? 6;
    studyProvider.initializeData(targetSem);
  }

  void _openSubjectBottomSheet(BuildContext context, SubjectModel subject) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.65), // Dimmed background matching Image 2
      builder: (bottomSheetContext) {
        return _SubjectActionBottomSheet(
          subject: subject,
          onViewPdf: () => _handleViewPdf(bottomSheetContext, subject),
          onViewPyq: () => _handleViewPyqNotes(bottomSheetContext, subject),
        );
      },
    );
  }

  Future<void> _handleViewPdf(BuildContext sheetContext, SubjectModel subject) async {
    Navigator.of(sheetContext).pop(); // Close bottom sheet

    if (subject.pdfUrl == null || subject.pdfUrl!.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Syllabus PDF is not available yet for ${subject.name.replaceAll('\n', ' ')}.',
            style: GoogleFonts.nunito(fontWeight: FontWeight.w600, color: Colors.white),
          ),
          backgroundColor: const Color(0xFF1E1B4B),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }

    final studyProvider = Provider.of<StudyProvider>(context, listen: false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Opening PDF for ${subject.name.replaceAll('\n', ' ')}...',
          style: GoogleFonts.nunito(fontWeight: FontWeight.w600, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF6C3AED),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );

    await studyProvider.downloadPdf(subject);
  }

  void _handleViewPyqNotes(BuildContext sheetContext, SubjectModel subject) {
    // Only loading state is displayed on the "View PYQ Notes" card.
    // Nothing else happens and snackbars have been removed as requested.
  }

  @override
  Widget build(BuildContext context) {
    final authUser = context.watch<AuthProvider>().user;
    final int currentSemester = widget.semester ?? authUser?.semester ?? 6;
    final studyProvider = context.watch<StudyProvider>();

    final List<SubjectModel> displaySubjects = studyProvider.subjects.isNotEmpty
        ? studyProvider.subjects
        : List.generate(_defaultFallbackSubjectNames.length, (i) {
            return SubjectModel(
              id: i + 1,
              name: _defaultFallbackSubjectNames[i],
              semester: currentSemester,
              pdfUrl: null,
            );
          });

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),

              // ── Top Header Row: "Semester X" + Refresh Icon ───────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Back button if screen can pop, otherwise just spacing
                  if (Navigator.of(context).canPop()) ...[
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.arrow_back,
                            color: Color(0xFF0F172A),
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                  ],

                  // Semester Title matching Image 1: "Semester 6"
                  Expanded(
                    child: Text(
                      'Semester $currentSemester',
                      style: GoogleFonts.nunito(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFF0F172A),
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),

                  // Refresh Button matching Image 1
                  GestureDetector(
                    onTap: _refreshData,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: studyProvider.isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Color(0xFF7C3AED),
                                ),
                              )
                            : const Icon(
                                Icons.refresh_rounded,
                                color: Color(0xFF7C3AED),
                                size: 28,
                              ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              // ── Subject Cards Stack matching Image 1 ──────────────────────
              ...List.generate(displaySubjects.length, (index) {
                final subject = displaySubjects[index];
                final style = _getStyleForSubject(subject.name, index);

                return _SemesterSubjectCard(
                  title: subject.name,
                  icon: style.icon,
                  iconColor: style.iconColor,
                  iconBgColor: style.iconBgColor,
                  onTap: () => _openSubjectBottomSheet(context, subject),
                );
              }),

              const SizedBox(height: 36),
            ],
          ),
        ),
      ),
    );
  }
}

/// Subject Card widget matching Image 1
class _SemesterSubjectCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;
  final VoidCallback onTap;

  const _SemesterSubjectCard({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                // Pastel rounded icon container
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: iconBgColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Icon(
                      icon,
                      color: iconColor,
                      size: 26,
                    ),
                  ),
                ),

                const SizedBox(width: 16),

                // Subject title
                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.nunito(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF0F172A),
                      height: 1.25,
                      letterSpacing: -0.2,
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                // Right Chevron in violet
                const Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFF8B5CF6),
                  size: 24,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Modal Bottom Sheet matching Image 2:
/// - Rounded top corners (28px)
/// - Top pill grab handle
/// - Subject name as bold title + Close 'X' icon
/// - "View PDF" option card with violet document icon and right chevron
/// - "View PYQ Notes" option card with violet document icon and right chevron
class _SubjectActionBottomSheet extends StatefulWidget {
  final SubjectModel subject;
  final VoidCallback onViewPdf;
  final VoidCallback onViewPyq;

  const _SubjectActionBottomSheet({
    required this.subject,
    required this.onViewPdf,
    required this.onViewPyq,
  });

  @override
  State<_SubjectActionBottomSheet> createState() => _SubjectActionBottomSheetState();
}

class _SubjectActionBottomSheetState extends State<_SubjectActionBottomSheet> {
  bool _isPyqLoading = false;

  @override
  Widget build(BuildContext context) {
    // Format subject title (replace single newline if multi-line formatted)
    final cleanTitle = widget.subject.name.replaceAll('\n', ' ');

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Grab Handle matching Image 2
            Center(
              child: Container(
                width: 44,
                height: 4.5,
                decoration: BoxDecoration(
                  color: const Color(0xFFCBD5E1),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Subject Title and Close Icon Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    cleanTitle,
                    style: GoogleFonts.nunito(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: const Color(0xFF0F172A),
                      letterSpacing: -0.3,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.transparent,
                    ),
                    child: const Icon(
                      Icons.close_rounded,
                      color: Color(0xFF334155),
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 1. "View PDF" Option Card matching Image 2
            _ResourceOptionCard(
              title: 'View PDF',
              icon: Icons.picture_as_pdf_rounded,
              onTap: widget.onViewPdf,
            ),

            const SizedBox(height: 14),

            // 2. "View PYQ Notes" Option Card matching Image 2
            _ResourceOptionCard(
              title: 'View PYQ Notes',
              icon: Icons.description_rounded,
              isLoading: _isPyqLoading,
              onTap: _isPyqLoading
                  ? null
                  : () {
                      setState(() {
                        _isPyqLoading = true;
                      });
                      widget.onViewPyq();
                    },
            ),
          ],
        ),
      ),
    );
  }
}

/// Resource option card within bottom sheet matching Image 2
class _ResourceOptionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback? onTap;
  final bool isLoading;

  const _ResourceOptionCard({
    required this.title,
    required this.icon,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFAF5FF), // Soft lavender tint matching Image 2
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFF3E8FF),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                // Violet document icon matching Image 2
                Icon(
                  icon,
                  color: const Color(0xFF7C3AED),
                  size: 24,
                ),

                const SizedBox(width: 14),

                // Option title
                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.nunito(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF0F172A),
                    ),
                  ),
                ),

                // Right chevron in violet or Loading indicator
                if (isLoading)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      color: Color(0xFF8B5CF6),
                    ),
                  )
                else
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Color(0xFF8B5CF6),
                    size: 22,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
