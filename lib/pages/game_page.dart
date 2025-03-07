import 'package:and_one/components/game_header.dart';
import 'package:and_one/components/player_img_stat_container.dart';
import 'package:and_one/components/player_stat_container.dart';
import 'package:and_one/components/position_background_team_color.dart';
import 'package:and_one/components/score_table.dart';
import 'package:and_one/components/stats_comperasion_name_container.dart';
import 'package:and_one/helper/players_helper_functions.dart';
import 'package:and_one/models/game.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
        flags: YoutubePlayerFlags(
          autoPlay: false,
        ),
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
    // Dummy controller to prevent null errors
    final fallbackController = YoutubePlayerController(
      initialVideoId: '',
      flags: YoutubePlayerFlags(autoPlay: false),
    );

    return YoutubePlayerBuilder(
      player: YoutubePlayer(
        controller: _youtubeController ?? fallbackController,
        showVideoProgressIndicator: true,
      ),
      builder: (context, player) {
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

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // header of container
                    GameHeader(
                      game: widget.game,
                      isGamePage: true,
                    ),

                    SizedBox(
                      height: 50,
                    ),

                    // // game youtube link
                    if (_youtubeController != null)
                      player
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

                    SizedBox(
                      height: 30,
                    ),

                    // best players container
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [
                          Colors.grey.shade800.withOpacity(0.4),
                          Colors.yellow.shade700.withOpacity(0.2),
                        ]),
                        // color:
                        //     const Color.fromARGB(255, 21, 48, 66).withOpacity(0.8),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        //crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // home player column
                          Expanded(
                              flex: 2,
                              child: PlayerImgStatContainer(
                                img: PlayersHelperFunctions.players[0].image,
                                name: PlayersHelperFunctions.players[0].name,
                                position:
                                    PlayersHelperFunctions.players[0].position,
                              )),
                          Flexible(
                            child: PlayerStatContainer(
                              playerStats:
                                  PlayersHelperFunctions.players[0].stats!,
                            ),
                          ),

                          // compere stats
                          Expanded(
                            child: StatsComperasionNameContainer(
                              stats: PlayersHelperFunctions.players[0].stats!,
                            ),
                          ),

                          // away player column
                          Flexible(
                            child: PlayerStatContainer(
                                playerStats:
                                    PlayersHelperFunctions.players[1].stats!),
                          ),
                          Expanded(
                            flex: 2,
                            child: PlayerImgStatContainer(
                              img: PlayersHelperFunctions.players[1].image,
                              name: PlayersHelperFunctions.players[1].name,
                              position:
                                  PlayersHelperFunctions.players[1].position,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
