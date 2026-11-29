import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(AppPageRoute, () {
    final iOS = TargetPlatformVariant.only(TargetPlatform.iOS);

    void setAccessibilityFeatures(
      WidgetTester tester,
      FakeAccessibilityFeatures features,
    ) {
      tester.platformDispatcher.accessibilityFeaturesTestValue = features;
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );
    }

    /// Opens the page and stops partway through its transition.
    Future<void> openPage(WidgetTester tester) async {
      await tester.pumpApp(
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push(
                AppPageRoute<void>(
                  builder: (_) => const Scaffold(body: Text('Settings')),
                ),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
    }

    bool isFading(WidgetTester tester) => tester
        .widgetList<FadeTransition>(
          find.ancestor(
            of: find.text('Settings'),
            matching: find.byType(FadeTransition),
          ),
        )
        .any((fade) => fade.opacity.value < 1);

    Finder slides() => find.ancestor(
      of: find.text('Settings'),
      matching: find.byType(SlideTransition),
    );

    testWidgets("slides the page in with the phone's transition", (
      tester,
    ) async {
      await openPage(tester);

      expect(isFading(tester), isFalse);
      expect(slides(), findsWidgets);
      await tester.pumpAndSettle();
      expect(find.text('Settings'), findsOneWidget);
    }, variant: iOS);

    testWidgets('only fades with Reduce Motion on', (tester) async {
      setAccessibilityFeatures(
        tester,
        const FakeAccessibilityFeatures(reduceMotion: true),
      );
      await openPage(tester);

      expect(isFading(tester), isTrue);
      expect(slides(), findsNothing);
      await tester.pumpAndSettle();
      expect(find.text('Open'), findsNothing);
    }, variant: iOS);

    testWidgets('appears at once when animations are off', (tester) async {
      setAccessibilityFeatures(
        tester,
        const FakeAccessibilityFeatures(disableAnimations: true),
      );
      await openPage(tester);

      expect(isFading(tester), isFalse);
      expect(slides(), findsNothing);
    }, variant: iOS);
  });
}
