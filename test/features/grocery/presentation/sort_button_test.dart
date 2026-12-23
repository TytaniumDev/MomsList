import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/features/grocery/presentation/sort_button.dart';
import 'package:moms_list/features/grocery/presentation/sort_dialog.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(SortButton, () {
    testWidgets('opens the sort dialog', (tester) async {
      await tester.pumpApp(
        Scaffold(
          appBar: AppBar(actions: const [SortButton(kind: ListKind.groceries)]),
        ),
      );

      expect(find.byIcon(Icons.more_vert), findsOneWidget);
      await tester.tap(find.byTooltip('More options'));
      await tester.pumpAndSettle();

      expect(find.byType(SortDialog), findsOneWidget);
    });
  });
}
