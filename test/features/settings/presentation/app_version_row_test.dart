import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/settings/application/app_version.dart';
import 'package:moms_list/features/settings/presentation/app_version_row.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(AppVersionRow, () {
    testWidgets('shows the version and build', (tester) async {
      await tester.pumpApp(
        const Scaffold(body: Column(children: [AppVersionRow()])),
        overrides: [
          appVersionProvider.overrideWith(
            (ref) async => const AppVersion(version: '0.1.0', build: '7'),
          ),
        ],
      );

      expect(find.text('App version'), findsOneWidget);
      expect(find.text('0.1.0 (7)'), findsOneWidget);
    });

    testWidgets('shows nothing until the version is read', (tester) async {
      await tester.pumpApp(
        const Scaffold(body: Column(children: [AppVersionRow()])),
        overrides: [
          appVersionProvider.overrideWith(
            (ref) => Completer<AppVersion>().future,
          ),
        ],
      );

      expect(find.byType(SettingRow), findsNothing);
    });
  });
}
