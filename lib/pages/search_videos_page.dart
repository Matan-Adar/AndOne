import 'package:and_one/pages/only_shorts_page.dart';
import 'package:and_one/pages/youtube_videos_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchVideosPage extends StatefulWidget {
  SearchVideosPage({super.key});

  @override
  State<SearchVideosPage> createState() => _SearchVideosPageState();
}

class _SearchVideosPageState extends State<SearchVideosPage> {
  final textController = TextEditingController();
  int? _sliding = 0;
  String videoType = "videos";
  Map<int, String> videoTypes = {0: "videos", 1: "shorts"};

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Search Video",
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(
            height: 20,
          ),

          CupertinoSlidingSegmentedControl(
            children: const {
              0: Text("videos"),
              1: Text("shorts"),
            },
            groupValue: _sliding,
            onValueChanged: (int? newValue) {
              setState(() {
                _sliding = newValue;
                videoType = videoTypes[_sliding]!;
                print(videoType);
              });
            },
            backgroundColor: Colors.grey,
          ),

          SizedBox(
            height: 20,
          ),

          // Search Bar
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              controller: textController,
              decoration: InputDecoration(
                labelText: "Search Videos...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                prefixIcon: Icon(Icons.search),
                floatingLabelBehavior: FloatingLabelBehavior.never,
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey, width: 2),
                  borderRadius: BorderRadius.circular(15),
                ),
                filled: true, // Enables the background color
                fillColor: Colors.white, // Sets background color to white
              ),
            ),
          ),

          SizedBox(
            height: 5,
          ),

          TextButton(
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(Colors.white),
            ),
            onPressed: () {
              print(textController.text);
              Get.to(videoType == "shorts"
                  ? OnlyShortsPage(
                      searchText: textController.text,
                      videoType: videoType,
                    )
                  : YoutubeVideosPage(
                      searchText: textController.text,
                      videoType: videoType,
                    ));
            },
            child: Text(
              "Search",
              style: TextStyle(
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
