import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SyllabusTopicsInputView extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final int maxLength;

  const SyllabusTopicsInputView({
    super.key,
    required this.controller,
    required this.onChanged,
    this.maxLength = 500,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          TextField(
            controller: controller,
            maxLines: 3,
            maxLength: maxLength,
            onChanged: onChanged,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF0F172A),
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
              counterText: '',
              hintText: 'e.g. Java: OOP, Inheritance, Polymorphism | DBMS: SQL, Normalization',
              hintStyle: GoogleFonts.inter(
                fontSize: 12.5,
                color: const Color(0xFF94A3B8),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${controller.text.length}/$maxLength',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }
}
