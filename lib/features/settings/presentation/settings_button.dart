import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/settings/presentation/settings_page.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Header action that opens the [SettingsPage].
class SettingsButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.settings),
      tooltip: context.l10n.settingsButtonTooltip,
      onPressed: () =>
          Navigator.of(context)
              .push(AppPageRoute<void>(builder: (_) => const SettingsPage())),
    );
  }
}
