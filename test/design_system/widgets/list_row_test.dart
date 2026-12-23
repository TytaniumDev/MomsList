import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(ListRow, () {
    testWidgets('is at least 48 tall and tappable', (tester) async {
      var taps = 0;
      await tester.pumpApp(
        Scaffold(
          body: Column(
            children: [ListRow(onTap: () => taps++, child: const Text('Eggs'))],
          ),
        ),
      );

      expect(tester.getSize(find.byType(ListRow)).height, 48);
      await tester.tap(find.text('Eggs'));
      expect(taps, 1);
    });

    testWidgets('grows with large text', (tester) async {
      await tester.pumpApp(
        const Scaffold(
          body: Column(children: [ListRow(child: Text('Eggs'))]),
        ),
        textScale: 3.12,
      );

      expect(tester.getSize(find.byType(ListRow)).height, greaterThan(48));
    });

    testWidgets('draws a stripe down the edge without moving the text', (
      tester,
    ) async {
      await tester.pumpApp(
        const Scaffold(
          body: Column(
            children: [
              ListRow(
                stripe: MarkerStripe(color: Colors.green),
                child: Text('Eggs'),
              ),
            ],
          ),
        ),
      );

      expect(tester.getTopLeft(find.text('Eggs')).dx, AppSpacing.inset);
      expect(
        tester.getRect(find.byType(MarkerStripe)),
        const Rect.fromLTWH(0, 0, AppStrokes.marker, 48),
      );
    });

    testWidgets('puts leading before the text', (tester) async {
      await tester.pumpApp(
        const Scaffold(
          body: Column(
            children: [
              ListRow(
                leading: CheckCircle(checked: false),
                child: Text('Eggs'),
              ),
            ],
          ),
        ),
      );

      expect(
        tester.getTopLeft(find.text('Eggs')).dx,
        tester.getTopRight(find.byType(CheckCircle)).dx + AppSpacing.row,
      );
    });

    testWidgets('puts a trailing button at the end of the row', (tester) async {
      await tester.pumpApp(
        Scaffold(
          body: Column(
            children: [
              ListRow(
                trailing: IconButton(
                  onPressed: () {},
                  tooltip: 'Edit',
                  icon: const Icon(Icons.edit),
                ),
                child: const Text('Eggs'),
              ),
            ],
          ),
        ),
      );

      expect(
        tester.getTopRight(find.byTooltip('Edit')).dx,
        tester.getTopRight(find.byType(ListRow)).dx,
      );
    });
  });
}
