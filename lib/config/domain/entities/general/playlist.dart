import 'music.dart';

/// Lista de reproducción guardada en memoria.
class Playlist {
  final String id;
  final String name;
  final List<Music> songs;

  const Playlist({
    required this.id,
    required this.name,
    this.songs = const <Music>[],
  });

  /// Crea una copia de la lista con los campos indicados actualizados.
  Playlist copyWith({String? name, List<Music>? songs}) {
    return Playlist(
      id: id,
      name: name ?? this.name,
      songs: songs ?? this.songs,
    );
  }
}
