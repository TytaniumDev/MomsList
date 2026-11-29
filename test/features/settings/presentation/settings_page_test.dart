import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moms_list/app/services/auth_service.dart';
import 'package:moms_list/features/feedback/feedback.dart';
import 'package:moms_list/features/settings/application/app_version.dart';
import 'package:moms_list/features/settings/settings.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(SettingsPage, () {
    List<Override> overrides() {
      final auth = MockAuthService();
      when(auth.watchUser).thenAnswer((_) => Stream.value(testUser));
      return [
        authServiceProvider.overrideWithValue(auth),
        appVersionProvider.overrideWith(
          (ref) async => const AppVersion(version: '0.1.0', build: '1'),
        ),
      ];
    }

    testWidgets("shows who's signed in, Sign out and the version", (
      tester,
    ) async {
      await tester.pumpApp(const SettingsPage(), overrides: overrides());

      expect(find.text('Settings'), findsOneWidget);
      expect(find.text('Signed in as Mom'), findsOneWidget);
      expect(find.text('mom@example.com'), findsOneWidget);
      expect(find.text('Sign out'), findsOneWidget);
      expect(find.text('0.1.0 (1)'), findsOneWidget);
      expect(find.byType(FeedbackButton), findsOneWidget);
    });

    testWidgets('meets accessibility guidelines in dark mode', (tester) async {
      await tester.pumpApp(
        const SettingsPage(),
        brightness: Brightness.dark,
        overrides: overrides(),
      );

      await tester.expectAccessibilityGuidelines();
    });

    for (final MapEntry(key: name, value: scale)
        in textScalesUnderTest.entries) {
      testWidgets('meets accessibility guidelines at $name text size', (
        tester,
      ) async {
        await tester.pumpApp(
          const SettingsPage(),
          textScale: scale,
          overrides: overrides(),
        );

        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
