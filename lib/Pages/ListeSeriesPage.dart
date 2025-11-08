import 'dart:io';

import 'package:flutter/material.dart';

import '../Models/Episode.dart';
import '../Models/Serie.dart';
import '../widget/ModifierEpisodeDialog.dart';
import '../widget/ModifierSerieDialog.dart';

class ListeSeriesPage extends StatefulWidget {
  final List<Serie> series;

  const ListeSeriesPage({super.key, required this.series});

  @override
  State<ListeSeriesPage> createState() => _ListeSeriesPageState();
}

class _ListeSeriesPageState extends State<ListeSeriesPage> {
  void _confirmerSuppression(BuildContext context, String type, VoidCallback onConfirm) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Supprimer $type'),
        content: Text('Voulez-vous vraiment supprimer ce $type ?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Annuler')),
          TextButton(onPressed: () {
            Navigator.pop(context);
            onConfirm();
          }, child: Text('Supprimer', style: TextStyle(color: Colors.red))),
        ],
      ),
    );
  }

  void _modifierSerie(Serie serie) {
    showDialog(
      context: context,
      builder: (_) => ModifierSerieDialog(
        serie: serie,
        onUpdate: (updated) => setState(() {}),
      ),
    );
  }

  void _modifierEpisode(Episode episode) {
    showDialog(
      context: context,
      builder: (_) => ModifierEpisodeDialog(
        episode: episode,
        onUpdate: (updated) => setState(() {}),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Séries & Épisodes')),
      body: ListView.builder(
        itemCount: widget.series.length,
        itemBuilder: (context, index) {
          final serie = widget.series[index];
          return ExpansionTile(
            title: Text(serie.titre),
            subtitle: Text(serie.description),
            leading: serie.image.startsWith('assets/')
                ? Image.asset(serie.image, width: 50, height: 50, fit: BoxFit.cover)
                : Image.file(File(serie.image), width: 50, height: 50, fit: BoxFit.cover),
            children: [
              ...serie.episodes.map((episode) => ListTile(
                title: Text(episode.titre),
                subtitle: Text(episode.description),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _modifierEpisode(episode),
                    ),
                    IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _confirmerSuppression(context, 'épisode', () {
                        setState(() {
                          serie.episodes.remove(episode);
                        });
                      }),
                    ),
                  ],
                ),
              )),
              ButtonBar(
                children: [
                  TextButton.icon(
                    icon: Icon(Icons.edit),
                    label: Text('Modifier la série'),
                    onPressed: () => _modifierSerie(serie),
                  ),
                  TextButton.icon(
                    icon: Icon(Icons.delete),
                    label: Text('Supprimer la série'),
                    onPressed: () => _confirmerSuppression(context, 'série', () {
                      setState(() {
                        widget.series.remove(serie);
                      });
                    }),
                  ),
                ],
              )
            ],
          );
        },
      ),
    );
  }
}