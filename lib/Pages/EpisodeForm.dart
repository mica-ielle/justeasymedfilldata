
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:justeasymedfilldata/Models/Categorie.dart';
import 'package:justeasymedfilldata/Services/DB_Service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../Models/Episode.dart';
//import '../Models/FixeBD.dart';
import '../Models/Serie.dart';
import '../Settings/Constantes.dart';
import 'ListeSeriesPage.dart';


class SerieEpisodeFormPage extends StatefulWidget {
  const SerieEpisodeFormPage({super.key});

  @override
  State<SerieEpisodeFormPage> createState() => _SerieEpisodeFormPageState();
}

class _SerieEpisodeFormPageState extends State<SerieEpisodeFormPage> {
  final _formKey = GlobalKey<FormState>();

  // Champs série
  final TextEditingController _serieTitreController = TextEditingController();
  final TextEditingController _serieDescriptionController = TextEditingController();
  final TextEditingController _serieAuteurController = TextEditingController();
  Categorie? _categorieSelectionnee;
  File? _serieImage;

  // Champs épisode
  final TextEditingController _episodeTitreController = TextEditingController();
  final TextEditingController _episodeDescriptionController = TextEditingController();
  File? _episodeImage;
  File? _episodeAudio;
  Serie? _serieChoisie;
  bool _isLoading = false;

  bool _creerNouvelleSerie = false;
  String? _nomAuteur;


  List<Map<String, dynamic>> episodesData = [
    {
      'titreController': TextEditingController(),
      'descriptionController': TextEditingController(),
      'image': null,
      'audio': null,
    }
  ];

  void _ajouterEpisode() {
    setState(() {
      episodesData.add({
        'titreController': TextEditingController(),
        'descriptionController': TextEditingController(),
        'image': null,
        'audio': null,
        'isFree': true,
      });
    });
  }


  Future<void> _pickImage(Function(File) onSelected) async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) onSelected(File(picked.path));
  }


  Future<void> _pickEpisodeImage(int index) async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        episodesData[index]['image'] = File(picked.path);
      });
    }
  }

  Future<void> _pickEpisodeAudio(int index) async {
    final result = await FilePicker.platform.pickFiles(type: FileType.audio);
    if (result != null && result.files.single.path != null) {
      setState(() {
        episodesData[index]['audio'] = File(result.files.single.path!);
      });
    }
  }

  void _supprimerEpisode(int index) {
    setState(() {
      episodesData.removeAt(index);
    });
  }

  void _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Veuillez remplir tous les champs obligatoires')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final uuid = Uuid();
      final user = Supabase.instance.client.auth.currentUser;

      if (user == null) {
        throw Exception("Utilisateur non connecté");
      }

      final serieId = _creerNouvelleSerie
          ? uuid.v4()
          : _serieChoisie?.id ?? '';

      Serie? serieCible;

      // 🔼 Création de la série
      if (_creerNouvelleSerie) {
        final nouvelleSerie = Serie(
          id: serieId,
          titre: _serieTitreController.text,
          id_categorie: _categorieSelectionnee!.nom,
          description: _serieDescriptionController.text,
          image: '', // sera remplacé par l'URL dans la méthode
          date_creation: DateTime.now(),
          id_auteur: user.id, // ✅ ID de l'utilisateur connecté
        );

        await DB_Service().createSerieWithImage(
          data: nouvelleSerie,
          imageFile: _serieImage,
        );

        serieCible = nouvelleSerie;
      } else {
        serieCible = _serieChoisie;
      }

      // 🔼 Création des épisodes
      for (var episodeData in episodesData) {
        final titre = episodeData['titreController'].text;
        final description = episodeData['descriptionController'].text;
        final image = episodeData['image'];
        final audio = episodeData['audio'];

        if (titre.isEmpty || image == null || audio == null) continue;

        final episodeId = uuid.v4();

        final episode = Episode(
          id: episodeId,
          id_serie: serieId,
          titre: titre,
          description: description,
          image: '', // sera remplacé par l'URL dans la méthode
          audio_path: '', // sera remplacé par l'URL dans la méthode
          date_creation: DateTime.now(),
          nb_vues: 0,
          isDownloaded: false,
          isFree: true
        );

        await DB_Service().createEpisodeWithMedia(
          data: episode,
          imageFile: image,
          audioFile: audio,
        );
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Épisodes créés avec succès')),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ListeSeriesPage()),
      );
    } catch (e) {
      print("❌ Erreur lors de la soumission : $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de la création. Veuillez réessayer.')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    final user = Supabase.instance.client.auth.currentUser;
    setState(() {
      _nomAuteur = user?.email ?? 'Auteur inconnu';
      _serieAuteurController.text = _nomAuteur!;
    });
  }



  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(title: Text('Créer une série & un épisode')),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SwitchListTile(
                    title: Text('Créer une nouvelle série'),
                    value: _creerNouvelleSerie,
                    onChanged: (val) => setState(() => _creerNouvelleSerie = val),
                  ),

                  if (_creerNouvelleSerie) ...[
                    Text('Informations sur la série', style: Theme.of(context).textTheme.titleMedium),
                    TextFormField(
                      controller: _serieTitreController,
                      decoration: InputDecoration(labelText: 'Titre de la série'),
                      validator: (value) => value!.isEmpty ? 'Champ requis' : null,
                    ),
                    DropdownButtonFormField<Categorie>(
                      decoration: InputDecoration(labelText: 'Catégorie'),
                      value: _categorieSelectionnee,
                      items: list_categories.map((cat) {
                        return DropdownMenuItem(
                          value: cat,
                          child: Text(cat.nom),
                        );
                      }).toList(),
                      onChanged: (val) => setState(() => _categorieSelectionnee = val),
                      validator: (value) => value == null ? 'Sélectionnez une catégorie' : null,
                    ),
                    TextFormField(
                      controller: _serieDescriptionController,
                      decoration: InputDecoration(labelText: 'Description de la série'),
                      maxLines: 3,
                    ),
                    TextFormField(
                      controller: _serieAuteurController,
                      decoration: InputDecoration(labelText: 'Auteur'),
                      enabled: false,
                    ),
                    ElevatedButton.icon(
                      onPressed: () => _pickImage((file) => setState(() => _serieImage = file)),
                      icon: Icon(Icons.image),
                      label: Text(_serieImage == null ? 'Sélectionner une image' : 'Image sélectionnée'),
                    ),
                    if (_serieImage != null)
                      Card(
                        margin: EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          children: [
                            ListTile(title: Text('Image de la série')),
                            Image.file(_serieImage!, height: 150, fit: BoxFit.cover),
                          ],
                        ),
                      ),
                    Divider(height: 120),
                  ] else ...[
                    StreamBuilder<List<Map<String, dynamic>>>(
                      stream: DB_Service().readSerie(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator());
                        }
                        if (!snapshot.hasData || snapshot.data!.isEmpty) {
                          return Text('Aucune série disponible');
                        }

                        final listSeries = snapshot.data!
                            .map((data) => Serie.fromMap(data))
                            .toList();

                        return DropdownButtonFormField<Serie>(
                          decoration: InputDecoration(labelText: 'Choisir une série existante'),
                          value: _serieChoisie,
                          items: listSeries.map((serie) {
                            return DropdownMenuItem(value: serie, child: Text(serie.titre));
                          }).toList(),
                          onChanged: (val) => setState(() => _serieChoisie = val),
                          validator: (value) => value == null ? 'Sélectionnez une série' : null,
                        );
                      },
                    ),
                    Divider(height: 30),
                  ],

                  Text('Épisodes à ajouter', style: Theme.of(context).textTheme.titleMedium),
                  ...List.generate(episodesData.length, (index) {
                    final episode = episodesData[index];
                    return Card(
                      margin: EdgeInsets.symmetric(vertical: 10),
                      child: Padding(
                        padding: EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Épisode ${index + 1}', style: TextStyle(fontWeight: FontWeight.bold)),
                            TextFormField(
                              controller: episode['titreController'],
                              decoration: InputDecoration(labelText: 'Titre de l\'épisode'),
                              validator: (value) => value!.isEmpty ? 'Champ requis' : null,
                            ),
                            TextFormField(
                              controller: episode['descriptionController'],
                              decoration: InputDecoration(labelText: 'Description'),
                              maxLines: 3,
                            ),
                            ElevatedButton.icon(
                              onPressed: () => _pickEpisodeImage(index),
                              icon: Icon(Icons.image),
                              label: Text(episode['image'] == null ? 'Sélectionner une image' : 'Image sélectionnée'),
                            ),
                            if (episode['image'] != null)
                              Image.file(episode['image'], height: 150, fit: BoxFit.cover),

                            ElevatedButton.icon(
                              onPressed: () => _pickEpisodeAudio(index),
                              icon: Icon(Icons.audiotrack),
                              label: Text(episode['audio'] == null ? 'Sélectionner un fichier audio' : 'Audio sélectionné'),
                            ),
                            if (episode['audio'] != null)
                              ListTile(
                                title: Text('Fichier audio sélectionné'),
                                subtitle: Text(episode['audio'].path.split('/').last),
                                trailing: Icon(Icons.audiotrack),
                              ),

                            // 👉 Ajout du switch gratuit/payant
                            SwitchListTile(
                              title: Text('Épisode gratuit ?'),
                              value: episode['isFree'] ?? true, // par défaut gratuit
                              onChanged: (val) {
                                setState(() {
                                  episode['isFree'] = val;
                                });
                              },
                            ),

                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton.icon(
                                onPressed: () => _supprimerEpisode(index),
                                icon: Icon(Icons.delete, color: Colors.red),
                                label: Text('Supprimer', style: TextStyle(color: Colors.red)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                  SizedBox(height: 10),
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: _ajouterEpisode,
                      icon: Icon(Icons.add),
                      label: Text('Ajouter un épisode'),
                    ),
                  ),
                  SizedBox(height: 30,),
                  Center(
                    child: ElevatedButton(onPressed: _submitForm, child: Text('Créer')),
                  )
                ],
              ),
            ),
          ),
        ),
        if (_isLoading)
          Container(
            color: Colors.black.withOpacity(0.5),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(
                    strokeWidth: 8,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Enregistrement en cours...',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

}
