import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'screens/home_screen.dart';
import 'screens/project_setup_page.dart';
import 'screens/reel_editor_page.dart';
import 'screens/upload_images_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp();

  runApp(const ReelCraftApp());
}

class ReelCraftApp extends StatelessWidget {
  const ReelCraftApp({super.key});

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
