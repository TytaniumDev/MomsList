import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/account/account.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Text scaling is intentionally left unclamped so the app always honours
/// the system text size the user has chosen.
class App extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => context.l10n.appTitle,
      debugShowCheckedModeBanner: false,
      // Follows the phone's dark mode setting.
      theme: AppTheme.legalPad(),
      darkTheme: AppTheme.blackPad(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => KeyboardDismisser(child: child!),
      home: const AuthGate(),
    );
  }
}
