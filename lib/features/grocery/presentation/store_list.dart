import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/domain/store.dart';
import 'package:moms_list/features/grocery/presentation/store_page.dart';
import 'package:moms_list/features/grocery/presentation/store_tile.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Every one of Mom's [stores], each opening its list on a [StorePage].
/// Before there are any stores, it asks her to add one.
class StoreList extends StatelessWidget {
  const new({required this.stores, super.key});

  final List<Store> stores;

  @override
  Widget build(BuildContext context) {
    return SwipeToDeleteGroup(
      child: ListView(
        // Room to scroll the last row out from under the + button.
        padding: const EdgeInsets.only(bottom: AddButton.clearance),
        children: [
          if (stores.isEmpty)
            EmptyState(message: context.l10n.noStoresMessage)
          else
            GlidingColumn(
              children: [
                for (final store in stores)
                  StoreTile(
                    key: ValueKey(store.id),
                    store: store,
                    onTap: () => openStorePage(context, store.id),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
