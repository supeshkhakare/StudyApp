import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Duration selector component matching reference screenshot:
/// - Numeric input text field on the left (e.g. "15")
/// - Dropdown selector on the right (with calendar icon and "Days" or "Months")
/// - Quick-select pill chips below: "7 Days", "15 Days", "1 Month", "3 Months"
class DurationSelector extends StatelessWidget {
  final TextEditingController controller;
  final String selectedUnit; // 'Days' or 'Months'
  final ValueChanged<String> onUnitChanged;
  final ValueChanged<String> onDurationChanged;

  const DurationSelector({
    super.key,
    required this.controller,
    required this.selectedUnit,
    required this.onUnitChanged,
    required this.onDurationChanged,
  });

  static const List<Map<String, dynamic>> quickChips = [
    {'value': '7', 'unit': 'Days', 'label': '7 Days'},
    {'value': '15', 'unit': 'Days', 'label': '15 Days'},
    {'value': '1', 'unit': 'Months', 'label': '1 Month'},
    {'value': '3', 'unit': 'Months', 'label': '3 Months'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Numeric Input & Unit Dropdown Row
        Row(
          children: [
            // Number input field
            Expanded(
              flex: 5,
              child: Container(
                height: 52,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF64748B).withValues(alpha: 0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.centerLeft,
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(3),
                  ],
                  onChanged: onDurationChanged,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF0F172A),
                  ),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    hintText: '15',
                    hintStyle: GoogleFonts.inter(
                      fontSize: 15,
                      color: const Color(0xFF94A3B8),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(width: 12),

            // Dropdown field
            Expanded(
              flex: 5,
              child: Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF64748B).withValues(alpha: 0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedUnit,
                    icon: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Color(0xFF64748B),
                      size: 22,
                    ),
                    isExpanded: true,
                    items: const [
                      DropdownMenuItem(
                        value: 'Days',
                        child: Row(
                          children: [
                            Icon(
                              Icons.calendar_today_outlined,
                              size: 16,
                              color: Color(0xFF64748B),
                            ),
                            SizedBox(width: 8),
                            Text('Days'),
                          ],
                        ),
                      ),
                      DropdownMenuItem(
                        value: 'Months',
                        child: Row(
                          children: [
                            Icon(
                              Icons.calendar_month_outlined,
                              size: 16,
                              color: Color(0xFF64748B),
                            ),
                            SizedBox(width: 8),
                            Text('Months'),
                          ],
                        ),
                      ),
                    ],
                    onChanged: (val) {
                      if (val != null) {
                        onUnitChanged(val);
                      }
                    },
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF0F172A),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        // Quick-Select Chips Row
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: quickChips.map((chip) {
              final isCurrent = controller.text == chip['value'] &&
                  selectedUnit == chip['unit'];

              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      controller.text = chip['value'] as String;
                      onUnitChanged(chip['unit'] as String);
                      onDurationChanged(chip['value'] as String);
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: isCurrent
                            ? const Color(0xFFFAF5FF)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isCurrent
                              ? const Color(0xFF7C3AED)
                              : const Color(0xFFE2E8F0),
                          width: isCurrent ? 1.5 : 1.0,
                        ),
                        boxShadow: [
                          if (isCurrent)
                            BoxShadow(
                              color: const Color(0xFF7C3AED).withValues(alpha: 0.12),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                        ],
                      ),
                      child: Text(
                        chip['label'] as String,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight:
                              isCurrent ? FontWeight.w700 : FontWeight.w600,
                          color: isCurrent
                              ? const Color(0xFF6C3AED)
                              : const Color(0xFF64748B),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
