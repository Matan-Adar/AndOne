import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:preload_page_view/preload_page_view.dart';
import 'package:video_player/video_player.dart';

class ReelsController extends GetxController {
  final List<Map<String, String>> dummyPosts = [
    {
      "id": '2',
      "video":
          'https://notjustdev-dummy.s3.us-east-2.amazonaws.com/vertical-videos/2.mp4',
      "caption": 'Caption of the post'
    },
    {
      "id": '1',
      "video":
          'https://notjustdev-dummy.s3.us-east-2.amazonaws.com/vertical-videos/1.mp4',
      "caption": 'Hey there'
    },
    {
      "id": '3',
      "video":
          'https://notjustdev-dummy.s3.us-east-2.amazonaws.com/vertical-videos/3.mp4',
      "caption": 'Hola'
    },
    {
      "id": '4',
      "video":
          'https://notjustdev-dummy.s3.us-east-2.amazonaws.com/vertical-videos/4.mp4',
      "caption": 'Piano practice'
    },
    {
      "id": '5',
      "video":
          'https://notjustdev-dummy.s3.us-east-2.amazonaws.com/vertical-videos/5.mp4',
      "caption": 'Hello World!'
    },
    {
      "id": "6",
      "video":
          "https://encrypted-vtbn0.gstatic.com/video?q=tbn:ANd9GcQDyBJ2fzO1n4t7sHLKtN7-GToWuXNArnRtbw",
      "caption": "Deni avdija highlights",
    },
  ];

  final PreloadPageController pageController =
      PreloadPageController(viewportFraction: 1.0);
  late List<VideoPlayerController> controllers;
  var currentIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();

    controllers = dummyPosts
        .map((post) =>
            VideoPlayerController.networkUrl(Uri.parse(post["video"]!))
              ..initialize()
                  .then((_) => update()) // Refresh UI when initialized
              ..setLooping(true))
        .toList();

    // Play the first video by default
    controllers[currentIndex.value].play();

    // Listen to page changes
    pageController.addListener(() {
      int newIndex = pageController.page!.round();
      if (newIndex != currentIndex.value) {
        changeVideo(newIndex);
      }
    });
  }

  void changeVideo(int newIndex) {
    // Pause previous video
    controllers[currentIndex.value].pause();

    // Update current index
    currentIndex.value = newIndex;

    // Play new video
    controllers[currentIndex.value].play();

    update(); // Refresh UI
  }

  void togglePlayPause(int index) {
    var video = controllers[index];

    if (video.value.isPlaying) {
      video.pause();
    } else {
      video.play();
    }

    update(); // Refresh UI
  }

  @override
  void onClose() {
    for (var controller in controllers) {
      controller.dispose();
    }
    pageController.dispose();
    super.onClose();
  }
}
