import 'package:flutter/material.dart';

class AnimationPack {
  final String name;
  final List<String> animations;

  const AnimationPack({
    required this.name,
    required this.animations,
  });
}

int selectedPack = 0;
String selectedAnimation = "Viral Punch";

const List<AnimationPack> animationPacks = [
  AnimationPack(
    name: "TikTok",
    animations: [
      "TikTok Slide",
      "TikTok Glow",
      "TikTok Flash",
      "TikTok Bounce",
      "TikTok Pop",
      "TikTok Pulse",
      "TikTok Zoom",
      "TikTok Shake",
      "TikTok Drop",
      "TikTok Wave",
    ],
  ),
  AnimationPack(
    name: "Meme",
    animations: [
      "Meme Zoom",
      "Meme Punch",
      "Meme Shake",
      "Meme Bounce",
      "Meme Flash",
      "Meme Slide",
      "Meme Spin",
      "Meme Flip",
      "Meme Pop",
      "Meme Stretch",
    ],
  ),
  AnimationPack(
    name: "Cinematic",
    animations: [
      "Cinematic Fade",
      "Cinematic Rise",
      "Cinematic Zoom",
      "Cinematic Glow",
      "Cinematic Blur",
      "Cinematic Slide",
      "Cinematic Focus",
      "Cinematic Drift",
      "Cinematic Reveal",
      "Cinematic Pulse",
    ],
  ),
  AnimationPack(
    name: "Viral",
    animations: [
      "Viral Punch",
      "Viral Bounce",
      "Viral Flash",
      "Viral Zoom",
      "Viral Pulse",
      "Viral Slide",
      "Viral Pop",
      "Viral Shake",
      "Viral Wave",
      "Viral Drop",
    ],
  ),
  AnimationPack(
    name: "Story",
    animations: [
      "Story Fade",
      "Story Slide",
      "Story Rise",
      "Story Glow",
      "Story Zoom",
      "Story Reveal",
      "Story Drift",
      "Story Bounce",
      "Story Flash",
      "Story Pulse",
    ],
  ),
  AnimationPack(
    name: "Energy",
    animations: [
      "Energy Flash",
      "Energy Pulse",
      "Energy Burst",
      "Energy Glow",
      "Energy Bounce",
      "Energy Slide",
      "Energy Zoom",
      "Energy Wave",
      "Energy Drop",
      "Energy Pop",
    ],
  ),
  AnimationPack(
    name: "Modern",
    animations: [
      "Modern Slide",
      "Modern Fade",
      "Modern Zoom",
      "Modern Glow",
      "Modern Drift",
      "Modern Pulse",
      "Modern Bounce",
      "Modern Flash",
      "Modern Rise",
      "Modern Reveal",
    ],
  ),
  AnimationPack(
    name: "Retro",
    animations: [
      "Retro Flash",
      "Retro Wave",
      "Retro Glow",
      "Retro Pulse",
      "Retro Bounce",
      "Retro Slide",
      "Retro Zoom",
      "Retro Pop",
      "Retro Shake",
      "Retro Spin",
    ],
  ),
  AnimationPack(
    name: "Luxury",
    animations: [
      "Luxury Fade",
      "Luxury Glow",
      "Luxury Slide",
      "Luxury Pulse",
      "Luxury Zoom",
      "Luxury Drift",
      "Luxury Reveal",
      "Luxury Rise",
      "Luxury Flash",
      "Luxury Shine",
    ],
  ),
  AnimationPack(
    name: "Gaming",
    animations: [
      "Gaming Flash",
      "Gaming Pulse",
      "Gaming Zoom",
      "Gaming Shake",
      "Gaming Bounce",
      "Gaming Slide",
      "Gaming Glow",
      "Gaming Drop",
      "Gaming Wave",
      "Gaming Impact",
    ],
  ),
];

/// PACK SELECTOR
Widget buildAnimationPackSelector(Function(int) onPackSelected) {
  return SizedBox(
    height: 40,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: animationPacks.length,
      itemBuilder: (context, index) {
        final pack = animationPacks[index];
        bool isSelected = index == selectedPack;

        return GestureDetector(
          onTap: () {
            selectedPack = index;
            selectedAnimation = pack.animations.first;
            onPackSelected(index);
          },
          child: Container(
            margin: const EdgeInsets.only(right: 10),
            padding: const EdgeInsets.symmetric(horizontal: 18),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFFB6FF00)
                  : const Color(0xFF1C1C22),
              borderRadius: BorderRadius.circular(20),
            ),
            alignment: Alignment.center,
            child: Text(
              pack.name,
              style: TextStyle(
                color: isSelected ? Colors.black : Colors.white70,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    ),
  );
}

/// ANIMATION SELECTOR (Glow only when selected)
Widget buildAnimationSelector(Function(String) onAnimationSelected) {
  return SizedBox(
    height: 50,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: animationPacks[selectedPack].animations.length,
      itemBuilder: (context, index) {
        final animation = animationPacks[selectedPack].animations[index];
        bool isSelected = animation == selectedAnimation;

        return GestureDetector(
          onTap: () {
            selectedAnimation = animation;
            onAnimationSelected(animation);
          },
          child: Container(
            margin: const EdgeInsets.only(right: 10),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(20),

              /// BORDER CHANGES BASED ON SELECTION
              border: Border.all(
                color:
                    isSelected ? const Color(0xFFB6FF00) : Colors.grey.shade700,
                width: 2,
              ),

              /// GLOW ONLY IF SELECTED
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: const Color(0xFFB6FF00).withOpacity(0.7),
                        blurRadius: 12,
                        spreadRadius: 2,
                      ),
                    ]
                  : [],
            ),
            alignment: Alignment.center,
            child: Text(
              animation,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        );
      },
    ),
  );
}
