/// 歌詞行模型
class LyricLine {
  /// 開始時間（毫秒）
  final int startTime;

  /// 結束時間（毫秒）
  final int endTime;

  /// 日文歌詞
  final String japanese;

  /// 羅馬拼音
  final String romaji;

  /// 中文翻譯
  final String chinese;

  LyricLine({
    required this.startTime,
    required this.endTime,
    required this.japanese,
    required this.romaji,
    required this.chinese,
  });

  factory LyricLine.fromJson(Map<String, dynamic> json) {
    return LyricLine(
      startTime: json['startTime'] as int,
      endTime: json['endTime'] as int,
      japanese: json['japanese'] as String,
      romaji: json['romaji'] as String,
      chinese: json['chinese'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'startTime': startTime,
      'endTime': endTime,
      'japanese': japanese,
      'romaji': romaji,
      'chinese': chinese,
    };
  }
}
