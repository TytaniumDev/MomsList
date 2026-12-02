import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/feedback/feedback.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/features/settings/settings.dart';
import 'package:moms_list/l10n/l10n.dart';

/// The page the app opens on: the names of all of Mom's lists. Tapping one
/// opens it on its own page, with a back arrow to here.
class HomePage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;

    return PageScaffold(
      title: l10n.appTitle,
      // Kept to just these two so the header stays clean.
      actions: const [SettingsButton(), FeedbackButton()],
      // Loading, then the lists: fade between them.
      body: FadeSwitcher(
        child: switch (ref.watch(storesProvider)) {
          AsyncData(value: final stores) => StoreList(stores: stores),
          AsyncError() => ListView(
            children: [
              EmptyState(message: l10n.groceryLoadErrorMessage, isError: true),
            ],
          ),
          AsyncLoading() => Center(
            child: CircularProgressIndicator(semanticsLabel: l10n.loadingLabel),
          ),
        },
      ),
    );
  }
}
