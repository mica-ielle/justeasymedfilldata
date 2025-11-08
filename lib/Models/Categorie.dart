

class Categorie {
  late final String id;
  late final String nom;
  late final String image;


  Categorie(
      this.id,
      this.nom,
      this.image
      );


  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'image':image
    };
  }

  Categorie.fromCategorie(Categorie autreCategorie) {
    if (autreCategorie != null) {
      id = autreCategorie.id;
      nom = autreCategorie.nom;
      image = autreCategorie.image;

    } else {
      throw ("Categorie ne peut pas être null");
    }
  }

  Categorie.empty();


}