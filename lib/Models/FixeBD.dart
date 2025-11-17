
import 'dart:core';

import 'Auteur.dart';
import 'Episode.dart';
import 'Serie.dart';
import 'User.dart';



//Users
List<User> list_users = [
  User("01", "nono", "loic", "nolo@gmail.com", "675505025", "password",DateTime(2002, 10, 10, 17, 30), "adresse"),
  User("02", "nana", "loic", "nalo@gmail.com", "675505085", "password",DateTime(2005, 10, 10, 19, 30), "adresse"),
  User("03", "MAMA", "Tom", "mato@gmail.com", "675505065", "password",DateTime(1999, 10, 10, 11, 30), "adresse")
];

//auteurs
List<Auteur> list_auteurs = [
  Auteur("01", "03", "000000000041"),
  Auteur("02", "01", "000000000042")
];

//Series
List<Serie> list_series = [
  Serie(id:"01", titre: "Gyneco 1", id_categorie: "01", description: "cours 1 de gyneco", image: "https://i.pinimg.com/1200x/32/b5/a9/32b5a94c9b518f624dad03609198fb12.jpg", date_creation: DateTime(2025, 8, 2, 17, 30), id_auteur: "02"),
  Serie(id: "02", titre: "Obste 1", id_categorie: "02", description: "cours 1 de gyneco", image: "https://i.pinimg.com/736x/7c/5c/20/7c5c201e1fe2812b64c3d8273e648b77.jpg", date_creation: DateTime(2025, 8, 12, 17, 30), id_auteur: "01"),
  Serie(id: "03", titre: "Gyneco 2", id_categorie: "01", description: "cours 2 de gyneco", image: "https://i.pinimg.com/736x/83/53/95/8353958cc34b511bfd3eb5a5648dcb52.jpg", date_creation: DateTime(2025, 9, 2, 17, 30), id_auteur: "02")
];

//Episodes
List<Episode> list_episodes = [
  Episode(id: "01", id_serie: "01", titre: "les bases", description: "les bases de la gyneco", image: "https://i.pinimg.com/736x/77/fd/60/77fd606d09fc3e4dc994743ad007c46a.jpg", audio_path: "https://cdn.uppbeat.io/audio-files/9a1ec55ef4d3c5f9ce287801bb720157/a72a976f152469e03d57c14ebe5b328b/ae88201e2cffdf1caa2b1f1c7a1ebb24/STREAMcartukulele-happy-cartoon-ending-danijel-zambo-1-00-08.mp3", date_creation: DateTime(2025, 8, 2, 18, 30), nb_vues: 101, isDownloaded: true),
  Episode(id: "02", id_serie: "01", titre: "introduction", description: "introduction à la gyneco", image: "https://i.pinimg.com/1200x/fd/9a/20/fd9a2083fc0d7b8b2ce960bd48fa5037.jpg", audio_path: "https://cdn.uppbeat.io/audio-files/63fdffb02a4e0d1d7ab0b67b947853c6/89d7a1536be3f008ecbfc3750d781524/3a68df36432fea789e6fc94ada4e11ae/STREAMING-trumpet-fanfare-cute-locran-1-00-01.mp3", date_creation: DateTime(2025, 8, 5, 18, 30), nb_vues: 5, isDownloaded: true),
  Episode(id: "03", id_serie: "02", titre: "les bases", description: "les bases de l'obste", image: "https://i.pinimg.com/736x/66/46/d0/6646d0484232ecf0c9566036a8ae528b.jpg", audio_path: "https://cdn.uppbeat.io/audio-files/a34d50ecafdf61ec63b0f3d2f41f9998/a922f085aef13564a4b1ce6636ac971e/aff16cfd175cb9d3fe58a84821e6401e/STREAMING-happy-emote-cute-little-creature-gamemaster-audio-5-5-00-00.mp3", date_creation: DateTime(2025, 8, 2, 18, 30), nb_vues: 4, isDownloaded: true),
  Episode(id: "04", id_serie: "03", titre: "exam 2014", description: "oral", image: "https://i.pinimg.com/1200x/8a/a8/22/8aa822b7c266fe1a9256086a70602915.jpg", audio_path: "https://cdn.uppbeat.io/audio-files/d927511931994ce45cf5b95b34e23536/d22cef67163571e131cf817c9cec76f0/eb48f554a7124199b231ff5e55b3888d/STREAMING-twinkle-twinkle-music-box-om-fx-1-00-13.mp3", date_creation: DateTime(2025, 9, 7, 18, 30), nb_vues: 23, isDownloaded: true),
  Episode(id: "05", id_serie: "02", titre: "introduction", description: "introduction à l'obste", image: "https://i.pinimg.com/736x/c5/bc/0b/c5bc0b91f761ea072e7735eed0b4e21b.jpg", audio_path: "https://cdn.uppbeat.io/audio-files/d927511931994ce45cf5b95b34e23536/adf4ad967a5d28c6cbf8d1a9a1840432/49d0b67b668c2c0da1f0ad4d7df0b62b/STREAMING-piano-lullaby-om-fx-1-00-40.mp3", date_creation: DateTime(2025, 8, 5, 18, 30), nb_vues: 9, isDownloaded: true),
  Episode(id: "06", id_serie: "01", titre: "cours 1", description: "premier cours de la gyneco", image: "https://i.pinimg.com/1200x/23/0f/1e/230f1e37375e068338191765d94144d4.jpg", audio_path: "https://cdn.uppbeat.io/audio-files/13a6d3c9e914de5ab3fb451786993718/dee4449cfd3d93cd0af719d07ea5c425/19e8c9b22d994e9b5a08ab7ed1fc9c8f/STREAMING-music-box-smartsound-fx-1-00-04.mp3", date_creation: DateTime(2025, 8, 8, 18, 30), nb_vues: 0, isDownloaded: true),
];
