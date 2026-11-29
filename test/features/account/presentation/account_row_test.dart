import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moms_list/app/services/auth_service.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/account/account.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(AccountRow, () {
    Future<void> pumpRow(WidgetTester tester, AuthUser? user) {
      final auth = MockAuthService();
      when(auth.watchUser).thenAnswer((_) => Stream.value(user));
      return tester.pumpApp(
        const Scaffold(body: Column(children: [AccountRow()])),
        overrides: [authServiceProvider.overrideWithValue(auth)],
      );
    }

    testWidgets("shows who's signed in and their email", (tester) async {
      await pumpRow(tester, testUser);

      expect(find.text('Signed in as Mom'), findsOneWidget);
      expect(find.text('mom@example.com'), findsOneWidget);
    });

    testWidgets('names the email when there is no name', (tester) async {
      await pumpRow(
        tester,
        const AuthUser(id: 'mom', email: 'mom@example.com'),
      );

      expect(find.text('Signed in as mom@example.com'), findsOneWidget);
      expect(find.text('mom@example.com'), findsNothing);
    });

    testWidgets('says signed in when there is no name or email', (
      tester,
    ) async {
      await pumpRow(tester, const AuthUser(id: 'mom'));

      expect(find.text('Signed in'), findsOneWidget);
    });

    testWidgets('shows nothing while signed out', (tester) async {
      await pumpRow(tester, null);

      expect(find.byType(SettingRow), findsNothing);
    });
  });
}
