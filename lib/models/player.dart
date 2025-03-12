class Player {
  final String? id;
  final String name;
  final String team;
  final dynamic image;
  final dynamic born;
  final String position;
  final String jerseyNumber;
  final String height;
  final String weight;
  final Map<String, String>? stats;

  Player({
    required this.id,
    required this.name,
    required this.team,
    required this.image,
    required this.born,
    required this.position,
    required this.jerseyNumber,
    required this.height,
    required this.weight,
    this.stats,
  });
}
