import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moms_list/app/services/auth_service.dart';
import 'package:moms_list/features/account/account.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(SignOutRow, () {
    late MockAuthService auth;

    setUp(() {
      auth = MockAuthService();
      when(auth.watchUser).thenAnswer((_) => Stream.value(testUser));
      when(auth.signOut).thenAnswer((_) async {});
    });

    /// Pumps the row on a page opened on top of a "First page".
    Future<void> pumpRow(WidgetTester tester, {double textScale = 1}) async {
      await tester.pumpApp(
        const Scaffold(body: Text('First page')),
        textScale: textScale,
        overrides: [authServiceProvider.overrideWithValue(auth)],
      );
      tester
          .state<NavigatorState>(find.byType(Navigator))
          .push(
            MaterialPageRoute<void>(
              builder: (_) =>
                  const Scaffold(body: Column(children: [SignOutRow()])),
            ),
          );
      await tester.pumpAndSettle();
    }

    Future<void> openDialog(WidgetTester tester) async {
      await tester.tap(find.text('Sign out'));
      await tester.pumpAndSettle();
    }

    testWidgets('shows nothing while signed out', (tester) async {
      when(auth.watchUser).thenAnswer((_) => Stream.value(null));
      await pumpRow(tester);

      expect(find.text('Sign out'), findsNothing);
    });

    testWidgets('signs out once confirmed and goes back to the first page', (
      tester,
    ) async {
      await pumpRow(tester);

      await openDialog(tester);
      await tester.tap(find.widgetWithText(TextButton, 'Sign out'));
      await tester.pumpAndSettle();

      verify(auth.signOut).called(1);
      expect(find.byType(SignOutRow), findsNothing);
      expect(find.text('First page'), findsOneWidget);
    });

    testWidgets('stays on the page when signing out fails', (tester) async {
      when(auth.signOut).thenThrow(Exception('offline'));
      await pumpRow(tester);

      await openDialog(tester);
      await tester.tap(find.widgetWithText(TextButton, 'Sign out'));
      await tester.pumpAndSettle();

      expect(find.byType(SignOutRow), findsOneWidget);
    });

    testWidgets('stays signed in when canceled', (tester) async {
      await pumpRow(tester);

      await openDialog(tester);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      verifyNever(auth.signOut);
      expect(find.byType(SignOutRow), findsOneWidget);
    });

    testWidgets('stays signed in when the dialog is dismissed', (tester) async {
      await pumpRow(tester);

      await openDialog(tester);
      await tester.tapAt(Offset.zero);
      await tester.pumpAndSettle();

      verifyNever(auth.signOut);
    });

    for (final MapEntry(key: name, value: scale)
        in textScalesUnderTest.entries) {
      testWidgets(
        'confirm dialog meets accessibility guidelines at $name text size',
        (tester) async {
          await pumpRow(tester, textScale: scale);

          await openDialog(tester);

          await tester.expectAccessibilityGuidelines();
        },
      );
    }
  });
}
