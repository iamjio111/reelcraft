import 'package:flutter/material.dart';

Widget buildCaptionAnimation({
  required String animation,
  required AnimationController controller,
  required Widget child,
}) {
  final fade = CurvedAnimation(
    parent: controller,
    curve: Curves.easeInOut,
  );

  switch (animation.toLowerCase()) {
    /// DEFAULT FADE
    case "fade":
    case "default":
      return FadeTransition(
        opacity: fade,
        child: child,
      );

    /// ZOOM
    case "zoom":
    case "boom":
      return ScaleTransition(
        scale: Tween<double>(begin: 0.7, end: 1.2).animate(
          CurvedAnimation(
            parent: controller,
            curve: Curves.easeOut,
          ),
        ),
        child: child,
      );

    /// SLIDE UP
    case "slide":
    case "tiktok":
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.5),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: controller,
            curve: Curves.easeOut,
          ),
        ),
        child: child,
      );

    /// GLOW EFFECT
    case "glow":
      return AnimatedBuilder(
        animation: controller,
        child: child,
        builder: (context, childWidget) {
          final textWidget = childWidget as Text?;

          double glow = 5 + (controller.value * 15);

          return Text(
            textWidget?.data ?? "",
            textAlign: TextAlign.center,
            style: textWidget?.style?.copyWith(
              shadows: [
                Shadow(
                  blurRadius: glow,
                  color: Colors.cyan,
                  offset: const Offset(0, 0),
                ),
              ],
            ),
          );
        },
      );

    /// RETRO BOUNCE
    case "retro":
      return ScaleTransition(
        scale: Tween<double>(begin: 0.8, end: 1.1)
            .chain(CurveTween(curve: Curves.elasticOut))
            .animate(controller),
        child: child,
      );

    /// MOVIE CINEMATIC
    case "movie":
      return FadeTransition(
        opacity: CurvedAnimation(
          parent: controller,
          curve: Curves.easeIn,
        ),
        child: child,
      );

    /// MINIMAL
    case "minimal":
      return child;

    /// FALLBACK
    default:
      return FadeTransition(
        opacity: fade,
        child: child,
      );
  }
}
