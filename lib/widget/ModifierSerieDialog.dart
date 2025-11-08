import 'package:flutter/material.dart';

import '../Models/Serie.dart';

class ModifierSerieDialog extends StatefulWidget {
  final Serie serie;
  final Function(Serie) onUpdate;

  const ModifierSerieDialog({super.key, required this.serie, required this.onUpdate});

  @override
  State<ModifierSerieDialog> createState() => _ModifierSerieDialogState();
}

class _ModifierSerieDialogState extends State<ModifierSerieDialog> {
  late TextEditingController _titreController;
  late TextEditingController _descriptionController;
  late TextEditingController _auteurController;

  @override
  void initState() {
    super.initState();
    _titreController = TextEditingController(text: widget.serie.titre);
    _descriptionController = TextEditingController(text: widget.serie.description);
    _auteurController = TextEditingController(text: widget.serie.id_auteur);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Modifier la série'),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(controller: _titreController, decoration: InputDecoration(labelText: 'Titre')),
            TextField(controller: _descriptionController, decoration: InputDecoration(labelText: 'Description')),
            TextField(controller: _auteurController, decoration: InputDecoration(labelText: 'Auteur')),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Annuler')),
        ElevatedButton(
          onPressed: () {
            widget.serie.titre = _titreController.text;
            widget.serie.description = _descriptionController.text;
            widget.serie.id_auteur = _auteurController.text;
            widget.onUpdate(widget.serie);
            Navigator.pop(context);
          },
          child: Text('Valider'),
        ),
      ],
    );
  }
}