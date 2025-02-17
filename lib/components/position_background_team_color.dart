import 'package:and_one/helper/team_backgrounds_colors.dart';
import 'package:flutter/material.dart';

class PositionBackgroundTeamColor extends StatelessWidget {
  const PositionBackgroundTeamColor({
    super.key,
    required this.teamName,
    this.top,
    this.left,
    this.right,
    this.bottom,
    required this.containerHeight,
    required this.containerWidth,
  });

  final double? top;
  final double? right;
  final double? left;
  final double? bottom;
  final String teamName;
  final double containerHeight;
  final double containerWidth;

  @override
  Widget build(BuildContext context) {
    final Color teamColor =
        TeamBackgroundsColors.teamColors.containsKey(teamName)
            ? TeamBackgroundsColors.teamColors[teamName]!
            : Colors.white70; // Default color if not found

    return Positioned(
      top: top,
      left: left,
      right: right,
      bottom: bottom,
      child: Container(
        height: containerHeight,
        width: containerWidth,
        decoration: BoxDecoration(
          shape: BoxShape.circle, // Make it a perfect circle
          gradient: RadialGradient(
            colors: [
              teamColor.withOpacity(0.2),
              teamColor.withOpacity(0.0),
            ],
            stops: [0.0, 0.5], // Control the fading effect
            center: Alignment.center,
            radius: 1,
          ),
        ),
      ),
    );
  }
}
