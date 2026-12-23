import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(PageScaffold, () {
    testWidgets('shows the title, actions and body', (tester) async {
      await tester.pumpApp(
        PageScaffold(
          title: 'Stores',
          actions: [
            IconButton(
              onPressed: () {},
              tooltip: 'Send feedback',
              icon: const Icon(Icons.feedback),
            ),
          ],
          body: const Text('Body'),
        ),
      );

      expect(find.text('Stores'), findsOneWidget);
      expect(find.byTooltip('Send feedback'), findsOneWidget);
      expect(find.text('Body'), findsOneWidget);
    });

    testWidgets('puts the bottom bar under the body', (tester) async {
      await tester.pumpApp(
        const PageScaffold(
          title: 'Stores',
          bottomBar: Text('Tabs'),
          body: SizedBox.expand(key: Key('body')),
        ),
      );

      expect(
        tester.getBottomLeft(find.byKey(const Key('body'))).dy,
        tester.getTopLeft(find.text('Tabs')).dy,
      );
    });

    testWidgets('fills the strip below the safe area with the header color', (
      tester,
    ) async {
      const inset = 34.0;
      tester.view.viewPadding = const FakeViewPadding(bottom: inset * 3);
      tester.view.padding = const FakeViewPadding(bottom: inset * 3);
      await tester.pumpApp(
        const PageScaffold(
          title: 'Costco',
          body: SizedBox.expand(key: Key('body')),
        ),
      );

      final strip = find.byWidgetPredicate(
        (widget) =>
            widget is ColoredBox && widget.color == AppColors.light.brand,
      );
      expect(
        tester.getRect(strip),
        Rect.fromLTRB(
          0,
          iPhoneProSize.height - inset,
          iPhoneProSize.width,
          iPhoneProSize.height,
        ),
      );
      expect(
        tester.getBottomLeft(find.byKey(const Key('body'))).dy,
        iPhoneProSize.height - inset,
      );
    });

    testWidgets('grows the header to fit a long title', (tester) async {
      await tester.pumpApp(
        const PageScaffold(
          title: 'Albertsons on Main Street by the old post office',
          body: SizedBox(),
        ),
        textScale: 3.12,
      );

      expect(tester.getSize(find.byType(AppBar)).height, greaterThan(150));
    });

    testWidgets('leaves room for the back button on a page opened on top', (
      tester,
    ) async {
      const title = 'Albertsons on Main Street by the old post office';
      await tester.pumpApp(
        const PageScaffold(title: title, body: SizedBox()),
        textScale: 2,
      );
      final firstPageHeight = tester.getSize(find.byType(AppBar)).height;

      tester
          .state<NavigatorState>(find.byType(Navigator))
          .push(
            MaterialPageRoute<void>(
              builder: (_) =>
                  const PageScaffold(title: title, body: SizedBox()),
            ),
          );
      await tester.pumpAndSettle();

      expect(find.byType(BackButton), findsOneWidget);
      expect(
        tester.getSize(find.byType(AppBar)).height,
        greaterThan(firstPageHeight),
      );
    });

    for (final MapEntry(key: theme, value: brightness)
        in brightnessesUnderTest.entries) {
      testWidgets('meets accessibility guidelines in the $theme theme', (
        tester,
      ) async {
        await tester.pumpApp(
          const PageScaffold(title: 'Costco', body: Text('Body')),
          brightness: brightness,
        );

        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
