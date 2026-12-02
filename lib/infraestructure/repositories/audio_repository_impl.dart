import 'package:lightning_player/config/domain/datasources/audio_datasource.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/config/domain/repositories/audio_repository.dart';
import 'package:lightning_player/infraestructure/errors/general/general_errors.dart';

class AudioRepositoryImpl implements AudioRepository {
  final AudioDatasource datasource;

  AudioRepositoryImpl({required this.datasource});

  @override
  Future<List<Music>> loadAllAudioFiles({List<String> folders = const []}) async {
    try {
      return await datasource.loadAllAudioFiles(folders: folders);
    } on CustomError {
      rethrow;
    } catch (e) {
      throw UnexpectedError(e);
    }
  }

  @override
  Future<List<AudioFolder>> loadAudioFolders() async {
    try {
      return await datasource.loadAudioFolders();
    } on CustomError {
      rethrow;
    } catch (e) {
      throw UnexpectedError(e);
    }
  }

  @override
  Future<void> addSong(Music song) async {
    try {
      await datasource.addSong(song);
    } on CustomError {
      rethrow;
    } catch (e) {
      throw UnexpectedError(e);
    }
  }

  @override
  Future<void> editMetadata({
    required String id,
    String? title,
    String? artist,
  }) async {
    try {
      await datasource.editMetadata(id: id, title: title, artist: artist);
    } on CustomError {
      rethrow;
    } catch (e) {
      throw UnexpectedError(e);
    }
  }

  @override
  Future<List<Music>> getSongsByArtist(String artist) async {
    try {
      return await datasource.getSongsByArtist(artist);
    } on CustomError {
      rethrow;
    } catch (e) {
      throw UnexpectedError(e);
    }
  }

  @override
  Future<void> deleteSong(String id) async {
    try {
      await datasource.deleteSong(id);
    } on CustomError {
      rethrow;
    } catch (e) {
      throw UnexpectedError(e);
    }
  }

  @override
  Future<Music?> getSongById(String id) async {
    try {
      return await datasource.getSongById(id);
    } on CustomError {
      rethrow;
    } catch (e) {
      throw UnexpectedError(e);
    }
  }
}
