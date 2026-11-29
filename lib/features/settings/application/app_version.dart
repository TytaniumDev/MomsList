import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_version.g.dart';

/// Which build of the app this is, from `version` in `pubspec.yaml`, such
/// as 0.1.0 build 1.
@immutable
class const AppVersion({
  required final String version,
  required final String build,
}) {
  @override
  bool operator ==(Object other) =>
      other is AppVersion && other.version == version && other.build == build;

  @override
  int get hashCode => Object.hash(version, build);
}

/// The installed app's version. It never changes while the app runs, so
/// it's read once and kept.
@Riverpod(keepAlive: true)
Future<AppVersion> appVersion(Ref ref) async {
  final info = await PackageInfo.fromPlatform();
  return AppVersion(version: info.version, build: info.buildNumber);
}
