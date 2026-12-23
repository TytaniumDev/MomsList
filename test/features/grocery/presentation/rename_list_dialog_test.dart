import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/grocery/data/in_memory_grocery_repository.dart';
import 'package:moms_list/features/grocery/grocery.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(RenameListDialog, () {
    late InMemoryGroceryRepository repository;

    setUp(() async => repository = await seededNotes());

    Future<String> name() async =>
        (await repository.watchStores().first).first.name;

    Future<void> open(WidgetTester tester, {double textScale = 1}) async {
      await tester.pumpApp(
        const StorePage(storeId: 'costco'),
        textScale: textScale,
        overrides: groceryOverrides(repository),
      );
      await tester.tap(find.text('Costco'));
      await tester.pumpAndSettle();
    }

    final field = find.descendant(
      of: find.byType(RenameListDialog),
      matching: find.byType(TextField),
    );

    testWidgets('renames the list from its title', (tester) async {
      await open(tester);
      expect(find.text('Rename list'), findsOneWidget);
      expect(tester.widget<TextField>(field).controller?.text, 'Costco');

      await tester.enterText(field, ' Costco Gas ');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(await name(), 'Costco Gas');
      expect(find.widgetWithText(AppBar, 'Costco Gas'), findsOneWidget);
    });

    testWidgets('saves on return', (tester) async {
      await open(tester);

      await tester.enterText(field, 'Target');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      expect(await name(), 'Target');
    });

    testWidgets('asks for a name when there is none', (tester) async {
      await open(tester);

      await tester.enterText(field, ' ');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('Type a name first.'), findsOneWidget);
      expect(await name(), 'Costco');
    });

    testWidgets('keeps the name when cancelled', (tester) async {
      await open(tester);

      await tester.enterText(field, 'Target');
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(await name(), 'Costco');
    });

    for (final MapEntry(key: size, value: scale)
        in textScalesUnderTest.entries) {
      testWidgets('meets accessibility guidelines at $size text size', (
        tester,
      ) async {
        await open(tester, textScale: scale);

        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
