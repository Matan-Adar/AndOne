import 'package:and_one/components/game_details.dart';
import 'package:and_one/components/team_column.dart';
import 'package:and_one/models/game.dart';
import 'package:flutter/material.dart';

class GameHeader extends StatelessWidget {
  const GameHeader({
    super.key,
    required this.game,
  });

  final Game game;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // colum of home team
        Expanded(
            child: TeamColumn(
          teamImg: game.homeBadgeImg,
          teamName: game.homeTeamName,
        )),

        // time date and score and location
        Expanded(
          child: GameDetails(
            date: game.gameDate,
            time: game.gameTime,
            homeScore: game.homeScore,
            awayScore: game.awayScore,
            courtPlayed: game.courtPlayed,
          ),
        ),

        // colum of away team
        Expanded(
          child: TeamColumn(
            teamImg: game.awayBadgeImg,
            teamName: game.awayTeamName,
          ),
        ),
      ],
    );
  }
}
