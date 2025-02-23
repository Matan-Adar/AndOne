import 'package:flutter/material.dart';

class TeamBackgroundsColors {
  static Map<String, Color?> teamColors = {
    "Atlanta Hawks": Colors.red.shade400,
    "Boston Celtics": Colors.green.shade300,
    "Brooklyn Nets": Colors.grey.shade800,
    "Charlotte Hornets": Colors.lightBlue.shade400,
    "Chicago Bulls": Colors.red.shade400,
    "Cleveland Cavaliers": Colors.red.shade400,
    "Dallas Mavericks": Colors.blue.shade400,
    "Denver Nuggets": Colors.yellow.shade400,
    "Detroit Pistons": Colors.red.shade400,
    "Golden State Warriors":
        Color.lerp(Colors.blue.shade400, Colors.yellow.shade400, 0.5),
    "Houston Rockets": Colors.red.shade400,
    "Indiana Pacers": Colors.yellow.shade400,
    "Los Angeles Clippers": Colors.white54,
    "Los Angeles Lakers": Colors.deepPurple.shade400,
    "Memphis Grizzlies": Colors.blue.shade400,
    "Miami Heat": Colors.grey.shade300,
    "Milwaukee Bucks": Colors.green.shade600,
    "Minnesota Timberwolves": Colors.blue.shade200,
    "New Orleans Pelicans": Colors.white54,
    "New York Knicks": Colors.orange.shade300,
    "Oklahoma City Thunder": Colors.blue.shade600,
    "Orlando Magic": Colors.blue.shade600,
    "Philadelphia 76ers": Color.lerp(Colors.blue.shade400, Colors.white54, 0.5),
    "Phoenix Suns": Colors.deepPurple.shade600,
    "Portland Trail Blazers":
        Color.lerp(Colors.red.shade400, Colors.black87, 0.5),
    "Sacramento Kings": Colors.deepPurple.shade400,
    "San Antonio Spurs": Colors.white70,
    "Toronto Raptors": Colors.red.shade400,
    "Utah Jazz": Colors.blue.shade900,
    "Washington Wizards": Colors.blue.shade800,
  };

  static Color colorFromHex(String hexColor) {
    hexColor = hexColor.replaceFirst('#', ''); // Remove the '#' if present
    return Color(
        int.parse('0xFF$hexColor')); // Add opacity (FF for full opacity)
  }
}
