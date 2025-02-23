import 'package:and_one/controllers/favorite_team_controller.dart';
import 'package:and_one/helper/game_helper_functions.dart';
import 'package:and_one/models/game.dart';
import 'package:and_one/pages/countries_page.dart';
import 'package:and_one/pages/game_page.dart';
import 'package:and_one/services/api_service.dart';
import 'package:and_one/tiles/game_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grouped_list/grouped_list.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final FavoriteTeamsController controller = Get.put(FavoriteTeamsController());
  final ScrollController _scrollController = ScrollController();

  Future<List<Game>> getLast5GamesByTeam() async {
    List<Game> gamesOfFavoritedTeams = [];
    for (var team in controller.favoriteTeams) {
      gamesOfFavoritedTeams +=
          await ApiService.getLast5GamesByTeamDataFromApi(team.id);
    }

    return gamesOfFavoritedTeams;
  }

  Future<void> _scrollToToday(List<Game> games) async {
    if (games.isEmpty) return;

    List<DateTime> sortedDates =
        games.map((game) => DateTime.parse(game.gameDate)).toSet().toList();

    DateTime today = DateTime.now();
    DateTime? closestDate = sortedDates.firstWhere(
      (date) => date.isAtSameMomentAs(today) || date.isAfter(today),
      orElse: () => sortedDates.last,
    );

    int index = sortedDates.indexOf(closestDate);
    double offset = index * 250;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.jumpTo(offset);
    });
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
              List<Game> data = snapshot.data!;
              _scrollToToday(data);
              return GroupedListView<Game, String>(
                controller: _scrollController,
                elements: data,
                groupBy: (game) => game.gameDate,
                groupSeparatorBuilder: (String date) => Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      "- - - - - ${GameHelperFunctions.checkTodayDateForUI(date)} - - - - -",
                      style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 91, 128, 230)
                              .withOpacity(0.5)),
                    ),
                  ),
                ),
                itemBuilder: (context, Game game) => GestureDetector(
                  onTap: () => Get.to(() => GamePage(game: game)),
                  child: GameTile(game: game),
                ),
              );

              // return ListView.builder(
              //   controller: _scrollController,
              //   itemCount: last5games.length,
              //   itemBuilder: (context, index) => GestureDetector(
              //       onTap: () {
              //         Navigator.push(
              //           context,
              //           MaterialPageRoute(
              //             builder: (context) => GamePage(
              //               game: last5games[index],
              //             ),
              //           ),
              //         );
              //       },
              //       child: Gametile(game: last5games[index])),
              // );
            } else {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
          }),
    );
  }
}
