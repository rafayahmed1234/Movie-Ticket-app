import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/auth/supabase/supabase_service.dart';
import 'package:movie_ticket_app/widgets/custom_button.dart';
import 'package:movie_ticket_app/widgets/custom_textfield.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ForgotpasswordScreen extends StatefulWidget {
  const ForgotpasswordScreen({super.key});

  @override
  State<ForgotpasswordScreen> createState() => _ForgotpasswordScreenState();
}

class _ForgotpasswordScreenState extends State<ForgotpasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  bool _rememberMe = false;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final session = Supabase.instance.client.auth.currentSession;
    final bool isRecovery = session != null;

    return Scaffold(
      backgroundColor: Color(0xFF21242C),
      body: ResponsiveWrapper(
        backgroundColor: Color(0xFF21242C),
        child: Stack(
          children: [
            Image.asset(
              'assets/images/background.png',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
            SafeArea(
              child: Column(
                children: [
                  // Header
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: ResponsiveHelper.horizontalPadding(context),
                      vertical: ResponsiveHelper.h(context, 15),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              width: ResponsiveHelper.w(context, 42),
                              height: ResponsiveHelper.w(context, 42),
                              decoration: BoxDecoration(
                                color: Color(0xFF3A3A3A),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.arrow_back_ios_new,
                                color: Colors.white,
                                size: ResponsiveHelper.w(context, 20),
                              ),
                            ),
                          ),
                        ),
                        Text(
                          isRecovery
                              ? 'Create New Password'
                              : 'Forgot Password',
                          style: GoogleFonts.kanit(
                            color: Colors.white,
                            fontSize: ResponsiveHelper.sp(context, 22),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.symmetric(
                          horizontal: ResponsiveHelper.horizontalPadding(
                            context,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/forgot-password.png',
                              width: ResponsiveHelper.w(context, 200),
                              height: ResponsiveHelper.w(context, 200),
                            ),
                            SizedBox(height: ResponsiveHelper.h(context, 20)),
                            if (!isRecovery) ...[
                              Text(
                                'Enter your email address to receive a password reset link.',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.openSans(
                                  color: Colors.white70,
                                  fontSize: ResponsiveHelper.sp(context, 16),
                                ),
                              ),
                              SizedBox(height: ResponsiveHelper.h(context, 30)),
                              CustomTextfield(
                                hintText: 'Email',
                                controller: _emailController,
                                tohide: false,
                                isPassword: false,
                                icon: Icons.email,
                              ),
                            ] else ...[
                              CustomTextfield(
                                hintText: 'Password',
                                controller: _passwordController,
                                tohide: true,
                                isPassword: true,
                                icon: Icons.lock,
                              ),
                              SizedBox(height: ResponsiveHelper.h(context, 10)),
                              CustomTextfield(
                                hintText: 'Confirm Password',
                                controller: _confirmPasswordController,
                                tohide: true,
                                isPassword: true,
                                icon: Icons.lock,
                              ),
                              Row(
                                children: [
                                  Checkbox(
                                    value: _rememberMe,
                                    onChanged: (val) {
                                      setState(() {
                                        _rememberMe = val!;
                                      });
                                    },
                                    side: BorderSide(color: Colors.white),
                                    fillColor: WidgetStateProperty.all(
                                      Colors.transparent,
                                    ),
                                  ),
                                  Text(
                                    'Remember me',
                                    style: GoogleFonts.openSans(
                                      color: Colors.white,
                                      fontSize: ResponsiveHelper.sp(
                                        context,
                                        14,
                                      ),
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                            SizedBox(height: ResponsiveHelper.h(context, 20)),
                            CustomButton(
                              text: isRecovery ? 'Continue' : 'Send Link',
                              isLoading: _isLoading,
                              onPressed: () async {
                                if (isRecovery) {
                                  await _handleUpdatePassword();
                                } else {
                                  await _handleResetRequest();
                                }
                              },
                            ),
                            SizedBox(height: ResponsiveHelper.h(context, 80)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleResetRequest() async {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please enter your email')));
      return;
    }

    setState(() => _isLoading = true);
    try {
      await SupabaseService().resetPassword(email);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Password reset link sent!')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: ${e.toString()}')));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _handleUpdatePassword() async {
    final password = _passwordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();

    if (password.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }

    if (password.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password must be at least 6 characters long'),
        ),
      );
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
      return;
    }

    setState(() => _isLoading = true);
    try {
      await SupabaseService().updatePassword(password);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Password updated successfully!')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: ${e.toString()}')));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}
