import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:justeasymedfilldata/Models/Episode.dart';
import 'package:justeasymedfilldata/Models/Serie.dart';

class DB_Service {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  final FirebaseStorage _firebaseStorage = FirebaseStorage.instance;

  // 🔧 Upload de fichier vers Firebase Storage
  Future<String> uploadFile(File file, String path) async {
    try {
      final ref = _firebaseStorage.ref().child(path);

      // Upload du fichier
      final uploadTaskSnapshot = await ref.putFile(file);

      // Vérifie que l'upload est terminé avec succès
      if (uploadTaskSnapshot.state == TaskState.success) {
        final downloadUrl = await ref.getDownloadURL();
        print("✅ Fichier uploadé : $downloadUrl");
        return downloadUrl;
      } else {
        throw FirebaseException(
          plugin: 'firebase_storage',
          message: 'Échec de l’upload du fichier.',
        );
      }
    } catch (e) {
      print("❌ Erreur d'upload : $e");
      rethrow;
    }
  }
  // ✅ Création d'une série avec image uploadée
  Future<void> createSerieWithImage({
    required Serie data,
    File? imageFile,
  }) async {
    String imageUrl = '';
    if (imageFile != null) {
      // Récupère l'extension du fichier
      final extension = imageFile.path.split('.').last;

      // Crée un nom de fichier complet avec extension
      final fileName = 'image.$extension';

      // Construit le chemin complet
      final path = 'series/${data.id}/$fileName';

      // Upload du fichier
      imageUrl = await uploadFile(imageFile, path);
    }

    final serieData = data.toJson();
    serieData['image'] = imageUrl;
    await _firebaseFirestore.collection("serie").doc(data.id).set(serieData);
  }

  // ✅ Création d'un épisode avec image/audio uploadés
  Future<void> createEpisodeWithMedia({
    required Episode data,
    required File imageFile,
    required File audioFile,
  }) async {
    // Récupère les extensions
    final imageExtension = imageFile.path.split('.').last;
    final audioExtension = audioFile.path.split('.').last;

    // Crée des noms de fichiers complets
    final imagePath = 'series/${data.id_serie}/episodes/${data.id}/image.$imageExtension';
    final audioPath = 'series/${data.id_serie}/episodes/${data.id}/audio.$audioExtension';

    // Upload des fichiers
    final imageUrl = await uploadFile(imageFile, imagePath);
    final audioUrl = await uploadFile(audioFile, audioPath);

    // Prépare les données
    final episodeData = data.toJson();
    episodeData['image'] = imageUrl;
    episodeData['audio_path'] = audioUrl;

    // Enregistre dans Firestore
    await _firebaseFirestore
        .collection("serie")
        .doc(data.id_serie)
        .collection("episodes")
        .doc(data.id)
        .set(episodeData);
  }

  // 🔍 Lecture des épisodes d'une série
  Future<List<Episode>> readEpisodesBySerieId(String serieId) async {
    final snapshot = await _firebaseFirestore
        .collection("serie")
        .doc(serieId)
        .collection("episodes")
        .get();

    print("Documents trouvés : ${snapshot.docs.length}");
    for (var doc in snapshot.docs) {
      print("ID: ${doc.id}, Data: ${doc.data()}");
    }

    return snapshot.docs.map((doc) {
      final data = doc.data();
      return Episode.fromMap(data);
    }).toList();
  }

  // 🔍 Lecture d'une série avec ses épisodes
  Future<Serie> getSerieWithEpisodes(DocumentSnapshot doc) async {
    try {
      final data = doc.data() as Map<String, dynamic>;
      final episodes = await readEpisodesBySerieId(doc.id);

      return Serie(
        id: doc.id,
        titre: data['titre'] ?? '',
        id_categorie: data['id_categorie'] ?? '',
        description: data['description'] ?? '',
        image: data['image'] ?? '',
        date_creation: (data['date_creation'] is Timestamp)
            ? (data['date_creation'] as Timestamp).toDate()
            : DateTime.tryParse(data['date_creation'] ?? '') ?? DateTime.now(),
        id_auteur: data['id_auteur'] ?? '',
        episodes: episodes,
      );
    } catch (e, stack) {
      print("❌ Erreur dans getSerieWithEpisodes pour doc ${doc.id} : $e");
      print("Stacktrace : $stack");

      return Serie(
        id: doc.id,
        titre: '',
        id_categorie: '',
        description: '',
        image: '',
        date_creation: DateTime.now(),
        id_auteur: '',
        episodes: [],
      );
    }
  }

  // 🔍 Lecture du flux de séries
  Future<Stream<QuerySnapshot>> readSerie() async {
    return _firebaseFirestore.collection("serie").snapshots();
  }

  Future<void> updateSerie({
    required Serie data,
    File? newImageFile,
  }) async {
    String imageUrl = data.image;

    if (newImageFile != null) {
      // Supprimer l'ancienne image si elle existe
      if (imageUrl.isNotEmpty) {
        try {
          await _firebaseStorage.refFromURL(imageUrl).delete();
        } catch (e) {
          print("⚠️ Erreur suppression ancienne image : $e");
        }
      }

      // Upload nouvelle image
      imageUrl = await uploadFile(newImageFile, 'series/${data.id}/image.jpg');
    }

    final updatedData = data.toJson();
    updatedData['image'] = imageUrl;

    await _firebaseFirestore.collection("serie").doc(data.id).update(updatedData);
  }



  Future<void> updateEpisode({
    required Episode data,
    File? newImageFile,
    File? newAudioFile,
  }) async {
    String imageUrl = data.image;
    String audioUrl = data.audio_path;

    if (newImageFile != null) {
      if (imageUrl.isNotEmpty) {
        try {
          await _firebaseStorage.refFromURL(imageUrl).delete();
        } catch (e) {
          print("⚠️ Erreur suppression ancienne image : $e");
        }
      }
      imageUrl = await uploadFile(newImageFile, 'series/${data.id_serie}/episodes/${data.id}/image.jpg');
    }

    if (newAudioFile != null) {
      if (audioUrl.isNotEmpty) {
        try {
          await _firebaseStorage.refFromURL(audioUrl).delete();
        } catch (e) {
          print("⚠️ Erreur suppression ancien audio : $e");
        }
      }
      audioUrl = await uploadFile(newAudioFile, 'series/${data.id_serie}/episodes/${data.id}/audio.mp3');
    }

    final updatedData = data.toJson();
    updatedData['image'] = imageUrl;
    updatedData['audio_path'] = audioUrl;

    await _firebaseFirestore
        .collection("serie")
        .doc(data.id_serie)
        .collection("episodes")
        .doc(data.id)
        .update(updatedData);
  }

  // 🗑️ Suppression d'un épisode
  Future<void> deleteEpisode({required String serieId, required String episodeId}) async {
    await _firebaseFirestore
        .collection("serie")
        .doc(serieId)
        .collection("episodes")
        .doc(episodeId)
        .delete();
  }

  // 🗑️ Suppression d'une série
  Future<void> deleteSerie({required String id}) async {
    await _firebaseFirestore.collection("serie").doc(id).delete();
  }

  Future<void> deleteFileFromStorage(String path) async {
    try {
      final ref = _firebaseStorage.ref().child(path);
      await ref.delete();
      print("✅ Fichier supprimé : $path");
    } catch (e) {
      print("❌ Erreur suppression fichier : $e");
    }
  }


}