import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Faculty Card matching reference screenshot:
/// - Pastel purple faculty/users icon inside rounded square
/// - Small uppercase label: FACULTY
/// - Three aligned information rows:
///     Project Guide       :  Dr. K. N. Tayade
///     HOD IT Department   :  Dr. B. V. Wakode
///     Major Project Head  :  Dr. P. B. Ambhore
class FacultyCard extends StatelessWidget {
  const FacultyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x081E1B4B),
            blurRadius: 16,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Pastel purple faculty/users icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F3FF),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(
              child: Icon(
                Icons.people_outline_rounded,
                color: Color(0xFF6366F1),
                size: 22,
              ),
            ),
          ),

          const SizedBox(width: 14),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'FACULTY',
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
                const SizedBox(height: 6),
                _buildFacultyRow('Project Guide', 'Dr. K. N. Tayade'),
                const SizedBox(height: 5),
                _buildFacultyRow('HOD IT Department', 'Dr. B. V. Wakode'),
                const SizedBox(height: 5),
                _buildFacultyRow('Major Project Head', 'Dr. P. B. Ambhore'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFacultyRow(String title, String name) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 116,
          child: Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF475569),
            ),
          ),
        ),
        Text(
          ':   ',
          style: GoogleFonts.inter(
            fontSize: 11.5,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF64748B),
          ),
        ),
        Expanded(
          child: Text(
            name,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF0F172A),
            ),
          ),
        ),
      ],
    );
  }
}
