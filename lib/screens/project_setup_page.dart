import 'package:flutter/material.dart';
import 'reel_editor_page.dart';

class ProjectSetupPage extends StatefulWidget {
  const ProjectSetupPage({super.key});

  @override
  State<ProjectSetupPage> createState() => _ProjectSetupPageState();
}

class _ProjectSetupPageState extends State<ProjectSetupPage> {
  @override
  void initState() {
    super.initState();

    /// Redirect immediately to ReelEditorPage
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const ReelEditorPage(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF0D0F1A),
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
