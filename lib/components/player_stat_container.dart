import 'package:flutter/material.dart';

class PlayerStatContainer extends StatelessWidget {
  const PlayerStatContainer({
    super.key,
    required this.playerStats,
  });

  final Map<String, String> playerStats;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...playerStats.values.map(
          (stat) =>
              // points
              Text(
            stat,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }
}
