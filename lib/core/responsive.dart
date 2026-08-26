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

/// Wraps every screen so the phone-shaped UI stays centered and readable on
/// tablets/desktop instead of stretching full width, while behaving exactly
/// like a normal full-bleed screen on phones.
///
/// This is applied once, globally, via [MaterialApp.builder] in main.dart,
/// so individual screens don't need to know about it.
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

    // Tablet/desktop: center a phone-width "device" column on a soft
    // brand-gradient backdrop so the layout never looks stretched or empty.
    final maxContentWidth = width >= Breakpoints.desktop ? 460.0 : 520.0;

    return ColoredBox(
      color: const Color(0xFFEDEEF7),
      child: Center(
        child: Container(
          width: maxContentWidth,
          margin: const EdgeInsets.symmetric(vertical: 28),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.16),
                blurRadius: 48,
                offset: const Offset(0, 24),
              ),
            ],
          ),
          child: MediaQuery(
            // Re-anchor layout calculations (e.g. SafeArea) to the
            // constrained "device" box rather than the full desktop window.
            data: MediaQuery.of(context).copyWith(
              size: Size(maxContentWidth, MediaQuery.sizeOf(context).height - 56),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Centers content with a max width on larger screens; use inside a screen's
/// body when you want the *content* (not the whole device chrome) to widen
/// gracefully, e.g. for a settings list on a tablet in landscape.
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
