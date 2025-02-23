import 'package:and_one/components/game_header.dart';
import 'package:and_one/components/position_background_team_color.dart';
import 'package:and_one/models/game.dart';
import 'package:and_one/pages/game_page.dart';
import 'package:and_one/pages/team_details_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GameTile extends StatelessWidget {
  final Game game;
  const GameTile({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(GamePage(game: game));
      },
      child: Container(
        padding: EdgeInsets.all(8),
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.8),
            border: Border.all(color: Colors.grey.shade500),
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade200,
                blurRadius: 10,
                offset: Offset(0, 1),
              )
            ]),
        child: Stack(
          children: [
            // background colors of teams
            PositionBackgroundTeamColor(
              teamName: game.homeTeamName,
              top: -15,
              left: -15,
              containerHeight: 100,
              containerWidth: 100,
            ),

            // away team background color
            PositionBackgroundTeamColor(
              teamName: game.awayTeamName,
              top: -15,
              right: -15,
              containerHeight: 100,
              containerWidth: 100,
            ),

            GameHeader(game: game),
          ],
        ),
      ),
    );
  }
}
