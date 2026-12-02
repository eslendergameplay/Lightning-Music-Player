
/// Entidad que representa una canción de audio local con metadatos.
class Music {
  final String id;
  final String title;
  final String artist;
  final String album;
  final String artwork;
  final String genre;
  final DateTime? year;
  final String trackNumber;
  final String? comment;
  final String? composer;
  final String filePath;
  final Duration? duration;

  const Music({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.artwork,
    required this.genre,
    this.year,
    required this.trackNumber,
    this.comment,
    this.composer,
    required this.filePath,
    this.duration,
  });

  /// Crea una copia de esta canción con los campos indicados actualizados.
  Music copyWith({
    String? id,
    String? title,
    String? artist,
    String? album,
    String? artwork,
    String? genre,
    DateTime? year,
    String? trackNumber,
    String? comment,
    String? composer,
    String? filePath,
    Duration? duration,
  }) {
    return Music(
      id: id ?? this.id,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      album: album ?? this.album,
      artwork: artwork ?? this.artwork,
      genre: genre ?? this.genre,
      year: year ?? this.year,
      trackNumber: trackNumber ?? this.trackNumber,
      comment: comment ?? this.comment,
      composer: composer ?? this.composer,
      filePath: filePath ?? this.filePath,
      duration: duration ?? this.duration,
    );
  }

  @override
  String toString() {
    return 'Music{id: $id, title: $title, artist: $artist, album: $album, '
        'genre: $genre, year: $year, trackNumber: $trackNumber, '
        'filePath: $filePath}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Music && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
