import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/caption_controller.dart';
import '../animations/caption_animation_engine.dart';

class CaptionLayer extends StatelessWidget {
  final AnimationController controller;

  const CaptionLayer({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CaptionController>(
      builder: (context, captionController, child) {
        if (captionController.captions.isEmpty) {
          return const SizedBox.shrink();
        }

        final index = captionController.selectedCaptionIndex ?? 0;

        if (index >= captionController.captions.length) {
          return const SizedBox.shrink();
        }

        final caption = captionController.captions[index];

        return Positioned(
          bottom: 260,
          left: 20,
          right: 20,
          child: buildCaptionAnimation(
            animation: caption.animation,
            controller: controller,
            child: Text(
              caption.text,
              textAlign: TextAlign.center,
              style: caption.style,
            ),
          ),
        );
      },
    );
  }
}
