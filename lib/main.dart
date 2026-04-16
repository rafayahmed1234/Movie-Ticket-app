import 'package:flutter/material.dart';
import 'package:movie_ticket_app/auth/supabase/splash_screen.dart';
import 'package:movie_ticket_app/auth/supabase/signin_screen.dart';
import 'package:movie_ticket_app/auth/supabase/forgotpassword_screen.dart';
import 'package:movie_ticket_app/screens/main_screen.dart';
import 'package:movie_ticket_app/screens/welcome_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://tgmqraumddoahusdbwrt.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRnbXFyYXVtZGRvYWh1c2Rid3J0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzU4ODg1MTQsImV4cCI6MjA5MTQ2NDUxNH0.VDrSa5YElH1vRfH6JgoqwatIj4Y2-2cPycZYPaqx8XE',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Ticket app',
      debugShowCheckedModeBanner: false,
      home: const AuthGateway(),
    );
  }
}

class AuthGateway extends StatefulWidget {
  const AuthGateway({super.key});

  @override
  State<AuthGateway> createState() => _AuthGatewayState();
}

class _AuthGatewayState extends State<AuthGateway> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  void _checkAuth() {
    // Check initial session
    final session = Supabase.instance.client.auth.currentSession;
    if (session != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const MainScreen()),
          (route) => false,
        );
      });
    }

    // Listen to Auth State changes (for login/logout during session)
    Supabase.instance.client.auth.onAuthStateChange.listen((data) {
      if (mounted) {
        final session = data.session;
        final event = data.event;

        if (event == AuthChangeEvent.signedIn && session != null) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => const MainScreen()),
            (route) => false,
          );
        } else if (event == AuthChangeEvent.passwordRecovery) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const ForgotpasswordScreen()),
          );
        } else if (event == AuthChangeEvent.signedOut) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => const SignInScreen()),
            (route) => false,
          );
        }
      }
    });

    // If no session, wait for splash duration then go to WelcomeScreen
    if (session == null) {
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          // Double check if a session didn't appear in the meantime
          if (Supabase.instance.client.auth.currentSession == null) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const WelcomeScreen()),
            );
          }
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show splash screen while checking initial state
    return const SplashScreen();
  }
}
