import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/auth/supabase/login_screen.dart';
import 'package:movie_ticket_app/auth/supabase/register_screen.dart';
import 'package:movie_ticket_app/auth/supabase/supabase_service.dart';
import 'package:movie_ticket_app/widgets/custom_button.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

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
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.horizontalPadding(context),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Image.asset(
                      'assets/images/logo.png',
                      width: ResponsiveHelper.w(context, 112),
                      height: ResponsiveHelper.w(context, 120),
                    ),
                    SizedBox(height: ResponsiveHelper.h(context, 50)),
                    Text(
                      'Welcome Back',
                      style: GoogleFonts.kanit(
                        color: Colors.white,
                        fontSize: ResponsiveHelper.sp(context, 32),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: ResponsiveHelper.h(context, 10)),
                    _buildSocialLoginButton(
                      context,
                      image: 'assets/images/Google-logo.png',
                      text: 'Continue with Google',
                      onPressed: () =>
                          _handleSocialLogin(context, OAuthProvider.google),
                    ),
                    SizedBox(height: ResponsiveHelper.h(context, 10)),
                    _buildSocialLoginButton(
                      context,
                      image: 'assets/images/facebook-logo.png',
                      text: 'Continue with Facebook',
                      onPressed: () =>
                          _handleSocialLogin(context, OAuthProvider.facebook),
                    ),
                    SizedBox(height: ResponsiveHelper.h(context, 10)),
                    _buildSocialLoginButton(
                      context,
                      image: 'assets/images/Apple-logo.png',
                      text: 'Continue with Apple',
                      onPressed: () =>
                          _handleSocialLogin(context, OAuthProvider.apple),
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
                            'or',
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
                    CustomButton(
                      text: 'Log in with Password',
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      },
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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Social login failed: ${e.toString()}')),
      );
    }
  }

  Widget _buildSocialLoginButton(
    BuildContext context, {
    required String image,
    required String text,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        height: ResponsiveHelper.h(context, 48),
        decoration: BoxDecoration(
          color: Color(0xFF1c1c1e),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              image,
              width: ResponsiveHelper.w(context, 24),
              height: ResponsiveHelper.w(context, 24),
            ),
            SizedBox(width: ResponsiveHelper.w(context, 10)),
            Flexible(
              child: Text(
                text,
                style: GoogleFonts.openSans(
                  color: Colors.white,
                  fontSize: ResponsiveHelper.sp(context, 16),
                  fontWeight: FontWeight.w400,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
