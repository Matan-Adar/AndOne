import 'package:and_one/pages/game_page.dart';
import 'package:and_one/tiles/game_tile.dart';
import 'package:and_one/models/game.dart';
import 'package:and_one/models/team.dart';
import 'package:and_one/services/api_service.dart';
import 'package:flutter/material.dart';

class GamesPage extends StatelessWidget {
  final Team team;
  GamesPage({super.key, required this.team});

  List<Game> last5games = [];

  Future getLast5GamesByTeam(String teamId) async {
    last5games = await ApiService.getLast5GamesByTeamDataFromApi(teamId);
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
              return ListView.builder(
                itemCount: last5games.length,
                itemBuilder: (context, index) => GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => GamePage(
                            game: last5games[index],
                          ),
                        ),
                      );
                    },
                    child: Gametile(game: last5games[index])),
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
