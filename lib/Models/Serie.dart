
import 'Episode.dart';

class Serie {
  late final String id;
  late final String titre;
  late final String id_categorie;
  late final String description;
  late final String image;
  late final DateTime date_creation;
  late final List<Episode> episodes;
  late final String id_auteur;


  Serie(
      this.id,
      this.titre,
      this.id_categorie,
      this.description,
      this.image,
      this.date_creation,
      this.id_auteur, {
        List<Episode>? episodes,
      }) : episodes = episodes ?? [];


  Map<String, dynamic> toJson() {
    return {
      'titre': titre,
      'id_categorie':id_categorie,
      'description': description,
      'image': image,
      'date_creation':date_creation.toIso8601String(),
      'episodes': episodes.map((e) => e.toJson()).toList(),
      'auteur': id_auteur,
    };
  }

  Serie.empty();

}