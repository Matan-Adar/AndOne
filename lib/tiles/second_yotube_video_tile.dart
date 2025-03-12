import 'package:and_one/pages/bottom_bar_page.dart';
import 'package:and_one/pages/search_videos_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class SecondYoutubeVideoTile extends StatefulWidget {
  final String videoId;

  const SecondYoutubeVideoTile({Key? key, required this.videoId})
      : super(key: key);

  @override
  _SecondYoutubeVideoTileState createState() => _SecondYoutubeVideoTileState();
}

class _SecondYoutubeVideoTileState extends State<SecondYoutubeVideoTile> {
  late YoutubePlayerController _controller;
  bool isPlaying = false;
  bool isMute = false;

  @override
  void initState() {
    super.initState();
    _initializeController();
  }

  // @override
  // void didUpdateWidget(covariant SecondYoutubeVideoTile oldWidget) {
  //   super.didUpdateWidget(oldWidget);
  //   if (oldWidget.videoId != widget.videoId) {
  //     _controller.load(widget.videoId);
  //   }
  // }

  void _initializeController() {
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        loop: false,
        mute: false,
        hideControls: true,
        enableCaption: false,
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
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.blueGrey.shade900,
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Title",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              IconButton(
                  onPressed: () {
                    Get.off(() => BottomBarPage());
                  },
                  icon: Icon(
                    Icons.close,
                    size: 20,
                    color: Colors.white,
                  ))
            ],
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {
              _togglePlayPause();
            },
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                children: [
                  YoutubePlayer(
                    controller: _controller,
                    showVideoProgressIndicator: true,
                    progressIndicatorColor: Colors.red,
                    // bottomActions: [
                    //   CurrentPosition(),
                    //   ProgressBar(
                    //     isExpanded: true,
                    //   ),
                    //   RemainingDuration(),
                    // ],
                  ),

                  Positioned(
                    top: 0,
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

                        // The Slider
                        // ValueListenableBuilder<YoutubePlayerValue>(
                        //   valueListenable: _controller,
                        //   builder: (context, value, child) {
                        //     return Slider(
                        //       value: value.position.inSeconds.toDouble(),
                        //       min: 0,
                        //       max: value.metaData.duration.inSeconds.toDouble(),
                        //       activeColor: Colors.red,
                        //       inactiveColor: Colors.grey.shade400,
                        //       onChanged: (double newValue) {
                        //         _controller
                        //             .seekTo(Duration(seconds: newValue.toInt()));
                        //       },
                        //     );
                        //   },
                        // ),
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
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(CupertinoIcons.hand_thumbsup,
                    color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
