import 'package:flutter/material.dart';

/// Color palette extracted from the FIntechappUI-UX design system
/// (Landing page gradient, Home card, Sign in wave, icon tiles, etc).
class AppColors {
  AppColors._();

  // Brand gradient (onboarding wave, sign-in header, primary buttons)
  static const Color primaryBlue = Color(0xFF4E8FEF);
  static const Color primaryPurple = Color(0xFF6C56F0);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryBlue, primaryPurple],
  );

  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [primaryBlue, primaryPurple],
  );

  // Balance card (dark navy fading to blue/purple with a teal blob)
  static const Color cardNavyDark = Color(0xFF2E3E58);
  static const Color cardNavyLight = Color(0xFF34445F);
  static const LinearGradient balanceCardGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [cardNavyDark, primaryPurple],
  );
  static const Color cardTealBlob = Color(0xFF52D5BA);

  // Accents used across icon tiles / transaction categories
  static const Color accentTeal = Color(0xFF52D5BA);
  static const Color accentOrange = Color(0xFFFFA93A);
  static const Color accentPink = Color(0xFFF14C6F);
  static const Color accentYellow = Color(0xFFFFC542);
  static const Color accentBlue = Color(0xFF3D7BF0);
  static const Color accentIndigo = Color(0xFF4B3FCB);
  static const Color accentGreen = Color(0xFF2FBF8F);
  static const Color accentRed = Color(0xFFEF5B5B);

  // Neutrals
  static const Color scaffoldBackground = Color(0xFFFAFAFE);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color fieldBackground = Color(0xFFF1F2F8);
  static const Color inputBorder = Color(0xFFE7E8F2);
  static const Color divider = Color(0xFFEEEFF6);

  static const Color textPrimary = Color(0xFF1D1E3D);
  static const Color textSecondary = Color(0xFF8A8CA5);
  static const Color textMuted = Color(0xFFB0B2C3);

  // Pill button states (Button/Primary/Active + Dissable design assets).
  static const Color buttonActive = Color(0xFF4B3FCB);
  static const Color buttonDisabledFill = Color(0xFFEEF0FB);

  static const List<Color> avatarPalette = [
    accentBlue,
    accentPink,
    accentTeal,
    accentOrange,
    accentIndigo,
    accentGreen,
  ];
}
