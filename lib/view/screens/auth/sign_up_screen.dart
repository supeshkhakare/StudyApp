import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../view_model/providers/auth_provider.dart';
import '../../../routes/app_routes.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_dropdown_field.dart';
import '../../widgets/primary_button.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  // State for dropdowns
  String? selectedBranch;
  String? selectedSemester;

  // Controllers for input fields
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _studentIdController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _studentIdController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleSignUp() async {
    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords do not match'), backgroundColor: Colors.redAccent),
      );
      return;
    }

    // Convert "1st Sem" etc to integer
    int? semInt;
    if (selectedSemester != null) {
      semInt = int.tryParse(selectedSemester!.split(' ').first.replaceAll(RegExp(r'[^0-9]'), ''));
    }

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    await authProvider.signUp(
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
      fullName: _fullNameController.text.trim(),
      metadata: {
        'student_id': _studentIdController.text.trim(),
        'college': 'Government college of engineering, Amravati', // Default or add a field
        'branch': selectedBranch,
        'semester': semInt,
      },
    );

    if (mounted) {
      if (authProvider.status == AuthStatus.authenticated) {
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      } else if (authProvider.status == AuthStatus.error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authProvider.errorMessage ?? 'Sign up failed'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryPurple = Color(0xFF635BFF);
    const Color fieldFillColor = Color(0xFFF1F3F6);
    const Color labelColor = Colors.black54;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: SafeArea(
        child: Column(
          children: [
            // Custom Header / App Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),  
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, 
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: primaryPurple),  
                  ),
                  const Text(
                    'Join the Atelier',
                    style: TextStyle(
                      color: primaryPurple,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Text(
                    'NextLearn',
                    style: TextStyle(
                      color: primaryPurple,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
                child: Column(
                  children: [
                    // Main White Card
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(32),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.02),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(28.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Create your\naccount',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                              color: Colors.black,
                              height: 1.1,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Begin your journey in the Cognitive Atelier today.',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black54,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 32),

                          // Full Name
                          _buildLabel('FULL NAME', labelColor),
                          const SizedBox(height: 8),
                          CustomTextField(
                            controller: _fullNameController,
                            hintText: 'Enter your full name',
                            prefixIcon: const Icon(Icons.person, color: Colors.black38, size: 22),
                            fillColor: fieldFillColor,
                            showShadow: false,
                          ),
                          const SizedBox(height: 24),

                          // Email
                          _buildLabel('EMAIL', labelColor),
                          const SizedBox(height: 8),
                          CustomTextField(
                            controller: _emailController,
                            hintText: 'student@edu.com',
                            fillColor: fieldFillColor,
                            showShadow: false,
                          ),
                          const SizedBox(height: 24),

                          // Student ID
                          _buildLabel('STUDENT ID', labelColor),
                          const SizedBox(height: 8),
                          CustomTextField(
                            controller: _studentIdController,
                            hintText: 'ID-2024-XXXX',
                            fillColor: fieldFillColor,
                            showShadow: false,
                          ),
                          const SizedBox(height: 24),

                          // Password
                          _buildLabel('PASSWORD', labelColor),
                          const SizedBox(height: 8),
                          CustomTextField(
                            controller: _passwordController,
                            hintText: '••••••••',
                            obscureText: true,
                            fillColor: fieldFillColor,
                            showShadow: false,
                          ),
                          const SizedBox(height: 24),

                          // Confirm Password
                          _buildLabel('CONFIRM PASSWORD', labelColor),
                          const SizedBox(height: 8),
                          CustomTextField(
                            controller: _confirmPasswordController,
                            hintText: '••••••••',
                            obscureText: true,
                            fillColor: fieldFillColor,
                            showShadow: false,
                          ),
                          const SizedBox(height: 24),

                          // College/Branch
                          _buildLabel('COLLEGE/BRANCH', labelColor),
                          const SizedBox(height: 8),
                          CustomDropdownField(
                            hintText: 'Select Branch',
                            items: const ['Computer Science', 'Information Technology', 'Mechanical', 'Civil'],
                            value: selectedBranch,
                            onChanged: (val) => setState(() => selectedBranch = val),
                            fillColor: fieldFillColor,
                            showShadow: false,
                          ),
                          const SizedBox(height: 24),

                          // Semester
                          _buildLabel('SEMESTER', labelColor),
                          const SizedBox(height: 8),
                          CustomDropdownField(
                            hintText: 'Select Sem',
                            items: const ['1st Sem', '2nd Sem', '3rd Sem', '4th Sem', '5th Sem', '6th Sem', '7th Sem', '8th Sem'],
                            value: selectedSemester,
                            onChanged: (val) => setState(() => selectedSemester = val),
                            fillColor: fieldFillColor,
                            showShadow: false,
                          ),
                          const SizedBox(height: 40),

                          // Create Account Button
                          Consumer<AuthProvider>(
                            builder: (context, authProvider, child) {
                              return PrimaryButton(
                                text: authProvider.isLoading ? 'Creating Account...' : 'Create Account',
                                onPressed: authProvider.isLoading ? () {} : _handleSignUp,
                              );
                            },
                          ),
                          const SizedBox(height: 24),

                          // Already have an account? Sign In
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Already have an account? ',
                                style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: const Text(
                                  'Sign In',
                                  style: TextStyle(
                                    color: primaryPurple,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    // Footer
                    const Text(
                      '© 2024 NEXTLEARN COGNITIVE ATELIER •\nPRIVACY POLICY • TERMS OF SERVICE',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.black26,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text, Color color) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w800,
        color: color,
        letterSpacing: 0.5,
      ),
    );
  }
}
