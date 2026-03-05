import 'screens/upload_images_screen.dart';
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/project_setup_page.dart';
import 'screens/reel_editor_page.dart';
import 'screens/upload_images_screen.dart'; // <-- NEW IMPORT

void main() {
  runApp(ReelCraftApp());
}

class ReelCraftApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ReelCraft',
      theme: ThemeData.dark(),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/setup': (context) => const ProjectSetupPage(),
        '/editor': (context) => const ReelEditorPage(),
        '/upload': (context) => const UploadImagesScreen(),
      },
    );
  }
}
