import 'package:flutter/material.dart';

class CaptionAnimationEngine {
  static Widget build({
    required String animation,
    required AnimationController controller,
    required Widget child,
    required double screenWidth,
  }) {
    if (animation.contains("Slide") ||
        animation.contains("Drop") ||
        animation.contains("Reveal")) {
      return slide(controller, child, screenWidth);
    }

    if (animation.contains("Zoom")) {
      return zoom(controller, child);
    }

    if (animation.contains("Bounce") || animation.contains("Punch")) {
      return bounce(controller, child);
    }

    if (animation.contains("Glow") || animation.contains("Shine")) {
      return glow(controller, child);
    }

    if (animation.contains("Pulse")) {
      return pulse(controller, child);
    }

    if (animation.contains("Flash")) {
      return flash(controller, child);
    }

    if (animation.contains("Shake")) {
      return shake(controller, child);
    }

    if (animation.contains("Wave")) {
      return wave(controller, child);
    }

    if (animation.contains("Spin")) {
      return spin(controller, child);
    }

    if (animation.contains("Flip")) {
      return flip(controller, child);
    }

    if (animation.contains("Fade")) {
      return fade(controller, child);
    }

    if (animation.contains("Drift")) {
      return drift(controller, child);
    }

    return slide(controller, child, screenWidth);
  }

  static Widget slide(AnimationController c, Widget child, double width) {
    return AnimatedBuilder(
      animation: c,
      builder: (_, __) {
        double x = width - (c.value * (width + 300));

        return Transform.translate(
          offset: Offset(x, 0),
          child: child,
        );
      },
    );
  }

  static Widget zoom(AnimationController c, Widget child) {
    return AnimatedBuilder(
      animation: c,
      builder: (_, __) {
        double scale = 0.8 + (c.value * 0.4);

        return Transform.scale(
          scale: scale,
          child: child,
        );
      },
    );
  }

  static Widget bounce(AnimationController c, Widget child) {
    return AnimatedBuilder(
      animation: c,
      builder: (_, __) {
        double bounce = 10 * (1 - (c.value - 0.5).abs() * 2);

        return Transform.translate(
          offset: Offset(0, -bounce),
          child: child,
        );
      },
    );
  }

  static Widget glow(AnimationController c, Widget child) {
    return AnimatedBuilder(
      animation: c,
      builder: (_, __) {
        double glow = 10 + (c.value * 20);

        return DefaultTextStyle.merge(
          style: TextStyle(
            shadows: [
              Shadow(
                blurRadius: glow,
                color: Colors.greenAccent,
              )
            ],
          ),
          child: child,
        );
      },
    );
  }

  static Widget pulse(AnimationController c, Widget child) {
    return AnimatedBuilder(
      animation: c,
      builder: (_, __) {
        double scale = 1 + (0.1 * c.value);

        return Transform.scale(
          scale: scale,
          child: child,
        );
      },
    );
  }

  static Widget flash(AnimationController c, Widget child) {
    return AnimatedBuilder(
      animation: c,
      builder: (_, __) {
        double opacity = c.value > 0.5 ? 1 : 0.2;

        return Opacity(
          opacity: opacity,
          child: child,
        );
      },
    );
  }

  static Widget shake(AnimationController c, Widget child) {
    return AnimatedBuilder(
      animation: c,
      builder: (_, __) {
        double shake = (c.value - 0.5) * 20;

        return Transform.translate(
          offset: Offset(shake, 0),
          child: child,
        );
      },
    );
  }

  static Widget wave(AnimationController c, Widget child) {
    return AnimatedBuilder(
      animation: c,
      builder: (_, __) {
        double wave = 20 * (c.value - 0.5);

        return Transform.translate(
          offset: Offset(0, wave),
          child: child,
        );
      },
    );
  }

  static Widget spin(AnimationController c, Widget child) {
    return AnimatedBuilder(
      animation: c,
      builder: (_, __) {
        return Transform.rotate(
          angle: c.value * 6.28,
          child: child,
        );
      },
    );
  }

  static Widget flip(AnimationController c, Widget child) {
    return AnimatedBuilder(
      animation: c,
      builder: (_, __) {
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.rotationY(c.value * 3.14),
          child: child,
        );
      },
    );
  }

  static Widget fade(AnimationController c, Widget child) {
    return FadeTransition(
      opacity: c,
      child: child,
    );
  }

  static Widget drift(AnimationController c, Widget child) {
    return AnimatedBuilder(
      animation: c,
      builder: (_, __) {
        double x = (c.value - 0.5) * 40;

        return Transform.translate(
          offset: Offset(x, 0),
          child: child,
        );
      },
    );
  }
}
