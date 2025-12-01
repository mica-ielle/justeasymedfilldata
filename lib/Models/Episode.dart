class Episode {
  late final String id;
  late final String id_serie;
  late final String titre;
  late final String description;
  late final String image;
  late final String audio_path;
  late final DateTime date_creation;
  late final int nb_vues;
  late final bool isDownloaded;
  late final bool isFree;

  Episode({
    required this.id,
    required this.id_serie,
    required this.titre,
    required this.description,
    required this.image,
    required this.audio_path,
    required this.date_creation,
    required this.nb_vues,
    required this.isDownloaded,
    required this.isFree,
  });

  Episode.fromSerie(Episode autreEpisode) {
    if (autreEpisode != null) {
      id = autreEpisode.id;
      id_serie = autreEpisode.id_serie;
      titre = autreEpisode.titre;
      description = autreEpisode.description;
      image = autreEpisode.image;
      audio_path = autreEpisode.audio_path;
      date_creation = autreEpisode.date_creation;
      nb_vues = autreEpisode.nb_vues;
      isDownloaded = autreEpisode.isDownloaded;
      isFree = autreEpisode.isFree;
    } else {
      throw ("Episode ne peut pas être null");
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'titre': titre,
      'description': description,
      'image': image,
      'audio_path': audio_path,
      'date_creation': date_creation.toIso8601String(),
      'nb_vues': nb_vues,
      'isDownloaded': isDownloaded,
      'isFree': isFree,
    };
  }

  Episode.fromJson(Map<String, dynamic> map) {
    id = map['id'] ?? '';
    id_serie = map['id_serie'] ?? '';
    titre = map['titre'] ?? 'Titre inconnu';
    description = map['description'] ?? 'Description vide';
    image = map['image'] ?? 'assets/default_image.png';
    audio_path = map['audio_path'] ?? '';
    date_creation = DateTime.tryParse(map['date_creation'] ?? '') ?? DateTime.now();
    nb_vues = map['nb_vues'] ?? 0;
    isDownloaded = map['isDownloaded'] == 1 || map['isDownloaded'] == true;
    isFree = map['isFree'] == 1 || map['isFree'] == true;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'id_serie': id_serie,
      'titre': titre,
      'description': description,
      'image': image,
      'audio_path': audio_path,
      'date_creation': date_creation.toIso8601String(),
      'nb_vues': nb_vues,
      'isDownloaded': isDownloaded ? 1 : 0,
      'isFree': isFree ? 1 : 0,
    };
  }

  factory Episode.fromMap(Map<String, dynamic> map) {
    final rawDate = map['date_creation'];
    DateTime parsedDate;

    if (rawDate is String) {
      parsedDate = DateTime.tryParse(rawDate) ?? DateTime.now();
    } else if (rawDate is DateTime) {
      parsedDate = rawDate;
    } else {
      parsedDate = DateTime.now();
    }

    return Episode(
      id: map['id'] ?? '',
      id_serie: map['id_serie'] ?? '',
      titre: map['titre'] ?? '',
      description: map['description'] ?? '',
      image: map['image'] ?? '',
      audio_path: map['audio_path'] ?? '',
      date_creation: parsedDate,
      nb_vues: map['nb_vues'] ?? 0,
      isDownloaded: map['isDownloaded'] == 1 || map['isDownloaded'] == true,
      isFree: map['isFree'] == 1 || map['isFree'] == true,
    );
  }

  Episode copyWith({
    String? id,
    String? id_serie,
    String? titre,
    String? description,
    String? image,
    String? audio_path,
    DateTime? date_creation,
    int? nb_vues,
    bool? isDownloaded,
    bool? isFree,
  }) {
    return Episode(
      id: id ?? this.id,
      id_serie: id_serie ?? this.id_serie,
      titre: titre ?? this.titre,
      description: description ?? this.description,
      image: image ?? this.image,
      audio_path: audio_path ?? this.audio_path,
      date_creation: date_creation ?? this.date_creation,
      nb_vues: nb_vues ?? this.nb_vues,
      isDownloaded: isDownloaded ?? this.isDownloaded,
      isFree: isFree ?? this.isFree,
    );
  }

  Episode.empty() {
    id = '';
    id_serie = '';
    titre = 'Titre inconnu';
    description = 'Description vide';
    image = 'assets/Fallow_me.jpeg';
    audio_path = '';
    date_creation = DateTime.now();
    nb_vues = 0;
    isDownloaded = false;
    isFree = true;
  }
}