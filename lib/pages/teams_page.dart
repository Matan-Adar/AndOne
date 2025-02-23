import 'package:and_one/controllers/favorite_team_controller.dart';
import 'package:and_one/models/league.dart';
import 'package:and_one/models/team.dart';
import 'package:and_one/pages/bottom_bar_page.dart';
import 'package:and_one/pages/games_page.dart';
import 'package:and_one/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TeamsPage extends StatelessWidget {
  final League league;
  TeamsPage({super.key, required this.league});

  final FavoriteTeamsController controller = Get.put(FavoriteTeamsController());

  List<Team> nbaTeams = [];

  Future<void> getTeams() async {
    nbaTeams = await ApiService.getTeamsByLeagueFromApi(league.name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black54,
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: Text("Teams"),
        backgroundColor: Colors.transparent,
        actions: [
          GestureDetector(
            onTap: () {
              Get.offAll(() => BottomBarPage());
            },
            child: Container(
              margin: EdgeInsets.only(right: 15),
              child: Text(
                "Done",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: FutureBuilder(
        future: getTeams(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return ListView.builder(
              itemCount: nbaTeams.length,
              itemBuilder: (context, index) => GestureDetector(
                onTap: () => Get.to(() => GamesPage(team: nbaTeams[index])),
                child: ListTile(
                  leading: Image.network(nbaTeams[index].badgeImg),
                  title: Text(
                    nbaTeams[index].name,
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(nbaTeams[index].id),
                  trailing: Obx(
                    () => IconButton(
                      onPressed: () {
                        controller.toggleFavoriteTeam(nbaTeams[index]);
                      },
                      icon: controller.isTeamFavorited(nbaTeams[index])
                          ? Icon(
                              Icons.star_rounded,
                              color: Colors.orange,
                            )
                          : Icon(
                              Icons.star_border_rounded,
                              color: Colors.white,
                            ),
                    ),
                  ),
                ),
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
