class Player {
  final int id;
  final String name;
  final String position;
  final int rating;
  final String club;
  final String nation;
  final String imageUrl;

  const Player({
    required this.id,
    required this.name,
    required this.position,
    required this.rating,
    required this.club,
    required this.nation,
    required this.imageUrl,
  });
  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      id: json['id'] as int,
      name: json['name'] as String,
      position: json['position'] as String,
      rating: json['rating'] as int,
      club: json['club'] as String,
      nation: json['nation'] as String,
      imageUrl: json['imageUrl'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'position': position,
      'rating': rating,
      'club': club,
      'nation': nation,
      'imageUrl': imageUrl,
    };
  }
}



