import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Reusable Learning Resource Card matching the reference screenshot:
/// - Rounded white card with soft elevation
/// - Soft pastel container with distinct category icon
/// - Title in dark navy, subtitle in muted blue-gray with optional leading dot
/// - Trailing slot:
///     - Circular progress indicator with percentage (e.g. 0%, 10%)
///     - Green right-chevron icon container (for GA Updates)
///     - Expand/collapse chevron icon container (for CRT Study Resources)
class LearningResourceCard extends StatelessWidget {
  final Widget iconWidget;
  final Color iconBgColor;
  final String title;
  final String subtitle;
  final Color? subtitleDotColor;
  final Widget trailingWidget;
  final VoidCallback onTap;

  const LearningResourceCard({
    Key? key,
    required this.iconWidget,
    required this.iconBgColor,
    required this.title,
    required this.subtitle,
    this.subtitleDotColor,
    required this.trailingWidget,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(22),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                // Pastel Icon Box
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: iconBgColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(child: iconWidget),
                ),
                const SizedBox(width: 14),

                // Title & Subtitle
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF0F172A),
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          if (subtitleDotColor != null) ...[
                            Container(
                              width: 6,
                              height: 6,
                              margin: const EdgeInsets.only(right: 6),
                              decoration: BoxDecoration(
                                color: subtitleDotColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                          Expanded(
                            child: Text(
                              subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF64748B),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 10),

                // Trailing Widget
                trailingWidget,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Circular Progress widget (e.g. "0%", "10%") with neutral track and colored progress
class CircularPercentageBadge extends StatelessWidget {
  final int percentage;
  final Color progressColor;

  const CircularPercentageBadge({
    Key? key,
    required this.percentage,
    this.progressColor = const Color(0xFFF97316), // Orange accent default
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double value = (percentage / 100.0).clamp(0.0, 1.0);

    return SizedBox(
      width: 44,
      height: 44,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background Track
          CircularProgressIndicator(
            value: value > 0 ? value : 0.001,
            strokeWidth: 3.5,
            backgroundColor: const Color(0xFFE2E8F0), // Neutral slate track
            valueColor: AlwaysStoppedAnimation<Color>(
              value > 0 ? progressColor : Colors.transparent,
            ),
          ),
          Text(
            '$percentage%',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }
}

/// Trailing action button (e.g., green chevron container or light gray expand container)
class ActionBadgeButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color bgColor;

  const ActionBadgeButton({
    Key? key,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Center(
        child: Icon(
          icon,
          color: iconColor,
          size: 22,
        ),
      ),
    );
  }
}
