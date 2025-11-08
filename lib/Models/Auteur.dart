class Auteur {
  late final String id;
  late final String id_user;
  late final String num_validation;



  Auteur(
      this.id,
      this.id_user,
      this.num_validation
      );

  Map<String, dynamic> toJson() {
    return {
      'user': id_user,
      'num_validation': num_validation
    };
  }

  Auteur.fromAuteur(Auteur autreAuteur){
    if (autreAuteur != null) {
      id = autreAuteur.id;
      id_user = autreAuteur.id_user;
      num_validation = autreAuteur.num_validation;
    } else {
      throw ("Auteur ne peut pas être null");
    }
  }

  Auteur.empty();

}