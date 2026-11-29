import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/settings/application/app_version.dart';
import 'package:moms_list/features/settings/settings.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(SettingsButton, () {
    testWidgets('opens the Settings page, with a way back', (tester) async {
      await tester.pumpApp(
        Scaffold(appBar: AppBar(actions: const [SettingsButton()])),
        overrides: [
          appVersionProvider.overrideWith(
            (ref) async => const AppVersion(version: '0.1.0', build: '1'),
          ),
        ],
      );

      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      expect(find.byType(SettingsPage), findsOneWidget);

      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.byType(SettingsPage), findsNothing);
    });
  });
}
