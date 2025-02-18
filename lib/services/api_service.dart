import 'dart:convert';

import 'package:and_one/models/country.dart';
import 'package:and_one/models/league.dart';
import 'package:and_one/models/game.dart';
import 'package:and_one/models/player.dart';
import 'package:and_one/models/team.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class ApiService {
  static Future getAllCountries() async {
    try {
      var response = await http.get(Uri.parse(
          "https://www.thesportsdb.com//api/v1/json/3/all_countries.php"));

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        return List<Country>.from(
          data["countries"].map(
            (country) => Country(
              name: country["name_en"],
              img: country["flag_url_32"],
            ),
          ),
        );
      } else {
        return [];
      }
    } catch (e) {
      print(e);
    }
  }

  static Future getLeagues(String country,
      {String sportType = "Basketball"}) async {
    try {
      var response = await http.get(Uri.parse(
          "https://www.thesportsdb.com//api/v1/json/3/search_all_leagues.php?c=${country}&s=${sportType}"));

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        return List<League>.from(
          data["countries"].map(
            (league) => League(
              id: league["idLeague"],
              name: league["strLeague"],
              sportType: league["strSport"],
              badgeImg: league["strBadge"],
              country: league["strCountry"],
            ),
          ),
        );
      } else {
        return [];
      }
    } catch (e) {
      print(e);
    }
  }

  static Map<String, String> getTeamId = {
    "Atlanta Hawks": "1",
    "Boston Celtics": "2",
    "Brooklyn Nets": "3",
    "Charlotte Hornets": "4",
    "Chicago Bulls": "5",
    "Cleveland Cavaliers": "6",
    "Dallas Mavericks": "7",
    "Denver Nuggets": "8",
    "Detroit Pistons": "9",
    "Golden State Warriors": "10",
    "Houston Rockets": "11",
    "Indiana Pacers": "12",
    "Los Angeles Clippers": "13",
    "Los Angeles Lakers": "14",
    "Memphis Grizzlies": "15",
    "Miami Heat": "16",
    "Milwaukee Bucks": "17",
    "Minnesota Timberwolves": "18",
    "New Orleans Pelicans": "19",
    "New York Knicks": "20",
    "Oklahoma City Thunder": "21",
    "Orlando Magic": "22",
    "Philadelphia 76ers": "23",
    "Phoenix Suns": "24",
    "Portland Trail Blazers": "25",
    "Sacramento Kings": "26",
    "San Antonio Spurs": "27",
    "Toronto Raptors": "28",
    "Utah Jazz": "29",
    "Washington Wizards": "30",
  };

  static Future getTeamsDataFromApi(String leagueName) async {
    try {
      var response = await http.get(Uri.parse(
          "https://www.thesportsdb.com/api/v1/json/3/search_all_teams.php?l=${leagueName}"));

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        return List<Team>.from(
          data["teams"].map(
            (team) => Team(
              id: team["idTeam"],
              name: team["strTeam"],
              stadium: team["strStadium"],
              badgeImg: team["strBadge"],
            ),
          ),
        );
      } else {
        return [];
      }
    } catch (e) {
      print(e);
    }
  }

  static const String apiKey = "9035a11c-cbd2-434f-a574-cd296c82f279";

  static Future<List<Player>> getAllPlayersByTeam(String teamName) async {
    List<Player> allPlayers = [];
    String? nextCursor = "1";
    String? teamId = getTeamId[teamName];

    try {
      //while (nextCursor != null) {
      var url =
          "https://api.balldontlie.io/v1/players?team_ids[]=$teamId&cursor=$nextCursor&per_page=50";
      var response = await http.get(
        Uri.parse(url),
        headers: {
          "Authorization": apiKey,
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        var playerList = data["data"] as List;

        for (var player in playerList) {
          print(
              "Player name is: ${player["first_name"]} ${player["last_name"]}");
          var secondResponse = await http.get(Uri.parse(
              "https://www.thesportsdb.com/api/v1/json/3/searchplayers.php?p=${player["first_name"]} ${player["last_name"]}"));

          if (secondResponse.statusCode == 200) {
            var secondData = jsonDecode(secondResponse.body)["player"];
            print(secondData);
            if (secondData != null && secondData.isNotEmpty) {
              var playerInfo = secondData[0]; // First match from API

              allPlayers.add(Player(
                id: playerInfo["idPlayer"],
                name: playerInfo["strPlayer"],
                image: playerInfo["strCutout"] == ""
                    ? playerInfo["strstrThumb"]
                    : playerInfo["strCutout"],
                team: playerInfo["strTeam"],
                born: playerInfo["dateBorn"] ?? "",
                position: playerInfo["strPosition"] ?? "",
                height: player["strHeight"] ?? "",
                weight: player["strWeight"] ?? "",
              ));
            }
          }
        }

        // allPlayers.addAll(playerList.map((player) => Player(
        //       id: player["id"],
        //       name: "${player["first_name"]} ${player["last_name"]}",
        //     )));

        // Convert next_cursor to String safely
        //nextCursor = data["meta"]["next_cursor"]?.toString();
      } else {
        print("Error: ${response.statusCode}");
        //break;
      }
      //}
    } catch (e) {
      print("Error fetching players: $e");
    }

    return allPlayers;
  }

  static Future getLast5GamesByTeamDataFromApi(String teamId) async {
    try {
      var response = await http.get(Uri.parse(
          "https://www.thesportsdb.com/api/v1/json/3/eventslast.php?id=${teamId}"));

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        return List<Game>.from(
          data["results"].map(
            (game) => Game(
              eventId: game["idEvent"],
              gameEventName: game["strEvent"],
              homeTeamName: game["strHomeTeam"],
              awayTeamName: game["strAwayTeam"],
              gameDate: formatDate(game["dateEvent"]),
              gameTime: formatTime(game["strTime"]),
              homeScore: game["intHomeScore"],
              awayScore: game["intAwayScore"],
              quartersResults: manageGameResults(game["strResult"]),
              homeBadgeImg: game["strHomeTeamBadge"],
              awayBadgeImg: game["strAwayTeamBadge"],
              courtPlayed: game["strVenue"] ?? "",
              videoLink: game["strVideo"],
            ),
          ),
        );
      } else {
        return [];
      }
    } catch (e) {
      print(e);
    }
  }

  static String formatDate(String dateString) {
    DateTime date = DateTime.parse(dateString); // Convert to DateTime
    return DateFormat("dd/MM/yyyy").format(date); // Format to dd/MMM/yyyy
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
}
