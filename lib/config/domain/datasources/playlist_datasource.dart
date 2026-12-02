import 'package:lightning_player/config/domain/entities/entities.dart';

/// Contrato del datasource de playlists persistidas localmente.
abstract class PlaylistDatasource {
  Future<List<Playlist>> getPlaylists();
  Future<void> savePlaylist(Playlist playlist);
  Future<void> deletePlaylist(String id);
}
