import 'package:flutter/material.dart';
import '../models/caption_template.dart';

final List<CaptionTemplate> captionTemplates = [
  const CaptionTemplate(
    name: "Default",
    animation: "fade",
    style: TextStyle(
        fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Neon",
    animation: "pulse",
    style: TextStyle(
      fontSize: 28,
      color: Colors.cyan,
      shadows: [
        Shadow(color: Colors.cyanAccent, blurRadius: 20),
        Shadow(color: Colors.cyanAccent, blurRadius: 40),
      ],
    ),
  ),
  const CaptionTemplate(
    name: "Boom",
    animation: "bounce",
    style: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w900,
      color: Colors.yellow,
      shadows: [Shadow(color: Colors.black, blurRadius: 10)],
    ),
  ),
  const CaptionTemplate(
    name: "TikTok",
    animation: "shake",
    style: TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.w900,
      color: Colors.white,
      shadows: [
        Shadow(color: Colors.pink, offset: Offset(2, 2)),
        Shadow(color: Colors.cyan, offset: Offset(-2, -2))
      ],
    ),
  ),
  const CaptionTemplate(
    name: "Glow",
    animation: "glow",
    style: TextStyle(
      fontSize: 28,
      color: Colors.white,
      shadows: [Shadow(color: Colors.orange, blurRadius: 25)],
    ),
  ),
  const CaptionTemplate(
    name: "Retro",
    animation: "slideUp",
    style: TextStyle(
      fontSize: 30,
      color: Colors.orange,
      shadows: [Shadow(color: Colors.brown, offset: Offset(3, 3))],
    ),
  ),
  const CaptionTemplate(
    name: "Minimal",
    animation: "fade",
    style: TextStyle(fontSize: 24, color: Colors.white70),
  ),
  const CaptionTemplate(
    name: "Movie",
    animation: "cinematic",
    style: TextStyle(
      fontSize: 36,
      letterSpacing: 3,
      fontWeight: FontWeight.w900,
      color: Colors.white,
    ),
  ),
  const CaptionTemplate(
    name: "Elegant",
    animation: "zoomIn",
    style: TextStyle(
      fontSize: 28,
      fontStyle: FontStyle.italic,
      color: Colors.white,
    ),
  ),
  const CaptionTemplate(
    name: "Cyber",
    animation: "spin",
    style: TextStyle(fontSize: 28, color: Colors.greenAccent),
  ),
  const CaptionTemplate(
    name: "Laser",
    animation: "flash",
    style: TextStyle(fontSize: 28, color: Colors.redAccent),
  ),
  const CaptionTemplate(
    name: "Fire",
    animation: "bounce",
    style: TextStyle(
      fontSize: 30,
      color: Colors.deepOrange,
      shadows: [Shadow(color: Colors.red, blurRadius: 15)],
    ),
  ),
  const CaptionTemplate(
    name: "Ice",
    animation: "fade",
    style: TextStyle(
      fontSize: 28,
      color: Colors.lightBlueAccent,
      shadows: [Shadow(color: Colors.blue, blurRadius: 10)],
    ),
  ),
  const CaptionTemplate(
    name: "Gold",
    animation: "zoomIn",
    style: TextStyle(
        fontSize: 32, color: Colors.amber, fontWeight: FontWeight.bold),
  ),
  const CaptionTemplate(
    name: "Silver",
    animation: "slideDown",
    style: TextStyle(fontSize: 30, color: Colors.grey),
  ),
  const CaptionTemplate(
    name: "Magic",
    animation: "pulse",
    style: TextStyle(
      fontSize: 30,
      color: Colors.purpleAccent,
      shadows: [Shadow(color: Colors.purple, blurRadius: 20)],
    ),
  ),
  const CaptionTemplate(
    name: "Spark",
    animation: "flash",
    style: TextStyle(fontSize: 28, color: Colors.yellowAccent),
  ),
  const CaptionTemplate(
    name: "Wave",
    animation: "wave",
    style: TextStyle(fontSize: 26, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Flash",
    animation: "blink",
    style: TextStyle(fontSize: 28, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Shock",
    animation: "shake",
    style: TextStyle(fontSize: 32, color: Colors.red),
  ),
  const CaptionTemplate(
    name: "Smoke",
    animation: "fade",
    style: TextStyle(fontSize: 28, color: Colors.grey),
  ),
  const CaptionTemplate(
    name: "Rainbow",
    animation: "pulse",
    style: TextStyle(fontSize: 30, color: Colors.pinkAccent),
  ),
  const CaptionTemplate(
    name: "Hologram",
    animation: "spin",
    style: TextStyle(fontSize: 28, color: Colors.cyanAccent),
  ),
  const CaptionTemplate(
    name: "Pulse",
    animation: "pulse",
    style: TextStyle(fontSize: 28, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Bounce",
    animation: "bounce",
    style: TextStyle(fontSize: 28, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Zoom",
    animation: "zoomIn",
    style: TextStyle(fontSize: 28, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Slide",
    animation: "slideLeft",
    style: TextStyle(fontSize: 28, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Spin",
    animation: "spin",
    style: TextStyle(fontSize: 28, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Shake",
    animation: "shake",
    style: TextStyle(fontSize: 28, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Drift",
    animation: "drift",
    style: TextStyle(fontSize: 28, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Rise",
    animation: "rise",
    style: TextStyle(fontSize: 28, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Fall",
    animation: "fall",
    style: TextStyle(fontSize: 28, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Pop",
    animation: "pop",
    style: TextStyle(fontSize: 28, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Grow",
    animation: "grow",
    style: TextStyle(fontSize: 28, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Stretch",
    animation: "stretch",
    style: TextStyle(fontSize: 28, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Tilt",
    animation: "tilt",
    style: TextStyle(fontSize: 28, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Swing",
    animation: "swing",
    style: TextStyle(fontSize: 28, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Glitch",
    animation: "shake",
    style: TextStyle(
      fontSize: 28,
      color: Colors.white,
      shadows: [
        Shadow(color: Colors.red, offset: Offset(2, 0)),
        Shadow(color: Colors.blue, offset: Offset(-2, 0))
      ],
    ),
  ),
  const CaptionTemplate(
    name: "Typewriter",
    animation: "typewriter",
    style: TextStyle(fontSize: 28, color: Colors.white),
  ),
  const CaptionTemplate(
    name: "Combo",
    animation: "combo10",
    style: TextStyle(
        fontSize: 30, color: Colors.white, fontWeight: FontWeight.bold),
  ),
];
