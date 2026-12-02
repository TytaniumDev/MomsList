import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/application/grocery_controller.dart';
import 'package:moms_list/l10n/l10n.dart';

/// A box for adding a store, such as Costco. [onAdded] runs with the new
/// store's id once it is added.
class NewStoreField extends ConsumerStatefulWidget {
  const new({this.onAdded, super.key});

  final ValueChanged<String>? onAdded;

  @override
  ConsumerState<NewStoreField> createState() => _NewStoreFieldState();
}

class _NewStoreFieldState extends ConsumerState<NewStoreField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _add() {
    final name = _controller.text.trim();
    if (name.isEmpty) return;
    final id = ref.read(groceryControllerProvider.notifier).addStore(name);
    _controller.clear();
    widget.onAdded?.call(id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return EntryRow(
      controller: _controller,
      hintText: l10n.newStoreHint,
      onSubmitted: (_) => _add(),
      button: FilledButton(onPressed: _add, child: Text(l10n.addStoreButton)),
    );
  }
}
