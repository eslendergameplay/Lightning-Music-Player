
class CustomError implements Exception {
  final String message;
  final int errorCode;
  final String? code;
  CustomError(this.message, this.errorCode, [this.code]);
}

/// Error 401: token vencido o sesión inválida.
/// Extiende de [CustomError] para que los catch lo distingan y renueven token.
class SessionExpiredError extends CustomError {
  SessionExpiredError([String message = 'Debes iniciar sesion'])
    : super(message, 401);
}

class CustomListMessageError implements Exception {
  final List<String> message;
  final int errorCode;
  final String? code;
  CustomListMessageError(this.message, this.errorCode, [this.code]);
}

/// El proveedor OAuth autentico al usuario, pero la cuenta no existe y
/// requiere consentimiento/registro adicional.
class ConsentRequiredError extends CustomError {
  ConsentRequiredError([String message = 'CONSENT_REQUIRED'])
    : super(message, 1);
}

/// Error inesperado (tipo de campo incorrecto, DateTime.parse fallido, null).
/// Extiende de [CustomError] para preservar la causa en el log.
class UnexpectedError extends CustomError {
  final Object cause;

  UnexpectedError(this.cause)
    : super('Ocurrio un error inesperado al procesar la respuesta', 7);

  @override
  String toString() => 'UnexpectedError: $cause';
}
