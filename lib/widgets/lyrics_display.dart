import 'package:flutter/material.dart';
import '../models/lyric.dart';

/// 動態歌詞顯示元件
class LyricsDisplay extends StatefulWidget {
  /// 歌詞列表
  final List<LyricLine> lyrics;

  /// 當前播放時間（毫秒）
  final int currentTime;

  /// 點擊歌詞時的回調
  final Function(int time)? onLyricTap;

  const LyricsDisplay({
    super.key,
    required this.lyrics,
    required this.currentTime,
    this.onLyricTap,
  });

  @override
  State<LyricsDisplay> createState() => _LyricsDisplayState();
}

class _LyricsDisplayState extends State<LyricsDisplay> {
  final ScrollController _scrollController = ScrollController();
  int _currentIndex = -1;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(LyricsDisplay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentTime != widget.currentTime) {
      _updateCurrentLyric();
    }
  }

  void _updateCurrentLyric() {
    int newIndex = -1;

    for (int i = 0; i < widget.lyrics.length; i++) {
      final lyric = widget.lyrics[i];
      if (widget.currentTime >= lyric.startTime &&
          widget.currentTime < lyric.endTime) {
        newIndex = i;
        break;
      }
    }

    if (newIndex != _currentIndex && newIndex >= 0) {
      _currentIndex = newIndex;
      _scrollToCurrentLyric();
    }
  }

  void _scrollToCurrentLyric() {
    if (_currentIndex < 0 || !_scrollController.hasClients) return;

    final targetOffset = _currentIndex * 140.0;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final scrollTo = targetOffset.clamp(0.0, maxScroll);

    _scrollController.animateTo(
      scrollTo,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.lyrics.isEmpty) {
      return const Center(
        child: Text(
          '暫無歌詞',
          style: TextStyle(color: Colors.white54, fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(vertical: 20),
      itemCount: widget.lyrics.length,
      itemBuilder: (context, index) {
        final lyric = widget.lyrics[index];
        final isActive = index == _currentIndex;

        return _LyricItem(
          lyric: lyric,
          isActive: isActive,
          onTap: () => widget.onLyricTap?.call(lyric.startTime),
        );
      },
    );
  }
}

/// 單行歌詞元件
class _LyricItem extends StatelessWidget {
  final LyricLine lyric;
  final bool isActive;
  final VoidCallback? onTap;

  const _LyricItem({
    required this.lyric,
    required this.isActive,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        decoration: BoxDecoration(
          color: isActive
              ? const Color(0xFFE94560).withOpacity(0.2)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: isActive
              ? Border.all(color: const Color(0xFFE94560), width: 1)
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 日文歌詞
            Text(
              lyric.japanese,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isActive ? Colors.white : Colors.white70,
                fontSize: isActive ? 22 : 18,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const SizedBox(height: 6),
            // 羅馬拼音
            Text(
              lyric.romaji,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isActive
                    ? const Color(0xFF00D9FF)
                    : const Color(0xFF00D9FF).withOpacity(0.6),
                fontSize: isActive ? 14 : 12,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 4),
            // 中文翻譯
            Text(
              lyric.chinese,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isActive ? Colors.white60 : Colors.white38,
                fontSize: isActive ? 14 : 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
