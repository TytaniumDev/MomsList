import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/account/application/auth_user.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Settings row saying who's signed in, with their email under it. Shows
/// nothing while signed out.
class AccountRow extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authUserProvider).value;
    if (user == null) return const SizedBox.shrink();

    final name = user.displayName ?? user.email;
    return SettingRow(
      label: name == null
          ? context.l10n.accountSignedIn
          : context.l10n.accountSignedInAs(name),
      detail: name == user.email ? null : user.email,
    );
  }
}
