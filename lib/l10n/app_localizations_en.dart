// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get playerTitle => 'Player';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get termsTitle => 'Terms and Conditions';

  @override
  String get exit => 'Exit';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get retry => 'Retry';

  @override
  String get options => 'Options';

  @override
  String get rename => 'Rename';

  @override
  String get close => 'Close';

  @override
  String get refreshTooltip => 'Refresh';

  @override
  String get nameLabel => 'Name';

  @override
  String get tabFolders => 'Folders';

  @override
  String get tabArtists => 'Artists';

  @override
  String get tabPlaylists => 'Playlists';

  @override
  String get tabSongs => 'Songs';

  @override
  String get allSongs => 'All songs';

  @override
  String get songsEmpty =>
      'No songs. Choose folders with music in the Folders tab.';

  @override
  String get hideSongTitle => 'Hide song';

  @override
  String get hideSongBody =>
      'It will be hidden from the list until you reload the library. The file is not deleted from the device.';

  @override
  String get hideAction => 'Hide';

  @override
  String get showAction => 'Show';

  @override
  String songCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count songs',
      one: '1 song',
      zero: '0 songs',
    );
    return '$_temp0';
  }

  @override
  String get unknownArtist => 'Unknown artist';

  @override
  String get foldersEmpty => 'No folders with audio found';

  @override
  String get foldersError => 'Could not read the folders.';

  @override
  String foldersHeader(int selected, int total) {
    return 'Audio folders ($selected/$total)';
  }

  @override
  String get rescanTooltip => 'Scan again';

  @override
  String get allAction => 'All';

  @override
  String get openPermissionSettings => 'Open permission settings';

  @override
  String folderSubtitle(int count, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count songs',
      one: '1 song',
      zero: '0 songs',
    );
    return '$_temp0 · $path';
  }

  @override
  String get artistsEmpty =>
      'No artists. Choose folders with music in the Folders tab.';

  @override
  String get artistNoSongs => 'No songs by this artist';

  @override
  String get playlistsEmpty => 'You don\'t have any playlists yet';

  @override
  String get newPlaylist => 'New playlist';

  @override
  String get renamePlaylist => 'Rename playlist';

  @override
  String get deletePlaylist => 'Delete playlist';

  @override
  String deletePlaylistConfirm(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get playlistGone => 'This playlist no longer exists';

  @override
  String get playlistNoSongs =>
      'This playlist has no songs.\nUse the playlist button on a song.';

  @override
  String get playlistTitle => 'Playlist';

  @override
  String get addToPlaylist => 'Add to a playlist';

  @override
  String addedToPlaylist(String name) {
    return 'Added to $name';
  }

  @override
  String get createNewPlaylist => 'Create new playlist';

  @override
  String get editAction => 'Edit';

  @override
  String get addToPlaylistShort => 'Add to playlist';

  @override
  String get hideFromList => 'Hide from list';

  @override
  String get editMetadata => 'Edit Metadata';

  @override
  String get titleLabel => 'Title';

  @override
  String get artistLabel => 'Artist';

  @override
  String get termsBody =>
      '1. Acceptance of the terms\n\nBy using Lightning Music, you accept these terms and conditions. If you do not agree, do not use the application.\n\n2. Use of the application\n\nLightning Music is a local application for playing audio files stored on your device. We do not upload or share your files with third parties.\n\n3. Audio files\n\nYou are responsible for the audio files you add to the application. Make sure you have the necessary rights to play them.\n\n4. Metadata\n\nYou can edit the title and artist of the songs. The rest of the metadata (album, genre, year, cover art) is read-only.\n\n5. Permissions\n\nThe application requests permissions to access the audio files on your device. You can revoke them at any time from your device settings.\n\n6. Disclaimer\n\nThe application is provided \"as is\" without warranties of any kind. We are not responsible for any damage or loss arising from the use of the application.\n\n7. Changes to the terms\n\nWe may update these terms at any time. We will notify you of any significant changes.\n\n8. Contact\n\nIf you have questions about these terms, contact us.';

  @override
  String get termsAccept => 'Got it';

  @override
  String get playerPlaylistTitle => 'Playlist songs';

  @override
  String get playerNoTitle => 'Untitled';

  @override
  String get playerUnknownArtist => 'Unknown artist';

  @override
  String get playerQueueTooltip => 'Playlist songs';

  @override
  String get playerViewSongsTooltip => 'View songs';

  @override
  String get repeatOneTooltip => 'Repeat song';

  @override
  String get repeatAllTooltip => 'Repeat playlist';

  @override
  String get noActivePlaylist => 'No active playlist';

  @override
  String get equalizerTitle => 'Equalizer';

  @override
  String get equalizerNormal => 'Normal';

  @override
  String get equalizerNormalSubtitle => 'Flat equalization by default';

  @override
  String get equalizerBass => 'Bass Boost';

  @override
  String get equalizerBassSubtitle => 'Boosts the lows';

  @override
  String get equalizerVocal => 'Vocal';

  @override
  String get equalizerVocalSubtitle => 'Highlights the vocals';

  @override
  String get equalizerTreble => 'Treble Boost';

  @override
  String get equalizerTrebleSubtitle => 'Boosts the highs';

  @override
  String get equalizerFlat => 'Flat';

  @override
  String get equalizerFlatSubtitle => 'Flat response';

  @override
  String get lyricsNone => 'No lyrics available for this song';

  @override
  String lyricsPlaying(String title) {
    return 'Playing: $title';
  }

  @override
  String lyricsArtist(String artist) {
    return 'Artist: $artist';
  }

  @override
  String get lyricsSelectSong => 'Select a song to see the lyrics';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsDarkMode => 'Dark mode';

  @override
  String get settingsDarkModeSubtitle => 'Switch between light and dark theme';

  @override
  String get settingsPreferences => 'Preferences';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsPermissions => 'Permissions';

  @override
  String get settingsAudioAccess => 'Audio file access';

  @override
  String get settingsChecking => 'Checking…';

  @override
  String get settingsGranted => 'Granted';

  @override
  String get settingsNotGranted => 'Not granted. Tap to request it.';

  @override
  String get settingsMediaNotifications => 'Media notifications';

  @override
  String get settingsSystemSettings => 'System settings';

  @override
  String get settingsSystemSettingsSubtitle =>
      'Change permissions from Android';

  @override
  String get settingsSelectFolders => 'Select folders';

  @override
  String get settingsSelectFoldersSubtitle =>
      'Choose the folders in the Folders tab';

  @override
  String get languageSystem => 'System';

  @override
  String get languageDialogTitle => 'Select language';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageEnglish => 'English';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get languageFrench => 'Français';

  @override
  String get splashTagline => 'Music App by Lightning Music';

  @override
  String get errorLibraryTimeout =>
      'The library took too long to load. Tap Retry.';

  @override
  String get errorLibraryLoad => 'Could not load the library.';

  @override
  String get errorAddSong => 'Could not add the song.';

  @override
  String get errorSaveMetadata => 'Could not save the metadata.';

  @override
  String get errorHideSong => 'Could not hide the song.';

  @override
  String get errorLoadSong => 'Could not load the song.';

  @override
  String get errorLoadPlaylist => 'Could not load the playlist.';

  @override
  String get errorPlay => 'Could not play.';

  @override
  String get errorPause => 'Could not pause playback.';

  @override
  String get errorStop => 'Could not stop playback.';

  @override
  String get errorSeek => 'Could not change the position.';

  @override
  String get errorVolume => 'Could not set the volume.';

  @override
  String get errorChangeSong => 'Could not change the song.';

  @override
  String get errorNoNextSong => 'No next song';

  @override
  String get errorNoPreviousSong => 'No previous song';

  @override
  String get errorAudioOperation => 'Could not complete the audio operation.';

  @override
  String get errorUpdateSong => 'Could not update the song.';

  @override
  String get errorDeleteSong => 'Could not delete the song.';

  @override
  String get errorNoNewMetadata => 'There is no new metadata to save.';

  @override
  String get errorNoPermissionModify =>
      'You did not grant permission to modify the file.';

  @override
  String get errorPlaylistExists => 'A playlist with that name already exists.';

  @override
  String get errorDeviceNoResponse =>
      'The device did not return a valid response.';

  @override
  String get errorReadAudio => 'Could not read the audio file.';

  @override
  String get errorPermissionWrite =>
      'Could not request permission to modify the audio.';

  @override
  String get errorCleanTemp => 'Could not clean the temporary file.';

  @override
  String get errorWriteOperation => 'Could not complete the write operation.';

  @override
  String get errorAndroid11 =>
      'Metadata editing requires Android 11 or higher.';

  @override
  String get errorWriteUnavailable =>
      'Metadata writing is not available on this device.';

  @override
  String get errorInvalidAudioId => 'Invalid audio identifier.';
}
