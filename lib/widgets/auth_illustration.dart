import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'image_placeholder.dart';

/// The circular illustration + scattered accent-dot motif that appears
/// above the form on Sign in and Sign up (per the design's dotted-circle
/// backdrop behind the lock / phone icon).
class AuthIllustration extends StatelessWidget {
  final String assetKey;
  final IconData icon;

  const AuthIllustration({
    super.key,
    required this.assetKey,
    this.icon = Icons.image_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      height: 190,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // Big soft backdrop circle.
          Container(
            width: 170,
            height: 170,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryPurple.withValues(alpha: 0.08),
            ),
          ),
          // Accent dots scattered around the circle (design system dots).
          const Positioned(top: 6, left: 100, child: _Dot(AppColors.primaryPurple, 9)),
          const Positioned(top: 26, right: 4, child: _Dot(AppColors.accentRed, 16)),
          const Positioned(top: 66, left: 0, child: _Dot(AppColors.accentTeal, 9)),
          const Positioned(bottom: 20, left: 32, child: _Dot(AppColors.accentOrange, 14)),
          const Positioned(bottom: 24, right: 34, child: _Dot(AppColors.accentBlue, 10)),
          // Center illustration placeholder — swap for the real PNG.
          ImagePlaceholder(
            assetKey: assetKey,
            width: 92,
            height: 92,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(22),
            background: AppColors.primaryPurple.withValues(alpha: 0.1),
            icon: icon,
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final Color color;
  final double size;
  const _Dot(this.color, this.size);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
