class Dhikr {
  final int id;
  final String title;
  final String audioUrl;
  final String textUrl;

  Dhikr({
    required this.id,
    required this.title,
    required this.audioUrl,
    required this.textUrl,
  });

  factory Dhikr.fromJson(Map<String, dynamic> json) {
    return Dhikr(
      id: json['ID'] as int,
      title: json['TITLE'] as String,
      audioUrl: json['AUDIO_URL'] as String,
      textUrl: json['TEXT'] as String,
    );
  }
}
