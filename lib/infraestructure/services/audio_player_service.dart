import 'dart:convert';
import 'dart:io';

import 'package:audio_service/audio_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show MethodChannel, rootBundle;
import 'package:just_audio/just_audio.dart' as ja;
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:path_provider/path_provider.dart';

/// Canal nativo para cerrar la notificación multimedia de forma explícita.
/// En algunos dispositivos `audio_service` deja la notificación visible tras
/// detener, así que además de emitir el estado `idle` la cancelamos aquí.
const MethodChannel _notificationChannel =
    MethodChannel('lightning_player/notification');

/// Botón X de la notificación: ejecuta [MediaAction.stop] en el handler.
const MediaControl closeNotificationControl = MediaControl(
  androidIcon: 'drawable/ic_notification_close',
  label: 'Cerrar',
  action: MediaAction.stop,
);

/// Puente entre la UI y el audio en segundo plano usando audio_service + just_audio.
///
/// Mantiene un único reproductor y un único [LightningAudioHandler] compartidos
/// por toda la app. [init] debe llamarse antes de `runApp`.
class AudioPlayerService {
  AudioPlayerService._();
  static final AudioPlayerService _instance = AudioPlayerService._();
  factory AudioPlayerService() => _instance;

  LightningAudioHandler? _handler;
  bool _registered = false;
  bool _initialized = false;
  bool get isInitialized => _initialized;

  /// Handler activo. Si [AudioService.init] falló, se usa uno sin registrar
  /// para no romper la reproducción (la notificación no aparecerá).
  LightningAudioHandler get handler =>
      _handler ??= LightningAudioHandler();

  /// Registra el servicio de primer plano con [audio_service].
  ///
  /// Solo puede registrarse una vez por proceso: `AudioService.init` no admite
  /// llamadas repetidas. Las llamadas posteriores no hacen nada.
  Future<void> init() async {
    if (_registered) {
      _initialized = true;
      return;
    }
    try {
      _handler = await AudioService.init(
        builder: () => LightningAudioHandler(),
        config: AudioServiceConfig(
          androidNotificationChannelId: 'com.lightning.player.channel.audio',
          androidNotificationChannelName: 'Reproducción',
          // Notificación anclada mientras suena. Al pausar, el servicio sale
          // de primer plano pero la notificación queda (STOP_FOREGROUND_DETACH)
          // para poder reanudar. `androidNotificationOngoing: true` exige que
          // `androidStopForegroundOnPause` quede en su valor por defecto (true).
          androidNotificationOngoing: true,
          androidNotificationClickStartsActivity: true,
          preloadArtwork: true,
        ),
      );
      _registered = true;
    } catch (error, stack) {
      debugPrint('AudioService.init falló: $error');
      if (kDebugMode) debugPrint('$stack');
      _handler ??= LightningAudioHandler();
    }
    _initialized = true;
  }

  Future<void> play() => handler.play();
  Future<void> pause() => handler.pause();
  Future<void> stop() => handler.stop();
  Future<void> seek(Duration position) => handler.seek(position);
  Future<void> setVolume(double volume) => handler.player.setVolume(volume);

  /// Carga una cola completa en el handler de audio.
  Future<void> playSongs(
    List<Music> songs, {
    required int initialIndex,
    required ja.LoopMode loopMode,
    bool autoPlay = false,
  }) =>
      handler.playSongs(
        songs,
        initialIndex: initialIndex,
        loopMode: loopMode,
        autoPlay: autoPlay,
      );

  /// Alterna el modo de repetición en el handler de audio.
  Future<void> toggleLoopMode() => handler.toggleLoopMode();

  /// Salta a una canción de la cola activa.
  Future<void> playAt(int index) => handler.playAt(index);

  /// Obtiene el URI del archivo de artwork cacheado para una canción.
  Future<Uri?> getArtworkUri(Music song) async {
    try {
      final directory = await getTemporaryDirectory();
      final safeId = song.id.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_');
      final file = File('${directory.path}/lightning_art_$safeId.jpg');
      if (song.artwork.startsWith('data:')) {
        final bytes = base64Decode(song.artwork.split(',').last);
        await file.writeAsBytes(bytes, flush: true);
        return Uri.file(file.path);
      }
      final fallback = File('${directory.path}/lightning_art_default.png');
      if (!await fallback.exists()) {
        final data = await rootBundle.load('assets/splash_dark.png');
        await fallback.writeAsBytes(data.buffer.asUint8List(), flush: true);
      }
      return Uri.file(fallback.path);
    } catch (_) {
      return null;
    }
  }

  ja.AudioPlayer get player => handler.player;
}

/// Handler de `audio_service` que envía la cola y el estado a la notificación.
class LightningAudioHandler extends BaseAudioHandler
    with QueueHandler, SeekHandler {
  LightningAudioHandler() {
    _player.playerStateStream.listen(_broadcastState);
    _player.currentIndexStream.listen(_onIndexChanged);
  }

  final ja.AudioPlayer _player = ja.AudioPlayer();

  /// Canciones de la cola, alineadas con los índices de `just_audio`.
  List<Music> _songs = <Music>[];
  ja.LoopMode _loopMode = ja.LoopMode.one;

  /// Evita que las emisiones tardías del player re-publiquen la notificación
  /// después de detener (el servicio puede seguir vivo por estar enlazado).
  bool _isStopped = false;

  /// Índice de la última canción publicada en la notificación.
  ///
  /// Se usa para detectar cambios de índice que no disparan
  /// `currentIndexStream` de forma fiable (p. ej. cuando just_audio avanza
  /// automáticamente al terminar una pista en modo "repetir todas").
  int? _lastPublishedIndex;

  ja.AudioPlayer get player => _player;
  List<Music> get songs => List<Music>.unmodifiable(_songs);
  bool get repeatOne => _loopMode == ja.LoopMode.one;
  bool get hasQueue => _songs.isNotEmpty;

  Music? get currentSong {
    final index = _player.currentIndex;
    if (index == null || index < 0 || index >= _songs.length) return null;
    return _songs[index];
  }

  /// Carga una cola completa. La canción inicial se elige por índice.
  Future<void> playSongs(
    List<Music> songs, {
    required int initialIndex,
    required ja.LoopMode loopMode,
    bool autoPlay = false,
  }) async {
    if (songs.isEmpty) return;
    final index = initialIndex.clamp(0, songs.length - 1);

    _isStopped = false;
    await _player.stop();
    _songs = List<Music>.of(songs);
    _loopMode = loopMode;
    await _player.setLoopMode(loopMode);
    await _player.setAudioSources(
      _songs.map((song) => ja.AudioSource.file(song.filePath)).toList(),
      initialIndex: index,
    );

    queue.add(await Future.wait(_songs.map(_toMediaItem)));
    mediaItem.add(await _toMediaItem(_songs[index]));
    _broadcastState(_player.playerState);
    if (autoPlay) await play();
  }

  /// Alterna entre repetir la canción actual y repetir toda la cola.
  Future<void> toggleLoopMode() async {
    await setLoopMode(
      _loopMode == ja.LoopMode.one ? ja.LoopMode.all : ja.LoopMode.one,
    );
  }

  Future<void> setLoopMode(ja.LoopMode mode) async {
    _loopMode = mode;
    await _player.setLoopMode(mode);
    _broadcastState(_player.playerState);
  }

  Future<void> playAt(int index) async {
    if (index < 0 || index >= _songs.length) return;
    // Reactiva las emisiones por si se venía de un `stop()` (X).
    _isStopped = false;
    await _player.seek(Duration.zero, index: index);
    // Garantiza que la notificación cambie de canción aunque el stream de
    // índices tarde en emitir (p. ej. al saltar desde el sheet de playlist).
    await _publishIndex(index);
    await play();
  }

  @override
  Future<void> play() async {
    if (_songs.isEmpty) return;
    // Reactiva las emisiones de estado que `stop()` había bloqueado.
    _isStopped = false;
    await _player.play();
    _broadcastState(_player.playerState);
  }

  @override
  Future<void> pause() async {
    await _player.pause();
    _broadcastState(_player.playerState);
  }

  /// La X de la notificación: detiene la reproducción y retira la notificación.
  ///
  /// No se emite el estado `idle` porque `audio_service` destruye el servicio
  /// en ese caso y ya no puede volver a mostrar la notificación en la misma
  /// sesión (habría que reiniciar la app). En su lugar se deja el servicio en
  /// pausa y se cancela la notificación desde el lado nativo; así, al volver a
  /// reproducir, la notificación aparece de nuevo.
  @override
  Future<void> stop() async {
    _isStopped = true;
    await _player.stop();
    playbackState.add(playbackState.value.copyWith(
      controls: <MediaControl>[MediaControl.play, closeNotificationControl],
      playing: false,
      processingState: AudioProcessingState.ready,
      updatePosition: Duration.zero,
      queueIndex: null,
    ));
    // `audio_service` puede re-publicar la notificación al procesar el estado
    // anterior; se espera un instante antes de cancelarla.
    await Future<void>.delayed(const Duration(milliseconds: 500));
    try {
      await _notificationChannel.invokeMethod<void>('cancelAudioNotification');
    } catch (_) {
      // Sin canal nativo (p. ej. tests) no hay nada que cancelar.
    }
  }

  @override
  Future<void> seek(Duration position) => _player.seek(position);

  @override
  Future<void> skipToQueueItem(int index) async {
    if (index < 0 || index >= _songs.length) return;
    await _player.seek(Duration.zero, index: index);
    await _publishIndex(index);
  }

  @override
  Future<void> skipToNext() async {
    await _player.seekToNext();
    final index = _player.currentIndex;
    if (index != null) await _publishIndex(index);
  }

  @override
  Future<void> skipToPrevious() async {
    await _player.seekToPrevious();
    final index = _player.currentIndex;
    if (index != null) await _publishIndex(index);
  }

  /// Actualiza la canción mostrada en la notificación (título, artista, arte).
  Future<void> _publishIndex(int index) async {
    if (index < 0 || index >= _songs.length) return;
    mediaItem.add(await _toMediaItem(_songs[index]));
    _broadcastState(_player.playerState);
  }

  void _onIndexChanged(int? index) {
    if (index == null) return;
    _publishIndex(index);
  }

  void _broadcastState(ja.PlayerState state) {
    if (_isStopped) return;

    // Sincroniza la canción mostrada en la notificación con el índice actual
    // del reproductor. Esto cubre el avance automático al terminar una pista:
    // `currentIndexStream` no siempre emite de forma fiable en ese caso, así
    // que nos aseguramos aquí de que el mediaItem (título, artista, arte)
    // refleje la canción que está sonando.
    final index = _player.currentIndex;
    if (index != null &&
        index >= 0 &&
        index < _songs.length &&
        index != _lastPublishedIndex) {
      _lastPublishedIndex = index;
      // No se awaita: _broadcastState es síncrono (llamado desde un stream).
      _publishIndex(index);
    }

    final playing =
        state.playing && state.processingState != ja.ProcessingState.completed;
    playbackState.add(playbackState.value.copyWith(
      controls: <MediaControl>[
        if (playing) MediaControl.pause else MediaControl.play,
        closeNotificationControl,
      ],
      androidCompactActionIndices: const <int>[0, 1],
      systemActions: const <MediaAction>{MediaAction.seek},
      processingState: <ja.ProcessingState, AudioProcessingState>{
        ja.ProcessingState.idle: AudioProcessingState.idle,
        ja.ProcessingState.loading: AudioProcessingState.loading,
        ja.ProcessingState.buffering: AudioProcessingState.buffering,
        ja.ProcessingState.ready: AudioProcessingState.ready,
        ja.ProcessingState.completed: AudioProcessingState.completed,
      }[state.processingState] ?? AudioProcessingState.idle,
      playing: playing,
      queueIndex: _player.currentIndex,
      updatePosition: _player.position,
      bufferedPosition: _player.bufferedPosition,
      speed: _player.speed,
    ));
  }

  Future<MediaItem> _toMediaItem(Music song) async {
    return MediaItem(
      id: song.id,
      title: song.title,
      artist: song.artist,
      album: song.album,
      duration: song.duration,
      artUri: await _artworkUri(song),
    );
  }

  /// `Music.artwork` es un data URI: se guarda en caché para que el sistema
  /// pueda cargarlo como archivo. Sin portada se usa la imagen por defecto.
  Future<Uri?> _artworkUri(Music song) async {
    try {
      final directory = await getTemporaryDirectory();
      final safeId = song.id.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_');
      final file = File('${directory.path}/lightning_art_$safeId.jpg');
      if (song.artwork.startsWith('data:')) {
        final bytes = base64Decode(song.artwork.split(',').last);
        await file.writeAsBytes(bytes, flush: true);
        return Uri.file(file.path);
      }
      final fallback = File('${directory.path}/lightning_art_default.png');
      if (!await fallback.exists()) {
        final data = await rootBundle.load('assets/splash_dark.png');
        await fallback.writeAsBytes(data.buffer.asUint8List(), flush: true);
      }
      return Uri.file(fallback.path);
    } catch (_) {
      return null;
    }
  }
}
