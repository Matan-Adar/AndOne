import 'package:and_one/tiles/game_tile.dart';
import 'package:and_one/models/game.dart';
import 'package:and_one/models/team.dart';
import 'package:and_one/services/api_service.dart';
import 'package:flutter/material.dart';

class GamesPage extends StatelessWidget {
  final Team team;
  const GamesPage({super.key, required this.team});

  Future<List<Game>> getLast5GamesByTeam(String teamId) async {
    return await ApiService.getLast5GamesByTeamDataFromApi(teamId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Colors.black87,
      body: FutureBuilder(
          future: getLast5GamesByTeam(team.id),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              List<Game> games = snapshot.data!;
              return ListView.builder(
                itemCount: games.length,
                itemBuilder: (context, index) => GameTile(game: games[index]),
              );
            } else {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
          }),
    );
  }
}
