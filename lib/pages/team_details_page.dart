import 'dart:ui';

import 'package:and_one/helper/team_backgrounds_colors.dart';
import 'package:and_one/models/player.dart';
import 'package:and_one/models/team.dart';
import 'package:and_one/pages/player_details_page.dart';
import 'package:and_one/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:grouped_list/grouped_list.dart';

class TeamDetailsPage extends StatelessWidget {
  final String teamName;
  TeamDetailsPage({super.key, required this.teamName});

  List<Player> playersOfTeam = [];

  Future<Team> getTeamDetails() async {
    Team team = await ApiService.getTeamDetailsFromApi(teamName);
    // await ApiService.getVideosOrShorts(teamName);
    playersOfTeam = await ApiService.getAllPlayersByTeamTest(teamName);
    return team;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarBrightness: Brightness.dark,
        ),
      ),
      body: FutureBuilder(
        future: getTeamDetails(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            Team team = snapshot.data!;
            print(playersOfTeam);
            return Stack(
              children: [
                Align(
                  alignment: AlignmentDirectional(-1, -1.0),
                  child: Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      color: TeamBackgroundsColors.colorFromHex(team.color1!),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(1, -1),
                  child: Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      color: TeamBackgroundsColors.colorFromHex(team.color2!),
                    ),
                  ),
                ),
                BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height,
                    width: MediaQuery.of(context).size.width,
                    child: Column(
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              // team name
                              Expanded(
                                child: Center(
                                  child: Text(
                                    team.name,
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),

                              // img
                              Expanded(
                                child: Image.network(
                                  team.badgeImg,
                                  height: 60,
                                ),
                              ),

                              // country
                              Expanded(
                                child: Text(
                                  team.country,
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(
                          height: 30,
                        ),

                        // team players list *****************
                        Expanded(
                          child: GroupedListView<Player, String>(
                            elements: playersOfTeam,
                            groupBy: (player) => player.position,
                            groupComparator: (position1, position2) {
                              List<String> positionOrder = [
                                "Point Guard",
                                "Shooting Guard",
                                "Small Forward",
                                "Power Forward",
                                "Center"
                              ];
                              return positionOrder
                                  .indexOf(position1)
                                  .compareTo(positionOrder.indexOf(position2));
                            },
                            groupSeparatorBuilder: (String position) => Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Center(
                                child: Text(
                                  position,
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            itemBuilder: (context, Player player) =>
                                PlayerByTeamGridContainer(
                              player: player,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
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

class PlayerByTeamGridContainer extends StatelessWidget {
  final Player player;
  const PlayerByTeamGridContainer({
    super.key,
    required this.player,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(() => PlayerDetailsPage(player: player));
      },
      child: Container(
        height: 80,
        padding: EdgeInsets.all(8),
        margin: EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.indigo.shade900.withOpacity(0.5),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          children: [
            // img
            Image.network(
              player.image,
              height: 40,
            ),

            SizedBox(
              width: 10,
            ),

            // name
            Text(
              player.name,
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),

            Spacer(),

            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(
                  "assets/images/JerseyIcon.png",
                  height: 50,
                  color: Colors.white,
                ),
                Text(
                  player.jerseyNumber,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),

            SizedBox(
              width: 10,
            ),
          ],
        ),
      ),
    );
  }
}
