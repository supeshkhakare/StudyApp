import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AvailableDaysSelector extends StatelessWidget {
  final Set<String> selectedDays;
  final ValueChanged<String> onDayToggled;

  const AvailableDaysSelector({
    super.key,
    required this.selectedDays,
    required this.onDayToggled,
  });

  static const List<String> _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: _days.map((day) {
              final isChecked = selectedDays.contains(day);

              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: InkWell(
                  onTap: () => onDayToggled(day),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: isChecked ? const Color(0xFFFAF5FF) : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isChecked ? const Color(0xFF7C3AED).withValues(alpha: 0.3) : const Color(0xFFE2E8F0),
                        width: 1.2,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: isChecked ? const Color(0xFF6C3AED) : Colors.white,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: isChecked ? const Color(0xFF6C3AED) : const Color(0xFFCBD5E1),
                              width: 1.4,
                            ),
                          ),
                          child: isChecked
                              ? const Center(
                                  child: Icon(
                                    Icons.check_rounded,
                                    size: 13,
                                    color: Colors.white,
                                  ),
                                )
                              : null,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          day,
                          style: GoogleFonts.inter(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: isChecked ? const Color(0xFF4C1D95) : const Color(0xFF475569),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
