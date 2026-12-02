
import 'package:lightning_player/infraestructure/errors/general/general_errors.dart';

/// Tipos de errores de la aplicación.
enum ErrorCase {
  notFound,
  permissionDenied,
  unsupportedFormat,
  metadataError,
  invalidDate,
  emptyField,
  ioError,
  unexpected,
  alreadyExists,
  pickerError,
}

/// Convierte un ErrorCase en un CustomError con mensaje personalizado.
CustomError handleError(ErrorCase errorCase, {Object? cause, int? errorCode, String? code}) {
  switch (errorCase) {
    case ErrorCase.notFound:
      return CustomError(
        'No se encontró el archivo o recurso solicitado.',
        errorCode ?? 404,
        code,
      );
    case ErrorCase.permissionDenied:
      return CustomError(
        'No se tienen permisos para acceder al archivo o carpeta.',
        errorCode ?? 403,
        code,
      );
    case ErrorCase.unsupportedFormat:
      return CustomError(
        'El formato de archivo no es soportado.',
        errorCode ?? 415,
        code,
      );
    case ErrorCase.metadataError:
      return CustomError(
        'Error al leer o escribir los metadatos de audio.',
        errorCode ?? 500,
        code,
      );
    case ErrorCase.invalidDate:
      return CustomError(
        'Formato de fecha inválido. Use YYYY-MM-DD.',
        errorCode ?? 422,
        code,
      );
    case ErrorCase.emptyField:
      return CustomError(
        'Este campo es requerido y no puede estar vacío.',
        errorCode ?? 400,
        code,
      );
    case ErrorCase.ioError:
      return CustomError(
        'Error de entrada/salida al leer o escribir el archivo.',
        errorCode ?? 500,
        code,
      );
    case ErrorCase.unexpected:
      return CustomError(
        'Ocurrió un error inesperado: ${cause?.toString() ?? ''}',
        errorCode ?? 7,
        code,
      );
    case ErrorCase.alreadyExists:
      return CustomError(
        'La canción ya existe en la lista.',
        errorCode ?? 409,
        code,
      );
    case ErrorCase.pickerError:
      return CustomError(
        'Error al seleccionar la carpeta o archivo de audio.',
        errorCode ?? 500,
        code,
      );
  }
}

/// Lanza un CustomError personalizado según el ErrorCase.
Never throwError(ErrorCase errorCase, {Object? cause, int? errorCode, String? code}) {
  throw handleError(errorCase, cause: cause, errorCode: errorCode, code: code);
}
