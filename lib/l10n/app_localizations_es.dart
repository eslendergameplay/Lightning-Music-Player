// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get playerTitle => 'Reproductor';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get termsTitle => 'Términos y Condiciones';

  @override
  String get exit => 'Salir';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get delete => 'Eliminar';

  @override
  String get retry => 'Reintentar';

  @override
  String get options => 'Opciones';

  @override
  String get rename => 'Renombrar';

  @override
  String get close => 'Cerrar';

  @override
  String get refreshTooltip => 'Actualizar';

  @override
  String get nameLabel => 'Nombre';

  @override
  String get tabFolders => 'Carpetas';

  @override
  String get tabArtists => 'Artistas';

  @override
  String get tabPlaylists => 'Playlists';

  @override
  String get tabSongs => 'Canciones';

  @override
  String get allSongs => 'Todas las canciones';

  @override
  String get songsEmpty =>
      'No hay canciones. Elige carpetas con música en la pestaña Carpetas.';

  @override
  String get hideSongTitle => 'Ocultar canción';

  @override
  String get hideSongBody =>
      'Se ocultará de la lista hasta que recargues la biblioteca. El archivo no se borra del dispositivo.';

  @override
  String get hideAction => 'Ocultar';

  @override
  String get showAction => 'Mostrar';

  @override
  String songCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count canciones',
      one: '1 canción',
      zero: '0 canciones',
    );
    return '$_temp0';
  }

  @override
  String get unknownArtist => 'Artista desconocido';

  @override
  String get foldersEmpty => 'No se encontraron carpetas con audio';

  @override
  String get foldersError => 'No se pudieron leer las carpetas.';

  @override
  String foldersHeader(int selected, int total) {
    return 'Carpetas de audio ($selected/$total)';
  }

  @override
  String get rescanTooltip => 'Volver a escanear';

  @override
  String get allAction => 'Todas';

  @override
  String get openPermissionSettings => 'Abrir ajustes de permisos';

  @override
  String folderSubtitle(int count, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count canciones',
      one: '1 canción',
      zero: '0 canciones',
    );
    return '$_temp0 · $path';
  }

  @override
  String get artistsEmpty =>
      'No hay artistas. Elige carpetas con música en la pestaña Carpetas.';

  @override
  String get artistNoSongs => 'No hay canciones de este artista';

  @override
  String get playlistsEmpty => 'Todavía no tienes playlists';

  @override
  String get newPlaylist => 'Nueva playlist';

  @override
  String get renamePlaylist => 'Renombrar playlist';

  @override
  String get deletePlaylist => 'Eliminar playlist';

  @override
  String deletePlaylistConfirm(String name) {
    return '¿Eliminar \"$name\"?';
  }

  @override
  String get playlistGone => 'Esta playlist ya no existe';

  @override
  String get playlistNoSongs =>
      'Esta playlist no tiene canciones.\nUsa el botón de playlist en una canción.';

  @override
  String get playlistTitle => 'Playlist';

  @override
  String get addToPlaylist => 'Agregar a una playlist';

  @override
  String addedToPlaylist(String name) {
    return 'Agregada a $name';
  }

  @override
  String get createNewPlaylist => 'Crear nueva playlist';

  @override
  String get editAction => 'Editar';

  @override
  String get addToPlaylistShort => 'Agregar a playlist';

  @override
  String get hideFromList => 'Ocultar de la lista';

  @override
  String get editMetadata => 'Editar Metadatos';

  @override
  String get titleLabel => 'Título';

  @override
  String get artistLabel => 'Artista';

  @override
  String get termsBody =>
      '1. Aceptación de los términos\n\nAl usar Lightning Music, aceptas estos términos y condiciones. Si no estás de acuerdo, no uses la aplicación.\n\n2. Uso de la aplicación\n\nLightning Music es una aplicación local para reproducir archivos de audio almacenados en tu dispositivo. No subimos ni compartimos tus archivos con terceros.\n\n3. Archivos de audio\n\nTú eres responsable de los archivos de audio que agregues a la aplicación. Asegúrate de tener los derechos necesarios para reproducirlos.\n\n4. Metadatos\n\nPuedes editar el título y el artista de las canciones. El resto de los metadatos (álbum, género, año, portada) se leen como solo lectura.\n\n5. Permisos\n\nLa aplicación solicita permisos para acceder a los archivos de audio de tu dispositivo. Puedes revocarlos en cualquier momento desde la configuración de tu dispositivo.\n\n6. Descargo de responsabilidad\n\nLa aplicación se proporciona \"tal cual\" sin garantías de ningún tipo. No nos hacemos responsables por daños o pérdidas derivados del uso de la aplicación.\n\n7. Cambios a los términos\n\nPodemos actualizar estos términos en cualquier momento. Te notificaremos de cualquier cambio significativo.\n\n8. Contacto\n\nSi tienes preguntas sobre estos términos, contáctanos.';

  @override
  String get termsAccept => 'Entendido';

  @override
  String get playerPlaylistTitle => 'Canciones de la playlist';

  @override
  String get playerNoTitle => 'Sin título';

  @override
  String get playerUnknownArtist => 'Artista desconocido';

  @override
  String get playerQueueTooltip => 'Canciones de la playlist';

  @override
  String get playerViewSongsTooltip => 'Ver canciones';

  @override
  String get repeatOneTooltip => 'Repetir canción';

  @override
  String get repeatAllTooltip => 'Repetir playlist';

  @override
  String get noActivePlaylist => 'No hay playlist activa';

  @override
  String get equalizerTitle => 'Equalizer';

  @override
  String get equalizerNormal => 'Normal';

  @override
  String get equalizerNormalSubtitle => 'Ecualización plana por defecto';

  @override
  String get equalizerBass => 'Bass Boost';

  @override
  String get equalizerBassSubtitle => 'Refuerza los graves';

  @override
  String get equalizerVocal => 'Vocal';

  @override
  String get equalizerVocalSubtitle => 'Resalta las voces';

  @override
  String get equalizerTreble => 'Treble Boost';

  @override
  String get equalizerTrebleSubtitle => 'Refuerza los agudos';

  @override
  String get equalizerFlat => 'Flat';

  @override
  String get equalizerFlatSubtitle => 'Respuesta plana';

  @override
  String get lyricsNone => 'No hay letras disponibles para esta canción';

  @override
  String lyricsPlaying(String title) {
    return 'Reproduciendo: $title';
  }

  @override
  String lyricsArtist(String artist) {
    return 'Artista: $artist';
  }

  @override
  String get lyricsSelectSong => 'Selecciona una canción para ver las letras';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsDarkMode => 'Modo oscuro';

  @override
  String get settingsDarkModeSubtitle => 'Cambiar entre tema claro y oscuro';

  @override
  String get settingsPreferences => 'Preferencias';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsPermissions => 'Permisos';

  @override
  String get settingsAudioAccess => 'Acceso a archivos de audio';

  @override
  String get settingsChecking => 'Comprobando…';

  @override
  String get settingsGranted => 'Concedido';

  @override
  String get settingsNotGranted => 'No concedido. Toca para solicitarlo.';

  @override
  String get settingsMediaNotifications => 'Notificaciones multimedia';

  @override
  String get settingsSystemSettings => 'Ajustes del sistema';

  @override
  String get settingsSystemSettingsSubtitle => 'Cambiar permisos desde Android';

  @override
  String get settingsSelectFolders => 'Seleccionar carpetas';

  @override
  String get settingsSelectFoldersSubtitle =>
      'Elige las carpetas en la pestaña Carpetas';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get languageDialogTitle => 'Seleccionar idioma';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageEnglish => 'English';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get languageFrench => 'Français';

  @override
  String get splashTagline => 'App De Música De Lightning Music';

  @override
  String get errorLibraryTimeout =>
      'La biblioteca tardó demasiado en cargar. Pulsa Reintentar.';

  @override
  String get errorLibraryLoad => 'No se pudo cargar la biblioteca.';

  @override
  String get errorAddSong => 'No se pudo agregar la canción.';

  @override
  String get errorSaveMetadata => 'No se pudieron guardar los metadatos.';

  @override
  String get errorHideSong => 'No se pudo ocultar la canción.';

  @override
  String get errorLoadSong => 'No se pudo cargar la canción.';

  @override
  String get errorLoadPlaylist => 'No se pudo cargar la playlist.';

  @override
  String get errorPlay => 'No se pudo reproducir.';

  @override
  String get errorPause => 'No se pudo pausar la reproducción.';

  @override
  String get errorStop => 'No se pudo detener la reproducción.';

  @override
  String get errorSeek => 'No se pudo cambiar la posición.';

  @override
  String get errorVolume => 'No se pudo ajustar el volumen.';

  @override
  String get errorChangeSong => 'No se pudo cambiar de canción.';

  @override
  String get errorNoNextSong => 'No hay siguiente canción';

  @override
  String get errorNoPreviousSong => 'No hay canción anterior';

  @override
  String get errorAudioOperation =>
      'No se pudo completar la operación con el audio.';

  @override
  String get errorUpdateSong => 'No se pudo actualizar la canción.';

  @override
  String get errorDeleteSong => 'No se pudo eliminar la canción.';

  @override
  String get errorNoNewMetadata => 'No hay metadatos nuevos para guardar.';

  @override
  String get errorNoPermissionModify =>
      'No diste permiso para modificar el archivo.';

  @override
  String get errorPlaylistExists => 'Ya existe una playlist con ese nombre.';

  @override
  String get errorDeviceNoResponse =>
      'El dispositivo no devolvió una respuesta válida.';

  @override
  String get errorReadAudio => 'No se pudo leer el archivo de audio.';

  @override
  String get errorPermissionWrite =>
      'No se pudo pedir permiso para modificar el audio.';

  @override
  String get errorCleanTemp => 'No se pudo limpiar el archivo temporal.';

  @override
  String get errorWriteOperation =>
      'No se pudo completar la operación de escritura.';

  @override
  String get errorAndroid11 =>
      'La edición de metadatos requiere Android 11 o superior.';

  @override
  String get errorWriteUnavailable =>
      'La escritura de metadatos no está disponible en este dispositivo.';

  @override
  String get errorInvalidAudioId => 'Identificador de audio no válido.';
}
