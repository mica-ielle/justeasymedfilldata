import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../Models/Episode.dart';
import '../Services/DB_Service.dart';


class ModifierEpisodeDialog extends StatefulWidget {
  final Episode episode;

  ModifierEpisodeDialog({required this.episode});

  @override
  State<ModifierEpisodeDialog> createState() => _ModifierEpisodePageState();
}

class _ModifierEpisodePageState extends State<ModifierEpisodeDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titreController;
  late TextEditingController _descriptionController;
  File? _nouvelleImage;
  File? _nouvelAudio;

  @override
  void initState() {
    super.initState();
    _titreController = TextEditingController(text: widget.episode.titre);
    _descriptionController = TextEditingController(text: widget.episode.description);
  }

  Future<void> _pickNewImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) setState(() => _nouvelleImage = File(picked.path));
  }

  Future<void> _pickNewAudio() async {
    final picked = await FilePicker.platform.pickFiles(type: FileType.audio);
    if (picked != null && picked.files.single.path != null) {
      setState(() => _nouvelAudio = File(picked.files.single.path!));
    }
  }

  Future<void> _submitUpdate() async {
    if (_formKey.currentState!.validate()) {
      final updatedEpisode = widget.episode.copyWith(
        titre: _titreController.text,
        description: _descriptionController.text,
      );

      await DB_Service().updateEpisode(
        data: updatedEpisode,
        newImageFile: _nouvelleImage,
        newAudioFile: _nouvelAudio,
      );

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Épisode mis à jour')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Modifier l\'épisode')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titreController,
                decoration: InputDecoration(labelText: 'Titre'),
                validator: (value) => value!.isEmpty ? 'Champ requis' : null,
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
              SizedBox(height: 10),
              Text('Image actuelle :'),
              widget.episode.image.isNotEmpty
                  ? Image.network(widget.episode.image, height: 150)
                  : Text('Aucune image'),
              ElevatedButton.icon(
                onPressed: _pickNewImage,
                icon: Icon(Icons.image),
                label: Text(_nouvelleImage == null ? 'Changer l’image' : 'Image sélectionnée'),
              ),
              SizedBox(height: 10),
              Text('Audio actuel :'),
              widget.episode.audio_path.isNotEmpty
                  ? ListTile(
                title: Text('Fichier audio'),
                subtitle: Text(widget.episode.audio_path.split('/').last),
                trailing: Icon(Icons.audiotrack),
              )
                  : Text('Aucun audio'),
              ElevatedButton.icon(
                onPressed: _pickNewAudio,
                icon: Icon(Icons.audiotrack),
                label: Text(_nouvelAudio == null ? 'Changer l\'audio' : 'Audio sélectionné'),
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: _submitUpdate, child: Text('Enregistrer')),
            ],
          ),
        ),
      ),
    );
  }
}