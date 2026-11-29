import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/settings/application/app_version.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Settings row with the app's version and build, so Tyler can tell which
/// build Mom has. Shows nothing until the version is read.
class AppVersionRow extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final version = ref.watch(appVersionProvider).value;
    if (version == null) return const SizedBox.shrink();

    final l10n = context.l10n;
    return SettingRow(
      label: l10n.appVersionLabel,
      detail: l10n.appVersionDetail(version.version, version.build),
    );
  }
}
