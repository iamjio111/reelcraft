import 'dart:ui';
import 'package:flutter/material.dart';
import 'reel_editor_page.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// BACKGROUND IMAGE
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/creator_bg.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// DARK OVERLAY
          Container(
            color: Colors.black.withOpacity(0.55),
          ),

          /// MAIN CONTENT
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  /// APP TITLE
                  const Center(
                    child: Column(
                      children: [
                        Text(
                          "ReelCraft",
                          style: TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "by Jio",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// CREATE NEW REEL BUTTON (GLASS STYLE)
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ReelEditorPage(),
                        ),
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            vertical: 22,
                            horizontal: 20,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),

                            /// Glass gradient
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFF7F5AF0).withOpacity(0.35),
                                const Color(0xFF4CC9F0).withOpacity(0.35),
                              ],
                            ),

                            border: Border.all(
                              color: Colors.white.withOpacity(0.25),
                            ),

                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(.35),
                                blurRadius: 20,
                                spreadRadius: 2,
                              )
                            ],
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.movie_creation_outlined,
                                color: Colors.white,
                              ),
                              SizedBox(width: 12),
                              Text(
                                "Create New Reel",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// TOOLS ROW
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _toolCard(context, Icons.play_circle, "Templates", () {
                        Navigator.pushNamed(context, "/templates");
                      }),
                      _toolCard(context, Icons.folder, "Drafts", () {
                        Navigator.pushNamed(context, "/drafts");
                      }),
                      _toolCard(context, Icons.auto_awesome, "AI Tools", () {
                        Navigator.pushNamed(context, "/aiTools");
                      }),
                    ],
                  ),

                  const SizedBox(height: 40),

                  /// RECENT PROJECTS
                  const Text(
                    "Recent Projects",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      /// PROJECT CARD 1
                      Expanded(
                        child: _projectCard(
                          "assets/images/travel.png",
                          "Travel Reel",
                          "0:28",
                        ),
                      ),

                      const SizedBox(width: 15),

                      /// PROJECT CARD 2
                      Expanded(
                        child: _projectCard(
                          "assets/images/food.png",
                          "Food Vlog",
                          "0:21",
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// TOOL CARD
  Widget _toolCard(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback tap,
  ) {
    return GestureDetector(
      onTap: tap,
      child: Column(
        children: [
          Container(
            height: 70,
            width: 70,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.15),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white24),
            ),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(color: Colors.white),
          )
        ],
      ),
    );
  }

  /// CINEMATIC PROJECT CARD
  Widget _projectCard(String image, String title, String duration) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Stack(
        children: [
          /// IMAGE
          Image.asset(
            image,
            height: 150,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          /// DARK GRADIENT
          Container(
            height: 150,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Colors.black.withOpacity(.7), Colors.transparent],
              ),
            ),
          ),

          /// PLAY ICON
          const Center(
            child: Icon(
              Icons.play_circle_fill,
              color: Colors.white70,
              size: 40,
            ),
          ),

          /// TITLE
          Positioned(
            bottom: 10,
            left: 10,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          /// DURATION BADGE
          Positioned(
            bottom: 10,
            right: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 6,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(.7),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                duration,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
