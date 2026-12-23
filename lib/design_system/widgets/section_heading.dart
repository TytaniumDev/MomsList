import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/app_palette.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';
import 'package:moms_list/design_system/tokens/marker_color.dart';
import 'package:moms_list/design_system/widgets/marker_stripe.dart';

/// The small heading above a group of lines on a list, such as "Dairy &
/// eggs" or "Got it (84)".
///
/// With a [marker], its words are in that colour and the group's stripe
/// starts beside it. Without one, they're in muted ink. It's marked as a
/// heading for VoiceOver.
class SectionHeading extends StatelessWidget {
  const new({required this.label, this.marker, super.key});

  final String label;

  /// The colour of the group, matching its lines' stripes.
  final MarkerColor? marker;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = switch (marker) {
      final marker? => AppPalette.of(context).marker(marker),
      null => null,
    };
    return ColoredBox(
      color: theme.colorScheme.surface,
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.inset,
              AppSpacing.inset,
              AppSpacing.inset,
              0,
            ),
            child: Semantics(
              header: true,
              child: Text(
                label,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: color ?? theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          if (color != null)
            PositionedDirectional(
              // A gap between this stripe and the group above.
              top: AppSpacing.sm,
              bottom: 0,
              start: 0,
              child: MarkerStripe(color: color, roundTop: true),
            ),
        ],
      ),
    );
  }
}
