import 'package:and_one/models/player.dart';
import 'package:flutter/material.dart';

class PlayerDetailsPage extends StatelessWidget {
  final Player player;
  const PlayerDetailsPage({super.key, required this.player});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      body: Container(
        child: Center(
          child: Text(player.name),
        ),
      ),
    );
  }
}
