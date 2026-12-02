import 'package:formz/formz.dart';

enum TitleInputError { empty, lenght }

class TitleInput extends FormzInput<String, TitleInputError> {
  const TitleInput.pure() : super.pure('');
  const TitleInput.dirty([super.value = '']) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) {
      return null;
    }
    if (displayError == TitleInputError.empty) {
      return 'Este campo es requerido';
    }
    if (displayError == TitleInputError.lenght) {
      return 'Minimo 2 caracteres';
    }
    return null;
  }

  @override
  TitleInputError? validator(String value) {
    if (value.isEmpty) {
      return TitleInputError.empty;
    }
    if (value.trim().length < 2) {
      return TitleInputError.lenght;
    }
    return null;
  }
}
