import 'dart:async';
import 'package:flutter/material.dart';
import 'package:movie_ticket_app/screens/welcome_screen.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: ResponsiveWrapper(
        backgroundColor: Colors.black87,
        child: Image.asset(
          'assets/images/splash_image.png',
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
      ),
    );
  }
}
