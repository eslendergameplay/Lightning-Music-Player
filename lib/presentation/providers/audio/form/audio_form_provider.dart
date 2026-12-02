import 'package:formz/formz.dart';
import 'package:lightning_player/infraestructure/inputs/inputs.dart';
import 'package:lightning_player/presentation/providers/audio/audio_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'audio_form_provider.g.dart';

/// Estado del formulario de edición de metadatos.
class AudioFormState {
  final String title;
  final String artist;
  final bool? isValid;
  final bool? isFormPosted;
  final bool? isPosting;

  AudioFormState({
    this.title = '',
    this.artist = '',
    this.isValid,
    this.isFormPosted,
    this.isPosting,
  });

  AudioFormState copyWith({
    String? title,
    String? artist,
    bool? isValid,
    bool? isFormPosted,
    bool? isPosting,
  }) {
    return AudioFormState(
      title: title ?? this.title,
      artist: artist ?? this.artist,
      isValid: isValid ?? this.isValid,
      isFormPosted: isFormPosted ?? this.isFormPosted,
      isPosting: isPosting ?? this.isPosting,
    );
  }

  bool get isFormValid => isValid == true;
}

// ============================================================================
// Notificador de formulario de edición de metadatos.

@riverpod
class AudioForm extends _$AudioForm {
  @override
  AudioFormState build() {
    return AudioFormState();
  }

  void onTitleChanged(String value) {
    state = state.copyWith(title: value);
  }

  void onArtistChanged(String value) {
    state = state.copyWith(artist: value);
  }

  Future<bool> onFormSubmit(String songId) async {
    _touchEveryField();
    state = state.copyWith(isPosting: true);

    if (!state.isFormValid || state.title.isEmpty || state.artist.isEmpty) {
      state = state.copyWith(isPosting: false, isFormPosted: true);
      return false;
    }

    try {
      final notifier = ref.read(audioProvider.notifier);
      await notifier.editSongMetadata(
        id: songId,
        title: state.title,
        artist: state.artist,
      );
      state = state.copyWith(isFormPosted: true);
      return true;
    } finally {
      if (ref.mounted) {
        state = state.copyWith(isPosting: false);
      }
    }
  }

  void _touchEveryField() {
    final titleInput = TitleInput.dirty(state.title);
    final artistInput = ArtistInput.dirty(state.artist);
    state = state.copyWith(isValid: Formz.validate([titleInput, artistInput]));
  }
}
