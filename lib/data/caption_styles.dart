import 'package:flutter/material.dart';
import '../models/caption_style.dart';

final List<CaptionStyle> captionStyles = [
  CaptionStyle(
    name: "Classic",
    textStyle: const TextStyle(
      fontSize: 26,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
  ),
  CaptionStyle(
    name: "Cinematic",
    textStyle: const TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.w800,
      color: Colors.white,
      letterSpacing: 2,
      shadows: [Shadow(blurRadius: 20, color: Colors.black)],
    ),
  ),
  CaptionStyle(
    name: "Neon Glow",
    textStyle: const TextStyle(
      fontSize: 26,
      fontWeight: FontWeight.bold,
      color: Colors.cyan,
      shadows: [
        Shadow(color: Colors.cyanAccent, blurRadius: 20),
        Shadow(color: Colors.cyanAccent, blurRadius: 40),
      ],
    ),
  ),
  CaptionStyle(
    name: "TikTok",
    textStyle: const TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w900,
      color: Colors.white,
      shadows: [
        Shadow(color: Colors.pink, offset: Offset(2, 2)),
        Shadow(color: Colors.cyan, offset: Offset(-2, -2)),
      ],
    ),
  ),
  CaptionStyle(
    name: "Minimal",
    textStyle: const TextStyle(
      fontSize: 24,
      color: Colors.white70,
      fontWeight: FontWeight.w400,
    ),
  ),
  CaptionStyle(
    name: "Bold Vlog",
    textStyle: const TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w900,
      color: Colors.yellow,
      shadows: [Shadow(color: Colors.black, blurRadius: 10)],
    ),
  ),
  CaptionStyle(
    name: "Soft Glow",
    textStyle: const TextStyle(
      fontSize: 26,
      color: Colors.white,
      shadows: [Shadow(color: Colors.white54, blurRadius: 15)],
    ),
  ),
  CaptionStyle(
    name: "Retro",
    textStyle: const TextStyle(
      fontSize: 28,
      color: Colors.orange,
      fontWeight: FontWeight.bold,
      shadows: [Shadow(color: Colors.brown, offset: Offset(3, 3))],
    ),
  ),
  CaptionStyle(
    name: "Movie Title",
    textStyle: const TextStyle(
      fontSize: 34,
      fontWeight: FontWeight.w900,
      letterSpacing: 3,
      color: Colors.white,
    ),
  ),
  CaptionStyle(
    name: "Elegant",
    textStyle: const TextStyle(
      fontSize: 26,
      fontStyle: FontStyle.italic,
      color: Colors.white,
    ),
  ),
];
