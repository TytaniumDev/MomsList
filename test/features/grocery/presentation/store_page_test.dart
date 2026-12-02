import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/feedback/feedback.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/features/grocery/presentation/sort_button.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(StorePage, () {
    testWidgets("shows the store's name and list", (tester) async {
      await tester.pumpApp(
        const StorePage(storeId: 'costco'),
        overrides: groceryOverrides(await seededGroceries()),
      );

      expect(find.text('Costco'), findsOneWidget);
      expect(find.text('Eggs'), findsOneWidget);
    });

    testWidgets('has Send feedback, then the sort button', (tester) async {
      await tester.pumpApp(
        const StorePage(storeId: 'costco'),
        overrides: groceryOverrides(await seededGroceries()),
      );

      final actions = tester.widget<AppBar>(find.byType(AppBar)).actions;
      expect(actions?.map((action) => action.runtimeType), [
        FeedbackButton,
        SortButton,
      ]);
    });

    testWidgets('re-sorts the list from the sort button', (tester) async {
      await tester.pumpApp(
        const StorePage(storeId: 'costco'),
        overrides: groceryOverrides(await seededGroceries()),
      );
      double top(String name) => tester.getTopLeft(find.text(name)).dy;
      expect(top('Eggs'), lessThan(top('Paper towels')));

      await tester.tap(find.byTooltip('More options'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Alphabetically'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('More options'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Alphabetically'));
      await tester.pumpAndSettle();

      expect(top('Paper towels'), lessThan(top('Eggs')));
      expect(top('Eggs'), lessThan(top('Coffee beans')));
      expect(find.textContaining('Got it'), findsNothing);
    });

    testWidgets('has a blank title until the store arrives', (tester) async {
      await tester.pumpApp(const StorePage(storeId: 'new'));

      expect(find.byType(AppBar), findsOneWidget);
    });

    testWidgets('meets accessibility guidelines in dark mode', (tester) async {
      await tester.pumpApp(
        const StorePage(storeId: 'costco'),
        brightness: Brightness.dark,
        overrides: groceryOverrides(await seededGroceries()),
      );

      await tester.expectAccessibilityGuidelines();
    });

    for (final MapEntry(key: name, value: scale)
        in textScalesUnderTest.entries) {
      testWidgets('meets accessibility guidelines at $name text size', (
        tester,
      ) async {
        await tester.pumpApp(
          const StorePage(storeId: 'costco'),
          textScale: scale,
          overrides: groceryOverrides(await seededGroceries()),
        );

        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
