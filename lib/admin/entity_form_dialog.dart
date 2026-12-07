import 'package:flutter/material.dart';

import '../models/form_field_def.dart';

class EntityFormDialog extends StatefulWidget {
  const EntityFormDialog({
    required this.title,
    required this.fields,
    super.key,
  });

  final String title;
  final List<FormFieldDef> fields;

  @override
  State<EntityFormDialog> createState() => _EntityFormDialogState();
}

class _EntityFormDialogState extends State<EntityFormDialog> {
  final Map<String, TextEditingController> _controllers =
      <String, TextEditingController>{};

  @override
  void initState() {
    super.initState();
    for (final FormFieldDef field in widget.fields) {
      _controllers[field.key] = TextEditingController(text: field.initial);
    }
  }

  @override
  void dispose() {
    for (final TextEditingController controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: widget.fields.map((FormFieldDef field) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TextField(
                  controller: _controllers[field.key],
                  decoration: InputDecoration(
                    labelText: field.label,
                    hintText: field.hint,
                  ),
                  maxLines: field.multiline ? 4 : 1,
                  keyboardType: field.number
                      ? TextInputType.number
                      : TextInputType.text,
                ),
              );
            }).toList(),
          ),
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            final Map<String, String> values = <String, String>{};
            for (final MapEntry<String, TextEditingController> entry
                in _controllers.entries) {
              values[entry.key] = entry.value.text.trim();
            }
            Navigator.of(context).pop(values);
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
