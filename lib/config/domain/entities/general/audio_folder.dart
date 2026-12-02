/// Carpeta del dispositivo que contiene archivos de audio.
class AudioFolder {
  final String path;
  final String name;
  final int songCount;

  const AudioFolder({
    required this.path,
    required this.name,
    required this.songCount,
  });
}
