import 'package:flutter/material.dart';

/// Simple width breakpoints used across the app.
class Breakpoints {
  Breakpoints._();
  static const double tablet = 700;
  static const double desktop = 1100;
}

enum DeviceType { mobile, tablet, desktop }

DeviceType deviceTypeOf(BuildContext context) {
  final width = MediaQuery.sizeOf(context).width;
  if (width >= Breakpoints.desktop) return DeviceType.desktop;
  if (width >= Breakpoints.tablet) return DeviceType.tablet;
  return DeviceType.mobile;
}

/// Picks a value based on the current [DeviceType], falling back to
/// [mobile] when a larger-screen value isn't supplied.
T responsiveValue<T>(
  BuildContext context, {
  required T mobile,
  T? tablet,
  T? desktop,
}) {
  switch (deviceTypeOf(context)) {
    case DeviceType.desktop:
      return desktop ?? tablet ?? mobile;
    case DeviceType.tablet:
      return tablet ?? mobile;
    case DeviceType.mobile:
      return mobile;
  }
}

/// Wraps every screen so its content grows into extra space on tablet and
/// desktop windows instead of stretching every element edge-to-edge or
/// staying pinned to a tiny phone-width column. On phones this is a no-op.
///
/// Applied once, globally, via [MaterialApp.builder] in main.dart, so
/// individual screens don't need to know about it. Screens themselves use
/// [deviceTypeOf] / [responsiveValue] to size grids, fonts and paddings for
/// the extra room this makes available.
class ResponsiveViewport extends StatelessWidget {
  final Widget child;
  const ResponsiveViewport({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    if (width < Breakpoints.tablet) {
      // Phones: no change at all.
      return child;
    }

    final maxContentWidth = width >= Breakpoints.desktop ? 900.0 : 680.0;

    return ColoredBox(
      color: const Color(0xFFEDEEF7),
      child: Center(
        child: Container(
          width: maxContentWidth,
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                blurRadius: 40,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Centers content with a max width on larger screens; use inside a screen's
/// body when you want the *content* (not the whole screen) to cap its width,
/// e.g. so a form or list doesn't stretch uncomfortably wide.
class ResponsiveCenter extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  const ResponsiveCenter({super.key, required this.child, this.maxWidth = 560});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
