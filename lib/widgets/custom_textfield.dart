import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';

class CustomTextfield extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  final bool tohide;
  final bool isPassword;
  final IconData icon;
  const CustomTextfield({
    super.key,
    required this.hintText,
    required this.controller,
    required this.tohide,
    required this.isPassword,
    required this.icon,
  });

  @override
  State<CustomTextfield> createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield> {
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = widget.tohide;
  }

  @override
  Widget build(BuildContext context) {
        return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: ResponsiveHelper.h(context, 36)),
      decoration: BoxDecoration(
        color: Color(0xFF3A3A3A),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: widget.controller,
        obscureText: _obscure,
        style: TextStyle(
          color: Colors.white,
          fontSize: ResponsiveHelper.sp(context, 14),
        ),
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: GoogleFonts.openSans(
            color: Color(0xFF95989D),
            fontSize: ResponsiveHelper.sp(context, 14),
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: Icon(widget.icon,
              color: Color(0xFF95989D), size: ResponsiveHelper.w(context, 16)),
          suffixIcon: widget.isPassword
              ? IconButton(
                  icon: Icon(
                    _obscure ? Icons.visibility_off : Icons.visibility,
                    color: Color(0xFF95989D),
                    size: ResponsiveHelper.w(context, 16),
                  ),
                  onPressed: () {
                    setState(() {
                      _obscure = !_obscure;
                    });
                  },
                )
              : null,
          contentPadding: EdgeInsets.symmetric(vertical: ResponsiveHelper.h(context, 15)),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
