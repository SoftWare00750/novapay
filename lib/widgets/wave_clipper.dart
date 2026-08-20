import 'package:flutter/material.dart';

/// Recreates the soft wave silhouette seen at the bottom of the
/// Sign in / Sign up / Forgot password screens.
class WaveClipper extends CustomClipper<Path> {
  const WaveClipper();

  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height * 0.35);
    path.cubicTo(
      size.width * 0.22,
      size.height * 0.0,
      size.width * 0.32,
      size.height * 0.55,
      size.width * 0.58,
      size.height * 0.32,
    );
    path.cubicTo(
      size.width * 0.78,
      size.height * 0.14,
      size.width * 0.9,
      size.height * 0.5,
      size.width,
      size.height * 0.28,
    );
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
