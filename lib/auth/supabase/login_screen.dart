import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/auth/supabase/forgotpassword_screen.dart';
import 'package:movie_ticket_app/auth/supabase/register_screen.dart';
import 'package:movie_ticket_app/auth/supabase/supabase_service.dart';
import 'package:movie_ticket_app/screens/main_screen.dart';
import 'package:movie_ticket_app/widgets/custom_button.dart';
import 'package:movie_ticket_app/widgets/custom_textfield.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _rememberMe = false;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: ResponsiveWrapper(
        backgroundColor: Colors.black87,
        child: Stack(
          children: [
            ColorFiltered(
              colorFilter: ColorFilter.mode(
                Colors.black.withValues(alpha: 50),
                BlendMode.darken,
              ),
              child: Image.asset(
                'assets/images/splash_image.png',
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ResponsiveHelper.horizontalPadding(context),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SizedBox(height: ResponsiveHelper.h(context, 30)),
                      Image.asset(
                        'assets/images/logo.png',
                        width: ResponsiveHelper.w(context, 112),
                        height: ResponsiveHelper.w(context, 120),
                      ),
                      SizedBox(height: ResponsiveHelper.h(context, 50)),
                      Text(
                        'Login to your account',
                        style: GoogleFonts.kanit(
                          color: Colors.white,
                          fontSize: ResponsiveHelper.sp(context, 32),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: ResponsiveHelper.h(context, 20)),
                      CustomTextfield(
                        hintText: 'Email',
                        controller: _emailController,
                        tohide: false,
                        isPassword: false,
                        icon: Icons.email,
                      ),
                      SizedBox(height: ResponsiveHelper.h(context, 20)),
                      CustomTextfield(
                        hintText: 'Password',
                        controller: _passwordController,
                        tohide: true,
                        isPassword: true,
                        icon: Icons.lock,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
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
                                  fontSize: ResponsiveHelper.sp(context, 14),
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          Flexible(
                            child: TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        ForgotpasswordScreen(),
                                  ),
                                );
                              },
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                              ),
                              child: Text(
                                'Forgot password?',
                                style: GoogleFonts.openSans(
                                  color: Color(0xFFD4A843),
                                  fontSize: ResponsiveHelper.sp(context, 14),
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: ResponsiveHelper.h(context, 20)),
                      CustomButton(
                        text: 'Sign in',
                        isLoading: _isLoading,
                        onPressed: () async {
                          final email = _emailController.text.trim();
                          final password = _passwordController.text.trim();

                          if (email.isEmpty || password.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please fill all fields'),
                              ),
                            );
                            return;
                          }

                          setState(() {
                            _isLoading = true;
                          });

                          try {
                            await SupabaseService().signIn(email, password);
                            if (mounted) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const MainScreen(),
                                ),
                              );
                            }
                          } catch (e) {
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Error: ${e.toString()}'),
                                ),
                              );
                            }
                          } finally {
                            if (mounted) {
                              setState(() {
                                _isLoading = false;
                              });
                            }
                          }
                        },
                      ),
                      SizedBox(height: ResponsiveHelper.h(context, 20)),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: Color(0xFF62656A),
                              thickness: 1,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: ResponsiveHelper.w(context, 10),
                            ),
                            child: Text(
                              'or continue with',
                              style: GoogleFonts.openSans(
                                color: Colors.white,
                                fontSize: ResponsiveHelper.sp(context, 14),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color: Color(0xFF62656A),
                              thickness: 1,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: ResponsiveHelper.h(context, 20)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildSocialLoginButton(
                            image: 'Google-logo.png',
                            onPressed: () => _handleSocialLogin(
                              context,
                              OAuthProvider.google,
                            ),
                          ),
                          SizedBox(width: ResponsiveHelper.w(context, 20)),
                          _buildSocialLoginButton(
                            image: 'facebook-logo.png',
                            onPressed: () => _handleSocialLogin(
                              context,
                              OAuthProvider.facebook,
                            ),
                          ),
                          SizedBox(width: ResponsiveHelper.w(context, 20)),
                          _buildSocialLoginButton(
                            image: 'Apple-logo.png',
                            onPressed: () => _handleSocialLogin(
                              context,
                              OAuthProvider.apple,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: ResponsiveHelper.h(context, 20)),
                      RichText(
                        text: TextSpan(
                          text: "Don't have an account? ",
                          style: GoogleFonts.openSans(
                            color: Colors.white,
                            fontSize: ResponsiveHelper.sp(context, 14),
                            fontWeight: FontWeight.bold,
                          ),
                          children: [
                            TextSpan(
                              text: 'Register',
                              style: GoogleFonts.openSans(
                                color: Color(0xFFB27600),
                                fontSize: ResponsiveHelper.sp(context, 14),
                                fontWeight: FontWeight.bold,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => RegisterScreen(),
                                    ),
                                  );
                                },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: ResponsiveHelper.h(context, 30)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleSocialLogin(
    BuildContext context,
    OAuthProvider provider,
  ) async {
    try {
      await SupabaseService().signInWithOAuth(provider);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Social login failed: ${e.toString()}')),
        );
      }
    }
  }

  Widget _buildSocialLoginButton({
    required String image,
    required VoidCallback onPressed,
  }) {
    final size = ResponsiveHelper.w(context, 60);
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Color(0xFF1c1c1e),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(child: Image.asset('assets/images/$image')),
      ),
    );
  }
}
