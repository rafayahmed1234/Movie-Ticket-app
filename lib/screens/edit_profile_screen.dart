import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';
import '../widgets/custom_button.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController _nameController = TextEditingController(text: 'Full Name');
  final TextEditingController _emailController = TextEditingController(text: 'example@gmail.com');
  final TextEditingController _phoneController = TextEditingController(text: '+84');
  String _selectedGender = 'Select an option';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
        final isSmall = ResponsiveHelper.isSmallMobile(context);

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
                          horizontal: ResponsiveHelper.horizontalPadding(context) + 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: ResponsiveHelper.h(context, 20)),

                          // Profile Picture Section
                          _buildProfilePicture(),

                          SizedBox(height: ResponsiveHelper.h(context, 40)),

                          // Name Field
                          _buildLabel('FULL NAME'),
                          _buildTextField(_nameController, 'Full Name'),

                          SizedBox(height: ResponsiveHelper.h(context, 25)),

                          // Email Field
                          _buildLabel('EMAIL'),
                          _buildTextField(_emailController, 'Enter your email'),

                          SizedBox(height: ResponsiveHelper.h(context, 25)),

                          // Phone and Gender Row — stack on small screens
                          isSmall
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildLabel('PHONE'),
                                    _buildTextField(_phoneController, '+84'),
                                    SizedBox(height: ResponsiveHelper.h(context, 25)),
                                    _buildLabel('Gender'),
                                    _buildGenderDropdown(),
                                  ],
                                )
                              : Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 5,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _buildLabel('PHONE'),
                                          _buildTextField(_phoneController, '+84'),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: ResponsiveHelper.w(context, 20)),
                                    Expanded(
                                      flex: 5,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _buildLabel('Gender'),
                                          _buildGenderDropdown(),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),

                          SizedBox(height: ResponsiveHelper.h(context, 40)),
                        ],
                      ),
                    ),
                  ),

                  // Update Button
                  Padding(
                    padding: EdgeInsets.all(ResponsiveHelper.horizontalPadding(context) + 4),
                    child: CustomButton(
                      text: 'Update',
                      onPressed: () {
                        // Update logic here
                        Navigator.pop(context);
                      },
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
          vertical: ResponsiveHelper.h(context, 15)),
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
                child: Icon(Icons.arrow_back_ios_new,
                    color: Colors.white, size: ResponsiveHelper.w(context, 20)),
              ),
            ),
          ),
          Text(
            'Edit Profile',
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

  Widget _buildProfilePicture() {
        final avatarSize = ResponsiveHelper.w(context, 140);
    return Center(
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          Container(
            height: avatarSize,
            width: avatarSize,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFF6B027).withValues(alpha: 0.3), width: 2),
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
            child: Icon(Icons.camera_alt,
                color: Colors.black, size: ResponsiveHelper.w(context, 18)),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String label) {
        return Padding(
      padding: EdgeInsets.only(bottom: ResponsiveHelper.h(context, 10)),
      child: Text(
        label,
        style: GoogleFonts.kanit(
          color: Colors.white70,
          fontSize: ResponsiveHelper.sp(context, 15),
          fontWeight: FontWeight.w400,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint) {
        return Container(
      height: ResponsiveHelper.h(context, 55),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2128).withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: TextField(
        controller: controller,
        style: GoogleFonts.kanit(
          color: Colors.white,
          fontSize: ResponsiveHelper.sp(context, 16),
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.kanit(color: Colors.white38),
          contentPadding: EdgeInsets.symmetric(
              horizontal: ResponsiveHelper.w(context, 20), vertical: ResponsiveHelper.h(context, 15)),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildGenderDropdown() {
        return Container(
      height: ResponsiveHelper.h(context, 55),
      padding: EdgeInsets.symmetric(horizontal: ResponsiveHelper.w(context, 16)),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2128).withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedGender,
          dropdownColor: const Color(0xFF1E2128),
          isExpanded: true,
          icon: Icon(Icons.arrow_drop_down,
              color: Colors.white70, size: ResponsiveHelper.w(context, 24)),
          style: GoogleFonts.kanit(
            color: Colors.white70,
            fontSize: ResponsiveHelper.sp(context, 16),
          ),
          items: <String>['Select an option', 'Male', 'Female', 'Other']
              .map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (String? newValue) {
            if (newValue != null) {
              setState(() {
                _selectedGender = newValue;
              });
            }
          },
        ),
      ),
    );
  }
}
