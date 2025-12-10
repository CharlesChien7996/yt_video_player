import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../models/song.dart';
import '../widgets/lyrics_display.dart';

/// 播放器頁面
class PlayerScreen extends StatefulWidget {
  final Song song;

  const PlayerScreen({super.key, required this.song});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late YoutubePlayerController _controller;
  bool _isPlayerReady = false;
  bool _muted = false;
  double _playbackRate = 1.0;
  int _currentPosition = 0;

  final List<double> _playbackRates = [0.25, 0.5, 0.75, 1.0, 1.25, 1.5, 2.0];

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.song.youtubeVideoId,
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        disableDragSeek: false,
        enableCaption: false,
        forceHD: false,
      ),
    )..addListener(_listener);
  }

  void _listener() {
    if (_isPlayerReady && mounted) {
      setState(() {
        _currentPosition = _controller.value.position.inMilliseconds;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onLyricTap(int time) {
    _controller.seekTo(Duration(milliseconds: time));
  }

  void _showSpeedDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF16213E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '播放速度',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: _playbackRates.map((rate) {
                  final isSelected = rate == _playbackRate;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _playbackRate = rate;
                      });
                      _controller.setPlaybackRate(rate);
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: 70,
                      height: 45,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFE94560)
                            : const Color(0xFF0F3460),
                        borderRadius: BorderRadius.circular(12),
                        border: isSelected
                            ? null
                            : Border.all(color: Colors.white24),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${rate}x',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return YoutubePlayerBuilder(
      player: YoutubePlayer(
        controller: _controller,
        showVideoProgressIndicator: true,
        progressColors: const ProgressBarColors(
          playedColor: Color(0xFFE94560),
          handleColor: Color(0xFFE94560),
          bufferedColor: Colors.white24,
          backgroundColor: Colors.white12,
        ),
        onReady: () {
          setState(() {
            _isPlayerReady = true;
          });
        },
      ),
      builder: (context, player) {
        return Scaffold(
          backgroundColor: const Color(0xFF1A1A2E),
          appBar: AppBar(
            backgroundColor: const Color(0xFF16213E),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.song.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  widget.song.artist,
                  style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            actions: [
              // 速度按鈕
              TextButton.icon(
                onPressed: _showSpeedDialog,
                icon: const Icon(Icons.speed, color: Colors.white, size: 20),
                label: Text(
                  '${_playbackRate}x',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
          body: Column(
            children: [
              // YouTube 播放器
              player,

              // 控制按鈕列
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                color: const Color(0xFF16213E),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // 後退 5 秒
                    IconButton(
                      icon:
                          const Icon(Icons.replay_5, color: Colors.white, size: 32),
                      onPressed: _isPlayerReady
                          ? () {
                              final newPosition = Duration(
                                  milliseconds: _currentPosition - 5000);
                              _controller.seekTo(newPosition);
                            }
                          : null,
                    ),

                    // 播放/暫停
                    IconButton(
                      icon: Icon(
                        _controller.value.isPlaying
                            ? Icons.pause_circle_filled
                            : Icons.play_circle_filled,
                        color: const Color(0xFFE94560),
                        size: 56,
                      ),
                      onPressed: _isPlayerReady
                          ? () {
                              if (_controller.value.isPlaying) {
                                _controller.pause();
                              } else {
                                _controller.play();
                              }
                              setState(() {});
                            }
                          : null,
                    ),

                    // 前進 5 秒
                    IconButton(
                      icon: const Icon(Icons.forward_5,
                          color: Colors.white, size: 32),
                      onPressed: _isPlayerReady
                          ? () {
                              final newPosition = Duration(
                                  milliseconds: _currentPosition + 5000);
                              _controller.seekTo(newPosition);
                            }
                          : null,
                    ),

                    // 靜音
                    IconButton(
                      icon: Icon(
                        _muted ? Icons.volume_off : Icons.volume_up,
                        color: Colors.white,
                        size: 28,
                      ),
                      onPressed: _isPlayerReady
                          ? () {
                              if (_muted) {
                                _controller.unMute();
                              } else {
                                _controller.mute();
                              }
                              setState(() {
                                _muted = !_muted;
                              });
                            }
                          : null,
                    ),
                  ],
                ),
              ),

              // 歌詞區域
              Expanded(
                child: LyricsDisplay(
                  lyrics: widget.song.lyrics,
                  currentTime: _currentPosition,
                  onLyricTap: _onLyricTap,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
