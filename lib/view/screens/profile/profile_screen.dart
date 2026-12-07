import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../view_model/providers/auth_provider.dart';
import '../../../routes/app_routes.dart';
import '../../widgets/account_setting_tile.dart';
import '../../widgets/profile_info_row.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.user;

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text('Please login to view profile')),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 30),
              // Profile Image with Edit Button
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),  
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                      image: const DecorationImage(
                        image: AssetImage('Assets/Images/user_profile.png'),  
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 4,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF4F46E5),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.edit,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Student Profile Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFCCFBF1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'STUDENT PROFILE',
                  style: TextStyle(
                    color: Color(0xFF0F766E),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Name
              Text(
                user.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 8),

              // Student Identifier (Using ID as fallback for roll number)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.school_outlined,
                    size: 16,
                    color: Colors.grey.shade600,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'ID: ${user.studentId ?? 'N/A'}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Personal Information Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Personal Information',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Official University Records',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade500,
                                  ),
                                ),
                              ],
                            ),
                            const Icon(
                              Icons.edit_note,
                              color: Color(0xFF4F46E5),
                              size: 28,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      ProfileInfoRow(
                        title: 'EMAIL ID',
                        value: user.email,
                      ),
                      ProfileInfoRow(
                        title: 'COLLEGE',
                        value: user.college ?? 'Not set',
                      ),
                      ProfileInfoRow(
                        title: 'SEMESTER',
                        value: user.semester != null ? 'Semester ${user.semester}' : 'Not set',
                        valuePrefix: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Color(0xFF0F766E),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      ProfileInfoRow(
                        title: 'BRANCH',
                        value: user.branch ?? 'Not set',
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Account Settings Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.fromLTRB(20, 24, 20, 10),
                        child: Text(
                          'Account Settings',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      AccountSettingTile(
                        icon: Icons.lock_reset,
                        iconColor: const Color(0xFF4F46E5),
                        iconBackgroundColor: const Color(0xFFEEECFF),
                        title: 'Change Password',
                        subtitle: 'Update your security credentials',
                        onTap: () {},
                      ),
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: Colors.grey.shade100,
                        indent: 20,
                        endIndent: 20,
                      ),
                      AccountSettingTile(
                        icon: Icons.notifications_none,
                        iconColor: const Color(0xFF0F766E),
                        iconBackgroundColor: const Color(0xFFCCFBF1),
                        title: 'Notifications',
                        subtitle: 'Manage alerts and emails',
                        onTap: () {},
                      ),
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: Colors.grey.shade100,
                        indent: 20,
                        endIndent: 20,
                      ),
                      AccountSettingTile(
                        icon: Icons.shield_outlined,
                        iconColor: const Color(0xFFB45309),
                        iconBackgroundColor: const Color(0xFFFEF3C7),
                        title: 'Privacy',
                        subtitle: 'Profile visibility & data control',
                        onTap: () {},
                      ),
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: Colors.grey.shade100,
                        indent: 20,
                        endIndent: 20,
                      ),
                      AccountSettingTile(
                        icon: Icons.logout,
                        iconColor: Colors.redAccent,
                        iconBackgroundColor: Colors.red.shade50,
                        title: 'Logout',
                        subtitle: 'Sign out from your account',
                        onTap: () async {
                          final authProvider = Provider.of<AuthProvider>(context, listen: false);
                          await authProvider.signOut();
                          if (context.mounted) {
                            Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (route) => false);
                          }
                        },
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 100), // Extra padding for bottom nav
            ],
          ),
        ),
      ),
    );
  }
}

