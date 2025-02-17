import 'package:and_one/components/game_header.dart';
import 'package:and_one/components/position_background_team_color.dart';
import 'package:and_one/components/score_table.dart';
import 'package:and_one/models/game.dart';
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class GamePage extends StatefulWidget {
  final Game game;
  const GamePage({super.key, required this.game});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  YoutubePlayerController? _youtubeController;

  @override
  void initState() {
    super.initState();

    if (widget.game.videoLink != "" && widget.game.videoLink != null) {
      final videoId = YoutubePlayer.convertUrlToId(widget.game.videoLink);

      _youtubeController = YoutubePlayerController(
        initialVideoId: videoId!,
        flags: YoutubePlayerFlags(autoPlay: false),
      );
    }
  }

  @override
  void dispose() {
    _youtubeController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      body: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // header of container
                GameHeader(game: widget.game),

                SizedBox(
                  height: 50,
                ),

                // // game youtube link
                if (_youtubeController != null)
                  YoutubePlayer(
                    controller: _youtubeController!,
                    showVideoProgressIndicator: true,
                  )
                else
                  Center(
                    child: Text(
                      "Video not available",
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 16,
                      ),
                    ),
                  ),

                SizedBox(
                  height: 30,
                ),

                Text(
                  "Box Score",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(
                  height: 10,
                ),

                // box score
                ScoreTable(game: widget.game),
              ],
            ),

            // background colors of teams
            PositionBackgroundTeamColor(
              teamName: widget.game.homeTeamName,
              top: -100,
              left: -100,
              containerHeight: 250,
              containerWidth: 250,
            ),

            // away team background color
            PositionBackgroundTeamColor(
              teamName: widget.game.awayTeamName,
              top: -100,
              right: -90,
              containerHeight: 250,
              containerWidth: 250,
            ),
          ],
        ),
      ),
    );
  }
}
