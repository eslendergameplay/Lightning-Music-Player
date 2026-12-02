import 'package:lightning_player/config/domain/datasources/playlist_datasource.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/config/helpers/app_l10n.dart';
import 'package:lightning_player/config/helpers/error_handler.dart';
import 'package:lightning_player/infraestructure/errors/general/general_errors.dart';
import 'package:lightning_player/infraestructure/services/hive_service.dart';

/// Datasource de playlists usando Hive como almacenamiento local.
class PlaylistHiveDatasource implements PlaylistDatasource {
  PlaylistHiveDatasource({HiveService? service})
      : _hive = service ?? HiveService();

  final HiveService _hive;

  @override
  Future<List<Playlist>> getPlaylists() async {
    try {
      final playlists = _hive.playlistsBox.values.toList();
      playlists.sort(
        (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      );
      return playlists;
    } on CustomError {
      rethrow;
    } catch (e) {
      throw UnexpectedError(e);
    }
  }

  @override
  Future<void> savePlaylist(Playlist playlist) async {
    final name = playlist.name.trim();
    if (name.isEmpty) {
      throw handleError(ErrorCase.emptyField);
    }

    try {
      final box = _hive.playlistsBox;
      final duplicated = box.values.any(
        (p) =>
            p.id != playlist.id &&
            p.name.toLowerCase() == name.toLowerCase(),
      );
      if (duplicated) {
        throw CustomError(appL10n.errorPlaylistExists, 409);
      }

      await box.put(playlist.id, playlist.copyWith(name: name));
    } on CustomError {
      rethrow;
    } catch (e) {
      throw UnexpectedError(e);
    }
  }

  @override
  Future<void> deletePlaylist(String id) async {
    if (id.trim().isEmpty) {
      throw handleError(ErrorCase.notFound);
    }

    try {
      await _hive.playlistsBox.delete(id);
    } on CustomError {
      rethrow;
    } catch (e) {
      throw UnexpectedError(e);
    }
  }
}
