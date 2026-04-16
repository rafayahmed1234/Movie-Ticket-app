import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Login
  Future<AuthResponse> signIn(String email, String password) async {
    return await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  // Register
  Future<AuthResponse> signUp(String email, String password, String name) async {
    return await _supabase.auth.signUp(
      email: email,
      password: password,
      data: {'full_name': name},
    );
  }

  // Reset Password
  Future<void> resetPassword(String email) async {
    await _supabase.auth.resetPasswordForEmail(email);
  }

  // Update Password
  Future<UserResponse> updatePassword(String newPassword) async {
    return await _supabase.auth.updateUser(
      UserAttributes(password: newPassword),
    );
  }

  // Sign out
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  // OAuth Login (Google, Facebook, etc.)
  Future<void> signInWithOAuth(OAuthProvider provider) async {
    // Determine the redirect URL based on platform
    String redirectTo = 'io.supabase.movieticket://login-callback/';
    
    // On Web, if we use a custom scheme like io.supabase.movieticket, 
    // it will fail. We should use the browser's current origin.
    if (kIsWeb) {
      redirectTo = '${Uri.base.scheme}://${Uri.base.host}${Uri.base.hasPort ? ':${Uri.base.port}' : ''}';
    }

    await _supabase.auth.signInWithOAuth(
      provider,
      redirectTo: redirectTo,
    );
  }

  // Check if session exists
  Session? get currentSession => _supabase.auth.currentSession;
}
