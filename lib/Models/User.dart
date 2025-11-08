class User {
  late final String id;
  late final String noms;
  late final String prenoms;
  late final String email;
  late final String tel;
  late final String password;
  late final DateTime birthDate;
  late final String adresse;



  User(
      this.id,
      this.noms,
      this.prenoms,
      this.email,
      this.tel,
      this.password,
      this.birthDate,
      this.adresse
      );

  Map<String, dynamic> toJson() {
    return {
      'noms': noms,
      'prenoms': prenoms,
      'email': email,
      'telephone': tel,
    };
  }

  User.fromUser(User autreUser){
    if (autreUser != null) {
      id = autreUser.id;
      noms = autreUser.noms;
      prenoms = autreUser.prenoms;
      email = autreUser.email;
      tel = autreUser.tel;
      password = autreUser.password;
      birthDate = autreUser.birthDate;
      adresse = autreUser.adresse;
    } else {
      throw ("User ne peut pas être null");
    }
  }


  User.empty();

}