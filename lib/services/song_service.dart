import '../models/song.dart';
import '../models/lyric.dart';

/// 歌曲服務
class SongService {
  static final SongService _instance = SongService._internal();
  factory SongService() => _instance;
  SongService._internal();

  /// 取得所有歌曲
  List<Song> getAllSongs() {
    return _sampleSongs;
  }

  /// 根據關鍵字搜尋歌曲
  List<Song> searchSongs(String query) {
    if (query.isEmpty) return _sampleSongs;

    final lowerQuery = query.toLowerCase();
    return _sampleSongs.where((song) {
      return song.title.toLowerCase().contains(lowerQuery) ||
          song.artist.toLowerCase().contains(lowerQuery) ||
          song.tags.any((tag) => tag.toLowerCase().contains(lowerQuery));
    }).toList();
  }

  /// 根據 ID 取得歌曲
  Song? getSongById(String id) {
    try {
      return _sampleSongs.firstWhere((song) => song.id == id);
    } catch (e) {
      return null;
    }
  }

  /// 範例歌曲資料
  final List<Song> _sampleSongs = [
    Song(
      id: '1',
      title: 'Lemon',
      artist: '米津玄師',
      youtubeVideoId: 'SX_ViT4Ra7k',
      difficultyLevel: 3,
      tags: ['J-Pop', '流行', '米津玄師'],
      lyrics: [
        LyricLine(
          startTime: 0,
          endTime: 5000,
          japanese: '夢ならばどれほどよかったでしょう',
          romaji: 'Yume naraba dorehodo yokatta deshou',
          chinese: '如果這是夢該有多好',
        ),
        LyricLine(
          startTime: 5000,
          endTime: 10000,
          japanese: '未だにあなたのことを夢にみる',
          romaji: 'Imada ni anata no koto wo yume ni miru',
          chinese: '至今仍夢見你',
        ),
        LyricLine(
          startTime: 10000,
          endTime: 15000,
          japanese: '忘れた物を取りに帰るように',
          romaji: 'Wasureta mono wo tori ni kaeru you ni',
          chinese: '就像回去取回遺忘的東西',
        ),
        LyricLine(
          startTime: 15000,
          endTime: 20000,
          japanese: '古びた思い出の埃を払う',
          romaji: 'Furubita omoide no hokori wo harau',
          chinese: '拂去陳舊回憶上的灰塵',
        ),
        LyricLine(
          startTime: 20000,
          endTime: 25000,
          japanese: '戻らない幸せがあることを',
          romaji: 'Modoranai shiawase ga aru koto wo',
          chinese: '有些幸福已無法挽回',
        ),
        LyricLine(
          startTime: 25000,
          endTime: 30000,
          japanese: '最後にあなたが教えてくれた',
          romaji: 'Saigo ni anata ga oshiete kureta',
          chinese: '是你最後教會了我',
        ),
      ],
    ),
    Song(
      id: '2',
      title: '紅蓮華',
      artist: 'LiSA',
      youtubeVideoId: 'CwkzK-F0Y00',
      difficultyLevel: 4,
      tags: ['動漫', '鬼滅之刃', 'LiSA', '熱血'],
      lyrics: [
        LyricLine(
          startTime: 0,
          endTime: 5000,
          japanese: '強くなれる理由を知った',
          romaji: 'Tsuyoku nareru riyuu wo shitta',
          chinese: '我知道了變強的理由',
        ),
        LyricLine(
          startTime: 5000,
          endTime: 10000,
          japanese: '僕を連れて進め',
          romaji: 'Boku wo tsurete susume',
          chinese: '帶著我前進吧',
        ),
        LyricLine(
          startTime: 10000,
          endTime: 15000,
          japanese: '泥だらけの走馬灯に酔う',
          romaji: 'Doro darake no soumatou ni you',
          chinese: '沉醉於滿是泥濘的走馬燈',
        ),
        LyricLine(
          startTime: 15000,
          endTime: 20000,
          japanese: '紅蓮の華よ咲き誇れ',
          romaji: 'Guren no hana yo sakihokore',
          chinese: '紅蓮之花啊 盛開綻放吧',
        ),
        LyricLine(
          startTime: 20000,
          endTime: 25000,
          japanese: '運命を照らして',
          romaji: 'Unmei wo terashite',
          chinese: '照亮命運',
        ),
      ],
    ),
    Song(
      id: '3',
      title: '小さな恋のうた',
      artist: 'MONGOL800',
      youtubeVideoId: 'cQ87dB4pLjE',
      difficultyLevel: 2,
      tags: ['經典', '搖滾', '戀愛'],
      lyrics: [
        LyricLine(
          startTime: 0,
          endTime: 5000,
          japanese: '広い宇宙の数ある一つ',
          romaji: 'Hiroi uchuu no kazuaru hitotsu',
          chinese: '在廣闘的宇宙中的其中一個',
        ),
        LyricLine(
          startTime: 5000,
          endTime: 10000,
          japanese: '青い地球の広い世界で',
          romaji: 'Aoi chikyuu no hiroi sekai de',
          chinese: '在藍色地球的廣闘世界裡',
        ),
        LyricLine(
          startTime: 10000,
          endTime: 15000,
          japanese: '小さな恋の思いは届く',
          romaji: 'Chiisana koi no omoi wa todoku',
          chinese: '小小戀愛的心意會傳達到',
        ),
        LyricLine(
          startTime: 15000,
          endTime: 20000,
          japanese: '小さな島の あなたのもとへ',
          romaji: 'Chiisana shima no anata no moto e',
          chinese: '傳達到小島上你的身邊',
        ),
      ],
    ),
    Song(
      id: '4',
      title: '打上花火',
      artist: 'DAOKO × 米津玄師',
      youtubeVideoId: 'dvGLbN-aSBQ',
      difficultyLevel: 3,
      tags: ['J-Pop', '動漫', '夏天'],
      lyrics: [
        LyricLine(
          startTime: 0,
          endTime: 5000,
          japanese: 'あの日見渡した渚を',
          romaji: 'Ano hi miwatashita nagisa wo',
          chinese: '那天眺望的海灘',
        ),
        LyricLine(
          startTime: 5000,
          endTime: 10000,
          japanese: '今も思い出すんだ',
          romaji: 'Ima mo omoidasunda',
          chinese: '至今仍會想起',
        ),
        LyricLine(
          startTime: 10000,
          endTime: 15000,
          japanese: '砂の上に刻んだ言葉',
          romaji: 'Suna no ue ni kizanda kotoba',
          chinese: '刻在沙上的話語',
        ),
        LyricLine(
          startTime: 15000,
          endTime: 20000,
          japanese: '君の後ろ姿',
          romaji: 'Kimi no ushiro sugata',
          chinese: '你的背影',
        ),
        LyricLine(
          startTime: 20000,
          endTime: 25000,
          japanese: 'パッと光って咲いた',
          romaji: 'Patto hikatte saita',
          chinese: '瞬間閃耀綻放',
        ),
        LyricLine(
          startTime: 25000,
          endTime: 30000,
          japanese: '花火を見ていた',
          romaji: 'Hanabi wo miteita',
          chinese: '看著煙火',
        ),
      ],
    ),
    Song(
      id: '5',
      title: '残酷な天使のテーゼ',
      artist: '高橋洋子',
      youtubeVideoId: 'k8ozVkIkr-g',
      difficultyLevel: 4,
      tags: ['動漫', 'EVA', '經典', '新世紀福音戰士'],
      lyrics: [
        LyricLine(
          startTime: 0,
          endTime: 5000,
          japanese: '残酷な天使のように',
          romaji: 'Zankoku na tenshi no you ni',
          chinese: '如同殘酷的天使一般',
        ),
        LyricLine(
          startTime: 5000,
          endTime: 10000,
          japanese: '少年よ神話になれ',
          romaji: 'Shounen yo shinwa ni nare',
          chinese: '少年啊 成為神話吧',
        ),
        LyricLine(
          startTime: 10000,
          endTime: 15000,
          japanese: '蒼い風がいま',
          romaji: 'Aoi kaze ga ima',
          chinese: '蒼藍的風現在',
        ),
        LyricLine(
          startTime: 15000,
          endTime: 20000,
          japanese: '胸のドアを叩いても',
          romaji: 'Mune no doa wo tataite mo',
          chinese: '即使敲響心中的門',
        ),
        LyricLine(
          startTime: 20000,
          endTime: 25000,
          japanese: '私だけをただ見つめて',
          romaji: 'Watashi dake wo tada mitsumete',
          chinese: '只是凝視著我',
        ),
        LyricLine(
          startTime: 25000,
          endTime: 30000,
          japanese: '微笑んでるあなた',
          romaji: 'Hohoenderu anata',
          chinese: '微笑著的你',
        ),
      ],
    ),
  ];
}
