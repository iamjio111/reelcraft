import 'package:flutter/material.dart';
import '../data/caption_templates.dart';

class CaptionEditorPanel extends StatefulWidget {
  final Function(int) onTemplateSelected;

  const CaptionEditorPanel({
    super.key,
    required this.onTemplateSelected,
  });

  @override
  State<CaptionEditorPanel> createState() => _CaptionEditorPanelState();
}

class _CaptionEditorPanelState extends State<CaptionEditorPanel>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();

    tabController = TabController(
      length: 5,
      vsync: this,
    );
  }

  /// IMPORTANT: prevent memory leak
  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        height: 260,
        decoration: const BoxDecoration(
          color: Color(0xFF111111),
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(20),
          ),
        ),
        child: Column(
          children: [
            /// HEADER
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Text(
                "Caption Templates",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            /// TABS
            TabBar(
              controller: tabController,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.cyan,
              tabs: const [
                Tab(text: "Templates"),
                Tab(text: "Fonts"),
                Tab(text: "Styles"),
                Tab(text: "Effects"),
                Tab(text: "Animations"),
              ],
            ),

            /// TAB CONTENT
            Expanded(
              child: TabBarView(
                controller: tabController,
                children: [
                  /// TEMPLATES GRID
                  GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: captionTemplates.length,
                    itemBuilder: (context, index) {
                      final template = captionTemplates[index];

                      return GestureDetector(
                        onTap: () {
                          widget.onTemplateSelected(index);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.white24,
                            ),
                          ),
                          child: Center(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              child: Text(
                                template.name,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  /// FONTS TAB
                  const Center(
                    child: Text(
                      "Fonts Coming Soon",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  /// STYLES TAB
                  const Center(
                    child: Text(
                      "Styles Coming Soon",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  /// EFFECTS TAB
                  const Center(
                    child: Text(
                      "Effects Coming Soon",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  /// ANIMATIONS TAB
                  const Center(
                    child: Text(
                      "Animations Coming Soon",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
