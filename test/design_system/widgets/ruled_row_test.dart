import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(RuledRow, () {
    testWidgets('is at least 48 tall and tappable', (tester) async {
      var taps = 0;
      await tester.pumpApp(
        Scaffold(
          body: Column(
            children: [
              RuledRow(onTap: () => taps++, child: const Text('Eggs')),
            ],
          ),
        ),
      );

      expect(tester.getSize(find.byType(RuledRow)).height, 48);
      await tester.tap(find.text('Eggs'));
      expect(taps, 1);
    });

    testWidgets('grows with large text', (tester) async {
      await tester.pumpApp(
        const Scaffold(
          body: Column(children: [RuledRow(child: Text('Eggs'))]),
        ),
        textScale: 3.12,
      );

      expect(tester.getSize(find.byType(RuledRow)).height, greaterThan(48));
    });

    testWidgets('draws a marker stripe and keeps text at the inset', (
      tester,
    ) async {
      await tester.pumpApp(
        Scaffold(
          body: Column(
            children: [
              RuledRow(
                marker: AppColors.legalPad.markers[MarkerColor.green],
                child: const Text('Eggs'),
              ),
            ],
          ),
        ),
      );

      expect(tester.getTopLeft(find.text('Eggs')).dx, AppSpacing.textInset);
    });

    testWidgets('puts a trailing button at the end of the row', (tester) async {
      await tester.pumpApp(
        Scaffold(
          body: Column(
            children: [
              RuledRow(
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
        tester.getTopRight(find.byType(RuledRow)).dx,
      );
    });
  });
}
