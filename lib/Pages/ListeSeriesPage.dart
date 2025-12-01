import 'dart:io';

import 'package:flutter/material.dart';
import 'package:justeasymedfilldata/Services/DB_Service.dart';

import '../Models/Episode.dart';
import '../Models/Serie.dart';
import '../widget/AudioPlayer.dart';
import '../widget/ModifierEpisodeDialog.dart';
import '../widget/ModifierSerieDialog.dart';

class ListeSeriesPage extends StatefulWidget {

  const ListeSeriesPage({super.key,});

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
        serie: serie
      ),
    );
  }

  void _modifierEpisode(Episode episode) {
    showDialog(
      context: context,
      builder: (_) => ModifierEpisodeDialog(
        episode: episode
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Séries & Épisodes')),
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: DB_Service().readSerie(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('Aucune série trouvée.'));
          }

          final listSerie = snapshot.data!
              .map((data) => Serie.fromMap(data))
              .toList();

          return ListView.builder(
            itemCount: listSerie.length,
            itemBuilder: (context, index) {
              final serie = listSerie[index];
              return ExpansionTile(
                title: Text(serie.titre),
                subtitle: Text(serie.description),
                leading: serie.image.startsWith('http')
                    ? Image.network(serie.image, width: 50, height: 50, fit: BoxFit.cover)
                    : Image.asset(serie.image, width: 50, height: 50, fit: BoxFit.cover),
                children: [
                  FutureBuilder<List<Episode>>(
                    future: DB_Service().readEpisodesBySerieId(serie.id),
                    builder: (context, episodeSnapshot) {
                      if (episodeSnapshot.connectionState == ConnectionState.waiting) {
                        return Padding(
                          padding: const EdgeInsets.all(16),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      if (!episodeSnapshot.hasData || episodeSnapshot.data!.isEmpty) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text('Aucun épisode disponible.', style: TextStyle(color: Colors.grey)),
                        );
                      }

                      final episodes = episodeSnapshot.data!;
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: episodes.length,
                        itemBuilder: (context, i) {
                          final episode = episodes[i];
                          return Card(
                            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            child: Padding(
                              padding: EdgeInsets.all(8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ListTile(
                                    title: Text(episode.titre),
                                    subtitle: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(episode.description),
                                        SizedBox(height: 4),
                                        // 👉 Affichage gratuit/payant
                                        Chip(
                                          label: Text(
                                            episode.isFree ? 'Gratuit' : 'Payant',
                                            style: TextStyle(color: Colors.white),
                                          ),
                                          backgroundColor: episode.isFree
                                              ? Colors.green
                                              : Colors.orange,
                                        ),
                                      ],
                                    ),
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
                                            DB_Service().deleteEpisode(episodeId: episode.id);
                                          }),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (episode.image.isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8),
                                      child: Image.network(episode.image, height: 150, fit: BoxFit.cover),
                                    ),
                                  if (episode.audio_path.isNotEmpty)
                                    AudioPlayerWidget(audioPath: episode.audio_path),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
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
                          DB_Service().deleteSerie(id: serie.id);
                        }),
                      ),
                    ],
                  )
                ],
              );
            },
          );
        },
      ),
    );
  }
}