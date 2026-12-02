import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/feedback/feedback.dart';
import 'package:moms_list/features/grocery/application/grocery_providers.dart';
import 'package:moms_list/features/grocery/presentation/grocery_list_view.dart';
import 'package:moms_list/features/grocery/presentation/sort_button.dart';

/// One store's list, opened from the lists page, with the store's name in
/// the header, a back arrow to the lists page, Send feedback, and the ⋮
/// button for sorting.
class StorePage extends ConsumerWidget {
  const new({required this.storeId, super.key});

  final String storeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stores = ref.watch(storesProvider).value ?? const [];
    final store = stores.firstWhereOrNull((store) => store.id == storeId);

    return PageScaffold(
      // Blank for the moment a just-added store takes to arrive.
      title: store?.name ?? '',
      actions: const [FeedbackButton(), SortButton()],
      body: GroceryListView(storeId: storeId),
    );
  }
}
