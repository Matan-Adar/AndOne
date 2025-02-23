import 'package:and_one/models/player.dart';

class PlayersHelperFunctions {
  static List<Player> players = [
    Player(
      id: "34153733",
      name: "LeBron James",
      team: "Los Angeles Lakers",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/tx6wea1702374040.png",
      born: "1984-12-30",
      position: "Small Forward",
      jerseyNumber: "23",
      height: "6 ft 9 in (2.06 m)",
      weight: "250 lb (113 kg)",
      stats: {
        "PTS": "27.5",
        "AST": "8.6",
        "REB": "6.9",
        "STL": "0.8",
        "BLK": "1.2",
      },
    ),
    Player(
      id: "34229818",
      name: "Roman Sorkin",
      team: "Maccabi Tel Aviv BC",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/6d0rea1737278264.png",
      born: "1996-08-11",
      position: "Power Foward",
      jerseyNumber: "9",
      height: "2.08 m (6 ft 10 in)",
      weight: "104 kg (229 lb)",
      stats: {
        "PTS": "20.2",
        "AST": "4.1",
        "REB": "8.0",
        "STL": "0.5",
        "BLK": "1.5",
      },
    ),
  ];

  static String shortPositionName(String position) {
    if (position == "Center") {
      return "C";
    } else {
      String firstLetter = position.split(" ").first[0];
      String secondLetter = position.split(" ").last[0];
      return firstLetter + secondLetter;
    }
  }

  static List<Player> SpursRoster = [
    Player(
      id: "34160610",
      name: "Harrison Barnes",
      team: "San Antonio Spurs",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/9qs5l61728371157.png",
      born: "1992-05-30",
      position: "Small Forward",
      jerseyNumber: "40",
      height: "6 ft 8 in (2.03 m)",
      weight: "225 lb (102 kg)",
    ),
    Player(
      id: "34196108",
      name: "Charles Bassey",
      team: "San Antonio Spurs",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/5xlp111697882334.png",
      born: "2000-10-28",
      position: "Power Forward",
      jerseyNumber: "28",
      height: "6 ft 11 in (2.11 m)",
      weight: "235 lb (107 kg)",
    ),
    Player(
      id: "34168040",
      name: "Keldon Johnson",
      team: "San Antonio Spurs",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/0i4imp1697881121.png",
      born: "1999-11-11",
      position: "Small Forward",
      jerseyNumber: "0",
      height: "6 ft 5 in (1.96 m)",
      weight: "220 lb (100 kg)",
    ),
    Player(
      id: "34219796",
      name: "Victor Wembanyama",
      team: "San Antonio Spurs",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/w2v6wc1731232831.png",
      born: "2004-01-04",
      position: "Forward\/Center",
      jerseyNumber: "1",
      height: "7 ft 4 in (2.24 m)",
      weight: "210 lb (95 kg)",
    ),
    Player(
      id: "34153744",
      name: "Chris Paul",
      team: "San Antonio Spurs",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/37k62e1728587177.png",
      born: "1985-05-06",
      position: "Point Guard",
      jerseyNumber: "3",
      height: "6 ft 0 in (1.83 m)",
      weight: "175 lb (79 kg)",
    ),
    Player(
      id: "34160610",
      name: "Harrison Barnes",
      team: "San Antonio Spurs",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/9qs5l61728371157.png",
      born: "1992-05-30",
      position: "Small Forward",
      jerseyNumber: "40",
      height: "6 ft 8 in (2.03 m)",
      weight: "225 lb (102 kg)",
    ),
    Player(
      id: "34165852",
      name: "De'Aaron Fox",
      team: "San Antonio Spurs",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/986d0w1702380788.png",
      born: "1997-12-20",
      position: "Point Guard",
      jerseyNumber: "4",
      height: "6 ft 3 in (1.91 m)",
      weight: "185 lb (84 kg)",
    ),
    Player(
      id: "34253243",
      name: "Stephon Castle",
      team: "San Antonio Spurs",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/ehbz4b1731155989.png",
      born: "2004-11-01",
      position: "Point Guard",
      jerseyNumber: "5",
      height: "6 ft 6 in (1.98 m)",
      weight: "215 lb (98 kg)",
    ),
    Player(
      id: "34194100",
      name: "David Duke Jr.",
      team: "San Antonio Spurs",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/rm0sz91709752101.png",
      born: "1999-10-13",
      position: "Point Guard",
      jerseyNumber: "7",
      height: "6 ft 5 in (1.96 m)",
      weight: "205 lb (93 kg)",
    ),
    Player(
      id: "34222373",
      name: "Jeremy Sochan",
      team: "San Antonio Spurs",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/pwdqx01697884463.png",
      born: "2003-05-20",
      position: "Power Forward",
      jerseyNumber: "10",
      height: "6 ft 8 in (2.03 m)",
      weight: "230 lb (104 kg)",
    ),
    Player(
      id: "34196142",
      name: "Jordan McLaughlin",
      team: "San Antonio Spurs",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/r0lj701728133642.png",
      born: "1996-04-09",
      position: "Point Guard",
      jerseyNumber: "11",
      height: "5 ft 11 in (1.8 m)",
      weight: "185 lb (84 kg)",
    ),
    Player(
      id: "34222374",
      name: "Blake Wesley",
      team: "San Antonio Spurs",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/5il1qe1697884934.png",
      born: "2003-03-16",
      position: "Point Guard",
      jerseyNumber: "14",
      height: "6 ft 3 in (1.91 m)",
      weight: "185 lb (84 kg)",
    ),
    Player(
      id: "34222375",
      name: "Malaki Branham",
      team: "San Antonio Spurs",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/uvsm3q1697882774.png",
      born: "2003-05-12",
      position: "Shooting Guard",
      jerseyNumber: "22",
      height: "6 ft 4 in (1.93 m)",
      weight: "180 lb (82 kg)",
    ),
    Player(
      id: "34196231",
      name: "Devin Vassell",
      team: "San Antonio Spurs",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/ox0szq1697884722.png",
      born: "2000-08-23",
      position: "Small Forward",
      jerseyNumber: "24",
      height: "6 ft 5 in (1.96 m)",
      weight: "200 lb (91 kg)",
    ),
    Player(
      id: "34222377",
      name: "Julian Champagnie",
      team: "San Antonio Spurs",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/t9pnn41731232931.png",
      born: "2001-06-29",
      position: "Small Forward",
      jerseyNumber: "30",
      height: "6 ft 8 in (2.03 m)",
      weight: "218 lb (99 kg)",
    ),
    Player(
      id: "34196162",
      name: "Sandro Mamukelashvili",
      team: "San Antonio Spurs",
      image:
          "https:\/\/www.thesportsdb.com\/images\/media\/player\/cutout\/3djga11697883886.png",
      born: "1999-05-23",
      position: "Power Forward",
      jerseyNumber: "54",
      height: "6 ft 9 in (2.06 m)",
      weight: "240 lb (109 kg)",
    ),
  ];
}
