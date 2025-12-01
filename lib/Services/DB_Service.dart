import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:justeasymedfilldata/Models/Episode.dart';
import 'package:justeasymedfilldata/Models/Serie.dart';

final supabase = Supabase.instance.client;

class DB_Service {
  // 🔧 Upload de fichier vers Supabase Storage
  Future<String> uploadImages(File file, String path) async {
    try {
      final uploadedPath = await supabase.storage.from('images').upload(path, file);

      // Vérifie si une erreur est survenue (upload retourne une String ou lève une exception)
      if (uploadedPath.isEmpty) {
        throw Exception("Le chemin retourné est vide. Upload échoué.");
      }

      final publicUrl = supabase.storage.from('images').getPublicUrl(path);
      print("✅ Fichier uploadé : $publicUrl");
      return publicUrl;
    } catch (e) {
      print("❌ Erreur d'upload : $e");
      rethrow;
    }
  }

  Future<String> uploadAudio(File file, String path) async {
    try {
      final uploadedPath = await supabase.storage.from('audios').upload(path, file);

      // Vérifie si une erreur est survenue (upload retourne une String ou lève une exception)
      if (uploadedPath.isEmpty) {
        throw Exception("Le chemin retourné est vide. Upload échoué.");
      }

      final publicUrl = supabase.storage.from('audios').getPublicUrl(path);
      print("✅ Fichier uploadé : $publicUrl");
      return publicUrl;
    } catch (e) {
      print("❌ Erreur d'upload : $e");
      rethrow;
    }
  }


  // ✅ Création d'une série avec image
  Future<void> createSerieWithImage({required Serie data, File? imageFile}) async {
    String imageUrl = '';
    if (imageFile != null) {
      final extension = imageFile.path.split('.').last;
      final fileName = 'image.$extension';
      final path = 'series/${data.id}/$fileName';
      imageUrl = await uploadImages(imageFile, path);
    }

    final serieData = data.toJson();
    serieData['image'] = imageUrl;

    await supabase.from('serie').insert(serieData);
  }

  // ✅ Création d'un épisode avec image/audio
  Future<void> createEpisodeWithMedia({
    required Episode data,
    required File imageFile,
    required File audioFile,
  }) async {
    final imagePath = 'series/${data.id_serie}/episodes/${data.id}/image.${imageFile.path.split('.').last}';
    final audioPath = 'series/${data.id_serie}/episodes/${data.id}/audio.${audioFile.path.split('.').last}';

    final imageUrl = await uploadImages(imageFile, imagePath);
    final audioUrl = await uploadAudio(audioFile, audioPath);

    final episodeData = data.toMap();
    episodeData['image'] = imageUrl;
    episodeData['audio_path'] = audioUrl;

    await supabase.from('episode').insert(episodeData);
  }

  // 🔍 Lecture des épisodes d'une série
  Future<List<Episode>> readEpisodesBySerieId(String serieId) async {
    final List<Map<String, dynamic>> data = await supabase
        .from('episode')
        .select()
        .eq('id_serie', serieId);

    return data.map((e) => Episode.fromMap(e)).toList();
  }

  // 🔍 Lecture d'une série avec ses épisodes
  Future<Serie> getSerieWithEpisodes(Map<String, dynamic> serieData) async {
    try {
      final episodes = await readEpisodesBySerieId(serieData['id']);
      return Serie.fromJson({...serieData, 'episodes': episodes});
    } catch (e) {
      print("❌ Erreur dans getSerieWithEpisodes : $e");
      return Serie(id: serieData['id'], titre: '', id_categorie: '', description: '', image: '', date_creation: DateTime.now(), id_auteur: '');
    }
  }

// 🔍 Lecture du flux de séries de l'utilisateur connecté
  Stream<List<Map<String, dynamic>>> readSerie() {
    final user = Supabase.instance.client.auth.currentUser;

    if (user == null) {
      // Aucun utilisateur connecté
      return Stream.value([]);
    }

    return supabase
        .from('serie')
        .stream(primaryKey: ['id'])
        .eq('id_auteur', user.id) // filtre par auteur
        .order('date_creation')
        .map((rows) => rows.cast<Map<String, dynamic>>());
  }
  // 🔄 Mise à jour d'une série
  Future<void> updateSerie({required Serie data, File? newImageFile}) async {
    String imageUrl = data.image;

    if (newImageFile != null) {
      imageUrl = await uploadImages(newImageFile, 'series/${data.id}/image.jpg');
    }

    final updatedData = data.toJson();
    updatedData['image'] = imageUrl;

    await supabase.from('serie').update(updatedData).eq('id', data.id);
  }

  // 🔄 Mise à jour d'un épisode
  Future<void> updateEpisode({
    required Episode data,
    File? newImageFile,
    File? newAudioFile,
  }) async {
    String imageUrl = data.image;
    String audioUrl = data.audio_path;

    if (newImageFile != null) {
      imageUrl = await uploadImages(newImageFile, 'series/${data.id_serie}/episodes/${data.id}/image.jpg');
    }

    if (newAudioFile != null) {
      audioUrl = await uploadAudio(newAudioFile, 'series/${data.id_serie}/episodes/${data.id}/audio.mp3');
    }

    final updatedData = data.toJson();
    updatedData['image'] = imageUrl;
    updatedData['audio_path'] = audioUrl;

    await supabase.from('episode').update(updatedData).eq('id', data.id);
  }

  // 🗑️ Suppression d'un épisode
  Future<void> deleteEpisode({required String episodeId}) async {
    await supabase.from('episode').delete().eq('id', episodeId);
  }

  // 🗑️ Suppression d'une série
  Future<void> deleteSerie({required String id}) async {
    await supabase.from('serie').delete().eq('id', id);
  }

  // 🗑️ Suppression d'un fichier
  Future<void> deleteFileFromStorage(String path) async {
    try {
      final result = await supabase.storage.from('media').remove([path]);

      // Si le fichier n’a pas été supprimé, la liste retournée sera vide
      if (result.isEmpty) {
        throw Exception("La suppression du fichier a échoué.");
      }

      print("✅ Fichier supprimé : $path");
    } catch (e) {
      print("❌ Erreur suppression fichier : $e");
    }
  }
}