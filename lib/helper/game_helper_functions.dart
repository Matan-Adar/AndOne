import 'package:intl/intl.dart';

class GameHelperFunctions {
  static String formatDate(String dateString, String dateFormat) {
    DateTime date = DateTime.parse(dateString); // Convert to DateTime
    return DateFormat(dateFormat).format(date); // Format to dd/MMM/yyyy
  }

  static String formatTime(String timeString) {
    DateTime time =
        DateTime.parse("2000-01-01 $timeString").add(Duration(hours: 2));
    return "${time.hour}:${time.minute.toString().padLeft(2, '0')}";
  }

  static Map<String, List<String>> manageGameResults(dynamic gameResults) {
    // Split the string based on team names
    List<String> parts = gameResults.split('<br><br>');
    String homeScores = parts[0].split(':<br>')[1].trim();
    String awayScores = parts[1].split(':<br>')[1].trim();

    // Convert the scores into lists
    List<String> homeQuarterScores = homeScores.split(' ');
    List<String> awayQuarterScores = awayScores.split(' ');

    Map<String, List<String>> list = {
      parts[0].split("Quarters:<br>")[0].trim(): homeQuarterScores,
      parts[1].split("Quarters:<br>")[0].trim(): awayQuarterScores,
    };

    return list;
  }

  static String checkTodayDateForUI(String date) {
    DateTime gameDate = DateTime.parse(date);
    DateTime today = DateTime.now();
    DateTime yesterday = today.subtract(Duration(days: 1));
    DateTime tomorrow = today.add(Duration(days: 1));

    if (gameDate.year == today.year &&
        gameDate.month == today.month &&
        gameDate.day == today.day) {
      return "Today";
    } else if (gameDate.year == yesterday.year &&
        gameDate.month == yesterday.month &&
        gameDate.day == yesterday.day) {
      return "Yesterday";
    } else if (gameDate.year == tomorrow.year &&
        gameDate.month == tomorrow.month &&
        gameDate.day == tomorrow.day) {
      return "Tomorrow";
    } else {
      return GameHelperFunctions.formatDate(date, "dd/MM/yyyy");
    }
  }
}
