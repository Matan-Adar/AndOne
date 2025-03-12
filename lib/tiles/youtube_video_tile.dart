import 'package:and_one/components/reels_details_and_options.dart';
import 'package:and_one/pages/bottom_bar_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class YoutubeVideoTile extends StatefulWidget {
  final String videoId;

  const YoutubeVideoTile({Key? key, required this.videoId}) : super(key: key);

  @override
  _YoutubeVideoTileState createState() => _YoutubeVideoTileState();
}

class _YoutubeVideoTileState extends State<YoutubeVideoTile> {
  late YoutubePlayerController _controller;
  bool isPlaying = false;
  bool isMute = false;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        loop: true,
        mute: false,
        hideControls: true,
        enableCaption: false,
        forceHD: true,
        useHybridComposition: true,
      ),
    )..addListener(() {
        if (_controller.value.isPlaying != isPlaying) {
          setState(() {
            isPlaying = _controller.value.isPlaying;
          });
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    if (isPlaying) {
      _controller.pause();
    } else {
      _controller.play();
    }
  }

  void _toggleMuteBotton() {
    if (isMute) {
      _controller.unMute();
    } else {
      _controller.mute();
    }
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _togglePlayPause,
      child: Stack(
        fit: StackFit.expand,
        children: [
          YoutubePlayerBuilder(
            player: YoutubePlayer(
              controller: _controller,
              showVideoProgressIndicator: true,
              progressIndicatorColor: Colors.red,
            ),
            builder: (context, player) {
              return Stack(
                fit: StackFit.expand,
                children: [
                  player,
                  // Get back button
                  Positioned(
                    top: 20,
                    left: 0,
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.fromRGBO(255, 255, 255, 0.2),
                      ),
                      child: IconButton(
                        onPressed: () {
                          Get.off(() => BottomBarPage());
                        },
                        icon: Icon(
                          Icons.arrow_back_rounded,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  // Mute button
                  Positioned(
                    top: 20,
                    right: 0,
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.fromRGBO(255, 255, 255, 0.2),
                      ),
                      child: IconButton(
                        onPressed: () {
                          _toggleMuteBotton();
                          setState(() {
                            isMute = !isMute;
                          });
                        },
                        icon: Icon(
                          !isMute
                              ? Icons.volume_up_rounded
                              : Icons.volume_off_rounded,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  // Custom progress bar with time indicators
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 10,
                    child: Column(
                      children: [
                        ValueListenableBuilder<YoutubePlayerValue>(
                          valueListenable: _controller,
                          builder: (context, value, child) {
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 5),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  // Current time on the left
                                  Text(
                                    _formatDuration(value.position),
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 14),
                                  ),
                                  Expanded(
                                    child: Slider(
                                      value:
                                          value.position.inSeconds.toDouble(),
                                      min: 0,
                                      max: value.metaData.duration.inSeconds
                                          .toDouble(),
                                      activeColor: Colors.red,
                                      inactiveColor: Colors.grey.shade400,
                                      onChanged: (double newValue) {
                                        _controller.seekTo(Duration(
                                            seconds: newValue.toInt()));
                                      },
                                    ),
                                  ),
                                  // Total duration on the right
                                  Text(
                                    _formatDuration(value.metaData.duration),
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 14),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  if (!isPlaying)
                    const Center(
                      child: Icon(
                        Icons.play_circle_fill,
                        size: 80,
                        color: Color.fromRGBO(255, 255, 255, 0.6),
                      ),
                    ),
                  ReelsDetailsAndOptions(),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
