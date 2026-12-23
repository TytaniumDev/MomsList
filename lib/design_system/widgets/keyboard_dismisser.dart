import 'package:material_ui/material_ui.dart';

/// Closes the keyboard when Mom taps anywhere outside a text box: a row, a
/// button, the header or empty paper. Goes once around the whole app, so
/// every text box gets it, including ones in dialogs.
///
/// Flutter tells a focused text box about each tap outside it, but ignores
/// touches on phones by default. This replaces that default. Moving from one
/// text box to another keeps the keyboard up.
class KeyboardDismisser extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Actions(
      actions: {
        EditableTextTapOutsideIntent:
            CallbackAction<EditableTextTapOutsideIntent>(
              onInvoke: (intent) {
                intent.focusNode.unfocus();
                return null;
              },
            ),
      },
      child: child,
    );
  }
}
