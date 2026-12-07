import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Bottom Navigation Bar exactly matching the reference screenshot.
///
/// Order of 5 tabs:
/// 1. Dashboard  - icon: Icons.home_rounded
/// 2. Learning   - icon: Icons.menu_book_rounded (replaces Syllabus)
/// 3. Planner    - icon: Icons.calendar_today_outlined
/// 4. Test       - icon: Icons.assignment_outlined (clipboard/check)
/// 5. Analytics  - icon: Icons.bar_chart_rounded
///
/// Visual styling:
/// - White background bar with safe area padding
/// - Active item: Orange rounded pill background container around the icon + orange bold label
/// - Inactive item: Muted blue-gray icon and small label
class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  static const Color activeOrange = Color(0xFFF97316); // Vibrant orange
  static const Color inactiveColor = Color(0xFF94A3B8); // Muted slate blue-gray
  static const Color activePillBg = Color(0xFFEA580C); // Orange pill background for icon

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Container(
          height: 68,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                index: 0,
                label: 'Dashboard',
                icon: Icons.home_rounded,
              ),
              _buildNavItem(
                index: 1,
                label: 'Learning',
                icon: Icons.menu_book_rounded,
              ),
              _buildNavItem(
                index: 2,
                label: 'Planner',
                icon: Icons.calendar_today_outlined,
              ),
              _buildNavItem(
                index: 3,
                label: 'Test',
                icon: Icons.assignment_outlined,
              ),
              _buildNavItem(
                index: 4,
                label: 'Analytics',
                icon: Icons.bar_chart_rounded,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required String label,
    required IconData icon,
  }) {
    final bool isActive = currentIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () => onTap(index),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon container
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              padding: isActive
                  ? const EdgeInsets.symmetric(horizontal: 14, vertical: 6)
                  : const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
              decoration: BoxDecoration(
                color: isActive ? activePillBg : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                size: 22,
                color: isActive ? Colors.white : inactiveColor,
              ),
            ),
            const SizedBox(height: 3),
            // Text label
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                color: isActive ? activeOrange : inactiveColor,
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
