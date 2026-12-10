import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:valuex_mobile/core/constants/app_constants.dart';

/// The Android flavors and the per-environment config files must agree (US-136, AC4 and AC7).
void main() {
  const expectedIds = {
    'dev': 'com.justqlic.app.dev',
    'staging': 'com.justqlic.app.staging',
    'prod': 'com.justqlic.app',
  };

  late String gradle;

  setUpAll(() {
    gradle = File('android/app/build.gradle.kts').readAsStringSync();
  });

  Map<String, dynamic> config(String env) =>
      jsonDecode(File('config/$env.json').readAsStringSync()) as Map<String, dynamic>;

  String flavorBlock(String flavor) {
    final start = gradle.indexOf('create("$flavor") {');
    expect(start, isNot(-1), reason: 'flavor $flavor is not defined');
    final match = RegExp(r'\{([^}]*)\}').firstMatch(gradle.substring(start));
    expect(match, isNotNull, reason: 'flavor $flavor is not defined');
    return match!.group(1)!;
  }

  group('Android flavors', () {
    for (final entry in expectedIds.entries) {
      test('${entry.key} has the application id ${entry.value}', () {
        expect(
          flavorBlock(entry.key),
          contains('applicationId = "${entry.value}"'),
        );
      });
    }

    test(
      'the three application ids differ so the apps install side by side',
      () {
        expect(expectedIds.values.toSet().length, 3);
      },
    );

    test('the old application id is gone', () {
      expect(
        gradle,
        isNot(contains('applicationId = "com.valuex.valuex_mobile"')),
      );
      // The code package (namespace) stays; only the application id changes per flavor.
      expect(gradle, contains('namespace = "com.valuex.valuex_mobile"'));
    });

    test('every flavor has its own label', () {
      expect(flavorBlock('dev'), contains('"JustQlic Dev"'));
      expect(flavorBlock('staging'), contains('"JustQlic Staging"'));
      expect(flavorBlock('prod'), contains('"JustQlic"'));
    });

    test('generated label resources are enabled, or the Gradle build fails', () {
      expect(gradle, contains('resValues = true'));
    });

    test('the manifest takes the label from the flavor', () {
      final manifest = File('android/app/src/main/AndroidManifest.xml').readAsStringSync();
      expect(manifest, contains('android:label="@string/app_name"'));
    });

    test('release builds are not signed with the debug key', () {
      expect(gradle, isNot(contains('signingConfigs.getByName("debug")')));
      expect(gradle, contains('signingConfigs.getByName("release")'));
    });

    test('no default flavor is set, because iOS has no flavor schemes', () {
      expect(
        File('pubspec.yaml').readAsStringSync(),
        isNot(contains('default-flavor')),
      );
    });
  });

  group('environment configs', () {
    for (final entry in expectedIds.entries) {
      test(
        '${entry.key}.json names its own environment and application id',
        () {
          final json = config(entry.key);
          expect(json['ENV'], entry.key);
          expect(json['ANDROID_PACKAGE'], entry.value);
        },
      );

      test('${entry.key}.json points at an https API host', () {
        final url = Uri.parse(config(entry.key)['API_BASE_URL'] as String);
        expect(url.scheme, 'https');
        expect(url.host, isNot(endsWith('.invalid')));
      });
    }

    test('each environment uses its own API host', () {
      final hosts =
          expectedIds.keys.map((e) => Uri.parse(config(e)['API_BASE_URL'] as String).host).toSet();
      expect(hosts.length, 3);
    });

    test('local development files use the dev application id', () {
      for (final name in ['dev_android', 'dev_device']) {
        final json = jsonDecode(
          File('config/$name.json').readAsStringSync(),
        ) as Map<String, dynamic>;
        expect(json['ANDROID_PACKAGE'], expectedIds['dev']);
      }
    });
  });

  test(
    'without a config file the Android package defaults to the production id',
    () {
      expect(AppConstants.androidPackage, expectedIds['prod']);
    },
  );
}
