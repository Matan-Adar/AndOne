import 'package:and_one/controllers/favorite_team_controller.dart';
import 'package:and_one/models/game.dart';
import 'package:and_one/pages/countries_page.dart';
import 'package:and_one/pages/game_page.dart';
import 'package:and_one/services/api_service.dart';
import 'package:and_one/tiles/game_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final FavoriteTeamsController controller = Get.put(FavoriteTeamsController());

  List<Game> last5games = [];

  // Future<void> getTeams() async {

  //   //nbaTeams = await ApiService.getTeamsDataFromApi(league.name);
  // }

  Future getLast5GamesByTeam() async {
    //List<Team> favoriteTeams = controller.getFavoriteTeams();

    for (int i = 0; i < controller.favoriteTeams.length; i++) {
      last5games += await ApiService.getLast5GamesByTeamDataFromApi(
          controller.favoriteTeams[i].id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () {
                Get.to(() => CountriesPage());
              },
              icon: Icon(Icons.add),
              color: Colors.white,
            ),
          )
        ],
      ),
      body: FutureBuilder(
          future: getLast5GamesByTeam(),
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
