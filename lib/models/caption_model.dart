import 'package:flutter/material.dart';

class CaptionModel {
  String id;
  String text;

  Offset position;
  double scale;
  double rotation;

  TextStyle style;

  String animation;

  CaptionModel({
    required this.id,
    required this.text,
    required this.position,
    required this.scale,
    required this.rotation,
    required this.style,
    required this.animation,
  });

  CaptionModel copyWith({
    String? text,
    Offset? position,
    double? scale,
    double? rotation,
    TextStyle? style,
    String? animation,
  }) {
    return CaptionModel(
      id: id,
      text: text ?? this.text,
      position: position ?? this.position,
      scale: scale ?? this.scale,
      rotation: rotation ?? this.rotation,
      style: style ?? this.style,
      animation: animation ?? this.animation,
    );
  }
}
