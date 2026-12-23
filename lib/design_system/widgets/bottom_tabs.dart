import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/app_palette.dart';
import 'package:moms_list/design_system/tokens/app_motion.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';
import 'package:moms_list/design_system/widgets/add_button.dart';

/// One tab in a [BottomTabs].
@immutable
class const TabItem({
  required final IconData icon,

  /// Shown instead of [icon] while the tab is open.
  required final IconData selectedIcon,
  required final String label,
});

/// The navy bar along the bottom of the app's top pages: a tab on each
/// side for swapping between them, with a gap in the middle for an
/// [AddButton]. Give both to a `PageScaffold`, as its `bottomBar` and
/// `addButton`.
///
/// The navy runs on under the phone's home indicator. Tabs grow with the
/// text size. A label too wide for its half of the bar shrinks just enough
/// to fit, since a single word can't wrap.
class BottomTabs extends StatelessWidget {
  const new({
    required this.start,
    required this.end,
    required this.selectedIndex,
    required this.onSelected,
    super.key,
  });

  /// The tab before the + button, index 0.
  final TabItem start;

  /// The tab after the + button, index 1.
  final TabItem end;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppPalette.of(context).brand,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Row(
            spacing: AppSpacing.row,
            children: [
              Expanded(child: _tab(0, start)),
              const SizedBox(width: AddButton.size),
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

  static const double _iconSize = 20;

  /// How strongly the open tab is tinted with the text colour.
  static const double _selectedTint = 0.16;

  @override
  Widget build(BuildContext context) {
    final onBrand = AppPalette.of(context).onBrand;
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
            color: onBrand.withValues(alpha: selected ? _selectedTint : 0),
            borderRadius: radius,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                selected ? item.selectedIcon : item.icon,
                size: MediaQuery.textScalerOf(context).scale(_iconSize),
                color: onBrand,
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  item.label,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: onBrand),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
