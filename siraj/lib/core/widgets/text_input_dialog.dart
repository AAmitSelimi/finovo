import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/locale_controller.dart';

/// A dialog with one text field. It owns its controller, so the field is
/// disposed only after the closing animation has finished.
/// [parse] turns the input into the result; returning null keeps the dialog open.
Future<T?> showTextInputDialog<T>(
  BuildContext context, {
  required String title,
  String? description,
  String initial = '',
  String? label,
  String? suffix,
  TextInputType keyboardType = TextInputType.number,
  List<TextInputFormatter>? inputFormatters,
  required T? Function(String) parse,
}) =>
    showDialog<T>(
      context: context,
      builder: (_) => _TextInputDialog<T>(
        title: title,
        description: description,
        initial: initial,
        label: label,
        suffix: suffix,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        parse: parse,
      ),
    );

class _TextInputDialog<T> extends StatefulWidget {
  const _TextInputDialog({
    required this.title,
    required this.description,
    required this.initial,
    required this.label,
    required this.suffix,
    required this.keyboardType,
    required this.inputFormatters,
    required this.parse,
  });
  final String title;
  final String? description;
  final String initial;
  final String? label;
  final String? suffix;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final T? Function(String) parse;

  @override
  State<_TextInputDialog<T>> createState() => _TextInputDialogState<T>();
}

class _TextInputDialogState<T> extends State<_TextInputDialog<T>> {
  late final _c = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _submit() {
    final v = widget.parse(_c.text);
    if (v != null) Navigator.pop(context, v);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(widget.title),
      content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (widget.description != null) Text(widget.description!),
        TextField(
          controller: _c,
          autofocus: true,
          keyboardType: widget.keyboardType,
          inputFormatters: widget.inputFormatters,
          onSubmitted: (_) => _submit(),
          decoration: InputDecoration(labelText: widget.label, suffixText: widget.suffix),
        ),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(onPressed: _submit, child: Text(l.save)),
      ],
    );
  }
}
