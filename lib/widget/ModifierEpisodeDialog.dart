import 'package:flutter/material.dart';

import '../Models/Episode.dart';

class ModifierEpisodeDialog extends StatefulWidget {
  final Episode episode;
  final Function(Episode) onUpdate;

  const ModifierEpisodeDialog({super.key, required this.episode, required this.onUpdate});

  @override
  State<ModifierEpisodeDialog> createState() => _ModifierEpisodeDialogState();
}

class _ModifierEpisodeDialogState extends State<ModifierEpisodeDialog> {
  late TextEditingController _titreController;
  late TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    _titreController = TextEditingController(text: widget.episode.titre);
    _descriptionController = TextEditingController(text: widget.episode.description);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Modifier l\'épisode'),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(controller: _titreController, decoration: InputDecoration(labelText: 'Titre')),
            TextField(controller: _descriptionController, decoration: InputDecoration(labelText: 'Description')),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Annuler')),
        ElevatedButton(
          onPressed: () {
            widget.episode.titre = _titreController.text;
            widget.episode.description = _descriptionController.text;
            widget.onUpdate(widget.episode);
            Navigator.pop(context);
          },
          child: Text('Valider'),
        ),
      ],
    );
  }
}