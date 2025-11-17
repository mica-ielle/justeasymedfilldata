import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../Models/Serie.dart';
import '../Services/DB_Service.dart';

class ModifierSerieDialog extends StatefulWidget {
  final Serie serie;

  ModifierSerieDialog({required this.serie});

  @override
  State<ModifierSerieDialog> createState() => _ModifierSeriePageState();
}

class _ModifierSeriePageState extends State<ModifierSerieDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titreController;
  late TextEditingController _descriptionController;
  late TextEditingController _auteurController;
  File? _nouvelleImage;

  @override
  void initState() {
    super.initState();
    _titreController = TextEditingController(text: widget.serie.titre);
    _descriptionController = TextEditingController(text: widget.serie.description);
    _auteurController = TextEditingController(text: widget.serie.id_auteur);
  }

  Future<void> _pickNewImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) setState(() => _nouvelleImage = File(picked.path));
  }

  Future<void> _submitUpdate() async {
    if (_formKey.currentState!.validate()) {
      final updatedSerie = widget.serie.copyWith(
        titre: _titreController.text,
        description: _descriptionController.text,
        id_auteur: _auteurController.text,
      );

      await DB_Service().updateSerie(
        data: updatedSerie,
        newImageFile: _nouvelleImage,
      );

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Série mise à jour')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Modifier la série')),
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
              TextFormField(
                controller: _auteurController,
                decoration: InputDecoration(labelText: 'Auteur'),
                validator: (value) => value!.isEmpty ? 'Champ requis' : null,
              ),
              SizedBox(height: 10),
              Text('Image actuelle :'),
              widget.serie.image.isNotEmpty
                  ? Image.network(widget.serie.image, height: 150)
                  : Text('Aucune image'),
              ElevatedButton.icon(
                onPressed: _pickNewImage,
                icon: Icon(Icons.image),
                label: Text(_nouvelleImage == null ? 'Changer l’image' : 'Image sélectionnée'),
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

