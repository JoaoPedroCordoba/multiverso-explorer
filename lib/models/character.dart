class Character {
  const Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.image,
    this.type = '',
    this.gender = '',
  });

  final int id;
  final String name;
  final String status;
  final String species;
  final String image;
  final String type;
  final String gender;

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'] as int,
      name: json['name'] as String? ?? 'Desconhecido',
      status: json['status'] as String? ?? 'Unknown',
      species: json['species'] as String? ?? 'Unknown',
      image: json['image'] as String? ?? '',
      type: json['type'] as String? ?? '',
      gender: json['gender'] as String? ?? '',
    );
  }
}
