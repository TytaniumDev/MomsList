import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moms_list/features/settings/application/app_version.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main() {
  group(AppVersion, () {
    test('compares by version and build', () {
      const version = AppVersion(version: '0.1.0', build: '1');

      expect(version, const AppVersion(version: '0.1.0', build: '1'));
      expect(
        version.hashCode,
        const AppVersion(version: '0.1.0', build: '1').hashCode,
      );
      expect(version, isNot(const AppVersion(version: '0.1.0', build: '2')));
      expect(version, isNot(const AppVersion(version: '0.2.0', build: '1')));
    });
  });

  group('appVersionProvider', () {
    test("reads the installed app's version and build", () async {
      PackageInfo.setMockInitialValues(
        appName: "Mom's List",
        packageName: 'dev.tytanium.momslist',
        version: '0.1.0',
        buildNumber: '7',
        buildSignature: '',
      );
      final container = ProviderContainer.test();

      expect(
        await container.read(appVersionProvider.future),
        const AppVersion(version: '0.1.0', build: '7'),
      );
    });
  });
}
