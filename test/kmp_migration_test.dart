import 'dart:convert';
import 'dart:io';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' hide GlobalMaterialLocalizations;
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:sonora/l10n/app_localizations.dart';
import 'package:sonora/services/kmp_migration_service.dart';
import 'package:sonora/widgets/kmp_migration_dialog.dart';
import 'package:sonora/widgets/kmp_migration_settings_card.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: child),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('KmpMigrationService cadence', () {
    test(
      'shows every launch for first 3 dismissals, then unlocks 30-day snooze',
      () async {
        var day0 = DateTime.utc(2026, 12, 31, 12);

        // Launch 1..3: dialog shows, snooze is NOT yet unlocked.
        for (var i = 0; i < 3; i++) {
          expect(
            await KmpMigrationService.shouldShowStartupDialog(now: day0),
            isTrue,
          );
          expect(await KmpMigrationService.canSnoozeFor30Days(), isFalse);
          await KmpMigrationService.recordDismiss();
        }

        // Launch 4: dialog still shows, and 30-day snooze is now unlocked.
        expect(
          await KmpMigrationService.shouldShowStartupDialog(now: day0),
          isTrue,
        );
        expect(await KmpMigrationService.canSnoozeFor30Days(), isTrue);

        // Snooze for 30 days.
        await KmpMigrationService.snoozeFor30Days(now: day0);

        // Day 29: still snoozed.
        expect(
          await KmpMigrationService.shouldShowStartupDialog(
            now: day0.add(const Duration(days: 29, hours: 23)),
          ),
          isFalse,
        );

        // Day 30: reappears and still has the 30-day snooze option.
        var day30 = day0.add(const Duration(days: 30));
        expect(
          await KmpMigrationService.shouldShowStartupDialog(now: day30),
          isTrue,
        );
        expect(await KmpMigrationService.canSnoozeFor30Days(), isTrue);

        // Snooze again for another 30 days.
        await KmpMigrationService.snoozeFor30Days(now: day30);
        expect(
          await KmpMigrationService.shouldShowStartupDialog(
            now: day30.add(const Duration(days: 15)),
          ),
          isFalse,
        );
        expect(
          await KmpMigrationService.shouldShowStartupDialog(
            now: day30.add(const Duration(days: 30)),
          ),
          isTrue,
        );
      },
    );
  });

  group('KmpMigrationService.fetchLatestRelease', () {
    late HttpServer server;
    var statusCode = 200;
    Map<String, dynamic> payload = {};

    setUpAll(() async {
      HttpOverrides.global = null;
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen((request) async {
        var res = request.response;
        res.statusCode = statusCode;
        res.headers.contentType = ContentType.json;
        res.write(jsonEncode(payload));
        await res.close();
      });
    });

    tearDownAll(() async {
      await server.close(force: true);
    });

    Uri releaseUri() => Uri.parse('http://127.0.0.1:${server.port}/latest');

    test(
      'picks the universal .apk asset and ignores .aab and .sha256',
      () async {
        statusCode = 200;
        payload = {
          'tag_name': 'v1.32.2',
          'html_url':
              'https://github.com/yurtemre7/SonoraKMP/releases/tag/v1.32.2',
          'assets': [
            {
              'name': 'sonora-1.32.2.aab',
              'browser_download_url': 'https://example.test/sonora-1.32.2.aab',
            },
            {
              'name': 'sonora-1.32.2.apk.sha256',
              'browser_download_url':
                  'https://example.test/sonora-1.32.2.apk.sha256',
            },
            {
              'name': 'sonora-1.32.2.apk',
              'browser_download_url': 'https://example.test/sonora-1.32.2.apk',
            },
          ],
        };

        var release = await KmpMigrationService.fetchLatestRelease(
          apiUrl: releaseUri(),
        );
        expect(release, isNotNull);
        expect(release!.version, 'v1.32.2');
        expect(
          release.apkDownloadUrl,
          'https://example.test/sonora-1.32.2.apk',
        );
      },
    );

    test('returns null on rate limit or server error', () async {
      statusCode = 403;
      payload = {'message': 'API rate limit exceeded'};

      var release = await KmpMigrationService.fetchLatestRelease(
        apiUrl: releaseUri(),
      );
      expect(release, isNull);
    });
  });

  group('KmpMigrationDialog widget', () {
    testWidgets('hides 30-day snooze button when canSnooze is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const KmpMigrationDialog(
            canSnooze: false,
            initiallyInstalled: false,
            isAndroidOverride: true,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Meet Sonora KMP'), findsOneWidget);
      expect(find.text('Install Sonora KMP'), findsOneWidget);
      expect(find.text('Not now'), findsOneWidget);
      expect(find.text('Hide for 30 days'), findsNothing);
      expect(find.text('View on GitHub'), findsOneWidget);
    });

    testWidgets('shows 30-day snooze button when canSnooze is true', (
      tester,
    ) async {
      KmpMigrationDialogResult? result;

      await tester.pumpWidget(
        _wrap(
          Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                result = await showDialog<KmpMigrationDialogResult>(
                  context: context,
                  builder: (_) => const KmpMigrationDialog(
                    canSnooze: true,
                    initiallyInstalled: false,
                    isAndroidOverride: true,
                  ),
                );
              },
              child: const Text('Open'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.text('Hide for 30 days'), findsOneWidget);
      await tester.tap(find.text('Hide for 30 days'));
      await tester.pumpAndSettle();

      expect(result, KmpMigrationDialogResult.snoozed);
    });

    testWidgets('downloads and installs APK on Android when tapped', (
      tester,
    ) async {
      String? downloadedUrl;
      String? installedPath;

      await tester.pumpWidget(
        _wrap(
          KmpMigrationDialog(
            canSnooze: false,
            initiallyInstalled: false,
            isAndroidOverride: true,
            fetchRelease: () async => const KmpReleaseInfo(
              version: 'v1.32.2',
              htmlUrl: 'https://github.com/yurtemre7/SonoraKMP/releases',
              apkDownloadUrl: 'https://example.test/sonora-1.32.2.apk',
            ),
            downloadApk: (url, {required onProgress}) async {
              downloadedUrl = url;
              onProgress(50, 100);
              onProgress(100, 100);
              return '/tmp/sonora_update.apk';
            },
            installApk: (path) async {
              installedPath = path;
              return true;
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Install Sonora KMP'));
      await tester.pumpAndSettle();

      expect(downloadedUrl, 'https://example.test/sonora-1.32.2.apk');
      expect(installedPath, '/tmp/sonora_update.apk');
    });

    testWidgets(
      'shows Open Sonora KMP and Uninstall old Sonora when installed',
      (tester) async {
        var openedKmp = false;
        var uninstalledOld = false;

        await tester.pumpWidget(
          _wrap(
            KmpMigrationDialog(
              canSnooze: false,
              initiallyInstalled: true,
              isAndroidOverride: true,
              openKmp: () async {
                openedKmp = true;
                return true;
              },
              uninstallOld: () async {
                uninstalledOld = true;
                return true;
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Sonora KMP is installed!'), findsOneWidget);
        expect(find.text('Open Sonora KMP'), findsOneWidget);
        expect(find.text('Uninstall old Sonora'), findsOneWidget);

        await tester.tap(find.text('Open Sonora KMP'));
        await tester.pump();
        expect(openedKmp, isTrue);

        await tester.tap(find.text('Uninstall old Sonora'));
        await tester.pump();
        expect(uninstalledOld, isTrue);
      },
    );
  });

  group('KmpMigrationSettingsCard widget', () {
    testWidgets('renders install state and GitHub link when not installed', (
      tester,
    ) async {
      String? openedUrl;

      await tester.pumpWidget(
        _wrap(
          KmpMigrationSettingsCard(
            isAndroidOverride: true,
            checkInstalled: () async => false,
            openUrl: (url) async {
              openedUrl = url;
              return true;
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Switch to Sonora KMP'), findsOneWidget);
      expect(find.text('Install Sonora KMP'), findsOneWidget);
      expect(find.text('View on GitHub'), findsOneWidget);

      await tester.tap(find.text('View on GitHub'));
      await tester.pump();
      expect(openedUrl, KmpMigrationService.repoUrl);
    });

    testWidgets('renders Open and Uninstall buttons when installed', (
      tester,
    ) async {
      var opened = false;
      var uninstalled = false;

      await tester.pumpWidget(
        _wrap(
          KmpMigrationSettingsCard(
            isAndroidOverride: true,
            checkInstalled: () async => true,
            openKmp: () async {
              opened = true;
              return true;
            },
            uninstallOld: () async {
              uninstalled = true;
              return true;
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Open Sonora KMP'), findsOneWidget);
      expect(find.text('Uninstall old Sonora'), findsOneWidget);

      await tester.tap(find.text('Open Sonora KMP'));
      await tester.pump();
      expect(opened, isTrue);

      await tester.tap(find.text('Uninstall old Sonora'));
      await tester.pump();
      expect(uninstalled, isTrue);
    });
  });
}
