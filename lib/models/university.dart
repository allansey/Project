class University {
  final String id;
  final String name;
  final String location;
  final int ranking;
  final String description;

  University({
    required this.id,
    required this.name,
    required this.location,
    required this.ranking,
    required this.description,
  });

  factory University.fromJson(Map<String, dynamic> json) {
    return University(
      id: json['id'],
      name: json['name'],
      location: json['location'],
      ranking: json['ranking'],
      description: json['description'],
    );
  }
}
