import 'package:and_one/models/country.dart';
import 'package:and_one/models/league.dart';
import 'package:and_one/pages/bottom_bar_page.dart';
import 'package:and_one/pages/home_page.dart';
import 'package:and_one/pages/teams_page.dart';
import 'package:and_one/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LeaguesPage extends StatelessWidget {
  final Country country;
  LeaguesPage({super.key, required this.country});

  List<League> leagues = [];

  Future getLeagues() async {
    leagues = await ApiService.getLeagues(country.name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Leagues"),
        actions: [
          GestureDetector(
            onTap: () {
              Get.offAll(() => BottomBarPage());
            },
            child: Container(
              margin: EdgeInsets.only(right: 15),
              child: Text(
                "Skip",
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
          future: getLeagues(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              return ListView.builder(
                  itemCount: leagues.length,
                  itemBuilder: (context, index) => GestureDetector(
                        onTap: () {
                          Get.to(() => TeamsPage(
                                league: leagues[index],
                              ));
                        },
                        child: ListTile(
                          leading: Image.network(
                            leagues[index].badgeImg,
                            height: 60,
                          ),
                          title: Text(leagues[index].name),
                          trailing: IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.star_border_rounded)),
                        ),
                      ));
            } else {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
          }),
    );
    ;
  }
}
