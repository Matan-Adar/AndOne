class Team {
  final String id;
  final String name;
  final String badgeImg;
  final String stadium;
  final String country;
  final String? color1;
  final String? color2;
  final String? color3;

  Team({
    required this.id,
    required this.name,
    required this.stadium,
    required this.badgeImg,
    required this.country,
    this.color1,
    this.color2,
    this.color3,
  });

  // Convert JSON to Team object
  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: json['id'] ?? '', // Handle potential null values
      name: json['name'] ?? '',
      stadium: json['stadium'] ?? '',
      badgeImg: json['badgeImg'] ?? '',
      country: json['country'] ?? '',
      color1: json['color1'] ?? '',
      color2: json['color2'] ?? '',
      color3: json['color3'] ?? '',
    );
  }

  // Convert Team object to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'stadium': stadium,
      'badgeImg': badgeImg,
      'country': country,
      'color1': color1,
      'color2': color2,
      'color3': color3,
    };
  }
}
