import 'dart:io';

import 'package:just_audio/just_audio.dart' as ja;
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/config/helpers/app_l10n.dart';
import 'package:lightning_player/infraestructure/services/audio_player_service.dart';
import 'package:lightning_player/infraestructure/errors/general/general_errors.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'player_provider.g.dart';

/// Estado del reproductor con cola, canción actual, repetición y progreso.
class PlayerState {
  final Music? currentSong;
  final bool isPlaying;
  final bool isPaused;
  final Duration position;
  final Duration? duration;
  final double volume;
  final String? message;
  final bool isLoading;
  final List<Music> queue;
  final int currentIndex;
  final bool repeatOne;        // true = repetir una, false = repetir todas
  final String? playlistId;
  final String? playlistName;
  final String? equalizerProfile;

  PlayerState({
    this.currentSong,
    this.isPlaying = false,
    this.isPaused = false,
    this.position = Duration.zero,
    this.duration,
    this.volume = 1.0,
    this.message,
    this.isLoading = false,
    this.queue = const <Music>[],
    this.currentIndex = -1,
    this.repeatOne = true,
    this.playlistId,
    this.playlistName,
    this.equalizerProfile,
  });

  PlayerState copyWith({
    Music? currentSong,
    bool? isPlaying,
    bool? isPaused,
    Duration? position,
    Duration? duration,
    double? volume,
    String? message,
    bool? isLoading,
    List<Music>? queue,
    int? currentIndex,
    bool? repeatOne,
    String? playlistId,
    String? playlistName,
    String? equalizerProfile,
  }) {
    return PlayerState(
      currentSong: currentSong ?? this.currentSong,
      isPlaying: isPlaying ?? this.isPlaying,
      isPaused: isPaused ?? this.isPaused,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      volume: volume ?? this.volume,
      message: message ?? this.message,
      isLoading: isLoading ?? this.isLoading,
      queue: queue ?? this.queue,
      currentIndex: currentIndex ?? this.currentIndex,
      repeatOne: repeatOne ?? this.repeatOne,
      playlistId: playlistId ?? this.playlistId,
      playlistName: playlistName ?? this.playlistName,
      equalizerProfile: equalizerProfile ?? this.equalizerProfile,
    );
  }
}

/// Notificador del reproductor: gestiona la cola, el reproductor nativo y los
/// estados de reproducción.
@Riverpod(keepAlive: true)
class PlayerNotifier extends _$PlayerNotifier {
  bool _subscribed = false;

  @override
  PlayerState build() {
    return PlayerState();
  }

  ja.AudioPlayer get _player => AudioPlayerService().player;
  AudioPlayerService get _service => AudioPlayerService();

  /// Escucha posición, duración y estado del reproductor nativo.
  void _subscribeToPlayer() {
    if (_subscribed) return;
    _subscribed = true;

    final player = _player;
    player.positionStream.listen((position) {
      state = state.copyWith(position: position);
    });
    player.durationStream.listen((duration) {
      if (duration != null) state = state.copyWith(duration: duration);
    });
    player.playerStateStream.listen((playerState) {
      state = state.copyWith(
        isPlaying: playerState.playing &&
            playerState.processingState != ja.ProcessingState.completed,
        isPaused: !playerState.playing &&
            playerState.processingState == ja.ProcessingState.ready,
      );
      // Al cambiar de canción por la cola (next/previous/skip), reflejarla.
      // El stream puede emitir antes de que la cola esté cargada en el estado;
      // sin esta guarda, `clamp(0, -1)` lanzaría un error.
      final index = _player.currentIndex;
      if (index != null &&
          state.queue.isNotEmpty &&
          state.currentIndex != index) {
        final idx = index.clamp(0, state.queue.length - 1);
        state = state.copyWith(
          currentIndex: idx,
          currentSong: state.queue[idx],
        );
      }
    });

    // Red de seguridad: cuando just_audio avanza automáticamente al terminar
    // una pista (repeat all), currentIndexStream emite el nuevo índice aunque
    // playerStateStream aún no lo haya reflejado. Así currentSong y
    // currentIndex se actualizan inmediatamente en la UI sin necesidad de
    // pausar y dar play.
    player.currentIndexStream.listen((index) {
      if (index == null || state.queue.isEmpty) return;
      if (state.currentIndex != index) {
        final idx = index.clamp(0, state.queue.length - 1);
        state = state.copyWith(
          currentIndex: idx,
          currentSong: state.queue[idx],
          position: Duration.zero,
          duration: state.queue[idx].duration,
        );
      }
    });

    // Segunda red de seguridad: sequenceStateStream emite el estado completo
    // de la cola con el índice actual, lo que cubre casos donde
    // currentIndexStream no emite de forma fiable.
    player.sequenceStateStream.listen((sequenceState) {
      final index = sequenceState.currentIndex;
      if (index == null || state.queue.isEmpty) return;
      if (state.currentIndex != index) {
        final idx = index.clamp(0, state.queue.length - 1);
        state = state.copyWith(
          currentIndex: idx,
          currentSong: state.queue[idx],
          position: Duration.zero,
          duration: state.queue[idx].duration,
        );
      }
    });
  }

  /// Carga una sola canción (cola de 1, repetir una por defecto).
  Future<void> loadSong(Music song) async {
    // Refleja la canción de inmediato: la UI no espera a `just_audio`.
    state = state.copyWith(
      currentSong: song,
      queue: [song],
      currentIndex: 0,
      repeatOne: true,
      playlistId: null,
      playlistName: null,
      isPlaying: false,
      isPaused: false,
      position: Duration.zero,
      duration: song.duration,
      isLoading: true,
    );
    try {
      _subscribeToPlayer();
      final audioFile = File(song.filePath);
      if (!await audioFile.exists()) {
        throw CustomError(appL10n.errorLoadSong, 404);
      }

      await _service.playSongs(
        [song],
        initialIndex: 0,
        loopMode: ja.LoopMode.one,
        autoPlay: false,
      );
      state = state.copyWith(
        currentSong: song,
        currentIndex: 0,
        duration: song.duration,
        isLoading: false,
      );
    } on CustomError catch (e) {
      state = state.copyWith(isLoading: false, message: e.message);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        message: appL10n.errorLoadSong,
      );
    }
  }

  /// Carga una playlist completa y (opcionalmente) comienza a reproducirla.
  Future<void> loadPlaylist({
    required List<Music> songs,
    required int initialIndex,
    required bool repeatOne,
    String? playlistId,
    String? playlistName,
    bool autoPlay = false,
  }) async {
    if (songs.isEmpty) return;
    final index = initialIndex.clamp(0, songs.length - 1);
    // Refleja la playlist y la canción de inmediato: la UI no espera a
    // `just_audio` (que tarda en cargar colas grandes).
    state = state.copyWith(
      currentSong: songs[index],
      queue: List<Music>.of(songs),
      currentIndex: index,
      repeatOne: repeatOne,
      playlistId: playlistId,
      playlistName: playlistName,
      isPlaying: autoPlay,
      isPaused: false,
      position: Duration.zero,
      duration: songs[index].duration,
      isLoading: true,
    );
    try {
      _subscribeToPlayer();
      await _service.playSongs(
        songs,
        initialIndex: initialIndex,
        loopMode: repeatOne ? ja.LoopMode.one : ja.LoopMode.all,
        autoPlay: autoPlay,
      );
      state = state.copyWith(
        currentSong: songs[index],
        currentIndex: index,
        duration: songs[index].duration,
        position: Duration.zero,
        isLoading: false,
      );
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        message: appL10n.errorLoadPlaylist,
      );
    }
  }

  /// Inicia o reanuda la reproducción de la cola actual.
  Future<void> play() async {
    state = state.copyWith(isLoading: true);
    try {
      final duration = _player.duration;
      final debeReiniciar =
          duration != null && _player.position >= duration;
      if (debeReiniciar) {
        await _player.seek(Duration.zero);
      }

      // just_audio_background gestiona la notificación automáticamente
      // cuando se inicia la reproducción.
      await _service.play();
      state = state.copyWith(
        isPlaying: true,
        isPaused: false,
        position: debeReiniciar ? Duration.zero : state.position,
        isLoading: false,
      );
    } on CustomError catch (e) {
      state = state.copyWith(isLoading: false, message: e.message);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        message: appL10n.errorPlay,
      );
    }
  }

  /// Pausa la reproducción actual.
  Future<void> pause() async {
    state = state.copyWith(isLoading: true);
    try {
      // just_audio_background gestiona la notificación automáticamente.
      await _service.pause();
      state = state.copyWith(isPlaying: false, isPaused: true, isLoading: false);
    } on CustomError catch (e) {
      state = state.copyWith(isLoading: false, message: e.message);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        message: appL10n.errorPause,
      );
    }
  }

  /// Detiene la reproducción, vacía la cola y quita la notificación.
  Future<void> stop() async {
    state = state.copyWith(isLoading: true);
    try {
      // just_audio_background gestiona la notificación automáticamente al detener.
      await _service.stop();
      state = state.copyWith(
        isPlaying: false,
        isPaused: false,
        position: Duration.zero,
        queue: <Music>[],
        currentIndex: -1,
        currentSong: null,
        playlistId: null,
        playlistName: null,
        isLoading: false,
      );
    } on CustomError catch (e) {
      state = state.copyWith(isLoading: false, message: e.message);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        message: appL10n.errorStop,
      );
    }
  }

  /// Busca a una posición específica en la canción actual.
  Future<void> seek(Duration position) async {
    state = state.copyWith(isLoading: true);
    try {
      await _player.seek(position);
      state = state.copyWith(position: position, isLoading: false);
    } on CustomError catch (e) {
      state = state.copyWith(isLoading: false, message: e.message);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        message: appL10n.errorSeek,
      );
    }
  }

  /// Ajusta el volumen de reproducción (0.0 a 1.0).
  Future<void> setVolume(double volume) async {
    state = state.copyWith(isLoading: true);
    try {
      final clampedVolume = volume.clamp(0.0, 1.0);
      await _player.setVolume(clampedVolume);
      state = state.copyWith(volume: clampedVolume, isLoading: false);
    } on CustomError catch (e) {
      state = state.copyWith(isLoading: false, message: e.message);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        message: appL10n.errorVolume,
      );
    }
  }

  /// Alterna entre play y pausa.
  Future<void> togglePlayPause() async {
    if (state.isPaused || !state.isPlaying) {
      await play();
    } else {
      await pause();
    }
  }

  /// Alterna entre repetir la canción actual y repetir toda la cola.
  Future<void> toggleRepeat() async {
    state = state.copyWith(repeatOne: !state.repeatOne);
    await _service.toggleLoopMode();
  }

  /// Pasa a la siguiente canción de la cola (respetando la playlist activa).
  Future<void> nextSong() async {
    if (state.queue.isEmpty) {
      state = state.copyWith(message: appL10n.errorNoNextSong);
      return;
    }
    await _player.seekToNext();
    _onIndexChangedAfterSkip();
  }

  /// Vuelve a la canción anterior de la cola.
  Future<void> previousSong() async {
    if (state.queue.isEmpty) {
      state = state.copyWith(message: appL10n.errorNoPreviousSong);
      return;
    }
    await _player.seekToPrevious();
    _onIndexChangedAfterSkip();
  }

  /// Salta a una canción de la cola activa.
  Future<void> playAt(int index) async {
    if (index < 0 || index >= state.queue.length) return;
    final idx = index.clamp(0, state.queue.length - 1);
    final song = state.queue[idx];

    // Refleja el cambio de inmediato: título, artista, portada y duración se
    // actualizan sin esperar a que just_audio cambie de pista.
    state = state.copyWith(
      currentIndex: idx,
      currentSong: song,
      position: Duration.zero,
      duration: song.duration,
      isPlaying: true,
      isPaused: false,
    );

    try {
      // Si está en repetir una, cambiar a repetir todas para permitir el salto
      // a otra canción sin que just_audio se quede bloqueado en LoopMode.one.
      if (state.repeatOne) {
        state = state.copyWith(repeatOne: false);
        await _service.toggleLoopMode();
      }
      await _service.playAt(idx);
      await play();
    } on CustomError catch (e) {
      state = state.copyWith(message: e.message);
    } catch (_) {
      state = state.copyWith(message: appL10n.errorChangeSong);
    }
  }

  /// Establece el perfil de equalizer seleccionado.
  Future<void> setEqualizerProfile(String profile) async {
    state = state.copyWith(equalizerProfile: profile);
  }

  /// Limpia el mensaje de estado.
  Future<void> clearMessage() async {
    state = state.copyWith(message: '');
  }

  void _onIndexChangedAfterSkip() {
    _player.currentIndexStream.first.then((index) {
      if (index == null || state.queue.isEmpty) return;
      final idx = index.clamp(0, state.queue.length - 1);
      state = state.copyWith(
        currentIndex: idx,
        currentSong: state.queue[idx],
      );
    });
  }
}

/// Proveedor del servicio de reproductor de audio.
@Riverpod(keepAlive: true)
AudioPlayerService audioPlayerService(Ref ref) {
  return AudioPlayerService();
}
