import 'package:formz/formz.dart';

enum ArtistInputError { empty, length }

class ArtistInput extends FormzInput<String, ArtistInputError> {
  const ArtistInput.pure() : super.pure('');
  const ArtistInput.dirty([super.value = '']) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) {
      return null;
    }
    if (displayError == ArtistInputError.empty) {
      return 'Este campo es requerido';
    }
    if (displayError == ArtistInputError.length) {
      return 'Este campo es requerido';
    }
    return null;
  }

  @override
  ArtistInputError? validator(String value) {
    if (value.isEmpty) {
      return ArtistInputError.empty;
    }
    if (value.trim().length < 2) {
      return ArtistInputError.length;
    }
    return null;
  }
}
