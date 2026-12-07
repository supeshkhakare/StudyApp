import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TeamMemberData {
  final String name;
  final String rollNo;
  final String role;
  final Color avatarBg;
  final Color iconColor;

  const TeamMemberData({
    required this.name,
    required this.rollNo,
    required this.role,
    required this.avatarBg,
    required this.iconColor,
  });
}

/// Project Team Card matching reference screenshot:
/// - Small uppercase heading: PROJECT TEAM
/// - 2-column grid of 4 compact team member cards
/// - Swanand Hatwar (Leader, pastel purple)
/// - Supesh Khakare (pastel blue)
/// - Disha Agrawal (pastel mint green)
/// - Gunjan Tehare (pastel yellow)
/// - Bottom highlight card with warm yellow border, lightbulb, and mission statement
class ProjectTeamCard extends StatelessWidget {
  const ProjectTeamCard({super.key});

  static const List<TeamMemberData> team = [
    TeamMemberData(
      name: 'Swanand Hatwar',
      rollNo: '23007058',
      role: 'TEAM LEADER',
      avatarBg: Color(0xFFEEECFF), // Pastel purple
      iconColor: Color(0xFF6366F1),
    ),
    TeamMemberData(
      name: 'Supesh Khakare',
      rollNo: '23007057',
      role: 'TEAM MEMBER',
      avatarBg: Color(0xFFE0F2FE), // Pastel blue
      iconColor: Color(0xFF0284C7),
    ),
    TeamMemberData(
      name: 'Disha Agrawal',
      rollNo: '23007015',
      role: 'TEAM MEMBER',
      avatarBg: Color(0xFFDCFCE7), // Pastel mint green
      iconColor: Color(0xFF16A34A),
    ),
    TeamMemberData(
      name: 'Gunjan Tehare',
      rollNo: '23007016',
      role: 'TEAM MEMBER',
      avatarBg: Color(0xFFFEF3C7), // Pastel yellow
      iconColor: Color(0xFFD97706),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x081E1B4B),
            blurRadius: 16,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Heading
          Text(
            'PROJECT TEAM',
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
              color: const Color(0xFF94A3B8),
            ),
          ),

          const SizedBox(height: 12),

          // 2x2 Team Grid
          Row(
            children: [
              Expanded(child: _buildMemberTile(team[0])),
              const SizedBox(width: 10),
              Expanded(child: _buildMemberTile(team[1])),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(child: _buildMemberTile(team[2])),
              const SizedBox(width: 10),
              Expanded(child: _buildMemberTile(team[3])),
            ],
          ),

          const SizedBox(height: 14),

          // Project Mission Card
          _buildMissionCard(),
        ],
      ),
    );
  }

  Widget _buildMemberTile(TeamMemberData member) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFE),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFF1F5F9),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Avatar icon with pastel background
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: member.avatarBg,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                Icons.person,
                color: member.iconColor,
                size: 16,
              ),
            ),
          ),

          const SizedBox(width: 8),

          // Name, Roll No, Role
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  member.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  'Roll No. ${member.rollNo}',
                  maxLines: 1,
                  style: GoogleFonts.inter(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  member.role,
                  style: GoogleFonts.inter(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.4,
                    color: const Color(0xFF4F46E5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMissionCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDF5), // Very light yellow
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFFDE68A), // Thin warm-yellow border
          width: 1.0,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Lightbulb icon inside pastel yellow circle
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              color: Color(0xFFFEF3C7),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(
                Icons.lightbulb_outline_rounded,
                color: Color(0xFFD97706),
                size: 18,
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Mission Text
          Expanded(
            child: Text(
              'Our project aims to make exam preparation simpler, smarter, and more effective for every student.',
              style: GoogleFonts.inter(
                fontSize: 10.5,
                fontWeight: FontWeight.w500,
                height: 1.35,
                color: const Color(0xFF475569),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
