import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/grocery/data/in_memory_grocery_repository.dart';
import 'package:moms_list/features/notes/notes.dart';
import 'package:moms_list/features/notes/presentation/text_note_editor.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(TextNoteEditor, () {
    late InMemoryGroceryRepository repository;

    setUp(() async => repository = await seededNotes());

    Future<String> savedText() async =>
        (await repository.watchStores().first).last.text;

    Future<void> pumpEditor(WidgetTester tester) => tester.pumpApp(
      const TextNotePage(noteId: 'recipe'),
      overrides: groceryOverrides(repository),
    );

    testWidgets('saves a moment after the last change', (tester) async {
      await pumpEditor(tester);

      await tester.enterText(find.byType(TextField), 'Zucchini');
      await tester.pump(TextNoteEditor.saveDelay ~/ 2);
      await tester.enterText(find.byType(TextField), 'Zucchini bread');
      await tester.pump(TextNoteEditor.saveDelay ~/ 2);
      expect(await savedText(), 'Banana bread\n3 bananas');

      await tester.pump(TextNoteEditor.saveDelay);
      expect(await savedText(), 'Zucchini bread');
    });

    testWidgets('saves straight away when leaving the page', (tester) async {
      await pumpEditor(tester);

      await tester.enterText(find.byType(TextField), 'Zucchini');
      await tester.pumpApp(
        const SizedBox(),
        overrides: groceryOverrides(repository),
      );

      expect(await savedText(), 'Zucchini');
    });

    testWidgets('saves straight away when leaving the app', (tester) async {
      await pumpEditor(tester);

      await tester.enterText(find.byType(TextField), 'Zucchini');
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      addTearDown(
        () => tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        ),
      );

      expect(await savedText(), 'Zucchini');
    });

    testWidgets('shows changes from another device', (tester) async {
      await pumpEditor(tester);

      await repository.updateText(id: 'recipe', text: 'From the computer');
      await tester.pumpAndSettle();

      expect(find.text('From the computer'), findsOneWidget);
    });

    testWidgets("doesn't replace what is being typed", (tester) async {
      await pumpEditor(tester);

      await tester.enterText(find.byType(TextField), 'Zucchini');
      await repository.updateText(id: 'recipe', text: 'From the computer');
      await tester.pump();
      await tester.pump();

      expect(find.text('Zucchini'), findsOneWidget);
      await tester.pump(TextNoteEditor.saveDelay);
      expect(await savedText(), 'Zucchini');
    });
  });
}
