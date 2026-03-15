import '../models/caption_word.dart';

class CaptionTimelineController {
  final List<CaptionWord> words;

  CaptionTimelineController(this.words);

  /// Returns the words that should currently appear on screen
  List<CaptionWord> getActiveWords(double currentTime) {
    return words.where((word) {
      return currentTime >= word.start && currentTime <= word.end;
    }).toList();
  }

  /// Returns the full caption sentence currently active
  String getCurrentCaption(double currentTime) {
    final activeWords = getActiveWords(currentTime);
    return activeWords.map((w) => w.text).join(" ");
  }

  /// Add a new caption word
  void addWord(CaptionWord word) {
    words.add(word);
  }

  /// Remove all captions
  void clear() {
    words.clear();
  }
}
