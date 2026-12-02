import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';

/// Item de canción con título, artista, duración y acciones.
class SongItemWidget extends StatelessWidget {
  final Music song;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onAddToPlaylist;
  final VoidCallback? onTap;

  const SongItemWidget({
    super.key,
    required this.song,
    this.onEdit,
    this.onDelete,
    this.onAddToPlaylist,
    this.onTap,
  });

  bool get _hasActions =>
      onEdit != null || onDelete != null || onAddToPlaylist != null;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: _buildArtwork(context),
      title: Text(
        song.title,
        style: const TextStyle(fontWeight: FontWeight.w500),
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        song.artist,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            _formatDuration(song.duration),
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          if (_hasActions) _buildMenu(),
        ],
      ),
      onTap: onTap,
    );
  }

  Widget _buildMenu() {
    return PopupMenuButton<String>(
      tooltip: 'Opciones',
      onSelected: (value) {
        switch (value) {
          case 'edit':
            onEdit?.call();
          case 'playlist':
            onAddToPlaylist?.call();
          case 'delete':
            onDelete?.call();
        }
      },
      itemBuilder: (context) => <PopupMenuEntry<String>>[
        if (onEdit != null)
          const PopupMenuItem<String>(
            value: 'edit',
            child: ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.edit, color: Colors.blue),
              title: Text('Editar'),
            ),
          ),
        if (onAddToPlaylist != null)
          const PopupMenuItem<String>(
            value: 'playlist',
            child: ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.playlist_add),
              title: Text('Agregar a playlist'),
            ),
          ),
        if (onDelete != null)
          const PopupMenuItem<String>(
            value: 'delete',
            child: ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.delete, color: Colors.red),
              title: Text('Ocultar de la lista'),
            ),
          ),
      ],
    );
  }

  Widget _buildArtwork(BuildContext context) {
    // El dibujo lleva fondo blanco solo en tema claro; en oscuro se mantiene
    // el fondo oscuro de la app.
    final backgroundColor = Theme.of(context).brightness == Brightness.light
        ? Colors.white
        : Colors.transparent;

    if (song.artwork.isNotEmpty && song.artwork.startsWith('data:')) {
      try {
        final parts = song.artwork.split(',');
        final base64 = parts.last;
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Container(
            width: 50,
            height: 50,
            color: backgroundColor,
            child: Image.memory(
              base64Decode(base64),
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
          ),
        );
      } catch (_) {
        return _DefaultArtwork(backgroundColor: backgroundColor);
      }
    }
    return _DefaultArtwork(backgroundColor: backgroundColor);
  }

  String _formatDuration(Duration? duration) {
    if (duration == null) return '--:--';
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}

class _DefaultArtwork extends StatelessWidget {
  final Color backgroundColor;

  const _DefaultArtwork({required this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    // Dibujo acorde al tema: oscuro en claro, blanco en oscuro.
    final asset = Theme.of(context).brightness == Brightness.light
        ? 'assets/testing_audio.png'
        : 'assets/testing_audio_light.png';

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 50,
        height: 50,
        color: backgroundColor,
        child: Image.asset(
          asset,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
