import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/app_palette.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';
import 'package:moms_list/design_system/widgets/field_decoration.dart';

/// The white text box at the top of a list for typing a new item or
/// store. It carries on the header's navy, so it reads as part of it.
///
/// Pressing return calls [onSubmitted], and the + at the start of the box
/// calls [onAdd].
class EntryRow extends StatelessWidget {
  const new({
    required this.controller,
    required this.hintText,
    required this.addTooltip,
    required this.onSubmitted,
    required this.onAdd,
    this.focusNode,
    super.key,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final String hintText;

  /// What the + does, such as "Add item", read by VoiceOver.
  final String addTooltip;
  final ValueChanged<String> onSubmitted;
  final ValueChanged<String> onAdd;

  static const double _iconSize = 20;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final style = Theme.of(context).textTheme.bodyLarge
        ?.copyWith(color: palette.brand);
    return Container(
      color: palette.brand,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.inset,
        AppSpacing.xs,
        AppSpacing.inset,
        AppSpacing.row,
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        onSubmitted: onSubmitted,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: TextInputAction.done,
        cursorColor: palette.brand,
        style: style,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: style?.copyWith(color: palette.brandHint),
          isDense: true,
          filled: true,
          fillColor: palette.onBrand,
          // A pill at Mom's text size, and still rounded when it grows.
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(AppSpacing.tapTarget / 2),
            ),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsetsDirectional.only(
            top: fieldVerticalPadding(context),
            bottom: fieldVerticalPadding(context),
            end: AppSpacing.inset,
          ),
          prefixIcon: IconButton(
            onPressed: () => onAdd(controller.text),
            tooltip: addTooltip,
            iconSize: MediaQuery.textScalerOf(context).scale(_iconSize),
            color: palette.brand,
            icon: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }
}
