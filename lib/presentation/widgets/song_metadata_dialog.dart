import 'package:flutter/material.dart';
import 'package:lightning_player/l10n/app_localizations.dart';
import 'package:lightning_player/presentation/widgets/custom_text_form_field.dart';

/// Abre el diálogo para editar título y artista de una canción.
///
/// [onSave] recibe los valores recortados y se encarga de persistirlos; el
/// diálogo se cierra solo si [onSave] termina sin lanzar.
Future<void> showSongMetadataDialog(
  BuildContext context, {
  required String title,
  required String artist,
  required Future<void> Function(String title, String artist) onSave,
}) {
  return showDialog<void>(
    context: context,
    builder: (_) => _SongMetadataDialog(
      title: title,
      artist: artist,
      onSave: onSave,
    ),
  );
}

/// Diálogo que posee sus propios [TextEditingController].
///
/// Los libera en [State.dispose] para que sigan vivos mientras la ruta del
/// diálogo se anima al cerrarse.
class _SongMetadataDialog extends StatefulWidget {
  final String title;
  final String artist;
  final Future<void> Function(String title, String artist) onSave;

  const _SongMetadataDialog({
    required this.title,
    required this.artist,
    required this.onSave,
  });

  @override
  State<_SongMetadataDialog> createState() => _SongMetadataDialogState();
}

class _SongMetadataDialogState extends State<_SongMetadataDialog> {
  late final TextEditingController _titleController;
  late final TextEditingController _artistController;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.title);
    _artistController = TextEditingController(text: widget.artist);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _artistController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);
    try {
      await widget.onSave(
        _titleController.text.trim(),
        _artistController.text.trim(),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(l10n.editMetadata),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          CustomTextFormField(
            controller: _titleController,
            label: l10n.titleLabel,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 12),
          CustomTextFormField(
            controller: _artistController,
            label: l10n.artistLabel,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
          ),
        ],
      ),
      actions: <Widget>[
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        ElevatedButton(
          onPressed: _isSaving ? null : _save,
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
