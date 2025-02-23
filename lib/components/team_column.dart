import 'package:and_one/pages/team_details_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TeamColumn extends StatelessWidget {
  const TeamColumn({
    super.key,
    required this.teamImg,
    required this.teamName,
    this.imgHeight = 40,
    required this.isGamePage,
  });

  final String teamImg;
  final String teamName;
  final double? imgHeight;
  final bool isGamePage;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isGamePage
          ? () {
              Get.to(() => TeamDetailsPage(teamName: teamName));
            }
          : () {},
      child: Column(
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
      ),
    );
  }
}
