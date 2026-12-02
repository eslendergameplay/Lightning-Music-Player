import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/config/domain/entities/entities.dart';
import 'package:lightning_player/infraestructure/errors/general/general_errors.dart';
import 'package:lightning_player/infraestructure/services/permission_service.dart';
import 'package:lightning_player/l10n/app_localizations.dart';
import 'package:lightning_player/presentation/providers/audio/audio_provider.dart';
import 'package:lightning_player/presentation/providers/folders/folders_provider.dart';
import 'package:lightning_player/presentation/widgets/widgets.dart';

/// Página de carpetas con barra superior propia.
class FoldersPage extends StatelessWidget {
  const FoldersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(title: AppLocalizations.of(context).tabFolders),
      ),
      body: const FoldersView(),
    );
  }
}

/// Vista para elegir las carpetas de audio del dispositivo.
class FoldersView extends ConsumerWidget {
  const FoldersView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final foldersAsync = ref.watch(audioFoldersProvider);
    final selected = ref.watch(selectedFoldersProvider).value ?? <String>[];

    return foldersAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => _FoldersError(
        message: _errorMessage(error, l10n),
        onRetry: () async {
          await _rescan(ref);
        },
      ),
      data: (folders) {
        if (folders.isEmpty) {
          return Center(
            child: Text(l10n.foldersEmpty),
          );
        }

        final allPaths = folders.map((f) => f.path).toList();
        final allSelected = selected.isEmpty;
        final selectedCount = allSelected ? folders.length : selected.length;

        return RefreshIndicator(
          onRefresh: () => _rescan(ref),
          child: ListView(
            children: <Widget>[
              _FoldersHeader(
                selectedCount: selectedCount,
                totalCount: folders.length,
                onSelectAll: () async {
                  final updated = await ref
                      .read(selectedFoldersProvider.notifier)
                      .selectAll();
                  await ref
                      .read(audioProvider.notifier)
                      .loadSongs(folders: updated);
                },
                onRefresh: () => _rescan(ref),
              ),
              for (final folder in folders)
                _FolderTile(
                  folder: folder,
                  checked: allSelected || selected.contains(folder.path),
                  onChanged: () => _toggleFolder(
                    ref,
                    folder: folder,
                    allPaths: allPaths,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _toggleFolder(
    WidgetRef ref, {
    required AudioFolder folder,
    required List<String> allPaths,
  }) async {
    final updated = await ref
        .read(selectedFoldersProvider.notifier)
        .toggle(folder.path, allPaths);
    await ref.read(audioProvider.notifier).loadSongs(folders: updated);
  }

  Future<void> _rescan(WidgetRef ref) async {
    await ref.read(audioFoldersProvider.notifier).refresh();
    final selected = await ref.read(selectedFoldersProvider.future);
    await ref.read(audioProvider.notifier).loadSongs(folders: selected);
  }

  String _errorMessage(Object error, AppLocalizations l10n) {
    if (error is CustomError) return error.message;
    return l10n.foldersError;
  }
}

class _FoldersHeader extends StatelessWidget {
  final int selectedCount;
  final int totalCount;
  final VoidCallback onSelectAll;
  final VoidCallback onRefresh;

  const _FoldersHeader({
    required this.selectedCount,
    required this.totalCount,
    required this.onSelectAll,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              l10n.foldersHeader(selectedCount, totalCount),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          IconButton(
            tooltip: l10n.rescanTooltip,
            icon: const Icon(Icons.refresh),
            onPressed: onRefresh,
          ),
          TextButton(
            onPressed: onSelectAll,
            child: Text(l10n.allAction),
          ),
        ],
      ),
    );
  }
}

class _FolderTile extends StatelessWidget {
  final AudioFolder folder;
  final bool checked;
  final VoidCallback onChanged;

  const _FolderTile({
    required this.folder,
    required this.checked,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return CheckboxListTile(
      value: checked,
      onChanged: (_) => onChanged(),
      secondary: const Icon(Icons.folder),
      title: Text(
        folder.name,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        l10n.folderSubtitle(folder.songCount, folder.path),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _FoldersError extends ConsumerWidget {
  final String message;
  final Future<void> Function() onRetry;

  const _FoldersError({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Icon(Icons.folder_off, size: 56, color: Colors.orange),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: Text(l10n.retry),
            ),
            TextButton(
              onPressed: () =>
                  ref.read(permissionServiceProvider).openSettings(),
              child: Text(l10n.openPermissionSettings),
            ),
          ],
        ),
      ),
    );
  }
}
