import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sonora/services/native_bridge.dart';
import 'package:sonora/widgets/dev_badge.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('NativeBridge Tests', () {
    test('getPackageInfo returns mock data when channel responds', () async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('de.yurtemre.sonora/volume'),
            (MethodCall methodCall) async {
              if (methodCall.method == 'getPackageInfo') {
                return <String, dynamic>{
                  'appName': 'Sonora',
                  'packageName': 'de.yurtemre.sonora',
                  'version': '1.18.4',
                  'buildNumber': '10',
                };
              }
              return null;
            },
          );

      var info = await NativeBridge.getPackageInfo();
      expect(info.appName, equals('Sonora'));
      expect(info.packageName, equals('de.yurtemre.sonora'));
      expect(info.version, equals('1.18.4'));
      expect(info.buildNumber, equals('10'));
    });

    test('openUrl sends url over MethodChannel', () async {
      String? invokedUrl;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('de.yurtemre.sonora/volume'),
            (MethodCall methodCall) async {
              if (methodCall.method == 'openUrl') {
                invokedUrl = methodCall.arguments['url'] as String?;
                return true;
              }
              return null;
            },
          );

      // ignore: avoid_redundant_argument_values
      var opened = await NativeBridge.openUrl(
        'https://github.com/yurtemre7/sonora',
      );
      expect(opened, isTrue);
      expect(invokedUrl, equals('https://github.com/yurtemre7/sonora'));

      var emptyResult = await NativeBridge.openUrl('');
      expect(emptyResult, isFalse);
    });

    test(
      'shareFiles invokes shareFiles method on channel with list of paths',
      () async {
        List<dynamic>? sharedPaths;
        String? sharedText;

        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(
              const MethodChannel('de.yurtemre.sonora/volume'),
              (MethodCall methodCall) async {
                if (methodCall.method == 'shareFiles') {
                  sharedPaths =
                      methodCall.arguments['filePaths'] as List<dynamic>?;
                  sharedText = methodCall.arguments['text'] as String?;
                  return true;
                }
                return null;
              },
            );

        var success = await NativeBridge.shareFiles([
          '/path/song1.mp3',
          '/path/song2.flac',
        ], text: 'Listen to these songs');

        expect(success, isTrue);
        expect(sharedPaths, equals(['/path/song1.mp3', '/path/song2.flac']));
        expect(sharedText, equals('Listen to these songs'));

        var emptySuccess = await NativeBridge.shareFiles([]);
        expect(emptySuccess, isFalse);
      },
    );

    test('AppPackageInfo.isDevBuild checks flags and package name', () {
      const devInfo = AppPackageInfo(
        appName: 'Sonora Dev',
        packageName: 'de.yurtemre.sonora.dev',
        version: '1.20.0-dev',
        buildNumber: '1',
      );
      expect(devInfo.isDevBuild, isTrue);
      expect(devInfo.packageName.endsWith('.dev'), isTrue);
    });

    testWidgets('DevBadge renders DEV label', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: DevBadge())),
      );
      expect(find.text('DEV'), findsOneWidget);
    });

    test(
      'isPackageInstalled, launchApp, and uninstallSelf invoke volume channel',
      () async {
        var calls = <(String, Object?)>[];
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(
              const MethodChannel('de.yurtemre.sonora/volume'),
              (MethodCall methodCall) async {
                calls.add((methodCall.method, methodCall.arguments));
                return true;
              },
            );

        expect(
          await NativeBridge.isPackageInstalled('de.yurtemre.sonorakmp'),
          isTrue,
        );
        expect(await NativeBridge.isPackageInstalled(''), isFalse);
        expect(await NativeBridge.launchApp('de.yurtemre.sonorakmp'), isTrue);
        expect(await NativeBridge.launchApp(''), isFalse);
        expect(await NativeBridge.uninstallSelf(), isTrue);

        expect(calls.map((c) => c.$1).toList(), [
          'isPackageInstalled',
          'launchApp',
          'uninstallSelf',
        ]);
      },
    );
  });
}
