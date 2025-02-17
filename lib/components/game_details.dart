import 'package:flutter/material.dart';

class GameDetails extends StatelessWidget {
  const GameDetails({
    super.key,
    required this.date,
    required this.time,
    required this.homeScore,
    required this.awayScore,
    required this.courtPlayed,
  });

  final String date;
  final String time;
  final String homeScore;
  final String awayScore;
  final String courtPlayed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        //date and time
        Text(
          date,
          style: TextStyle(
            color: Colors.grey,
          ),
        ),
        Text(
          time,
          style: TextStyle(
            color: Colors.grey,
          ),
        ),

        // score
        Text(
          "$homeScore - $awayScore",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        // location
        Text(
          courtPlayed,
          style: TextStyle(
            color: Colors.grey,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
