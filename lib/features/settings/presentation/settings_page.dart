import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/account/account.dart';
import 'package:moms_list/features/feedback/feedback.dart';
import 'package:moms_list/features/settings/presentation/app_version_row.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Who's signed in, Sign out and the app's version, opened from the
/// settings button in the header.
class SettingsPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: context.l10n.settingsTitle,
      actions: const [FeedbackButton()],
      body: const SingleChildScrollView(
        child: MarginLine(
          child: Column(
            children: [AccountRow(), SignOutRow(), AppVersionRow()],
          ),
        ),
      ),
    );
  }
}
