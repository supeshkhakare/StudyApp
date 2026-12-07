import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Top App Bar matching reference screenshot:
/// - Rounded rectangular back icon button on the left (white container with soft shadow/border)
/// - Bold centered title: "AI Study Planner"
/// - Rounded rectangular calendar icon button on the right
class PlannerAppBar extends StatelessWidget {
  final VoidCallback? onBackTap;
  final VoidCallback? onCalendarTap;

  const PlannerAppBar({
    super.key,
    this.onBackTap,
    this.onCalendarTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left Back Button
          _buildActionButton(
            icon: Icons.arrow_back_rounded,
            color: const Color(0xFF1E293B),
            onTap: onBackTap ?? () => Navigator.of(context).maybePop(),
          ),

          // Center Title
          Text(
            'AI Study Planner',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF0F172A),
              letterSpacing: -0.3,
            ),
          ),

          // Right Calendar / Planner Action Button
          _buildActionButton(
            icon: Icons.calendar_month_outlined,
            color: const Color(0xFF0F172A),
            onTap: onCalendarTap,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required Color color,
    VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFFF1F5F9),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF64748B).withValues(alpha: 0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(
            icon,
            size: 20,
            color: color,
          ),
        ),
      ),
    );
  }
}
