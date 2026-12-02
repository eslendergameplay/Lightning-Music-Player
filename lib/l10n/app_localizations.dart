import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('pt'),
  ];

  /// No description provided for @playerTitle.
  ///
  /// In es, this message translates to:
  /// **'Reproductor'**
  String get playerTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get settingsTitle;

  /// No description provided for @termsTitle.
  ///
  /// In es, this message translates to:
  /// **'Términos y Condiciones'**
  String get termsTitle;

  /// No description provided for @exit.
  ///
  /// In es, this message translates to:
  /// **'Salir'**
  String get exit;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get delete;

  /// No description provided for @retry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retry;

  /// No description provided for @options.
  ///
  /// In es, this message translates to:
  /// **'Opciones'**
  String get options;

  /// No description provided for @rename.
  ///
  /// In es, this message translates to:
  /// **'Renombrar'**
  String get rename;

  /// No description provided for @close.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get close;

  /// No description provided for @refreshTooltip.
  ///
  /// In es, this message translates to:
  /// **'Actualizar'**
  String get refreshTooltip;

  /// No description provided for @nameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get nameLabel;

  /// No description provided for @tabFolders.
  ///
  /// In es, this message translates to:
  /// **'Carpetas'**
  String get tabFolders;

  /// No description provided for @tabArtists.
  ///
  /// In es, this message translates to:
  /// **'Artistas'**
  String get tabArtists;

  /// No description provided for @tabPlaylists.
  ///
  /// In es, this message translates to:
  /// **'Playlists'**
  String get tabPlaylists;

  /// No description provided for @tabSongs.
  ///
  /// In es, this message translates to:
  /// **'Canciones'**
  String get tabSongs;

  /// No description provided for @allSongs.
  ///
  /// In es, this message translates to:
  /// **'Todas las canciones'**
  String get allSongs;

  /// No description provided for @songsEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay canciones. Elige carpetas con música en la pestaña Carpetas.'**
  String get songsEmpty;

  /// No description provided for @hideSongTitle.
  ///
  /// In es, this message translates to:
  /// **'Ocultar canción'**
  String get hideSongTitle;

  /// No description provided for @hideSongBody.
  ///
  /// In es, this message translates to:
  /// **'Se ocultará de la lista hasta que recargues la biblioteca. El archivo no se borra del dispositivo.'**
  String get hideSongBody;

  /// No description provided for @hideAction.
  ///
  /// In es, this message translates to:
  /// **'Ocultar'**
  String get hideAction;

  /// No description provided for @showAction.
  ///
  /// In es, this message translates to:
  /// **'Mostrar'**
  String get showAction;

  /// No description provided for @songCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{0 canciones} =1{1 canción} other{{count} canciones}}'**
  String songCount(int count);

  /// No description provided for @unknownArtist.
  ///
  /// In es, this message translates to:
  /// **'Artista desconocido'**
  String get unknownArtist;

  /// No description provided for @foldersEmpty.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron carpetas con audio'**
  String get foldersEmpty;

  /// No description provided for @foldersError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron leer las carpetas.'**
  String get foldersError;

  /// No description provided for @foldersHeader.
  ///
  /// In es, this message translates to:
  /// **'Carpetas de audio ({selected}/{total})'**
  String foldersHeader(int selected, int total);

  /// No description provided for @rescanTooltip.
  ///
  /// In es, this message translates to:
  /// **'Volver a escanear'**
  String get rescanTooltip;

  /// No description provided for @allAction.
  ///
  /// In es, this message translates to:
  /// **'Todas'**
  String get allAction;

  /// No description provided for @openPermissionSettings.
  ///
  /// In es, this message translates to:
  /// **'Abrir ajustes de permisos'**
  String get openPermissionSettings;

  /// No description provided for @folderSubtitle.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{0 canciones} =1{1 canción} other{{count} canciones}} · {path}'**
  String folderSubtitle(int count, String path);

  /// No description provided for @artistsEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay artistas. Elige carpetas con música en la pestaña Carpetas.'**
  String get artistsEmpty;

  /// No description provided for @artistNoSongs.
  ///
  /// In es, this message translates to:
  /// **'No hay canciones de este artista'**
  String get artistNoSongs;

  /// No description provided for @playlistsEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no tienes playlists'**
  String get playlistsEmpty;

  /// No description provided for @newPlaylist.
  ///
  /// In es, this message translates to:
  /// **'Nueva playlist'**
  String get newPlaylist;

  /// No description provided for @renamePlaylist.
  ///
  /// In es, this message translates to:
  /// **'Renombrar playlist'**
  String get renamePlaylist;

  /// No description provided for @deletePlaylist.
  ///
  /// In es, this message translates to:
  /// **'Eliminar playlist'**
  String get deletePlaylist;

  /// No description provided for @deletePlaylistConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar \"{name}\"?'**
  String deletePlaylistConfirm(String name);

  /// No description provided for @playlistGone.
  ///
  /// In es, this message translates to:
  /// **'Esta playlist ya no existe'**
  String get playlistGone;

  /// No description provided for @playlistNoSongs.
  ///
  /// In es, this message translates to:
  /// **'Esta playlist no tiene canciones.\nUsa el botón de playlist en una canción.'**
  String get playlistNoSongs;

  /// No description provided for @playlistTitle.
  ///
  /// In es, this message translates to:
  /// **'Playlist'**
  String get playlistTitle;

  /// No description provided for @addToPlaylist.
  ///
  /// In es, this message translates to:
  /// **'Agregar a una playlist'**
  String get addToPlaylist;

  /// No description provided for @addedToPlaylist.
  ///
  /// In es, this message translates to:
  /// **'Agregada a {name}'**
  String addedToPlaylist(String name);

  /// No description provided for @createNewPlaylist.
  ///
  /// In es, this message translates to:
  /// **'Crear nueva playlist'**
  String get createNewPlaylist;

  /// No description provided for @editAction.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get editAction;

  /// No description provided for @addToPlaylistShort.
  ///
  /// In es, this message translates to:
  /// **'Agregar a playlist'**
  String get addToPlaylistShort;

  /// No description provided for @hideFromList.
  ///
  /// In es, this message translates to:
  /// **'Ocultar de la lista'**
  String get hideFromList;

  /// No description provided for @editMetadata.
  ///
  /// In es, this message translates to:
  /// **'Editar Metadatos'**
  String get editMetadata;

  /// No description provided for @titleLabel.
  ///
  /// In es, this message translates to:
  /// **'Título'**
  String get titleLabel;

  /// No description provided for @artistLabel.
  ///
  /// In es, this message translates to:
  /// **'Artista'**
  String get artistLabel;

  /// No description provided for @termsBody.
  ///
  /// In es, this message translates to:
  /// **'1. Aceptación de los términos\n\nAl usar Lightning Music, aceptas estos términos y condiciones. Si no estás de acuerdo, no uses la aplicación.\n\n2. Uso de la aplicación\n\nLightning Music es una aplicación local para reproducir archivos de audio almacenados en tu dispositivo. No subimos ni compartimos tus archivos con terceros.\n\n3. Archivos de audio\n\nTú eres responsable de los archivos de audio que agregues a la aplicación. Asegúrate de tener los derechos necesarios para reproducirlos.\n\n4. Metadatos\n\nPuedes editar el título y el artista de las canciones. El resto de los metadatos (álbum, género, año, portada) se leen como solo lectura.\n\n5. Permisos\n\nLa aplicación solicita permisos para acceder a los archivos de audio de tu dispositivo. Puedes revocarlos en cualquier momento desde la configuración de tu dispositivo.\n\n6. Descargo de responsabilidad\n\nLa aplicación se proporciona \"tal cual\" sin garantías de ningún tipo. No nos hacemos responsables por daños o pérdidas derivados del uso de la aplicación.\n\n7. Cambios a los términos\n\nPodemos actualizar estos términos en cualquier momento. Te notificaremos de cualquier cambio significativo.\n\n8. Contacto\n\nSi tienes preguntas sobre estos términos, contáctanos.'**
  String get termsBody;

  /// No description provided for @termsAccept.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get termsAccept;

  /// No description provided for @playerPlaylistTitle.
  ///
  /// In es, this message translates to:
  /// **'Canciones de la playlist'**
  String get playerPlaylistTitle;

  /// No description provided for @playerNoTitle.
  ///
  /// In es, this message translates to:
  /// **'Sin título'**
  String get playerNoTitle;

  /// No description provided for @playerUnknownArtist.
  ///
  /// In es, this message translates to:
  /// **'Artista desconocido'**
  String get playerUnknownArtist;

  /// No description provided for @playerQueueTooltip.
  ///
  /// In es, this message translates to:
  /// **'Canciones de la playlist'**
  String get playerQueueTooltip;

  /// No description provided for @playerViewSongsTooltip.
  ///
  /// In es, this message translates to:
  /// **'Ver canciones'**
  String get playerViewSongsTooltip;

  /// No description provided for @repeatOneTooltip.
  ///
  /// In es, this message translates to:
  /// **'Repetir canción'**
  String get repeatOneTooltip;

  /// No description provided for @repeatAllTooltip.
  ///
  /// In es, this message translates to:
  /// **'Repetir playlist'**
  String get repeatAllTooltip;

  /// No description provided for @noActivePlaylist.
  ///
  /// In es, this message translates to:
  /// **'No hay playlist activa'**
  String get noActivePlaylist;

  /// No description provided for @equalizerTitle.
  ///
  /// In es, this message translates to:
  /// **'Equalizer'**
  String get equalizerTitle;

  /// No description provided for @equalizerNormal.
  ///
  /// In es, this message translates to:
  /// **'Normal'**
  String get equalizerNormal;

  /// No description provided for @equalizerNormalSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Ecualización plana por defecto'**
  String get equalizerNormalSubtitle;

  /// No description provided for @equalizerBass.
  ///
  /// In es, this message translates to:
  /// **'Bass Boost'**
  String get equalizerBass;

  /// No description provided for @equalizerBassSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Refuerza los graves'**
  String get equalizerBassSubtitle;

  /// No description provided for @equalizerVocal.
  ///
  /// In es, this message translates to:
  /// **'Vocal'**
  String get equalizerVocal;

  /// No description provided for @equalizerVocalSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Resalta las voces'**
  String get equalizerVocalSubtitle;

  /// No description provided for @equalizerTreble.
  ///
  /// In es, this message translates to:
  /// **'Treble Boost'**
  String get equalizerTreble;

  /// No description provided for @equalizerTrebleSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Refuerza los agudos'**
  String get equalizerTrebleSubtitle;

  /// No description provided for @equalizerFlat.
  ///
  /// In es, this message translates to:
  /// **'Flat'**
  String get equalizerFlat;

  /// No description provided for @equalizerFlatSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Respuesta plana'**
  String get equalizerFlatSubtitle;

  /// No description provided for @lyricsNone.
  ///
  /// In es, this message translates to:
  /// **'No hay letras disponibles para esta canción'**
  String get lyricsNone;

  /// No description provided for @lyricsPlaying.
  ///
  /// In es, this message translates to:
  /// **'Reproduciendo: {title}'**
  String lyricsPlaying(String title);

  /// No description provided for @lyricsArtist.
  ///
  /// In es, this message translates to:
  /// **'Artista: {artist}'**
  String lyricsArtist(String artist);

  /// No description provided for @lyricsSelectSong.
  ///
  /// In es, this message translates to:
  /// **'Selecciona una canción para ver las letras'**
  String get lyricsSelectSong;

  /// No description provided for @settingsTheme.
  ///
  /// In es, this message translates to:
  /// **'Tema'**
  String get settingsTheme;

  /// No description provided for @settingsDarkMode.
  ///
  /// In es, this message translates to:
  /// **'Modo oscuro'**
  String get settingsDarkMode;

  /// No description provided for @settingsDarkModeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Cambiar entre tema claro y oscuro'**
  String get settingsDarkModeSubtitle;

  /// No description provided for @settingsPreferences.
  ///
  /// In es, this message translates to:
  /// **'Preferencias'**
  String get settingsPreferences;

  /// No description provided for @settingsLanguage.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get settingsLanguage;

  /// No description provided for @settingsPermissions.
  ///
  /// In es, this message translates to:
  /// **'Permisos'**
  String get settingsPermissions;

  /// No description provided for @settingsAudioAccess.
  ///
  /// In es, this message translates to:
  /// **'Acceso a archivos de audio'**
  String get settingsAudioAccess;

  /// No description provided for @settingsChecking.
  ///
  /// In es, this message translates to:
  /// **'Comprobando…'**
  String get settingsChecking;

  /// No description provided for @settingsGranted.
  ///
  /// In es, this message translates to:
  /// **'Concedido'**
  String get settingsGranted;

  /// No description provided for @settingsNotGranted.
  ///
  /// In es, this message translates to:
  /// **'No concedido. Toca para solicitarlo.'**
  String get settingsNotGranted;

  /// No description provided for @settingsMediaNotifications.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones multimedia'**
  String get settingsMediaNotifications;

  /// No description provided for @settingsSystemSettings.
  ///
  /// In es, this message translates to:
  /// **'Ajustes del sistema'**
  String get settingsSystemSettings;

  /// No description provided for @settingsSystemSettingsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Cambiar permisos desde Android'**
  String get settingsSystemSettingsSubtitle;

  /// No description provided for @settingsSelectFolders.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar carpetas'**
  String get settingsSelectFolders;

  /// No description provided for @settingsSelectFoldersSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Elige las carpetas en la pestaña Carpetas'**
  String get settingsSelectFoldersSubtitle;

  /// No description provided for @languageSystem.
  ///
  /// In es, this message translates to:
  /// **'Sistema'**
  String get languageSystem;

  /// No description provided for @languageDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar idioma'**
  String get languageDialogTitle;

  /// No description provided for @languageSpanish.
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @languageEnglish.
  ///
  /// In es, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languagePortuguese.
  ///
  /// In es, this message translates to:
  /// **'Português'**
  String get languagePortuguese;

  /// No description provided for @languageFrench.
  ///
  /// In es, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @splashTagline.
  ///
  /// In es, this message translates to:
  /// **'App De Música De Lightning Music'**
  String get splashTagline;

  /// No description provided for @errorLibraryTimeout.
  ///
  /// In es, this message translates to:
  /// **'La biblioteca tardó demasiado en cargar. Pulsa Reintentar.'**
  String get errorLibraryTimeout;

  /// No description provided for @errorLibraryLoad.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar la biblioteca.'**
  String get errorLibraryLoad;

  /// No description provided for @errorAddSong.
  ///
  /// In es, this message translates to:
  /// **'No se pudo agregar la canción.'**
  String get errorAddSong;

  /// No description provided for @errorSaveMetadata.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron guardar los metadatos.'**
  String get errorSaveMetadata;

  /// No description provided for @errorHideSong.
  ///
  /// In es, this message translates to:
  /// **'No se pudo ocultar la canción.'**
  String get errorHideSong;

  /// No description provided for @errorLoadSong.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar la canción.'**
  String get errorLoadSong;

  /// No description provided for @errorLoadPlaylist.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar la playlist.'**
  String get errorLoadPlaylist;

  /// No description provided for @errorPlay.
  ///
  /// In es, this message translates to:
  /// **'No se pudo reproducir.'**
  String get errorPlay;

  /// No description provided for @errorPause.
  ///
  /// In es, this message translates to:
  /// **'No se pudo pausar la reproducción.'**
  String get errorPause;

  /// No description provided for @errorStop.
  ///
  /// In es, this message translates to:
  /// **'No se pudo detener la reproducción.'**
  String get errorStop;

  /// No description provided for @errorSeek.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cambiar la posición.'**
  String get errorSeek;

  /// No description provided for @errorVolume.
  ///
  /// In es, this message translates to:
  /// **'No se pudo ajustar el volumen.'**
  String get errorVolume;

  /// No description provided for @errorChangeSong.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cambiar de canción.'**
  String get errorChangeSong;

  /// No description provided for @errorNoNextSong.
  ///
  /// In es, this message translates to:
  /// **'No hay siguiente canción'**
  String get errorNoNextSong;

  /// No description provided for @errorNoPreviousSong.
  ///
  /// In es, this message translates to:
  /// **'No hay canción anterior'**
  String get errorNoPreviousSong;

  /// No description provided for @errorAudioOperation.
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar la operación con el audio.'**
  String get errorAudioOperation;

  /// No description provided for @errorUpdateSong.
  ///
  /// In es, this message translates to:
  /// **'No se pudo actualizar la canción.'**
  String get errorUpdateSong;

  /// No description provided for @errorDeleteSong.
  ///
  /// In es, this message translates to:
  /// **'No se pudo eliminar la canción.'**
  String get errorDeleteSong;

  /// No description provided for @errorNoNewMetadata.
  ///
  /// In es, this message translates to:
  /// **'No hay metadatos nuevos para guardar.'**
  String get errorNoNewMetadata;

  /// No description provided for @errorNoPermissionModify.
  ///
  /// In es, this message translates to:
  /// **'No diste permiso para modificar el archivo.'**
  String get errorNoPermissionModify;

  /// No description provided for @errorPlaylistExists.
  ///
  /// In es, this message translates to:
  /// **'Ya existe una playlist con ese nombre.'**
  String get errorPlaylistExists;

  /// No description provided for @errorDeviceNoResponse.
  ///
  /// In es, this message translates to:
  /// **'El dispositivo no devolvió una respuesta válida.'**
  String get errorDeviceNoResponse;

  /// No description provided for @errorReadAudio.
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer el archivo de audio.'**
  String get errorReadAudio;

  /// No description provided for @errorPermissionWrite.
  ///
  /// In es, this message translates to:
  /// **'No se pudo pedir permiso para modificar el audio.'**
  String get errorPermissionWrite;

  /// No description provided for @errorCleanTemp.
  ///
  /// In es, this message translates to:
  /// **'No se pudo limpiar el archivo temporal.'**
  String get errorCleanTemp;

  /// No description provided for @errorWriteOperation.
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar la operación de escritura.'**
  String get errorWriteOperation;

  /// No description provided for @errorAndroid11.
  ///
  /// In es, this message translates to:
  /// **'La edición de metadatos requiere Android 11 o superior.'**
  String get errorAndroid11;

  /// No description provided for @errorWriteUnavailable.
  ///
  /// In es, this message translates to:
  /// **'La escritura de metadatos no está disponible en este dispositivo.'**
  String get errorWriteUnavailable;

  /// No description provided for @errorInvalidAudioId.
  ///
  /// In es, this message translates to:
  /// **'Identificador de audio no válido.'**
  String get errorInvalidAudioId;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'fr', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
