import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/auth/supabase/signin_screen.dart';
import 'package:movie_ticket_app/widgets/custom_button.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
        return Scaffold(
      backgroundColor: Colors.black87,
      body: ResponsiveWrapper(
        backgroundColor: Colors.black87,
        child: Stack(
          children: [
            Image.asset(
              'assets/images/splash_image.png',
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: ResponsiveHelper.horizontalPadding(context)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Welcome To Movie',
                    style: GoogleFonts.kanit(
                      color: Colors.white,
                      fontSize: ResponsiveHelper.sp(context, 32),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'The best movie booking app of the century to make your days great!',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.openSans(
                      color: Color(0xFFCACBCE),
                      fontSize: ResponsiveHelper.sp(context, 16),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: ResponsiveHelper.h(context, 20)),
                  CustomButton(
                    text: 'Get Started',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignInScreen()),
                      );
                    },
                  ),
                  SizedBox(height: ResponsiveHelper.h(context, 30)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
