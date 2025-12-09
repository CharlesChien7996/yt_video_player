import 'lyric.dart';

/// 歌曲模型
class Song {
  /// 歌曲 ID
  final String id;

  /// 歌曲標題
  final String title;

  /// 歌手名稱
  final String artist;

  /// YouTube 影片 ID
  final String youtubeVideoId;

  /// 縮圖 URL
  String get thumbnailUrl =>
      'https://img.youtube.com/vi/$youtubeVideoId/hqdefault.jpg';

  /// 歌詞列表
  final List<LyricLine> lyrics;

  /// 難度等級 (1-5)
  final int difficultyLevel;

  /// 標籤
  final List<String> tags;

  Song({
    required this.id,
    required this.title,
    required this.artist,
    required this.youtubeVideoId,
    required this.lyrics,
    this.difficultyLevel = 1,
    this.tags = const [],
  });

  factory Song.fromJson(Map<String, dynamic> json) {
    return Song(
      id: json['id'] as String,
      title: json['title'] as String,
      artist: json['artist'] as String,
      youtubeVideoId: json['youtubeVideoId'] as String,
      lyrics: (json['lyrics'] as List<dynamic>)
          .map((e) => LyricLine.fromJson(e as Map<String, dynamic>))
          .toList(),
      difficultyLevel: json['difficultyLevel'] as int? ?? 1,
      tags: (json['tags'] as List<dynamic>?)?.cast<String>() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'artist': artist,
      'youtubeVideoId': youtubeVideoId,
      'lyrics': lyrics.map((e) => e.toJson()).toList(),
      'difficultyLevel': difficultyLevel,
      'tags': tags,
    };
  }
}
