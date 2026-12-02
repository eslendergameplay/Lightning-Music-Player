// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get playerTitle => 'Lecteur';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get termsTitle => 'Conditions Générales';

  @override
  String get exit => 'Quitter';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get delete => 'Supprimer';

  @override
  String get retry => 'Réessayer';

  @override
  String get options => 'Options';

  @override
  String get rename => 'Renommer';

  @override
  String get close => 'Fermer';

  @override
  String get refreshTooltip => 'Actualiser';

  @override
  String get nameLabel => 'Nom';

  @override
  String get tabFolders => 'Dossiers';

  @override
  String get tabArtists => 'Artistes';

  @override
  String get tabPlaylists => 'Playlists';

  @override
  String get tabSongs => 'Titres';

  @override
  String get allSongs => 'Tous les titres';

  @override
  String get songsEmpty =>
      'Aucun titre. Choisissez des dossiers contenant de la musique dans l\'onglet Dossiers.';

  @override
  String get hideSongTitle => 'Masquer le titre';

  @override
  String get hideSongBody =>
      'Il sera masqué de la liste jusqu\'au prochain rechargement de la bibliothèque. Le fichier n\'est pas supprimé de l\'appareil.';

  @override
  String get hideAction => 'Masquer';

  @override
  String get showAction => 'Afficher';

  @override
  String songCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titres',
      one: '1 titre',
      zero: '0 titre',
    );
    return '$_temp0';
  }

  @override
  String get unknownArtist => 'Artiste inconnu';

  @override
  String get foldersEmpty => 'Aucun dossier audio trouvé';

  @override
  String get foldersError => 'Impossible de lire les dossiers.';

  @override
  String foldersHeader(int selected, int total) {
    return 'Dossiers audio ($selected/$total)';
  }

  @override
  String get rescanTooltip => 'Rescanner';

  @override
  String get allAction => 'Tous';

  @override
  String get openPermissionSettings => 'Ouvrir les paramètres d\'autorisation';

  @override
  String folderSubtitle(int count, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titres',
      one: '1 titre',
      zero: '0 titre',
    );
    return '$_temp0 · $path';
  }

  @override
  String get artistsEmpty =>
      'Aucun artiste. Choisissez des dossiers contenant de la musique dans l\'onglet Dossiers.';

  @override
  String get artistNoSongs => 'Aucun titre de cet artiste';

  @override
  String get playlistsEmpty => 'Vous n\'avez pas encore de playlist';

  @override
  String get newPlaylist => 'Nouvelle playlist';

  @override
  String get renamePlaylist => 'Renommer la playlist';

  @override
  String get deletePlaylist => 'Supprimer la playlist';

  @override
  String deletePlaylistConfirm(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get playlistGone => 'Cette playlist n\'existe plus';

  @override
  String get playlistNoSongs =>
      'Cette playlist ne contient aucun titre.\nUtilisez le bouton playlist sur un titre.';

  @override
  String get playlistTitle => 'Playlist';

  @override
  String get addToPlaylist => 'Ajouter à une playlist';

  @override
  String addedToPlaylist(String name) {
    return 'Ajoutée à $name';
  }

  @override
  String get createNewPlaylist => 'Créer une nouvelle playlist';

  @override
  String get editAction => 'Modifier';

  @override
  String get addToPlaylistShort => 'Ajouter à une playlist';

  @override
  String get hideFromList => 'Masquer de la liste';

  @override
  String get editMetadata => 'Modifier les métadonnées';

  @override
  String get titleLabel => 'Titre';

  @override
  String get artistLabel => 'Artiste';

  @override
  String get termsBody =>
      '1. Acceptation des conditions\n\nEn utilisant Lightning Music, vous acceptez ces conditions générales. Si vous n\'êtes pas d\'accord, n\'utilisez pas l\'application.\n\n2. Utilisation de l\'application\n\nLightning Music est une application locale permettant de lire des fichiers audio stockés sur votre appareil. Nous ne téléversons ni ne partageons vos fichiers avec des tiers.\n\n3. Fichiers audio\n\nVous êtes responsable des fichiers audio que vous ajoutez à l\'application. Assurez-vous de disposer des droits nécessaires pour les lire.\n\n4. Métadonnées\n\nVous pouvez modifier le titre et l\'artiste des chansons. Le reste des métadonnées (album, genre, année, pochette) est en lecture seule.\n\n5. Autorisations\n\nL\'application demande des autorisations pour accéder aux fichiers audio de votre appareil. Vous pouvez les révoquer à tout moment depuis les paramètres de votre appareil.\n\n6. Clause de non-responsabilité\n\nL\'application est fournie « telle quelle », sans garantie d\'aucune sorte. Nous ne sommes pas responsables des dommages ou pertes résultant de l\'utilisation de l\'application.\n\n7. Modifications des conditions\n\nNous pouvons mettre à jour ces conditions à tout moment. Nous vous informerons de toute modification importante.\n\n8. Contact\n\nSi vous avez des questions sur ces conditions, contactez-nous.';

  @override
  String get termsAccept => 'Compris';

  @override
  String get playerPlaylistTitle => 'Titres de la playlist';

  @override
  String get playerNoTitle => 'Sans titre';

  @override
  String get playerUnknownArtist => 'Artiste inconnu';

  @override
  String get playerQueueTooltip => 'Titres de la playlist';

  @override
  String get playerViewSongsTooltip => 'Voir les titres';

  @override
  String get repeatOneTooltip => 'Répéter le titre';

  @override
  String get repeatAllTooltip => 'Répéter la playlist';

  @override
  String get noActivePlaylist => 'Aucune playlist active';

  @override
  String get equalizerTitle => 'Égaliseur';

  @override
  String get equalizerNormal => 'Normal';

  @override
  String get equalizerNormalSubtitle => 'Égalisation plate par défaut';

  @override
  String get equalizerBass => 'Bass Boost';

  @override
  String get equalizerBassSubtitle => 'Renforce les basses';

  @override
  String get equalizerVocal => 'Vocal';

  @override
  String get equalizerVocalSubtitle => 'Met les voix en avant';

  @override
  String get equalizerTreble => 'Treble Boost';

  @override
  String get equalizerTrebleSubtitle => 'Renforce les aigus';

  @override
  String get equalizerFlat => 'Flat';

  @override
  String get equalizerFlatSubtitle => 'Réponse plate';

  @override
  String get lyricsNone => 'Aucune parole disponible pour ce titre';

  @override
  String lyricsPlaying(String title) {
    return 'Lecture : $title';
  }

  @override
  String lyricsArtist(String artist) {
    return 'Artiste : $artist';
  }

  @override
  String get lyricsSelectSong => 'Sélectionnez un titre pour voir les paroles';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get settingsDarkMode => 'Mode sombre';

  @override
  String get settingsDarkModeSubtitle =>
      'Basculer entre le thème clair et sombre';

  @override
  String get settingsPreferences => 'Préférences';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsPermissions => 'Autorisations';

  @override
  String get settingsAudioAccess => 'Accès aux fichiers audio';

  @override
  String get settingsChecking => 'Vérification…';

  @override
  String get settingsGranted => 'Accordée';

  @override
  String get settingsNotGranted => 'Non accordée. Touchez pour la demander.';

  @override
  String get settingsMediaNotifications => 'Notifications multimédias';

  @override
  String get settingsSystemSettings => 'Paramètres du système';

  @override
  String get settingsSystemSettingsSubtitle =>
      'Modifier les autorisations depuis Android';

  @override
  String get settingsSelectFolders => 'Sélectionner des dossiers';

  @override
  String get settingsSelectFoldersSubtitle =>
      'Choisissez les dossiers dans l\'onglet Dossiers';

  @override
  String get languageSystem => 'Système';

  @override
  String get languageDialogTitle => 'Choisir la langue';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageEnglish => 'English';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get languageFrench => 'Français';

  @override
  String get splashTagline => 'Application de musique Lightning Music';

  @override
  String get errorLibraryTimeout =>
      'La bibliothèque a mis trop de temps à se charger. Appuyez sur Réessayer.';

  @override
  String get errorLibraryLoad => 'Impossible de charger la bibliothèque.';

  @override
  String get errorAddSong => 'Impossible d\'ajouter le titre.';

  @override
  String get errorSaveMetadata => 'Impossible d\'enregistrer les métadonnées.';

  @override
  String get errorHideSong => 'Impossible de masquer le titre.';

  @override
  String get errorLoadSong => 'Impossible de charger le titre.';

  @override
  String get errorLoadPlaylist => 'Impossible de charger la playlist.';

  @override
  String get errorPlay => 'Impossible de lire.';

  @override
  String get errorPause => 'Impossible de mettre en pause la lecture.';

  @override
  String get errorStop => 'Impossible d\'arrêter la lecture.';

  @override
  String get errorSeek => 'Impossible de modifier la position.';

  @override
  String get errorVolume => 'Impossible de régler le volume.';

  @override
  String get errorChangeSong => 'Impossible de changer de titre.';

  @override
  String get errorNoNextSong => 'Aucun titre suivant';

  @override
  String get errorNoPreviousSong => 'Aucun titre précédent';

  @override
  String get errorAudioOperation =>
      'Impossible de terminer l\'opération audio.';

  @override
  String get errorUpdateSong => 'Impossible de mettre à jour le titre.';

  @override
  String get errorDeleteSong => 'Impossible de supprimer le titre.';

  @override
  String get errorNoNewMetadata => 'Aucune nouvelle métadonnée à enregistrer.';

  @override
  String get errorNoPermissionModify =>
      'Vous n\'avez pas autorisé la modification du fichier.';

  @override
  String get errorPlaylistExists => 'Une playlist portant ce nom existe déjà.';

  @override
  String get errorDeviceNoResponse =>
      'L\'appareil n\'a pas renvoyé de réponse valide.';

  @override
  String get errorReadAudio => 'Impossible de lire le fichier audio.';

  @override
  String get errorPermissionWrite =>
      'Impossible de demander l\'autorisation de modifier l\'audio.';

  @override
  String get errorCleanTemp => 'Impossible de nettoyer le fichier temporaire.';

  @override
  String get errorWriteOperation =>
      'Impossible de terminer l\'opération d\'écriture.';

  @override
  String get errorAndroid11 =>
      'La modification des métadonnées nécessite Android 11 ou version ultérieure.';

  @override
  String get errorWriteUnavailable =>
      'L\'écriture des métadonnées n\'est pas disponible sur cet appareil.';

  @override
  String get errorInvalidAudioId => 'Identifiant audio invalide.';
}
