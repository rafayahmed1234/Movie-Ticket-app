class Movie {
  final String id;
  final String title;
  final String duration;
  final String rating;
  final String votes;
  final String description;
  final String posterImage;
  final String detailImage;
  final List<String> genres;
  final List<Cast> cast;

  Movie({
    required this.id,
    required this.title,
    required this.duration,
    required this.rating,
    required this.votes,
    required this.description,
    required this.posterImage,
    required this.detailImage,
    required this.genres,
    required this.cast,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'duration': duration,
      'rating': rating,
      'votes': votes,
      'description': description,
      'posterImage': posterImage,
      'detailImage': detailImage,
      'genres': genres,
      'cast': cast.map((c) => c.toJson()).toList(),
    };
  }

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? json['title'], // Fallback to title if id missing
      title: json['title'],
      duration: json['duration'],
      rating: json['rating'],
      votes: json['votes'],
      description: json['description'],
      posterImage: json['posterImage'],
      detailImage: json['detailImage'],
      genres: List<String>.from(json['genres']),
      cast: (json['cast'] as List).map((c) => Cast.fromJson(c)).toList(),
    );
  }
}

class Cast {
  final String name;
  final String character;
  final String image;

  Cast({
    required this.name,
    required this.character,
    required this.image,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'character': character,
      'image': image,
    };
  }

  factory Cast.fromJson(Map<String, dynamic> json) {
    return Cast(
      name: json['name'],
      character: json['character'],
      image: json['image'],
    );
  }
}
