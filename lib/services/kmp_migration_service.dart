import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonora/services/native_bridge.dart';

/// Metadata for the latest Sonora KMP GitHub release.
class KmpReleaseInfo {
  const KmpReleaseInfo({
    required this.version,
    required this.htmlUrl,
    this.apkDownloadUrl,
  });

  final String version;
  final String htmlUrl;
  final String? apkDownloadUrl;
}

/// Manages Sonora -> Sonora KMP migration prompt cadence, GitHub release
/// lookup, and Android install/launch/uninstall helpers.
class KmpMigrationService {
  KmpMigrationService._();

  static const repoUrl = 'https://github.com/yurtemre7/SonoraKMP';
  static const releasesUrl = 'https://github.com/yurtemre7/SonoraKMP/releases';
  static const releasesApiUrl =
      'https://api.github.com/repos/yurtemre7/SonoraKMP/releases/latest';
  static const kmpPackageName = 'de.yurtemre.sonorakmp';

  static const maxDirectDismissals = 3;
  static const snoozeDuration = Duration(days: 30);

  static const dismissCountKey = 'kmp_migration_dismiss_count';
  static const snoozeUntilKey = 'kmp_migration_snooze_until_ms';

  static final _client = http.Client();

  /// Returns `true` when the startup migration dialog should be shown.
  ///
  /// The dialog appears on every launch until the user snoozes it (available
  /// after [maxDirectDismissals] dismissals), then reappears once
  /// [snoozeDuration] has elapsed.
  static Future<bool> shouldShowStartupDialog({
    DateTime? now,
    SharedPreferencesAsync? prefs,
  }) async {
    var storage = prefs ?? SharedPreferencesAsync();
    var snoozeUntilMs = await storage.getInt(snoozeUntilKey) ?? 0;
    var currentMs = (now ?? DateTime.now()).millisecondsSinceEpoch;
    return currentMs >= snoozeUntilMs;
  }

  /// Returns the number of times the user has dismissed the migration dialog.
  static Future<int> getDismissCount({SharedPreferencesAsync? prefs}) async {
    var storage = prefs ?? SharedPreferencesAsync();
    return await storage.getInt(dismissCountKey) ?? 0;
  }

  /// Returns `true` once the user has dismissed the dialog at least
  /// [maxDirectDismissals] times, unlocking the 30-day snooze option.
  static Future<bool> canSnoozeFor30Days({
    SharedPreferencesAsync? prefs,
  }) async {
    var count = await getDismissCount(prefs: prefs);
    return count >= maxDirectDismissals;
  }

  /// Records a single session dismissal of the migration dialog.
  static Future<int> recordDismiss({SharedPreferencesAsync? prefs}) async {
    var storage = prefs ?? SharedPreferencesAsync();
    var next = (await storage.getInt(dismissCountKey) ?? 0) + 1;
    await storage.setInt(dismissCountKey, next);
    return next;
  }

  /// Snoozes the startup migration dialog for [snoozeDuration] (30 days).
  static Future<void> snoozeFor30Days({
    DateTime? now,
    SharedPreferencesAsync? prefs,
  }) async {
    var storage = prefs ?? SharedPreferencesAsync();
    var until = (now ?? DateTime.now()).add(snoozeDuration);
    await storage.setInt(snoozeUntilKey, until.millisecondsSinceEpoch);
  }

  /// Fetches the latest Sonora KMP release from GitHub and extracts the
  /// universal `.apk` download URL (ignoring `.aab` and `.apk.sha256` assets).
  static Future<KmpReleaseInfo?> fetchLatestRelease({
    @visibleForTesting Uri? apiUrl,
  }) async {
    try {
      var response = await _client.get(
        apiUrl ?? Uri.parse(releasesApiUrl),
        headers: {'Accept': 'application/vnd.github.v3+json'},
      );
      if (response.statusCode != 200) return null;

      var data = jsonDecode(response.body);
      if (data is! Map<String, dynamic>) return null;

      var tagName = data['tag_name'] as String?;
      var htmlUrl = data['html_url'] as String? ?? releasesUrl;
      if (tagName == null || tagName.isEmpty) return null;

      var assets = data['assets'] as List<dynamic>? ?? const [];
      String? apkUrl;
      for (var asset in assets) {
        if (asset is! Map<String, dynamic>) continue;
        var name = (asset['name'] as String? ?? '').toLowerCase();
        var url = asset['browser_download_url'] as String?;
        if (url != null && name.endsWith('.apk')) {
          apkUrl = url;
          break;
        }
      }

      return KmpReleaseInfo(
        version: tagName,
        htmlUrl: htmlUrl,
        apkDownloadUrl: apkUrl,
      );
    } catch (_) {
      return null;
    }
  }

  /// Returns `true` if Sonora KMP (`de.yurtemre.sonorakmp`) is installed.
  static Future<bool> isKmpInstalled() async {
    if (!Platform.isAndroid) return false;
    return NativeBridge.isPackageInstalled(kmpPackageName);
  }

  /// Launches Sonora KMP if installed.
  static Future<bool> openKmp() async {
    if (!Platform.isAndroid) return false;
    return NativeBridge.launchApp(kmpPackageName);
  }

  /// Triggers Android's uninstall confirmation dialog for this legacy app.
  static Future<bool> uninstallOldSonora() async {
    if (!Platform.isAndroid) return false;
    return NativeBridge.uninstallSelf();
  }
}
