class FormFieldDef {
  const FormFieldDef({
    required this.key,
    required this.label,
    this.initial = '',
    this.multiline = false,
    this.number = false,
    this.hint = '',
  });

  final String key;
  final String label;
  final String initial;
  final bool multiline;
  final bool number;
  final String hint;
}
