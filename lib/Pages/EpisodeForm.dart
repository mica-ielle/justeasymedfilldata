// import 'package:flutter/material.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:image_picker/image_picker.dart';
// import 'dart:io';
//
// import '../Models/Episode.dart';
// import '../Models/Serie.dart';
//
// class EpisodeFormPage extends StatefulWidget {
//   const EpisodeFormPage({super.key});
//
//   @override
//   State<EpisodeFormPage> createState() => _EpisodeFormPageState();
// }
//
// class _EpisodeFormPageState extends State<EpisodeFormPage> {
//   final _formKey = GlobalKey<FormState>();
//
//   final TextEditingController _titreController = TextEditingController();
//   final TextEditingController _descriptionController = TextEditingController();
//   final TextEditingController _nouvelleSerieTitreController = TextEditingController();
//   final TextEditingController _nouvelleSerieDescriptionController = TextEditingController();
//
//   File? _imageFile;
//   File? _audioFile;
//
//   bool _creerNouvelleSerie = false;
//   Serie? _serieSelectionnee;
//
//   List<Serie> seriesExistantes = [
//     Serie('1', 'Série A', 'cat1', 'Description A', 'assets/serieA.jpg', DateTime(2023, 5, 1), 'auteur1'),
//     Serie('2', 'Série B', 'cat2', 'Description B', 'assets/serieB.jpg', DateTime(2023, 6, 1), 'auteur2'),
//   ];
//
//   Future<void> _pickImage() async {
//     final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (picked != null) {
//       setState(() {
//         _imageFile = File(picked.path);
//       });
//     }
//   }
//
//   Future<void> _pickAudio() async {
//     final result = await FilePicker.platform.pickFiles(type: FileType.audio);
//     if (result != null && result.files.single.path != null) {
//       setState(() {
//         _audioFile = File(result.files.single.path!);
//       });
//     }
//   }
//
//   void _submitForm() {
//     if (_formKey.currentState!.validate() && _imageFile != null && _audioFile != null) {
//       final serieId = _creerNouvelleSerie
//           ? UniqueKey().toString()
//           : _serieSelectionnee?.id ?? '';
//
//       if (_creerNouvelleSerie) {
//         final nouvelleSerie = Serie(
//           serieId,
//           _nouvelleSerieTitreController.text,
//           'catégorie par défaut',
//           _nouvelleSerieDescriptionController.text,
//           _imageFile!.path,
//           DateTime.now(),
//           'auteur par défaut',
//         );
//         seriesExistantes.add(nouvelleSerie);
//         print("Nouvelle série créée : ${nouvelleSerie.toJson()}");
//       }
//
//       final nouvelEpisode = Episode(
//         id: UniqueKey().toString(),
//         id_serie: serieId,
//         titre: _titreController.text,
//         description: _descriptionController.text,
//         image: _imageFile!.path,
//         audio_path: _audioFile!.path,
//         date_ajout: DateTime.now(),
//         nb_vues: 0,
//         isDownloaded: false,
//       );
//
//       print("Nouvel épisode : ${nouvelEpisode.toJson()}");
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Épisode "${nouvelEpisode.titre}" créé avec succès !')),
//       );
//
//       _formKey.currentState!.reset();
//       setState(() {
//         _imageFile = null;
//         _audioFile = null;
//         _serieSelectionnee = null;
//       });
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Veuillez remplir tous les champs et sélectionner les fichiers')),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Créer un épisode')),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               SwitchListTile(
//                 title: Text('Créer une nouvelle série'),
//                 value: _creerNouvelleSerie,
//                 onChanged: (val) => setState(() => _creerNouvelleSerie = val),
//               ),
//
//               if (_creerNouvelleSerie) ...[
//                 TextFormField(
//                   controller: _nouvelleSerieTitreController,
//                   decoration: InputDecoration(labelText: 'Titre de la série'),
//                   validator: (value) => value!.isEmpty ? 'Champ requis' : null,
//                 ),
//                 TextFormField(
//                   controller: _nouvelleSerieDescriptionController,
//                   decoration: InputDecoration(labelText: 'Description de la série'),
//                 ),
//               ] else ...[
//                 DropdownButtonFormField<Serie>(
//                   decoration: InputDecoration(labelText: 'Choisir une série existante'),
//                   value: _serieSelectionnee,
//                   items: seriesExistantes.map((serie) {
//                     return DropdownMenuItem(
//                       value: serie,
//                       child: Text(serie.titre),
//                     );
//                   }).toList(),
//                   onChanged: (value) {
//                     setState(() {
//                       _serieSelectionnee = value;
//                     });
//                   },
//                   validator: (value) {
//                     if (!_creerNouvelleSerie && value == null) {
//                       return 'Veuillez sélectionner une série';
//                     }
//                     return null;
//                   },
//                 ),
//               ],
//
//               Divider(height: 30),
//               TextFormField(
//                 controller: _titreController,
//                 decoration: InputDecoration(labelText: 'Titre de l\'épisode'),
//                 validator: (value) => value!.isEmpty ? 'Champ requis' : null,
//               ),
//               TextFormField(
//                 controller: _descriptionController,
//                 decoration: InputDecoration(labelText: 'Description de l\'épisode'),
//                 maxLines: 3,
//               ),
//
//               SizedBox(height: 20),
//               ElevatedButton.icon(
//                 onPressed: _pickImage,
//                 icon: Icon(Icons.image),
//                 label: Text(_imageFile == null ? 'Sélectionner une image' : 'Image sélectionnée'),
//               ),
//               ElevatedButton.icon(
//                 onPressed: _pickAudio,
//                 icon: Icon(Icons.audiotrack),
//                 label: Text(_audioFile == null ? 'Sélectionner un fichier audio' : 'Audio sélectionné'),
//               ),
//
//               SizedBox(height: 30),
//               ElevatedButton(
//                 onPressed: _submitForm,
//                 child: Text('Créer l\'épisode'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:justeasymedfilldata/Models/Categorie.dart';

import '../Models/Episode.dart';
import '../Models/FixeBD.dart';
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

  bool _creerNouvelleSerie = false;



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

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final serieId = _creerNouvelleSerie ? UniqueKey().toString() : _serieChoisie?.id ?? '';
      Serie? serieCible;

      if (_creerNouvelleSerie) {
        final nouvelleSerie = Serie(
          serieId,
          _serieTitreController.text,
          _categorieSelectionnee?.nom ?? 'Autre',
          _serieDescriptionController.text,
          _serieImage?.path ?? '',
          DateTime.now(),
          _serieAuteurController.text,
          episodes: [],
        );
        list_series.add(nouvelleSerie);
        serieCible = nouvelleSerie;
        print("Nouvelle série : ${nouvelleSerie.toJson()}");
      } else {
        serieCible = _serieChoisie;
      }

      for (var episodeData in episodesData) {
        final titre = episodeData['titreController'].text;
        final description = episodeData['descriptionController'].text;
        final image = episodeData['image'];
        final audio = episodeData['audio'];

        if (titre.isEmpty || image == null || audio == null) continue;

        final episode = Episode(
          id: UniqueKey().toString(),
          id_serie: serieId,
          titre: titre,
          description: description,
          image: image.path,
          audio_path: audio.path,
          date_ajout: DateTime.now(),
          nb_vues: 0,
          isDownloaded: false,
        );

        serieCible?.episodes.add(episode);
        print("Épisode créé : ${episode.toJson()}");
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Épisodes créés avec succès')),
      );

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ListeSeriesPage(series: list_series)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Veuillez remplir tous les champs obligatoires')),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                  validator: (value) => value!.isEmpty ? 'Champ requis' : null,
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
                DropdownButtonFormField<Serie>(
                  decoration: InputDecoration(labelText: 'Choisir une série existante'),
                  value: _serieChoisie,
                  items: list_series.map((serie) {
                    return DropdownMenuItem(value: serie, child: Text(serie.titre));
                  }).toList(),
                  onChanged: (val) => setState(() => _serieChoisie = val),
                  validator: (value) => value == null ? 'Sélectionnez une série' : null,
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
    );
  }
}
