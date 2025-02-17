import 'package:and_one/models/player.dart';
import 'package:and_one/models/team.dart';
import 'package:and_one/services/api_service.dart';
import 'package:flutter/material.dart';

class PlayersPage extends StatelessWidget {
  final Team team;
  PlayersPage({super.key, required this.team});

  List<Player> players = [];

  Future getPlayer() async {
    players = await ApiService.getAllPlayersByTeam(team.name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: FutureBuilder(
        future: getPlayer(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return ListView.builder(
              itemCount: players.length,
              itemBuilder: (context, index) => ListTile(
                leading: Image.network(players[index].image),
                title: Text(
                  players[index].name,
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: Text(players[index].born),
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
