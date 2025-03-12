import 'dart:convert';
import 'dart:io';

import 'package:and_one/helper/game_helper_functions.dart';
import 'package:and_one/models/country.dart';
import 'package:and_one/models/league.dart';
import 'package:and_one/models/game.dart';
import 'package:and_one/models/player.dart';
import 'package:and_one/models/team.dart';
import 'package:and_one/models/custom_video.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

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

  static Future getTeamsByLeagueFromApi(String leagueName) async {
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
              country: team["strCountry"],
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

  static Future getTeamDetailsFromApi(String teamName) async {
    try {
      var response = await http.get(Uri.parse(
          "https://www.thesportsdb.com/api/v1/json/3/searchteams.php?t=$teamName"));
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body)["teams"][0];

        return Team(
          id: data["idTeam"],
          name: data["strTeam"],
          stadium: data["strStadium"],
          badgeImg: data["strBadge"],
          country: data["strCountry"],
          color1: data["strColour1"] ?? "",
          color2: data["strColour2"] ?? "",
          color3: data["strColour3"] ?? "",
        );
      } else {
        return [];
      }
    } catch (e) {
      print(e);
    }
  }

  // static const String apiKey = "9035a11c-cbd2-434f-a574-cd296c82f279";

  // static Future<List<Player>> getAllPlayersByTeam(String teamName) async {
  //   List<Player> allPlayers = [];
  //   String? nextCursor = "1";
  //   String? teamId = getTeamId[teamName];

  //   try {
  //     //while (nextCursor != null) {
  //     var url =
  //         "https://api.balldontlie.io/v1/players?team_ids[]=$teamId&cursor=$nextCursor&per_page=50";
  //     var response = await http.get(
  //       Uri.parse(url),
  //       headers: {
  //         "Authorization": apiKey,
  //         "Accept": "application/json",
  //       },
  //     );

  //     if (response.statusCode == 200) {
  //       var data = jsonDecode(response.body);
  //       var playerList = data["data"] as List;

  //       for (var player in playerList) {
  //         print(
  //             "Player name is: ${player["first_name"]} ${player["last_name"]}");
  //         var secondResponse = await http.get(Uri.parse(
  //             "https://www.thesportsdb.com/api/v1/json/3/searchplayers.php?p=${player["first_name"]} ${player["last_name"]}"));

  //         if (secondResponse.statusCode == 200) {
  //           var secondData = jsonDecode(secondResponse.body)["player"];
  //           print(secondData);
  //           if (secondData != null && secondData.isNotEmpty) {
  //             var playerInfo = secondData[0]; // First match from API

  //             allPlayers.add(Player(
  //               id: playerInfo["idPlayer"],
  //               name: playerInfo["strPlayer"],
  //               image: playerInfo["strCutout"] == ""
  //                   ? playerInfo["strstrThumb"]
  //                   : playerInfo["strCutout"],
  //               team: playerInfo["strTeam"],
  //               born: playerInfo["dateBorn"] ?? "",
  //               position: playerInfo["strPosition"] ?? "",
  //               jerseyNumber: playerInfo["strNumber"] ?? "",
  //               height: player["strHeight"] ?? "",
  //               weight: player["strWeight"] ?? "",
  //             ));
  //           }
  //         }
  //       }

  //       // allPlayers.addAll(playerList.map((player) => Player(
  //       //       id: player["id"],
  //       //       name: "${player["first_name"]} ${player["last_name"]}",
  //       //     )));

  //       // Convert next_cursor to String safely
  //       //nextCursor = data["meta"]["next_cursor"]?.toString();
  //     } else {
  //       print("Error: ${response.statusCode}");
  //       //break;
  //     }
  //     //}
  //   } catch (e) {
  //     print("Error fetching players: $e");
  //   }

  //   return allPlayers;
  // }

  static Future<List<Player>> getAllPlayersByTeamTest(String teamName) async {
    List<Player> allPlayers = [];

    try {
      var url =
          "https://serpapi.com/search.json?engine=google&q=$teamName+roster&device=desktop&api_key=35d8d1d42e1a41edf1d95c41a294ecb647c52f1f7757d46231ba9062be7ad737";

      var response = await http.get(
        Uri.parse(url),
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        var playerList = data["knowledge_graph"]["players"] as List;

        for (var player in playerList) {
          print("Player name is: ${player["name"]}");
          var secondResponse = await http.get(Uri.parse(
              "https://www.thesportsdb.com/api/v1/json/3/searchplayers.php?p=${player["name"]}"));

          if (secondResponse.statusCode == 200) {
            var secondData = jsonDecode(secondResponse.body)["player"];

            print(secondData);

            if (secondData != null && secondData.isNotEmpty) {
              var playerInfo;
              if (secondData.length > 1) {
                playerInfo = secondData.firstWhere(
                  (p) =>
                      (p["strTeam"] as String?)?.toLowerCase() ==
                      teamName.toLowerCase(),
                  orElse: () => null,
                );
              } else {
                playerInfo = secondData[0];
              }

              allPlayers.add(Player(
                id: playerInfo["idPlayer"],
                name: playerInfo["strPlayer"],
                image: playerInfo["strCutout"] == ""
                    ? playerInfo["strstrThumb"]
                    : playerInfo["strCutout"],
                team: playerInfo["strTeam"],
                born: playerInfo["dateBorn"] ?? "",
                position: playerInfo["strPosition"] ?? "",
                jerseyNumber: playerInfo["strNumber"] ?? "",
                height: player["strHeight"] ?? "",
                weight: player["strWeight"] ?? "",
              ));
            } else {
              // sportBD dont have the player data => secondData is null
              //allPlayers.add(Player(id: id, name: name, team: team, image: image, born: born, position: position, jerseyNumber: jerseyNumber, height: height, weight: weight))
            }
          }
        }
      } else {
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching players: $e");
    }

    return allPlayers;
  }

  static Future getPlayerData(String playerName) async {
    try {
      var response = await http.get(Uri.parse(
          "https://www.thesportsdb.com/api/v1/json/3/searchplayers.php?p=$playerName"));

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body)["player"];

        if (data != null && data.isNotEmpty) {
          var matchingPlayers = data
              .where(
                (p) =>
                    (p["strSport"] as String?)?.toLowerCase() == "basketball",
              )
              .toList();

          var playerInfo = matchingPlayers.isNotEmpty
              ? matchingPlayers.first
              : data[0]; // Default to first if no basketball match

          return Player(
            id: playerInfo["idPlayer"],
            name: playerInfo["strPlayer"],
            image: playerInfo["strCutout"] == ""
                ? playerInfo["strstrThumb"]
                : playerInfo["strCutout"],
            team: playerInfo["strTeam"],
            born: playerInfo["dateBorn"] ?? "",
            position: playerInfo["strPosition"] ?? "",
            jerseyNumber: playerInfo["strNumber"] ?? "",
            height: playerInfo["strHeight"] ?? "",
            weight: playerInfo["strWeight"] ?? "",
          );
        }
      } else {
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching players: $e");
    }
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
              leagueName: game["strLeague"],
              leagueImg: game["strLeagueBadge"],
              gameDate: game["dateEvent"],
              gameTime: GameHelperFunctions.formatTime(game["strTime"]),
              homeScore: game["intHomeScore"],
              awayScore: game["intAwayScore"],
              quartersResults:
                  GameHelperFunctions.manageGameResults(game["strResult"]),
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

  static Future<List<CustomVideo>> getVideosOrShorts(
      String searchName, String videoType) async {
    try {
      var url = Uri.parse(
          "https://serpapi.com/search.json?engine=google_videos&q=$searchName+${videoType}&num=50&device=desktop&api_key=35d8d1d42e1a41edf1d95c41a294ecb647c52f1f7757d46231ba9062be7ad737");

      var response = await http.get(url);

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        var shortVideos = data["video_results"] as List;

        // Filter out videos that don't contain "www.youtube.com" and then map
        var filteredVideos = shortVideos.where((video) {
          return video["displayed_link"].contains("www.youtube.com › watch") ||
              video["displayed_link"].contains("www.youtube.com › shorts");
        }).toList(); // Convert the filtered iterable to a list

        return List<CustomVideo>.from(
          filteredVideos.map((video) {
            return CustomVideo(
              title: video["title"],
              videoUrl: video["link"],
            );
          }),
        );
      } else {
        print("Error: ${response.statusCode} - ${response.body}");
        return [];
      }
    } catch (e) {
      print("Exception: $e");
      return [];
    }
  }
}
