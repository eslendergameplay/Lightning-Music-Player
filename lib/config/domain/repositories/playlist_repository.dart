import 'package:lightning_player/config/domain/entities/entities.dart';

/// Contrato del repository de playlists persistidas localmente.
abstract class PlaylistRepository {
  Future<List<Playlist>> getPlaylists();
  Future<void> savePlaylist(Playlist playlist);
  Future<void> deletePlaylist(String id);
}
