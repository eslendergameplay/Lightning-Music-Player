import 'package:on_audio_query/on_audio_query.dart';

/// Servicio de consulta de archivos de audio del dispositivo.
class AudioQueryService {
  AudioQueryService._();
  static final AudioQueryService _instance = AudioQueryService._();
  factory AudioQueryService() => _instance;

  final OnAudioQuery audioQuery = OnAudioQuery();

  Future<bool> checkAndRequestPermissions({bool retryRequest = false}) async {
    return await audioQuery.checkAndRequest(retryRequest: retryRequest);
  }
  Future<bool> getPermissionsStatus() async {
    return await OnAudioQuery.platform.permissionsStatus();
  }
  Future<bool> requestPermissions({bool retryRequest = false}) async {
    return await OnAudioQuery.platform.permissionsRequest(
      retryRequest: retryRequest,
    );
  }
  Future<List<SongModel>> querySongs({
    SongSortType? sortType,
    OrderType? orderType,
    UriType? uriType,
    bool? ignoreCase,
    String? path,
  }) async {
    return await audioQuery.querySongs(
      sortType: sortType,
      orderType: orderType,
      uriType: uriType,
      ignoreCase: ignoreCase,
      path: path,
    );
  }

  Future<List<AlbumModel>> queryAlbums({
    AlbumSortType? sortType,
    OrderType? orderType,
    bool? ignoreCase,
  }) async {
    return await OnAudioQuery.platform.queryAlbums(
      sortType: sortType,
      orderType: orderType,
      ignoreCase: ignoreCase,
    );
  }

  Future<List<ArtistModel>> queryArtists({
    ArtistSortType? sortType,
    OrderType? orderType,
    bool? ignoreCase,
  }) async {
    return await OnAudioQuery.platform.queryArtists(
      sortType: sortType,
      orderType: orderType,
      ignoreCase: ignoreCase,
    );
  }

  Future<List<GenreModel>> queryGenres({
    GenreSortType? sortType,
    OrderType? orderType,
    bool? ignoreCase,
  }) async {
    return await OnAudioQuery.platform.queryGenres(
      sortType: sortType,
      orderType: orderType,
      ignoreCase: ignoreCase,
    );
  }
}
