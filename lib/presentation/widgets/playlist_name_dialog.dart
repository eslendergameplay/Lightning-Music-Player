import 'package:flutter/material.dart';
import 'package:lightning_player/l10n/app_localizations.dart';
import 'package:lightning_player/presentation/widgets/custom_text_form_field.dart';

/// Pide un nombre para crear o renombrar una playlist.
///
/// Devuelve el nombre ya recortado, o `null` si se canceló o quedó vacío.
Future<String?> showPlaylistNameDialog(
  BuildContext context, {
  required String title,
  String initialValue = '',
}) async {
  final result = await showDialog<String>(
    context: context,
    builder: (_) => _PlaylistNameDialog(
      title: title,
      initialValue: initialValue,
    ),
  );

  final name = result?.trim() ?? '';
  return name.isEmpty ? null : name;
}

/// Diálogo que posee su propio [TextEditingController].
///
/// Importante: el controller se libera en [State.dispose], no al terminar el
/// `Future` de `showDialog`, porque la ruta del diálogo sigue montada durante
/// su animación de salida y el [TextField] puede reconstruirse en ese lapso.
class _PlaylistNameDialog extends StatefulWidget {
  final String title;
  final String initialValue;

  const _PlaylistNameDialog({
    required this.title,
    this.initialValue = '',
  });

  @override
  State<_PlaylistNameDialog> createState() => _PlaylistNameDialogState();
}

class _PlaylistNameDialogState extends State<_PlaylistNameDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    Navigator.of(context).pop(_controller.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(widget.title),
      content: CustomTextFormField(
        controller: _controller,
        label: l10n.nameLabel,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: TextInputAction.done,
        onFieldSubmitted: (_) => _submit(),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
