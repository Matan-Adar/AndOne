import 'package:and_one/models/custom_video.dart';
import 'package:and_one/services/api_service.dart';
import 'package:and_one/tiles/second_yotube_video_tile.dart';
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class YoutubeVideosPage extends StatelessWidget {
  final String searchText;
  final String videoType;
  const YoutubeVideosPage(
      {super.key, required this.searchText, required this.videoType});

  Future<List<CustomVideo>> getVideos() async {
    return await ApiService.getVideosOrShorts(searchText, videoType);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: FutureBuilder(
        future: getVideos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done &&
              snapshot.hasData) {
            print(snapshot.data!.length);
            List<String> videosId = snapshot.data!
                .map((video) => YoutubePlayer.convertUrlToId(video.videoUrl)!)
                .toList();
            return SafeArea(
              child: PageView.builder(
                itemBuilder: (BuildContext context, int index) {
                  return SecondYoutubeVideoTile(videoId: videosId[index]);
                },
                itemCount: videosId.length,
                scrollDirection: Axis.vertical,
              ),
            );
          } else {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
        },
      ),
    );
  }
}
