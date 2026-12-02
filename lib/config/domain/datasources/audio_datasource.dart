
import 'package:lightning_player/config/domain/entities/entities.dart';

/// Contrato del datasource de audio.
abstract class AudioDatasource {
  Future<List<Music>> loadAllAudioFiles({List<String> folders = const []});
  Future<List<AudioFolder>> loadAudioFolders();
  Future<void> addSong(Music song);
  Future<void> editMetadata({required String id, String? title, String? artist});
  Future<List<Music>> getSongsByArtist(String artist);
  Future<void> deleteSong(String id);
  Future<Music?> getSongById(String id);
}
