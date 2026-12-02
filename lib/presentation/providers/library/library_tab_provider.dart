import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'library_tab_provider.g.dart';

/// Pestaña activa de la biblioteca.
@Riverpod(keepAlive: true)
class LibraryTabNotifier extends _$LibraryTabNotifier {
  @override
  int build() => 0;

  void select(int index) => state = index;
}
