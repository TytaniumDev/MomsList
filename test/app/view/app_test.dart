import 'package:flutter_test/flutter_test.dart';
import 'package:moms_list/app/app.dart';
import 'package:moms_list/features/home/home.dart';

import '../../helpers/helpers.dart';

void main() {
  group(App, () {
    testWidgets('renders $HomePage', (tester) async {
      await tester.pumpRootApp(const App());

      expect(find.byType(HomePage), findsOneWidget);
    });

    testWidgets('closes the keyboard on a tap outside a text box', (
      tester,
    ) async {
      await tester.pumpRootApp(const App());
      await tester.tap(find.byTooltip('New grocery list'));
      await tester.pumpAndSettle();
      expect(tester.testTextInput.isVisible, isTrue);

      await tester.tap(find.text('Name'));
      await tester.pump();

      expect(tester.testTextInput.isVisible, isFalse);
    });
  });
}
