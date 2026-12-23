import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/app_palette.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';

/// The round light blue + button in the middle of `BottomTabs`, for adding to
/// the open tab. Give it to a `PageScaffold` as its `addButton`, which
/// sits it half above the bar.
class AddButton extends StatelessWidget {
  const new({required this.tooltip, required this.onPressed, super.key});

  /// What the button does, such as "New note", shown on a long press and
  /// read by VoiceOver.
  final String tooltip;
  final VoidCallback onPressed;

  /// Its width and height. It has no text and is already big, so it stays
  /// this size and leaves the tabs their room at large text sizes.
  static const double size = 56;

  /// Space to leave under a list, so its last row can scroll clear of the
  /// half of the button above the bar.
  static const double clearance = size / 2 + AppSpacing.row;

  static const double _iconSize = 32;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return SizedBox.square(
      dimension: size,
      child: FloatingActionButton(
        onPressed: onPressed,
        tooltip: tooltip,
        heroTag: null,
        shape: const CircleBorder(),
        backgroundColor: palette.brandLight,
        foregroundColor: palette.brand,
        child: const Icon(Icons.add, size: _iconSize),
      ),
    );
  }
}
