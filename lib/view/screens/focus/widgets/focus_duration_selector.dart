import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Reusable Duration Selector matching the reference UI:
/// - "DURATION" label on left
/// - 15m, 25m, 45m, 60m rounded pill chips on right
/// - Active chip has vibrant purple background with white text
/// - Inactive chips have white background, subtle border, and dark text
/// - If custom duration doesn't match 15/25/45/60, none is highlighted
class FocusDurationSelector extends StatelessWidget {
  final int? selectedMinutes;
  final ValueChanged<int> onSelected;

  static const List<int> options = [15, 25, 45, 60];

  const FocusDurationSelector({
    super.key,
    required this.selectedMinutes,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // "DURATION" section title
          Text(
            'DURATION',
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
              color: const Color(0xFF64748B),
            ),
          ),

          // Duration Pills
          Row(
            children: options.map((minutes) {
              final isSelected = minutes == selectedMinutes;
              return Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => onSelected(minutes),
                    borderRadius: BorderRadius.circular(20),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFF5B4DF5) : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF5B4DF5)
                              : const Color(0xFFE2E8F0),
                          width: 1.2,
                        ),
                        boxShadow: isSelected
                            ? [
                                const BoxShadow(
                                  color: Color(0x335B4DF5),
                                  blurRadius: 8,
                                  offset: Offset(0, 3),
                                ),
                              ]
                            : [
                                const BoxShadow(
                                  color: Color(0x06000000),
                                  blurRadius: 4,
                                  offset: Offset(0, 2),
                                ),
                              ],
                      ),
                      child: Text(
                        '${minutes}m',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                          color: isSelected ? Colors.white : const Color(0xFF475569),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
