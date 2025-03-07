import 'package:and_one/pages/only_shorts_page.dart';
import 'package:and_one/pages/shorts_page.dart';
import 'package:and_one/pages/youtube_videos_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:and_one/controllers/bottom_bar_controller.dart';
import 'package:and_one/pages/home_page.dart';
import 'package:and_one/pages/favorites_page.dart';
import 'package:and_one/pages/settings_page.dart';

class BottomBarPage extends StatelessWidget {
  final BottomBarController controller = Get.put(BottomBarController());

  final List<Widget> pages = [
    HomePage(),
    ShortsPage(),
    YoutubeVideosPage(),
    OnlyShortsPage(),
    FavoritesPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => pages[controller.selectedIndex.value]),
      bottomNavigationBar: Obx(() => BottomNavigationBar(
            backgroundColor: Colors.black.withOpacity(0.8),
            currentIndex: controller.selectedIndex.value,
            onTap: controller.changeTabIndex,
            selectedItemColor: Colors.blue,
            unselectedItemColor: Colors.grey,
            items: [
              BottomNavigationBarItem(
                  icon: Icon(Icons.scoreboard_rounded), label: "Home"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.video_collection), label: "Reels"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.ondemand_video_rounded),
                  label: "Youtube Videos"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.vibration_rounded), label: "Shorts"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.star), label: "Favorites"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.settings), label: "Settings"),
            ],
          )),
    );
  }
}
