import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/feedback/feedback.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/features/notes/notes.dart';
import 'package:moms_list/features/settings/settings.dart';
import 'package:moms_list/l10n/l10n.dart';

/// The tabs along the bottom of the [HomePage], in order.
enum HomeTab { groceries, notes }

/// The page the app opens on: Mom's grocery lists, with a tab for her
/// notes and a + button for adding to whichever is open. Tapping a list or
/// note opens it on its own page on top, which covers the tabs, with a back
/// arrow to here.
class HomePage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  HomeTab _tab = HomeTab.groceries;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lists = ref.watch(switch (_tab) {
      HomeTab.groceries => groceryListsProvider,
      HomeTab.notes => notesProvider,
    });

    return PageScaffold(
      title: switch (_tab) {
        HomeTab.groceries => l10n.groceriesTabLabel,
        HomeTab.notes => l10n.notesTabLabel,
      },
      // Kept to just these two so the header stays clean.
      actions: const [SettingsButton(), FeedbackButton()],
      bottomBar: BottomTabs(
        start: TabItem(
          icon: Icons.shopping_cart_outlined,
          selectedIcon: Icons.shopping_cart,
          label: l10n.groceriesTabLabel,
        ),
        end: TabItem(
          icon: Icons.description_outlined,
          selectedIcon: Icons.description,
          label: l10n.notesTabLabel,
        ),
        selectedIndex: _tab.index,
        onSelected: (index) => setState(() => _tab = HomeTab.values[index]),
      ),
      addButton: AddButton(
        tooltip: switch (_tab) {
          HomeTab.groceries => l10n.newGroceryListTitle,
          HomeTab.notes => l10n.newNoteTitle,
        },
        onPressed: () => switch (_tab) {
          HomeTab.groceries => addGroceryList(context),
          HomeTab.notes => addNote(context),
        },
      ),
      // Loading, then the lists, and one tab to the other: fade between.
      body: FadeSwitcher(
        child: switch (lists) {
          AsyncData(value: final lists) => switch (_tab) {
            HomeTab.groceries => StoreList(stores: lists),
            HomeTab.notes => NoteList(notes: lists),
          },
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
