import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Selectable Subject Item Card matching reference:
/// - Soft rounded white card
/// - Checkbox on the left (rounded, purple when checked)
/// - Pastel background icon container
/// - Subject title in dark typography
class SubjectSelectionCard extends StatelessWidget {
  final String title;
  final bool isSelected;
  final ValueChanged<bool?> onChanged;
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;

  const SubjectSelectionCard({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onChanged,
    this.icon = Icons.menu_book_rounded,
    this.iconColor = const Color(0xFF6C3AED),
    this.iconBgColor = const Color(0xFFEDE9FE),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected
              ? const Color(0xFF7C3AED).withValues(alpha: 0.35)
              : const Color(0xFFF1F5F9),
          width: isSelected ? 1.5 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: isSelected
                ? const Color(0xFF7C3AED).withValues(alpha: 0.08)
                : const Color(0xFF64748B).withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onChanged(!isSelected),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                // Custom Checkbox
                _buildCheckbox(),

                const SizedBox(width: 14),

                // Pastel Icon Container
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: iconBgColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Icon(
                      icon,
                      size: 20,
                      color: iconColor,
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                // Subject Title
                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF0F172A),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCheckbox() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF7C3AED) : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: isSelected ? const Color(0xFF7C3AED) : const Color(0xFFCBD5E1),
          width: 1.6,
        ),
      ),
      child: isSelected
          ? const Center(
              child: Icon(
                Icons.check_rounded,
                size: 16,
                color: Colors.white,
              ),
            )
          : null,
    );
  }
}
