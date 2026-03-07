import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/caption_controller.dart';
import '../models/caption_model.dart';

class CaptionTransformWidget extends StatelessWidget {
  final CaptionModel caption;
  final int index;
  final Widget child;

  const CaptionTransformWidget({
    super.key,
    required this.caption,
    required this.index,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<CaptionController>(context, listen: false);

    return GestureDetector(
      onPanUpdate: (details) {
        controller.selectCaption(index);

        controller.updatePosition(
          caption.position + details.delta,
        );
      },
      child: Transform.rotate(
        angle: caption.rotation,
        child: Transform.scale(
          scale: caption.scale,
          child: child,
        ),
      ),
    );
  }
}
