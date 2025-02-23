import 'package:and_one/components/game_details.dart';
import 'package:and_one/components/team_column.dart';
import 'package:and_one/models/game.dart';
import 'package:and_one/pages/team_details_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GameHeader extends StatelessWidget {
  const GameHeader({
    super.key,
    required this.game,
    this.isGamePage = false,
  });

  final Game game;
  final bool isGamePage;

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
          isGamePage: isGamePage,
        )),

        // time date and score and location
        Expanded(
          child: GameDetails(
            leagueName: game.leagueName,
            leagueImg: game.leagueImg,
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
            isGamePage: isGamePage,
          ),
        ),
      ],
    );
  }
}
