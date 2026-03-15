import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/export_reel_screen.dart';

void main() {
  runApp(const ReelCraftApp());
}

class ReelCraftApp extends StatelessWidget {
  const ReelCraftApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ReelCraft',
      debugShowCheckedModeBanner: false,

      /// MAIN SCREEN
      home: const HomeScreen(),

      /// APP ROUTES
      routes: {
        "/exportReel": (context) => const ExportReelScreen(),
      },
    );
  }
}
