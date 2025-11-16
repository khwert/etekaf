class DhikrSection {
  final String text;
  final int repeat;
  final String audio;

  int currentCount;

  DhikrSection({
    required this.text,
    required this.repeat,
    required this.audio,
  }) : currentCount = 0;

  factory DhikrSection.fromJson(Map<String, dynamic> json) {
    return DhikrSection(
      text: json['ARABIC_TEXT'] as String? ?? '',
      repeat: json['REPEAT'] is int
          ? json['REPEAT']
          : int.tryParse(json['REPEAT']?.toString() ?? '1') ?? 1,
      audio: json['AUDIO'] as String? ?? '',
    );
  }

  void increment() {
    if (currentCount < repeat) {
      currentCount++;
    }
  }

  void decrement() {
    if (currentCount > 0) {
      currentCount--;
    }
  }

  void reset() {
    currentCount = 0;
  }

  int get requiredCount => repeat;
}

class DhikrDetails {
  final String title;
  final List<DhikrSection> sections;

  DhikrDetails({
    required this.title,
    required this.sections,
  });

  factory DhikrDetails.fromJson(Map<String, dynamic> json) {
    final title = json.keys.first;

    final list = json[title] as List? ?? [];

    final sections = list
        .map((item) => DhikrSection.fromJson(item as Map<String, dynamic>))
        .toList();

    return DhikrDetails(
      title: title,
      sections: sections,
    );
  }
}
