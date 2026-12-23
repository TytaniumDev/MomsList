import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moms_list/app/services/auth_service.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/feedback/feedback.dart';
import 'package:moms_list/features/grocery/data/in_memory_grocery_repository.dart';
import 'package:moms_list/features/grocery/domain/grocery_repository.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/features/home/home.dart';
import 'package:moms_list/features/notes/notes.dart';
import 'package:moms_list/features/settings/settings.dart';

import '../../../helpers/helpers.dart';

class _MockGroceryRepository extends Mock implements GroceryRepository;

void main() {
  group(HomePage, () {
    testWidgets('lists every store', (tester) async {
      await tester.pumpApp(
        const HomePage(),
        overrides: groceryOverrides(await seededGroceries()),
      );

      expect(find.widgetWithText(AppBar, 'Groceries'), findsOneWidget);
      expect(find.byType(StoreList), findsOneWidget);
      expect(find.text('Costco'), findsOneWidget);
      expect(find.text('Albertsons'), findsOneWidget);
      expect(find.text('Eggs'), findsNothing);
    });

    testWidgets("opens a store's list and goes back", (tester) async {
      await tester.pumpApp(
        const HomePage(),
        overrides: groceryOverrides(await seededGroceries()),
      );

      await tester.tap(find.text('Albertsons'));
      await tester.pumpAndSettle();
      expect(find.byType(StorePage), findsOneWidget);
      expect(find.byType(TabBarWithAdd), findsNothing);
      expect(find.text('Milk'), findsOneWidget);

      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.byType(StorePage), findsNothing);
      expect(find.text('Costco'), findsOneWidget);
    });

    testWidgets('asks for a store before there are any', (tester) async {
      await tester.pumpApp(
        const HomePage(),
        overrides: groceryOverrides(InMemoryGroceryRepository()),
      );

      expect(
        find.text(
          'Tap + to start a list for a store, like Costco or Albertsons.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('swaps between the Groceries and Notes tabs', (tester) async {
      await tester.pumpApp(
        const HomePage(),
        overrides: groceryOverrides(await seededNotes()),
      );
      expect(find.text('Packing'), findsNothing);

      await tester.tap(find.text('Notes'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(AppBar, 'Notes'), findsOneWidget);
      expect(find.text('Packing'), findsOneWidget);
      expect(find.text('Costco'), findsNothing);

      await tester.tap(find.text('Groceries'));
      await tester.pumpAndSettle();
      expect(find.text('Costco'), findsOneWidget);
      expect(find.byType(NoteList), findsNothing);
    });

    testWidgets('hides the tabs on a note', (tester) async {
      await tester.pumpApp(
        const HomePage(),
        overrides: groceryOverrides(await seededNotes()),
      );
      await tester.tap(find.text('Notes'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Recipe'));
      await tester.pumpAndSettle();

      expect(find.byType(TextNotePage), findsOneWidget);
      expect(find.byType(TabBarWithAdd), findsNothing);
    });

    testWidgets('adds a grocery list from the + button', (tester) async {
      await tester.pumpApp(
        const HomePage(),
        overrides: groceryOverrides(InMemoryGroceryRepository()),
      );

      await tester.tap(find.byTooltip('New grocery list'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Target');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();

      expect(find.byType(StorePage), findsOneWidget);
      expect(find.widgetWithText(AppBar, 'Target'), findsOneWidget);
    });

    testWidgets('adds a note from the + button on the Notes tab', (
      tester,
    ) async {
      await tester.pumpApp(
        const HomePage(),
        overrides: groceryOverrides(InMemoryGroceryRepository()),
      );
      await tester.tap(find.text('Notes'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('New note'));
      await tester.pumpAndSettle();

      expect(find.text('Checklist'), findsOneWidget);
      expect(find.text('Text note'), findsOneWidget);
    });

    testWidgets('shows a spinner while loading', (tester) async {
      final repository = _MockGroceryRepository();
      final stores = StreamController<List<Store>>();
      addTearDown(stores.close);
      when(repository.watchStores).thenAnswer((_) => stores.stream);
      when(repository.watchItems).thenAnswer((_) => const Stream.empty());

      await tester.pumpApp(
        const HomePage(),
        settle: false,
        overrides: [groceryRepositoryProvider.overrideWithValue(repository)],
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('says when the lists cannot be loaded', (tester) async {
      final repository = _MockGroceryRepository();
      when(repository.watchStores)
          .thenAnswer((_) => Stream.error(Exception('offline')));
      when(repository.watchItems).thenAnswer((_) => const Stream.empty());

      await tester.pumpApp(
        const HomePage(),
        overrides: [groceryRepositoryProvider.overrideWithValue(repository)],
      );

      expect(
        find.text(
          "Your lists couldn't be loaded. "
          'Please check your internet connection.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('keeps just Settings and Send feedback in the header', (
      tester,
    ) async {
      final auth = MockAuthService();
      when(auth.watchUser).thenAnswer((_) => Stream.value(testUser));

      await tester.pumpApp(
        const HomePage(),
        overrides: [
          authServiceProvider.overrideWithValue(auth),
          ...groceryOverrides(await seededGroceries()),
        ],
      );

      final actions = tester.widget<AppBar>(find.byType(AppBar)).actions;
      expect(actions?.map((action) => action.runtimeType), [
        SettingsButton,
        FeedbackButton,
      ]);
      expect(find.byTooltip('Sign out'), findsNothing);
    });

    testWidgets('meets accessibility guidelines in dark mode', (tester) async {
      await tester.pumpApp(
        const HomePage(),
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
          const HomePage(),
          textScale: scale,
          overrides: groceryOverrides(await seededGroceries()),
        );

        await tester.expectAccessibilityGuidelines();
      });

      testWidgets('meets accessibility guidelines on the Notes tab at $name '
          'text size', (tester) async {
        await tester.pumpApp(
          const HomePage(),
          textScale: scale,
          overrides: groceryOverrides(await seededNotes()),
        );
        await tester.tap(find.text('Notes'));
        await tester.pumpAndSettle();

        await tester.expectAccessibilityGuidelines();
      });

      testWidgets('meets accessibility guidelines with no stores at $name '
          'text size', (tester) async {
        await tester.pumpApp(const HomePage(), textScale: scale);

        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
