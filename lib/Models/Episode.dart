

class Episode {
  late final String id;
  late final String id_serie;
  late final String titre;
  late final String description;
  late final String image;
  late final String audio_path;
  late final DateTime date_ajout;
  late final int nb_vues;
  late final bool isDownloaded;


  Episode({
    required this.id,
    required this.id_serie,
    required this.titre,
    required this.description,
    required this.image,
    required this.audio_path,
    required this.date_ajout,
    required this.nb_vues,
    required this.isDownloaded
      });

  Episode.fromSerie(Episode autreEpisode) {
    if (autreEpisode != null) {
      id = autreEpisode.id;
      id_serie = autreEpisode.id_serie;
      titre = autreEpisode.titre;
      description = autreEpisode.description;
      image = autreEpisode.image;
      audio_path = autreEpisode.audio_path;
      date_ajout = autreEpisode.date_ajout;
      nb_vues = autreEpisode.nb_vues;
      isDownloaded = autreEpisode.isDownloaded;

    } else {
      throw ("Episode ne peut pas être null");
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'titre':titre,
      'description':description,
      'image':image,
      'audio_path':audio_path,
      'date_ajout':date_ajout,
      'nb_vues':nb_vues,
      'isDownloaded':isDownloaded
    };
  }

  Episode.fromJson(Map<String, dynamic> map) {
    id = map['id'] ?? '';
    id_serie = map['id_serie'] ?? '';
    titre = map['titre'] ?? 'Titre inconnu';
    description = map['description'] ?? 'Description vide';
    image = map['image'] ?? 'assets/default_image.png';
    audio_path = map['audio_path'] ?? '';
    date_ajout = DateTime.tryParse(map['date_ajout'] ?? '') ?? DateTime.now();
    nb_vues = map['nb_vues'] ?? 0;
    isDownloaded = map['isDownloaded'] == 1 || map['isDownloaded'] == true;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'id_serie': id_serie,
      'titre': titre,
      'description': description,
      'image': image,
      'audio_path': audio_path,
      'date_ajout': date_ajout.toIso8601String(),
      'nb_vues': nb_vues,
      'isDownloaded':isDownloaded ? 1 : 0
    };
  }



  Episode.empty() {
    id = '';
    id_serie = '';
    titre = 'Titre inconnu';
    description = 'Description vide';
    image = 'assets/Fallow_me.jpeg';
    audio_path = '';
    date_ajout = DateTime.now();
    nb_vues = 0;
    isDownloaded = false;
  }

}