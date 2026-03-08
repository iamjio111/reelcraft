class CaptionWord {
  final String text;
  final double start;
  final double end;

  CaptionWord({
    required this.text,
    required this.start,
    required this.end,
  });

  bool isActive(double time) {
    return time >= start && time <= end;
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'start': start,
      'end': end,
    };
  }

  factory CaptionWord.fromJson(Map<String, dynamic> json) {
    return CaptionWord(
      text: json['text'],
      start: (json['start'] as num).toDouble(),
      end: (json['end'] as num).toDouble(),
    );
  }
}
