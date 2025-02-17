class Team {
  final String id;
  final String name;
  final String badgeImg;
  final String stadium;

  Team({
    required this.id,
    required this.name,
    required this.stadium,
    required this.badgeImg,
  });

  // Convert JSON to Team object
  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: json['id'] ?? '', // Handle potential null values
      name: json['name'] ?? '',
      stadium: json['stadium'] ?? '',
      badgeImg: json['badgeImg'] ?? '',
    );
  }

  // Convert Team object to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'stadium': stadium,
      'badgeImg': badgeImg,
    };
  }
}
