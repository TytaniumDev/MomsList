import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/app_palette.dart';
import 'package:moms_list/design_system/widgets/header_title.dart';

/// A page with the navy header bar (the design system's StoreHeader) on
/// top of [body].
///
/// The header shows [title] at the full text size and grows to fit it when
/// it wraps. [actions] include the app's Send feedback button.
///
/// The strip below the bottom safe area, behind the home indicator, has the
/// header's color, so the page is framed at both ends.
///
/// A page opened on top of another, such as a store's list or Settings,
/// gets a back button before the title. The app's top page has a
/// [bottomBar] of tabs and an [addButton] instead.
class PageScaffold extends StatelessWidget {
  const new({
    required this.title,
    required this.body,
    this.actions = const [],
    this.bottomBar,
    this.onTitleTap,
    this.titleTapHint,
    this.addButton,
    super.key,
  });

  final String title;
  final Widget body;
  final List<Widget> actions;

  /// Usually `BottomTabs`. It covers the bottom safe area itself.
  final Widget? bottomBar;

  /// Runs when the title is tapped, such as to rename a list.
  final VoidCallback? onTitleTap;

  /// What tapping the title does, such as "Rename", read by VoiceOver.
  final String? titleTapHint;

  /// Usually an `AddButton`. It sits in the middle, half above the
  /// [bottomBar].
  final Widget? addButton;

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
        title: HeaderTitle(title, onTap: onTitleTap, tapHint: titleTapHint),
        actions: actions,
      ),
      body: SafeArea(child: body),
      // The top pages have no text box, so this only keeps the + button from
      // riding up on the keyboard of a dialog above it.
      resizeToAvoidBottomInset: addButton == null,
      floatingActionButton: addButton,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar:
          bottomBar ??
          ColoredBox(
            color: AppPalette.of(context).brand,
            // The view padding, so the strip also shows around the keyboard's
            // rounded corners.
            child: SizedBox(
              width: double.infinity,
              height: MediaQuery.viewPaddingOf(context).bottom,
            ),
          ),
    );
  }
}
