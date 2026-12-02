import 'package:lightning_player/config/domain/datasources/playlist_datasource.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/config/domain/repositories/playlist_repository.dart';
import 'package:lightning_player/infraestructure/errors/general/general_errors.dart';

/// Implementación del repository de playlists sobre el datasource Hive.
class PlaylistRepositoryImpl implements PlaylistRepository {
  final PlaylistDatasource datasource;

  PlaylistRepositoryImpl({required this.datasource});

  @override
  Future<List<Playlist>> getPlaylists() async {
    try {
      return await datasource.getPlaylists();
    } on CustomError {
      rethrow;
    } catch (e) {
      throw UnexpectedError(e);
    }
  }

  @override
  Future<void> savePlaylist(Playlist playlist) async {
    try {
      await datasource.savePlaylist(playlist);
    } on CustomError {
      rethrow;
    } catch (e) {
      throw UnexpectedError(e);
    }
  }

  @override
  Future<void> deletePlaylist(String id) async {
    try {
      await datasource.deletePlaylist(id);
    } on CustomError {
      rethrow;
    } catch (e) {
      throw UnexpectedError(e);
    }
  }
}
