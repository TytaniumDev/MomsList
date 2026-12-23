import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/widgets/header_title.dart';

/// A page with the navy header bar (the design system's StoreHeader) on
/// top of [body].
///
/// The header shows [title] at the full text size and grows to fit it when
/// it wraps. [actions] include the app's Send feedback button.
///
/// A page opened on top of another, such as a store's list or Settings,
/// gets a back button before the title. The app's top page has a
/// [bottomBar] of tabs instead.
class PageScaffold extends StatelessWidget {
  const new({
    required this.title,
    required this.body,
    this.actions = const [],
    this.bottomBar,
    super.key,
  });

  final String title;
  final Widget body;
  final List<Widget> actions;

  /// Usually a `TabBarWithAdd`. It covers the bottom safe area itself.
  final Widget? bottomBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: HeaderTitle.toolbarHeight(
          context,
          title,
          actionCount: actions.length,
          // The back button AppBar adds on a page opened on top of another.
          hasLeading: ModalRoute.of(context)?.impliesAppBarDismissal ?? false,
        ),
        title: HeaderTitle(title),
        actions: actions,
      ),
      body: SafeArea(child: body),
      bottomNavigationBar: bottomBar,
    );
  }
}
