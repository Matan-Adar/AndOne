class Game {
  final String eventId;
  final String gameEventName;
  final String homeTeamName;
  final String awayTeamName;
  final String leagueName;
  final String leagueImg;
  final String gameDate;
  final String gameTime;
  final String homeScore;
  final String awayScore;
  final Map<String, List<String>> quartersResults;
  final String homeBadgeImg;
  final String awayBadgeImg;
  final String courtPlayed;
  final dynamic videoLink;

  Game({
    required this.eventId,
    required this.gameEventName,
    required this.homeTeamName,
    required this.awayTeamName,
    required this.leagueName,
    required this.leagueImg,
    required this.gameDate,
    required this.gameTime,
    required this.homeScore,
    required this.awayScore,
    required this.quartersResults,
    required this.homeBadgeImg,
    required this.awayBadgeImg,
    required this.courtPlayed,
    required this.videoLink,
  });
}
