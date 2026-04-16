import 'package:flutter/material.dart';

/// Responsive helper utility for adapting the UI across
/// small mobile, medium mobile, large mobile, tablet, and web/desktop.
///
/// Breakpoints:
///   Small mobile:   width < 360
///   Medium mobile:  360 <= width < 400
///   Large mobile:   400 <= width < 600
///   Tablet:         600 <= width < 900
///   Desktop/Web:    width >= 900
class ResponsiveHelper {
  // ─── Screen Dimensions ───────────────────────────────────
  static double screenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;
  static double screenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  // ─── Breakpoint Checks ──────────────────────────────────
  static bool isSmallMobile(BuildContext context) =>
      screenWidth(context) < 360;
  static bool isMediumMobile(BuildContext context) =>
      screenWidth(context) >= 360 && screenWidth(context) < 400;
  static bool isLargeMobile(BuildContext context) =>
      screenWidth(context) >= 400 && screenWidth(context) < 600;
  static bool isMobile(BuildContext context) => screenWidth(context) < 600;
  static bool isTablet(BuildContext context) =>
      screenWidth(context) >= 600 && screenWidth(context) < 900;
  static bool isDesktop(BuildContext context) => screenWidth(context) >= 900;

  // ─── Scale Factor ────────────────────────────────────────
  /// Returns a scale factor relative to a 390px baseline (iPhone 14 Pro).
  /// Capped at 600px width so that tablet/web values don't blow up.
  static double scaleFactor(BuildContext context) {
    double width = screenWidth(context);
    if (width > 600) width = 600;
    return (width / 390).clamp(0.75, 1.6);
  }

  /// Height scale factor relative to an 844px baseline.
  static double heightScaleFactor(BuildContext context) {
    double height = screenHeight(context);
    if (height > 900) height = 900;
    return (height / 844).clamp(0.7, 1.4);
  }

  // ─── Responsive Value Helpers ────────────────────────────
  /// Scale a value based on screen width.
  static double w(BuildContext context, double value) {
    return value * scaleFactor(context);
  }

  /// Scale a value based on screen height.
  static double h(BuildContext context, double value) {
    return value * heightScaleFactor(context);
  }

  /// Responsive font size — uses width scale but clamped more tightly.
  static double sp(BuildContext context, double value) {
    double factor = scaleFactor(context);
    return value * factor.clamp(0.8, 1.3);
  }

  // ─── Max Content Width ───────────────────────────────────
  /// For web/tablet, constrain content to a max width for a phone-like experience.
  static double maxContentWidth(BuildContext context) {
    if (isDesktop(context)) return 480;
    if (isTablet(context)) return 480;
    return screenWidth(context);
  }

  // ─── Adaptive Padding ───────────────────────────────────
  static double horizontalPadding(BuildContext context) {
    if (isSmallMobile(context)) return 14;
    if (isMediumMobile(context)) return 18;
    return 20;
  }

  // ─── Seat Grid Sizing ───────────────────────────────────
  static double seatIconSize(BuildContext context) {
    double width = screenWidth(context);
    if (width > 600) width = 480; // Tablet/Desktop max content width

    double hPad = horizontalPadding(context);
    double cardPad = w(context, 20);
    // Calculate actual available width inside the card
    double available = width - (2 * hPad) - (2 * cardPad);
    
    // Total width for 8 seats = 8 * (size + 2 * horizontalPaddingPerSeat)
    // We want 8 seats to fit comfortably. Dividing by 10 gives room for padding.
    double perSeat = available / 10.2; 
    
    return perSeat.clamp(14.0, 32.0);
  }

  static double seatHorizontalPadding(BuildContext context) {
    double size = seatIconSize(context);
    // Dynamic padding relative to seat size
    return (size * 0.12).clamp(1.5, 4.0);
  }

  // ─── Movie Card Height on Home Screen ───────────────────
  static double movieCardHeight(BuildContext context) {
    double height = screenHeight(context);
    // Use roughly 65-70% of screen height, but clamped
    return (height * 0.68).clamp(380.0, 700.0);
  }

  // ─── Movie Poster Height on Detail Screen ───────────────
  static double moviePosterHeight(BuildContext context) {
    double height = screenHeight(context);
    return (height * 0.5).clamp(300.0, 520.0);
  }
}

/// A wrapper widget that constrains content width for tablet and web,
/// centering the content with a phone-like max-width layout.
class ResponsiveWrapper extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;

  const ResponsiveWrapper({
    super.key,
    required this.child,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final bool needsWrapper =
        ResponsiveHelper.isTablet(context) || ResponsiveHelper.isDesktop(context);

    if (!needsWrapper) return child;

    return Container(
      color: backgroundColor ?? const Color(0xFF0D0F12),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: ResponsiveHelper.maxContentWidth(context),
          ),
          child: child,
        ),
      ),
    );
  }
}
