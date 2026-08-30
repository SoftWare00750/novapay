import 'package:flutter/material.dart';
import '../core/app_colors.dart';

/// A labeled placeholder that stands in for a real image / illustration /
/// icon / logo / photo asset from the design file.
///
/// Swap it for the real asset later, e.g.:
///   Image.asset('assets/images/<assetKey>.png')
///
/// [assetKey] should match the file you'll drop into `assets/images/`
/// (see the TODO comment printed at each call site).
class ImagePlaceholder extends StatelessWidget {
  final String assetKey;
  final double? width;
  final double? height;
  final BoxShape shape;
  final BorderRadius? borderRadius;
  final Color? background;
  final Color? foreground;
  final IconData icon;
  final double iconSize;
  final double fontSize;

  const ImagePlaceholder({
    super.key,
    required this.assetKey,
    this.width,
    this.height,
    this.shape = BoxShape.rectangle,
    this.borderRadius,
    this.background,
    this.foreground,
    this.icon = Icons.image_outlined,
    this.iconSize = 22,
    this.fontSize = 9,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background ?? AppColors.primaryPurple.withValues(alpha: 0.08),
        shape: shape,
        borderRadius: shape == BoxShape.rectangle
            ? (borderRadius ?? BorderRadius.circular(16))
            : null,
        border: Border.all(
          color: (foreground ?? AppColors.primaryPurple).withValues(alpha: 0.35),
          width: 1.2,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: foreground ?? AppColors.primaryPurple, size: iconSize),
            const SizedBox(height: 4),
            Text(
              assetKey,
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
                color: foreground ?? AppColors.primaryPurple,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Small circular placeholder for avatar / profile photos specifically
/// (e.g. Settings screen profile photo).
class AvatarImagePlaceholder extends StatelessWidget {
  final String assetKey;
  final double radius;

  const AvatarImagePlaceholder({
    super.key,
    required this.assetKey,
    this.radius = 42,
  });

  @override
  Widget build(BuildContext context) {
    return ImagePlaceholder(
      assetKey: assetKey,
      width: radius * 2,
      height: radius * 2,
      shape: BoxShape.circle,
      background: AppColors.primaryPurple.withValues(alpha: 0.1),
      icon: Icons.person_rounded,
      iconSize: radius * 0.55,
      fontSize: radius * 0.16,
    );
  }
}
