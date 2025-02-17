import 'package:flutter/material.dart';

class TeamColumn extends StatelessWidget {
  const TeamColumn({
    super.key,
    required this.teamImg,
    required this.teamName,
    this.imgHeight = 40,
  });

  final String teamImg;
  final String teamName;
  final double? imgHeight;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        //img
        Image.network(
          teamImg,
          height: imgHeight,
        ),

        SizedBox(
          height: 10,
        ),

        // team name
        Text(
          teamName,
          style: TextStyle(
            overflow: TextOverflow.ellipsis,
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
          maxLines: 2,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
