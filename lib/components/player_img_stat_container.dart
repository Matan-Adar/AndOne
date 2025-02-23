import 'package:and_one/helper/players_helper_functions.dart';
import 'package:flutter/material.dart';

class PlayerImgStatContainer extends StatelessWidget {
  const PlayerImgStatContainer({
    super.key,
    required this.img,
    required this.name,
    required this.position,
  });

  final String img;
  final String name;
  final String position;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // img
        CircleAvatar(
          radius: 25, // Half of height/width
          backgroundColor: Colors.white, // White background
          child: ClipOval(
            child: Image.network(
              img,
              height: 50,
              width: 50,
              fit: BoxFit.cover,
            ),
          ),
        ),

        SizedBox(
          height: 5,
        ),

        // name
        Text(
          name,
          style: TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w300,
          ),
          textAlign: TextAlign.center,
        ),

        SizedBox(
          height: 5,
        ),

        // Position
        Text(
          PlayersHelperFunctions.shortPositionName(position),
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey,
            fontWeight: FontWeight.w400,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
