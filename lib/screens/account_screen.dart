import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/auth/supabase/login_screen.dart';
import 'package:movie_ticket_app/auth/supabase/forgotpassword_screen.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';
import 'package:movie_ticket_app/auth/supabase/supabase_service.dart';
import 'edit_profile_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF15181D),
      body: ResponsiveWrapper(
        backgroundColor: const Color(0xFF15181D),
        child: Stack(
          children: [
            // Background Glow
            Positioned.fill(
              child: Image.asset(
                'assets/images/background.png',
                fit: BoxFit.cover,
              ),
            ),

            SafeArea(
              child: Column(
                children: [
                  // Header
                  _buildHeader(context),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: ResponsiveHelper.horizontalPadding(context),
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: ResponsiveHelper.h(context, 10)),

                          // Profile Picture Section
                          _buildProfilePicture(context),

                          SizedBox(height: ResponsiveHelper.h(context, 40)),

                          // Menu Items
                          _buildMenuItem(
                            context,
                            Icons.person,
                            'Profile',
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const EditProfileScreen(),
                                ),
                              );
                            },
                          ),
                          _buildMenuItem(
                            context,
                            Icons.vpn_key,
                            'Password',
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const ForgotpasswordScreen(),
                                ),
                              );
                            },
                          ),
                          _buildMenuItem(
                            context,
                            Icons.credit_card,
                            'My Cards',
                          ),
                          _buildMenuItem(context, Icons.public, 'Language'),
                          _buildMenuItem(
                            context,
                            Icons.campaign,
                            'Invite Friends',
                          ),
                          _buildMenuItem(context, Icons.security, 'Help'),
                          _buildMenuItem(context, Icons.settings, 'Setting'),

                          SizedBox(height: ResponsiveHelper.h(context, 30)),

                          // Logout Button
                          _buildLogoutButton(context),

                          SizedBox(height: ResponsiveHelper.h(context, 50)),
                        ],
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

  Widget _buildHeader(BuildContext context) {
    return Padding(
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
                height: ResponsiveHelper.w(context, 45),
                width: ResponsiveHelper.w(context, 45),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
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
            'My Account',
            style: GoogleFonts.kanit(
              color: Colors.white,
              fontSize: ResponsiveHelper.sp(context, 24),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfilePicture(BuildContext context) {
    final avatarSize = ResponsiveHelper.w(context, 140);
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        Container(
          height: avatarSize,
          width: avatarSize,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFFF6B027).withValues(alpha: 0.3),
              width: 2,
            ),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFFF6B027).withValues(alpha: 0.5),
                Colors.transparent,
              ],
            ),
          ),
          child: CircleAvatar(
            radius: avatarSize / 2 - 4,
            backgroundImage: const AssetImage('assets/images/avatar.png'),
          ),
        ),
        Container(
          height: ResponsiveHelper.w(context, 35),
          width: ResponsiveHelper.w(context, 35),
          decoration: const BoxDecoration(
            color: Color(0xFFF6B027),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.camera_alt,
            color: Colors.black,
            size: ResponsiveHelper.w(context, 18),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    IconData icon,
    String title, {
    VoidCallback? onTap,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: ResponsiveHelper.h(context, 12)),
      height: ResponsiveHelper.h(context, 60),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2128).withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: onTap ?? () {},
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: ResponsiveHelper.w(context, 15),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: Colors.white,
                  size: ResponsiveHelper.w(context, 24),
                ),
                SizedBox(width: ResponsiveHelper.w(context, 15)),
                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.kanit(
                      color: Colors.white,
                      fontSize: ResponsiveHelper.sp(context, 16),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white70,
                  size: ResponsiveHelper.w(context, 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        try {
          await SupabaseService().signOut();
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => LoginScreen()),
            (route) => false,
          );
        } catch (e) {
          if (context.mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Error logging out: $e')));
          }
        }
      },
      child: Container(
        width: double.infinity,
        height: ResponsiveHelper.h(context, 60),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: const LinearGradient(
            colors: [Color(0xFFF6B027), Color(0xFFB27600)],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFF6B027).withValues(alpha: 0.3),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Log out',
                style: GoogleFonts.kanit(
                  color: Colors.black,
                  fontSize: ResponsiveHelper.sp(context, 18),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: ResponsiveHelper.w(context, 10)),
              Icon(
                Icons.logout,
                color: Colors.black,
                size: ResponsiveHelper.w(context, 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
