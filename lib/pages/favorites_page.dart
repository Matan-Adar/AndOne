import 'package:and_one/controllers/favorite_team_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavoritesPage extends StatelessWidget {
  FavoritesPage({super.key});

  final FavoriteTeamsController controller = Get.put(FavoriteTeamsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
      ),
      body: Obx(
        () => Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // title favorited teams
              Text(
                "Favorite Teams",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(
                height: 10,
              ),

              // favorited team grid
              Expanded(
                child: GridView.count(
                  crossAxisCount: 4,
                  children:
                      List.generate(controller.favoriteTeams.length, (index) {
                    return Stack(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Image.network(
                            controller.favoriteTeams[index].badgeImg,
                            height: 60,
                          ),
                        ),

                        // favorited
                        Positioned(
                          top: 0,
                          right: 5,
                          child: IconButton(
                            onPressed: () {
                              controller.toggleFavoriteTeam(
                                  controller.favoriteTeams[index]);
                            },
                            icon: controller.isTeamFavorited(
                                    controller.favoriteTeams[index])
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
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
