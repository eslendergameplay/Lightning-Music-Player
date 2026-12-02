import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/infraestructure/errors/general/general_errors.dart';

/// Adaptador manual de [Music] para Hive.
///
/// No se escribe ningún byte de versión al final: Hive no aísla los adaptadores
/// anidados (por ejemplo, los [Music] dentro de una [Playlist] se leen con el
/// mismo lector de la lista), así que un sufijo extra se interpretaría como el
/// tipo del siguiente elemento y rompería la lectura de toda la caja.
class MusicAdapter extends TypeAdapter<Music> {
  static const int adapterId = 10;

  @override
  int get typeId => adapterId;

  @override
  Music read(BinaryReader reader) {
    final id = reader.readString();
    final title = reader.readString();
    final artist = reader.readString();
    final album = reader.readString();
    final artwork = reader.readString();
    final genre = reader.readString();

    final hasYear = reader.readBool();
    final year = hasYear
        ? DateTime.fromMillisecondsSinceEpoch(reader.readInt())
        : null;

    final trackNumber = reader.readString();

    final hasComment = reader.readBool();
    final comment = hasComment ? reader.readString() : null;

    final hasComposer = reader.readBool();
    final composer = hasComposer ? reader.readString() : null;

    final filePath = reader.readString();

    final hasDuration = reader.readBool();
    final duration = hasDuration
        ? Duration(microseconds: reader.readInt())
        : null;

    return Music(
      id: id,
      title: title,
      artist: artist,
      album: album,
      artwork: artwork,
      genre: genre,
      year: year,
      trackNumber: trackNumber,
      comment: comment,
      composer: composer,
      filePath: filePath,
      duration: duration,
    );
  }

  @override
  void write(BinaryWriter writer, Music obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.title);
    writer.writeString(obj.artist);
    writer.writeString(obj.album);
    writer.writeString(obj.artwork);
    writer.writeString(obj.genre);

    writer.writeBool(obj.year != null);
    if (obj.year != null) {
      writer.writeInt(obj.year!.millisecondsSinceEpoch);
    }

    writer.writeString(obj.trackNumber);

    writer.writeBool(obj.comment != null);
    if (obj.comment != null) {
      writer.writeString(obj.comment!);
    }

    writer.writeBool(obj.composer != null);
    if (obj.composer != null) {
      writer.writeString(obj.composer!);
    }

    writer.writeString(obj.filePath);

    writer.writeBool(obj.duration != null);
    if (obj.duration != null) {
      writer.writeInt(obj.duration!.inMicroseconds);
    }
  }
}

/// Adaptador manual de [Playlist] para Hive.
class PlaylistAdapter extends TypeAdapter<Playlist> {
  static const int adapterId = 11;

  @override
  int get typeId => adapterId;

  @override
  Playlist read(BinaryReader reader) {
    final id = reader.readString();
    final name = reader.readString();
    final songs = reader.readList().whereType<Music>().toList();

    return Playlist(id: id, name: name, songs: songs);
  }

  @override
  void write(BinaryWriter writer, Playlist obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.name);
    writer.writeList(obj.songs);
  }
}

/// Servicio de Hive: inicialización y acceso a la caja de playlists.
class HiveService {
  HiveService._();

  static final HiveService _instance = HiveService._();

  factory HiveService() => _instance;

  static const String playlistsBoxName = 'playlists';

  static bool _initialized = false;
  static bool _initializing = false;

  /// Inicializa Hive y abre la caja de playlists una sola vez.
  ///
  /// Si falla, la app sigue funcionando en memoria: el llamador decide qué
  /// hacer con el error.
  Future<void> init() async {
    if (_initialized) return;
    if (_initializing) return;

    _initializing = true;
    try {
      await Hive.initFlutter();

      if (!Hive.isAdapterRegistered(MusicAdapter.adapterId)) {
        Hive.registerAdapter(MusicAdapter());
      }
      if (!Hive.isAdapterRegistered(PlaylistAdapter.adapterId)) {
        Hive.registerAdapter(PlaylistAdapter());
      }

      if (!Hive.isBoxOpen(playlistsBoxName)) {
        await Hive.openBox<Playlist>(playlistsBoxName);
      }
      _initialized = true;
    } on CustomError {
      rethrow;
    } catch (e) {
      // No se exponen rutas ni detalles del error en logs de release.
      if (kDebugMode) debugPrint('HiveService.init: falló la inicialización.');
      throw UnexpectedError(e);
    } finally {
      _initializing = false;
    }
  }

  /// Devuelve la caja ya abierta o lanza un error controlado.
  Box<Playlist> get playlistsBox {
    try {
      return Hive.box<Playlist>(playlistsBoxName);
    } on CustomError {
      rethrow;
    } catch (e) {
      if (kDebugMode) debugPrint('HiveService.playlistsBox: caja no disponible.');
      throw UnexpectedError(e);
    }
  }
}
