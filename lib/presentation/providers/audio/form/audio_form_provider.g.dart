// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_form_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AudioForm)
final audioFormProvider = AudioFormProvider._();

final class AudioFormProvider
    extends $NotifierProvider<AudioForm, AudioFormState> {
  AudioFormProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioFormProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioFormHash();

  @$internal
  @override
  AudioForm create() => AudioForm();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AudioFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AudioFormState>(value),
    );
  }
}

String _$audioFormHash() => r'3c85669defeb1449eca81eb7da77238fa66c4186';

abstract class _$AudioForm extends $Notifier<AudioFormState> {
  AudioFormState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AudioFormState, AudioFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AudioFormState, AudioFormState>,
              AudioFormState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
