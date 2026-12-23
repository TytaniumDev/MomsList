import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart' as sdk;
import 'package:moms_list/l10n/gen/app_localizations.dart';

export 'package:moms_list/l10n/gen/app_localizations.dart';

/// Localizations for the app's own text and for every widget it shows.
///
/// The generated delegates only cover widgets from `material_ui`. Sentry's
/// feedback form is still built with the Material library inside the Flutter
/// SDK, which has localizations of its own and fails without them. Remove the
/// `sdk` delegates once Sentry's form uses `material_ui`.
const List<LocalizationsDelegate<dynamic>> appLocalizationsDelegates = [
  ...AppLocalizations.localizationsDelegates,
  // Needed by the SDK widgets in Sentry's form.
  // ignore: deprecated_member_use
  sdk.GlobalMaterialLocalizations.delegate,
  // Needed by the SDK widgets in Sentry's form.
  // ignore: deprecated_member_use
  sdk.GlobalCupertinoLocalizations.delegate,
];

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
