import 'package:material_ui/material_ui.dart';

/// The circle at the start of an item: an outline to tap, then filled with
/// a check once [checked]. It grows with the text size.
class CheckCircle extends StatelessWidget {
  const new({required this.checked, super.key});

  final bool checked;

  static const double _size = 26;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Icon(
      checked ? Icons.check_circle : Icons.circle_outlined,
      size: MediaQuery.textScalerOf(context).scale(_size),
      color: checked ? colors.primary : colors.onSurfaceVariant,
    );
  }
}
