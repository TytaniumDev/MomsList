import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/notepad_colors.dart';
import 'package:moms_list/design_system/tokens/app_motion.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';

/// One tab in a [TabBarWithAdd].
@immutable
class const TabItem({
  required final IconData icon,

  /// Shown instead of [icon] while the tab is open.
  required final IconData selectedIcon,
  required final String label,
});

/// The navy bar along the bottom of the app's top pages: a tab on each
/// side for swapping between them, and a round + button in the middle for
/// adding to the open one. Give it to a `PageScaffold` as its `bottomBar`.
///
/// The navy runs on under the phone's home indicator. Tabs grow with the
/// text size. A label too wide for its half of the bar shrinks just enough
/// to fit, since a single word can't wrap.
class TabBarWithAdd extends StatelessWidget {
  const new({
    required this.start,
    required this.end,
    required this.selectedIndex,
    required this.onSelected,
    required this.addTooltip,
    required this.onAdd,
    super.key,
  });

  /// The tab before the + button, index 0.
  final TabItem start;

  /// The tab after the + button, index 1.
  final TabItem end;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  /// What the + button does, such as "New note", shown on a long press and
  /// read by VoiceOver.
  final String addTooltip;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: NotepadColors.of(context).cover,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Row(
            spacing: AppSpacing.row,
            children: [
              Expanded(child: _tab(0, start)),
              _AddButton(tooltip: addTooltip, onPressed: onAdd),
              Expanded(child: _tab(1, end)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tab(int index, TabItem item) => _Tab(
    item: item,
    selected: index == selectedIndex,
    onTap: () => onSelected(index),
  );
}

class _Tab extends StatelessWidget {
  const new({required this.item, required this.selected, required this.onTap});

  final TabItem item;
  final bool selected;
  final VoidCallback onTap;

  static const double _iconSize = 24;

  /// How strongly the open tab is tinted with the text colour.
  static const double _selectedTint = 0.16;

  @override
  Widget build(BuildContext context) {
    final onCover = NotepadColors.of(context).onCover;
    const radius = BorderRadius.all(Radius.circular(AppRadii.sm));
    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: AnimatedContainer(
          duration: AppMotion.durationOf(context, AppMotion.quick),
          curve: AppMotion.enter,
          constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
          padding: const EdgeInsets.all(AppSpacing.xs),
          decoration: BoxDecoration(
            color: onCover.withValues(alpha: selected ? _selectedTint : 0),
            borderRadius: radius,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                selected ? item.selectedIcon : item.icon,
                size: MediaQuery.textScalerOf(context).scale(_iconSize),
                color: onCover,
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  item.label,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: onCover),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const new({required this.tooltip, required this.onPressed});

  final String tooltip;
  final VoidCallback onPressed;

  static const double _iconSize = 32;

  @override
  Widget build(BuildContext context) {
    final notepad = NotepadColors.of(context);
    return IconButton.filled(
      onPressed: onPressed,
      tooltip: tooltip,
      iconSize: MediaQuery.textScalerOf(context).scale(_iconSize),
      style: IconButton.styleFrom(
        backgroundColor: notepad.onCover,
        foregroundColor: notepad.cover,
        minimumSize: const Size.square(AppSpacing.tapTarget),
        shape: const CircleBorder(),
      ),
      icon: const Icon(Icons.add),
    );
  }
}
