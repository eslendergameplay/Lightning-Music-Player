import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lightning_player/l10n/app_localizations.dart';

/// Campo de formulario de la marca.
///
/// La etiqueta va **encima** del campo (14/600 en el segundo nivel de tinta),
/// el campo mide 48 px con radio 12 y el error aparece debajo en 13/600 coral,
/// igual que el sistema visual del frontend. Todo sale del tema, asi que no
/// hace falta envolverlo ni pintarle sombra.
///
/// Se conserva la API original; ademas acepta `prefixIcon`, `suffixIcon`,
/// `controller`, `enabled`, `readOnly`, `onTap`, `maxLines` y `autofocus`. Si
/// `obscureText` es true y no se pasa `suffixIcon`, aparece el boton de
/// mostrar/ocultar.
///
/// Con `readOnly: true` el campo se puede tocar (dispara `onTap`) pero no
/// abre el teclado: es el patron para campos de fecha.
class CustomTextFormField extends ConsumerStatefulWidget {
  final String? label;
  final String? hint;
  final String? errorMessage;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;
  final void Function(String?)? onFieldSubmitted;
  final IconData? prefixIcon;
  final Widget? prefix;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final String? initialValue;
  final bool enabled;
  final bool readOnly;
  final VoidCallback? onTap;
  final bool autofocus;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final TextAlign textAlign;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final TextStyle? style;
  final bool isDense;
  final EdgeInsetsGeometry? contentPadding;
  final String? counterText;
  final String? suffixText;
  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final Color? fillColor;
  final bool? filled;

  const CustomTextFormField({
    super.key,
    this.label,
    this.hint,
    this.errorMessage,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.onChanged,
    this.validator,
    this.onFieldSubmitted,
    this.prefixIcon,
    this.prefix,
    this.suffixIcon,
    this.controller,
    this.initialValue,
    this.enabled = true,
    this.readOnly = false,
    this.onTap,
    this.autofocus = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.textAlign = TextAlign.start,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.style,
    this.isDense = false,
    this.contentPadding,
    this.counterText,
    this.suffixText,
    this.border,
    this.enabledBorder,
    this.focusedBorder,
    this.fillColor,
    this.filled,
  });

  @override
  ConsumerState<CustomTextFormField> createState() =>
      _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends ConsumerState<CustomTextFormField> {
  late bool _obscure = widget.obscureText;

  @override
  void didUpdateWidget(covariant CustomTextFormField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.obscureText != widget.obscureText) {
      _obscure = widget.obscureText;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final scheme = theme.colorScheme;
    final showToggle = widget.obscureText && widget.suffixIcon == null;

    final field = TextFormField(
      controller: widget.controller,
      initialValue: widget.controller == null ? widget.initialValue : null,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      onTap: widget.onTap,
      autofocus: widget.autofocus,
      maxLines: widget.obscureText ? 1 : widget.maxLines,
      minLines: widget.obscureText ? 1 : widget.minLines,
      maxLength: widget.maxLength,
      textAlign: widget.textAlign,
      inputFormatters: widget.inputFormatters,
      textCapitalization: widget.textCapitalization,
      textInputAction: widget.textInputAction,
      onChanged: widget.onChanged,
      validator: widget.validator,
      onFieldSubmitted: widget.onFieldSubmitted,
      obscureText: widget.obscureText ? _obscure : false,
      keyboardType: widget.keyboardType,
      style: widget.style ??
          text.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: scheme.brightness == Brightness.light
                ? Colors.black
                : Colors.white,
          ) ??
          TextStyle(
            fontWeight: FontWeight.w600,
            color: scheme.brightness == Brightness.light
                ? Colors.black
                : Colors.white,
          ),
      decoration: InputDecoration(
        hintText: widget.hint,
        errorText: widget.errorMessage,
        errorMaxLines: 3,
        isDense: widget.isDense,
        contentPadding: widget.contentPadding,
        counterText: widget.counterText,
        suffixText: widget.suffixText,
        border: widget.border,
        enabledBorder: widget.enabledBorder,
        focusedBorder: widget.focusedBorder,
        fillColor: widget.fillColor,
        filled: widget.filled,
        prefixIcon: widget.prefix != null
            ? Padding(
                padding: const EdgeInsetsDirectional.only(start: 12, end: 4),
                child: widget.prefix,
              )
            : (widget.prefixIcon == null ? null : Icon(widget.prefixIcon)),
        suffixIcon: showToggle
            ? IconButton(
                onPressed: () => setState(() => _obscure = !_obscure),
                icon: Icon(
                  _obscure
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
                tooltip: _obscure
                    ? AppLocalizations.of(context).showAction
                    : AppLocalizations.of(context).hideAction,
              )
            : widget.suffixIcon,
      ),
    );

    if (widget.label == null) return field;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(
            widget.label!,
            style: text.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Semantics(label: widget.label, child: field),
      ],
    );
  }
}
