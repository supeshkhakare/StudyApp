import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Interactive recommended video card matching the reference screenshot:
/// - Light bluish-gray container
/// - Top tags: orange "2M+ VIEWS" badge and "simplilearn" logo text
/// - Center: "What is Cloud Computing?" graphic / mock thumbnail illustration
/// - Duration badge (e.g., "06:24")
/// - Category tag in bold purple (e.g. "CLOUD COMPUTING")
/// - Video title in 2-line bold dark typography
class RecommendedVideoCard extends StatelessWidget {
  final String title;
  final String category;
  final String duration;
  final String? views;
  final String? providerName;
  final String? imageUrl;
  final VoidCallback onTap;

  const RecommendedVideoCard({
    Key? key,
    required this.title,
    required this.category,
    required this.duration,
    this.views = '2M+ VIEWS',
    this.providerName = 'simplilearn',
    this.imageUrl,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Top Graphic Card ───────────────────────────────────────
              Container(
                height: 180,
                width: double.infinity,
                margin: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFEFF6FF), // Soft sky blue
                      Color(0xFFEEF2FF), // Soft lavender tint
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Stack(
                  children: [
                    // Top Left: Orange Views Pill
                    Positioned(
                      top: 14,
                      left: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF97316), // Orange
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          views ?? '2M+ VIEWS',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),

                    // Top Right: Provider name (e.g. simplilearn)
                    Positioned(
                      top: 14,
                      right: 14,
                      child: Text(
                        providerName ?? 'simplilearn',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFFC2410C), // Darker orange
                        ),
                      ),
                    ),

                    // Center Content Illustration / Mock Graphic
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'What is',
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF64748B),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Cloud\nComputing?',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              color: const Color(0xFF0F172A),
                              height: 1.15,
                            ),
                          ),
                          const SizedBox(height: 8),
                          // Small decorative boxes
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(
                              3,
                              (index) => Container(
                                width: 14,
                                height: 14,
                                margin: const EdgeInsets.symmetric(horizontal: 2.5),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: const Color(0xFF94A3B8),
                                    width: 1.5,
                                  ),
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Duration Badge (Bottom Right)
                    Positioned(
                      bottom: 12,
                      right: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E293B).withOpacity(0.85),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          duration,
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Video Metadata & Title ──────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 2, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category Tag
                    Text(
                      category.toUpperCase(),
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF6366F1), // Indigo/purple
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 6),
                    // Video Title
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF0F172A),
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
