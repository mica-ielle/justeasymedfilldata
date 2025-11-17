import 'Episode.dart';

class Serie {
  late final String id;
  late final String titre;
  late final String id_categorie;
  late final String description;
  late final String image;
  late final DateTime date_creation;
  final List<Episode> episodes = [];
  late final String id_auteur;

  Serie({
    required this.id,
    required this.titre,
    required this.id_categorie,
    required this.description,
    required this.image,
    required this.date_creation,
    required this.id_auteur,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titre': titre,
      'id_categorie': id_categorie,
      'description': description,
      'image': image,
      'date_creation': date_creation.toIso8601String(),
      'id_auteur': id_auteur,
    };
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titre': titre,
      'id_categorie': id_categorie,
      'description': description,
      'image': image,
      'date_creation': date_creation.toIso8601String(),
      'id_auteur': id_auteur,
    };
  }

  factory Serie.fromMap(Map<String, dynamic> map) {

    return Serie(
      id: map['id'] ?? '',
      titre: map['titre'] ?? '',
      id_categorie: map['id_categorie'] ?? '',
      description: map['description'] ?? '',
      image: map['image'] ?? '',
      date_creation: DateTime.tryParse(map['date_creation'] ?? '') ?? DateTime.now(),
      id_auteur: map['id_auteur'] ?? '',
    );
  }

  factory Serie.fromJson(Map<String, dynamic> json) {

    return Serie(
      id: json['id'] ?? '',
      titre: json['titre'] ?? '',
      id_categorie: json['id_categorie'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      date_creation: DateTime.tryParse(json['date_creation'] ?? '') ?? DateTime.now(),
      id_auteur: json['id_auteur'] ?? '',
    );
  }
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Serie &&
              runtimeType == other.runtimeType &&
              id == other.id;

  @override
  int get hashCode => id.hashCode;


  Serie copyWith({
    String? id,
    String? titre,
    String? id_categorie,
    String? description,
    String? image,
    DateTime? date_creation,
    String? id_auteur,
  }) {
    return Serie(
      id: id ?? this.id,
      titre: titre ?? this.titre,
      id_categorie: id_categorie ?? this.id_categorie,
      description: description ?? this.description,
      image: image ?? this.image,
      date_creation: date_creation ?? this.date_creation,
      id_auteur: id_auteur ?? this.id_auteur,
    );
  }





  Serie.empty() {
    id = '';
    titre = '';
    id_categorie = '';
    description = '';
    image = '';
    date_creation = DateTime.now();
    id_auteur = '';
  }
}