// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get playerTitle => 'Reprodutor';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get termsTitle => 'Termos e Condições';

  @override
  String get exit => 'Sair';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Salvar';

  @override
  String get delete => 'Excluir';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get options => 'Opções';

  @override
  String get rename => 'Renomear';

  @override
  String get close => 'Fechar';

  @override
  String get refreshTooltip => 'Atualizar';

  @override
  String get nameLabel => 'Nome';

  @override
  String get tabFolders => 'Pastas';

  @override
  String get tabArtists => 'Artistas';

  @override
  String get tabPlaylists => 'Playlists';

  @override
  String get tabSongs => 'Músicas';

  @override
  String get allSongs => 'Todas as músicas';

  @override
  String get songsEmpty =>
      'Não há músicas. Escolha pastas com música na aba Pastas.';

  @override
  String get hideSongTitle => 'Ocultar música';

  @override
  String get hideSongBody =>
      'Ela ficará oculta da lista até você recarregar a biblioteca. O arquivo não é apagado do dispositivo.';

  @override
  String get hideAction => 'Ocultar';

  @override
  String get showAction => 'Mostrar';

  @override
  String songCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count músicas',
      one: '1 música',
      zero: '0 músicas',
    );
    return '$_temp0';
  }

  @override
  String get unknownArtist => 'Artista desconhecido';

  @override
  String get foldersEmpty => 'Nenhuma pasta com áudio encontrada';

  @override
  String get foldersError => 'Não foi possível ler as pastas.';

  @override
  String foldersHeader(int selected, int total) {
    return 'Pastas de áudio ($selected/$total)';
  }

  @override
  String get rescanTooltip => 'Procurar novamente';

  @override
  String get allAction => 'Todas';

  @override
  String get openPermissionSettings => 'Abrir configurações de permissão';

  @override
  String folderSubtitle(int count, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count músicas',
      one: '1 música',
      zero: '0 músicas',
    );
    return '$_temp0 · $path';
  }

  @override
  String get artistsEmpty =>
      'Não há artistas. Escolha pastas com música na aba Pastas.';

  @override
  String get artistNoSongs => 'Não há músicas deste artista';

  @override
  String get playlistsEmpty => 'Você ainda não tem playlists';

  @override
  String get newPlaylist => 'Nova playlist';

  @override
  String get renamePlaylist => 'Renomear playlist';

  @override
  String get deletePlaylist => 'Excluir playlist';

  @override
  String deletePlaylistConfirm(String name) {
    return 'Excluir \"$name\"?';
  }

  @override
  String get playlistGone => 'Esta playlist não existe mais';

  @override
  String get playlistNoSongs =>
      'Esta playlist não tem músicas.\nUse o botão de playlist em uma música.';

  @override
  String get playlistTitle => 'Playlist';

  @override
  String get addToPlaylist => 'Adicionar a uma playlist';

  @override
  String addedToPlaylist(String name) {
    return 'Adicionada a $name';
  }

  @override
  String get createNewPlaylist => 'Criar nova playlist';

  @override
  String get editAction => 'Editar';

  @override
  String get addToPlaylistShort => 'Adicionar à playlist';

  @override
  String get hideFromList => 'Ocultar da lista';

  @override
  String get editMetadata => 'Editar Metadados';

  @override
  String get titleLabel => 'Título';

  @override
  String get artistLabel => 'Artista';

  @override
  String get termsBody =>
      '1. Aceitação dos termos\n\nAo usar o Lightning Music, você aceita estes termos e condições. Se não concordar, não use o aplicativo.\n\n2. Uso do aplicativo\n\nO Lightning Music é um aplicativo local para reproduzir arquivos de áudio armazenados no seu dispositivo. Não enviamos nem compartilhamos seus arquivos com terceiros.\n\n3. Arquivos de áudio\n\nVocê é responsável pelos arquivos de áudio que adicionar ao aplicativo. Certifique-se de ter os direitos necessários para reproduzi-los.\n\n4. Metadados\n\nVocê pode editar o título e o artista das músicas. O restante dos metadados (álbum, gênero, ano, capa) é somente leitura.\n\n5. Permissões\n\nO aplicativo solicita permissões para acessar os arquivos de áudio do seu dispositivo. Você pode revogá-las a qualquer momento nas configurações do dispositivo.\n\n6. Isenção de responsabilidade\n\nO aplicativo é fornecido \"no estado em que se encontra\", sem garantias de qualquer tipo. Não nos responsabilizamos por danos ou perdas decorrentes do uso do aplicativo.\n\n7. Alterações nos termos\n\nPodemos atualizar estes termos a qualquer momento. Avisaremos sobre qualquer alteração significativa.\n\n8. Contato\n\nSe tiver dúvidas sobre estes termos, entre em contato.';

  @override
  String get termsAccept => 'Entendi';

  @override
  String get playerPlaylistTitle => 'Músicas da playlist';

  @override
  String get playerNoTitle => 'Sem título';

  @override
  String get playerUnknownArtist => 'Artista desconhecido';

  @override
  String get playerQueueTooltip => 'Músicas da playlist';

  @override
  String get playerViewSongsTooltip => 'Ver músicas';

  @override
  String get repeatOneTooltip => 'Repetir música';

  @override
  String get repeatAllTooltip => 'Repetir playlist';

  @override
  String get noActivePlaylist => 'Nenhuma playlist ativa';

  @override
  String get equalizerTitle => 'Equalizador';

  @override
  String get equalizerNormal => 'Normal';

  @override
  String get equalizerNormalSubtitle => 'Equalização plana por padrão';

  @override
  String get equalizerBass => 'Bass Boost';

  @override
  String get equalizerBassSubtitle => 'Reforça os graves';

  @override
  String get equalizerVocal => 'Vocal';

  @override
  String get equalizerVocalSubtitle => 'Realça as vozes';

  @override
  String get equalizerTreble => 'Treble Boost';

  @override
  String get equalizerTrebleSubtitle => 'Reforça os agudos';

  @override
  String get equalizerFlat => 'Flat';

  @override
  String get equalizerFlatSubtitle => 'Resposta plana';

  @override
  String get lyricsNone => 'Não há letras disponíveis para esta música';

  @override
  String lyricsPlaying(String title) {
    return 'Reproduzindo: $title';
  }

  @override
  String lyricsArtist(String artist) {
    return 'Artista: $artist';
  }

  @override
  String get lyricsSelectSong => 'Selecione uma música para ver as letras';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsDarkMode => 'Modo escuro';

  @override
  String get settingsDarkModeSubtitle => 'Alternar entre tema claro e escuro';

  @override
  String get settingsPreferences => 'Preferências';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsPermissions => 'Permissões';

  @override
  String get settingsAudioAccess => 'Acesso a arquivos de áudio';

  @override
  String get settingsChecking => 'Verificando…';

  @override
  String get settingsGranted => 'Concedido';

  @override
  String get settingsNotGranted => 'Não concedido. Toque para solicitar.';

  @override
  String get settingsMediaNotifications => 'Notificações de mídia';

  @override
  String get settingsSystemSettings => 'Configurações do sistema';

  @override
  String get settingsSystemSettingsSubtitle => 'Alterar permissões no Android';

  @override
  String get settingsSelectFolders => 'Selecionar pastas';

  @override
  String get settingsSelectFoldersSubtitle => 'Escolha as pastas na aba Pastas';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get languageDialogTitle => 'Selecionar idioma';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageEnglish => 'English';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get languageFrench => 'Français';

  @override
  String get splashTagline => 'App de Música da Lightning Music';

  @override
  String get errorLibraryTimeout =>
      'A biblioteca demorou demais para carregar. Toque em Tentar novamente.';

  @override
  String get errorLibraryLoad => 'Não foi possível carregar a biblioteca.';

  @override
  String get errorAddSong => 'Não foi possível adicionar a música.';

  @override
  String get errorSaveMetadata => 'Não foi possível salvar os metadados.';

  @override
  String get errorHideSong => 'Não foi possível ocultar a música.';

  @override
  String get errorLoadSong => 'Não foi possível carregar a música.';

  @override
  String get errorLoadPlaylist => 'Não foi possível carregar a playlist.';

  @override
  String get errorPlay => 'Não foi possível reproduzir.';

  @override
  String get errorPause => 'Não foi possível pausar a reprodução.';

  @override
  String get errorStop => 'Não foi possível parar a reprodução.';

  @override
  String get errorSeek => 'Não foi possível alterar a posição.';

  @override
  String get errorVolume => 'Não foi possível ajustar o volume.';

  @override
  String get errorChangeSong => 'Não foi possível trocar de música.';

  @override
  String get errorNoNextSong => 'Não há próxima música';

  @override
  String get errorNoPreviousSong => 'Não há música anterior';

  @override
  String get errorAudioOperation =>
      'Não foi possível concluir a operação com o áudio.';

  @override
  String get errorUpdateSong => 'Não foi possível atualizar a música.';

  @override
  String get errorDeleteSong => 'Não foi possível excluir a música.';

  @override
  String get errorNoNewMetadata => 'Não há novos metadados para salvar.';

  @override
  String get errorNoPermissionModify =>
      'Você não deu permissão para modificar o arquivo.';

  @override
  String get errorPlaylistExists => 'Já existe uma playlist com esse nome.';

  @override
  String get errorDeviceNoResponse =>
      'O dispositivo não retornou uma resposta válida.';

  @override
  String get errorReadAudio => 'Não foi possível ler o arquivo de áudio.';

  @override
  String get errorPermissionWrite =>
      'Não foi possível solicitar permissão para modificar o áudio.';

  @override
  String get errorCleanTemp => 'Não foi possível limpar o arquivo temporário.';

  @override
  String get errorWriteOperation =>
      'Não foi possível concluir a operação de escrita.';

  @override
  String get errorAndroid11 =>
      'A edição de metadados requer Android 11 ou superior.';

  @override
  String get errorWriteUnavailable =>
      'A gravação de metadados não está disponível neste dispositivo.';

  @override
  String get errorInvalidAudioId => 'Identificador de áudio inválido.';
}
