import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/features/notes/presentation/note_tile.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(NoteTile, () {
    Future<void> pumpTile(
      WidgetTester tester, {
      required ListKind kind,
      String id = 'packing',
      String text = '',
      VoidCallback? onTap,
    }) async => await tester.pumpApp(
      Scaffold(
        body: NoteTile(
          note: Store(
            id: id,
            name: 'Trip',
            createdAt: DateTime(2026),
            kind: kind,
            text: text,
          ),
          onTap: onTap ?? () {},
        ),
      ),
      overrides: groceryOverrides(await seededNotes()),
    );

    testWidgets('shows how many items a checklist has left', (tester) async {
      await pumpTile(tester, kind: ListKind.checklist);

      expect(find.text('1 to do'), findsOneWidget);
      expect(find.byIcon(Icons.checklist), findsOneWidget);
    });

    testWidgets('says when a checklist has nothing left', (tester) async {
      await pumpTile(tester, kind: ListKind.checklist, id: 'empty');

      expect(find.text('Nothing to do'), findsOneWidget);
    });

    testWidgets('shows the first line of a text note', (tester) async {
      await pumpTile(tester, kind: ListKind.text, text: '\nPack light\nSocks');

      expect(find.text('Pack light'), findsOneWidget);
      expect(find.byIcon(Icons.description_outlined), findsOneWidget);
    });

    testWidgets('says when a text note is empty', (tester) async {
      await pumpTile(tester, kind: ListKind.text, text: ' \n');

      expect(find.text('Nothing written yet'), findsOneWidget);
    });

    testWidgets('calls onTap when tapped', (tester) async {
      var taps = 0;
      await pumpTile(tester, kind: ListKind.text, onTap: () => taps++);

      await tester.tap(find.text('Trip'));

      expect(taps, 1);
    });
  });
}
