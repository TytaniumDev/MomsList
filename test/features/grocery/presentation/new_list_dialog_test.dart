import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/grocery/data/in_memory_grocery_repository.dart';
import 'package:moms_list/features/grocery/grocery.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(NewListDialog, () {
    late InMemoryGroceryRepository repository;
    NewList? added;

    setUp(() {
      repository = InMemoryGroceryRepository();
      added = null;
    });

    Future<List<Store>> lists() => repository.watchStores().first;

    Future<void> open(
      WidgetTester tester, {
      List<ListKind> kinds = ListKind.values,
      double textScale = 1,
    }) async {
      await tester.pumpApp(
        Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () async => added = await showNewListDialog(
                context,
                title: 'New list',
                nameHint: 'Like: Costco',
                kinds: kinds,
              ),
              child: const Text('Open'),
            ),
          ),
        ),
        textScale: textScale,
        overrides: groceryOverrides(repository),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
    }

    testWidgets('adds a list of the picked kind', (tester) async {
      await open(tester);

      await tester.tap(find.text('Text note'));
      await tester.enterText(find.byType(TextField), ' Recipe ');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();

      final list = (await lists()).single;
      expect(list.name, 'Recipe');
      expect(list.kind, ListKind.text);
      expect(added, (id: list.id, kind: ListKind.text));
      expect(find.byType(NewListDialog), findsNothing);
    });

    testWidgets('keeps the kind when it is tapped again', (tester) async {
      await open(tester);

      await tester.tap(find.text('Checklist'));
      await tester.pump();
      await tester.tap(find.text('Checklist'));
      await tester.enterText(find.byType(TextField), 'Packing');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      expect((await lists()).single.kind, ListKind.checklist);
    });

    testWidgets("doesn't ask for the kind when there is only one", (
      tester,
    ) async {
      await open(tester, kinds: [ListKind.groceries]);

      expect(find.text('What kind?'), findsNothing);
      expect(find.text('Groceries'), findsNothing);
    });

    testWidgets('asks for a name when there is none', (tester) async {
      await open(tester);

      await tester.enterText(find.byType(TextField), '   ');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();

      expect(find.byType(NewListDialog), findsOneWidget);
      expect(find.text('Type a name first.'), findsOneWidget);
      await tester.expectAccessibilityGuidelines();
      expect(await lists(), isEmpty);
    });

    testWidgets('adds nothing when cancelled', (tester) async {
      await open(tester);

      await tester.enterText(find.byType(TextField), 'Target');
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(added, isNull);
      expect(await lists(), isEmpty);
    });

    for (final MapEntry(key: name, value: scale)
        in textScalesUnderTest.entries) {
      testWidgets('meets accessibility guidelines at $name text size', (
        tester,
      ) async {
        await open(tester, textScale: scale);

        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
