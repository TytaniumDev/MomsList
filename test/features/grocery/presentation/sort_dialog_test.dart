import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/features/grocery/presentation/sort_dialog.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(SortDialog, () {
    Future<ProviderContainer> open(
      WidgetTester tester, {
      ItemSort? sort,
      ListKind kind = ListKind.groceries,
    }) async {
      await tester.pumpApp(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showSortDialog(context, kind),
            child: const Text('Open'),
          ),
        ),
      );
      final container = ProviderScope.containerOf(
        tester.element(find.text('Open')),
      );
      // Mom can only open the dialog once her saved sort is read.
      await tester.runAsync(
        () => container.read(itemSortSettingProvider.future),
      );
      if (sort != null) {
        container.read(itemSortSettingProvider.notifier).select(sort);
      }
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      return container;
    }

    String? detailOf(WidgetTester tester, String label) => tester
        .widget<MenuOption>(find.widgetWithText(MenuOption, label))
        .detail;

    bool isSelected(WidgetTester tester, String label) => tester
        .widget<MenuOption>(find.widgetWithText(MenuOption, label))
        .selected;

    testWidgets('starts by category, saying what each option would do', (
      tester,
    ) async {
      await open(tester);

      expect(find.text('Sort list'), findsOneWidget);
      expect(isSelected(tester, 'By category'), isTrue);
      expect(detailOf(tester, 'By category'), 'Tap to group items by category');
      expect(detailOf(tester, 'By status'), 'Tap for unchecked items first');
      expect(detailOf(tester, 'Alphabetically'), 'Tap for A to Z');
    });

    testWidgets('offers checked first once unchecked are first', (
      tester,
    ) async {
      await open(tester, sort: ItemSort.uncheckedFirst);

      expect(isSelected(tester, 'By status'), isTrue);
      expect(detailOf(tester, 'By status'), 'Tap for checked items first');
    });

    testWidgets('leaves out By category for a checklist', (tester) async {
      await open(tester, kind: ListKind.checklist);

      expect(find.text('By category'), findsNothing);
      expect(isSelected(tester, 'By status'), isTrue);
      expect(detailOf(tester, 'By status'), 'Tap for checked items first');
    });

    testWidgets('offers Z to A once sorted A to Z', (tester) async {
      await open(tester, sort: ItemSort.aToZ);

      expect(isSelected(tester, 'Alphabetically'), isTrue);
      expect(detailOf(tester, 'Alphabetically'), 'Tap for Z to A');
    });

    for (final (label, from, to) in [
      ('By status', ItemSort.byCategory, ItemSort.uncheckedFirst),
      ('By status', ItemSort.uncheckedFirst, ItemSort.checkedFirst),
      ('By status', ItemSort.checkedFirst, ItemSort.uncheckedFirst),
      ('Alphabetically', ItemSort.uncheckedFirst, ItemSort.aToZ),
      ('Alphabetically', ItemSort.aToZ, ItemSort.zToA),
      ('Alphabetically', ItemSort.zToA, ItemSort.aToZ),
      ('By category', ItemSort.zToA, ItemSort.byCategory),
    ]) {
      testWidgets('$label goes from ${from.name} to ${to.name} and closes', (
        tester,
      ) async {
        final container = await open(tester, sort: from);

        await tester.tap(find.text(label));
        await tester.pumpAndSettle();

        expect(container.read(itemSortSettingProvider).value, to);
        expect(find.byType(SortDialog), findsNothing);
      });
    }
  });
}
