import 'package:flutter/material.dart';
import '../models/caption_model.dart';

class CaptionController extends ChangeNotifier {
  List<CaptionModel> captions = [];

  int? selectedCaptionIndex;

  /// INITIALIZE CAPTIONS
  void initializeCaptions(
    List<String> texts,
    TextStyle style,
    String animation,
  ) {
    if (texts.isEmpty) {
      texts = ["Your Caption Here"];
    }

    captions = List.generate(
      texts.length,
      (i) => CaptionModel(
        id: DateTime.now().millisecondsSinceEpoch.toString() + "_$i",
        text: texts[i].isEmpty ? "Your Caption Here" : texts[i],
        position: const Offset(100, 400),
        scale: 1,
        rotation: 0,
        animation: animation,
        style: style,
      ),
    );

    /// Always select first caption
    selectedCaptionIndex = 0;

    notifyListeners();
  }

  /// ADD NEW CAPTION
  void addCaption(String text) {
    captions.add(
      CaptionModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: text.isEmpty ? "New Caption" : text,
        position: const Offset(100, 100),
        scale: 1,
        rotation: 0,
        animation: "fade",
        style: const TextStyle(
          fontSize: 28,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );

    selectedCaptionIndex = captions.length - 1;

    notifyListeners();
  }

  /// SELECT CAPTION
  void selectCaption(int index) {
    if (index < 0 || index >= captions.length) return;

    selectedCaptionIndex = index;
    notifyListeners();
  }

  /// MOVE CAPTION
  void updatePosition(Offset newPosition) {
    if (selectedCaptionIndex == null) return;

    captions[selectedCaptionIndex!] =
        captions[selectedCaptionIndex!].copyWith(position: newPosition);

    notifyListeners();
  }

  /// RESIZE CAPTION
  void updateScale(double newScale) {
    if (selectedCaptionIndex == null) return;

    captions[selectedCaptionIndex!] =
        captions[selectedCaptionIndex!].copyWith(scale: newScale);

    notifyListeners();
  }

  /// UPDATE STYLE
  void updateStyle(TextStyle style) {
    if (selectedCaptionIndex == null) return;

    captions[selectedCaptionIndex!] =
        captions[selectedCaptionIndex!].copyWith(style: style);

    notifyListeners();
  }

  /// UPDATE ANIMATION
  void updateAnimation(String animation) {
    if (selectedCaptionIndex == null) return;

    captions[selectedCaptionIndex!] =
        captions[selectedCaptionIndex!].copyWith(animation: animation);

    notifyListeners();
  }
}
