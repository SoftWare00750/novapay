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
  final BoxFit fit;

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
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: ShapeBorderClipper(
        shape: shape == BoxShape.circle
            ? const CircleBorder()
            : RoundedRectangleBorder(
                borderRadius: borderRadius ?? BorderRadius.circular(16)),
      ),
      child: SizedBox(
        width: width,
        height: height,
        // Tries .png, then .jpg, then .jpeg before giving up and drawing
        // the labeled placeholder box — so it doesn't matter which image
        // format you drop into assets/images/, as long as the filename
        // (before the extension) matches assetKey exactly.
        child: _AssetWithFallbacks(
          basePath: 'assets/images/$assetKey',
          extensions: const ['png', 'jpg', 'jpeg'],
          fit: fit,
          placeholderBuilder: () => Container(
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
            alignment: Alignment.center,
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
          ),
        ),
      ),
    );
  }
}

/// Tries each extension in turn (e.g. `foo.png`, then `foo.jpg`, then
/// `foo.jpeg`) and renders the first one that actually exists in
/// `assets/images/`. Falls back to [placeholderBuilder] if none do.
class _AssetWithFallbacks extends StatelessWidget {
  final String basePath;
  final List<String> extensions;
  final BoxFit fit;
  final Widget Function() placeholderBuilder;

  const _AssetWithFallbacks({
    required this.basePath,
    required this.extensions,
    required this.fit,
    required this.placeholderBuilder,
  });

  Widget _tryExtension(int index) {
    if (index >= extensions.length) return placeholderBuilder();
    return Image.asset(
      '$basePath.${extensions[index]}',
      fit: fit,
      errorBuilder: (context, error, stackTrace) => _tryExtension(index + 1),
    );
  }

  @override
  Widget build(BuildContext context) => _tryExtension(0);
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