import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:sonora/services/kmp_migration_service.dart';
import 'package:sonora/services/native_bridge.dart';
import 'package:sonora/services/update_service.dart';
import 'package:sonora/utils/l10n_extension.dart';

/// How the user closed [KmpMigrationDialog].
enum KmpMigrationDialogResult {
  /// Closed for this session ("Not now", barrier tap, or back button).
  dismissed,

  /// Snoozed for 30 days ("Hide for 30 days").
  snoozed,

  /// Closed manually when opened from Settings.
  closed,
}

/// Dialog promoting the Kotlin Multiplatform successor app (Sonora KMP).
class KmpMigrationDialog extends StatefulWidget {
  const KmpMigrationDialog({
    super.key,
    required this.canSnooze,
    required this.initiallyInstalled,
    this.isStartupPrompt = true,
    this.autoStartInstall = false,
    this.isAndroidOverride,
    this.checkInstalled,
    this.fetchRelease,
    this.downloadApk,
    this.installApk,
    this.openUrl,
    this.openKmp,
    this.uninstallOld,
  });

  /// Whether the "Hide for 30 days" button should be shown (unlocked after 3
  /// dismissals).
  final bool canSnooze;

  /// Whether Sonora KMP (`de.yurtemre.sonorakmp`) was already detected when
  /// opening the dialog.
  final bool initiallyInstalled;

  /// When `true`, displays startup dismissal controls ("Not now" and optionally
  /// "Hide for 30 days"). When `false` (opened from Settings), shows "Close".
  final bool isStartupPrompt;

  /// When `true` on Android and not yet installed, starts fetching &
  /// downloading the latest APK immediately on open.
  final bool autoStartInstall;

  final bool? isAndroidOverride;
  final Future<bool> Function()? checkInstalled;
  final Future<KmpReleaseInfo?> Function()? fetchRelease;
  final Future<String> Function(
    String url, {
    required void Function(int received, int total) onProgress,
  })?
  downloadApk;
  final Future<bool> Function(String filePath)? installApk;
  final Future<bool> Function(String url)? openUrl;
  final Future<bool> Function()? openKmp;
  final Future<bool> Function()? uninstallOld;

  static Future<KmpMigrationDialogResult?> show(
    BuildContext context, {
    required bool canSnooze,
    required bool initiallyInstalled,
    bool isStartupPrompt = true,
    bool autoStartInstall = false,
  }) {
    return showDialog<KmpMigrationDialogResult>(
      context: context,
      builder: (context) => KmpMigrationDialog(
        canSnooze: canSnooze,
        initiallyInstalled: initiallyInstalled,
        isStartupPrompt: isStartupPrompt,
        autoStartInstall: autoStartInstall,
      ),
    );
  }

  @override
  State<KmpMigrationDialog> createState() => _KmpMigrationDialogState();
}

class _KmpMigrationDialogState extends State<KmpMigrationDialog>
    with WidgetsBindingObserver {
  late bool _isInstalled;
  var _isWorking = false;
  var _downloadProgress = 0.0;
  String? _statusText;
  String? _errorMessage;

  bool get _isAndroid => widget.isAndroidOverride ?? Platform.isAndroid;

  @override
  void initState() {
    super.initState();
    _isInstalled = widget.initiallyInstalled;
    WidgetsBinding.instance.addObserver(this);
    if (widget.autoStartInstall && _isAndroid && !_isInstalled) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _startInstallFlow();
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshInstalledState();
    }
  }

  Future<void> _refreshInstalledState() async {
    var installed =
        await (widget.checkInstalled ?? KmpMigrationService.isKmpInstalled)();
    if (!mounted) return;
    if (installed != _isInstalled) {
      setState(() {
        _isInstalled = installed;
        if (installed) {
          _isWorking = false;
          _statusText = null;
          _errorMessage = null;
        }
      });
    }
  }

  Future<void> _openGithub() async {
    await (widget.openUrl ?? NativeBridge.openUrl)(KmpMigrationService.repoUrl);
  }

  Future<void> _startInstallFlow() async {
    if (!_isAndroid) {
      await _openGithub();
      return;
    }

    var l10n = context.l10n;
    setState(() {
      _isWorking = true;
      _downloadProgress = 0.0;
      _statusText = l10n.kmpMigrationFetchingRelease;
      _errorMessage = null;
    });

    try {
      var release =
          await (widget.fetchRelease ??
              KmpMigrationService.fetchLatestRelease)();
      if (!mounted) return;

      var apkUrl = release?.apkDownloadUrl;
      if (apkUrl == null) {
        setState(() {
          _isWorking = false;
          _statusText = null;
          _errorMessage = l10n.kmpMigrationInstallError;
        });
        await (widget.openUrl ?? NativeBridge.openUrl)(
          release?.htmlUrl ?? KmpMigrationService.releasesUrl,
        );
        return;
      }

      var filePath = await (widget.downloadApk ?? UpdateService.downloadApk)(
        apkUrl,
        onProgress: (received, total) {
          if (!mounted) return;
          var progress = total > 0 ? (received / total).clamp(0.0, 1.0) : 0.0;
          setState(() {
            _downloadProgress = progress;
            _statusText = context.l10n.kmpMigrationDownloading(
              (progress * 100).toInt(),
            );
          });
        },
      );

      if (!mounted) return;
      setState(() {
        _statusText = context.l10n.kmpMigrationOpeningInstaller;
      });

      var launched = await (widget.installApk ?? UpdateService.installApk)(
        filePath,
      );

      if (!mounted) return;
      setState(() {
        _isWorking = false;
        _statusText = null;
        if (!launched) {
          _errorMessage = context.l10n.kmpMigrationInstallError;
        }
      });

      if (!launched) {
        await (widget.openUrl ?? NativeBridge.openUrl)(
          release?.htmlUrl ?? KmpMigrationService.releasesUrl,
        );
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isWorking = false;
        _statusText = null;
        _errorMessage = context.l10n.kmpMigrationInstallError;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var l10n = context.l10n;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      titlePadding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
      contentPadding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _isInstalled
                      ? Icons.check_circle_rounded
                      : Icons.auto_awesome_rounded,
                  size: 14,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
                const SizedBox(width: 6),
                Text(
                  l10n.kmpMigrationBadge,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            _isInstalled
                ? l10n.kmpMigrationInstalledTitle
                : l10n.kmpMigrationTitle,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_isInstalled) ...[
              Text(
                l10n.kmpMigrationInstalledBody,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
            ] else ...[
              Text(
                l10n.kmpMigrationSubtitle,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                l10n.kmpMigrationBody,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: theme.colorScheme.outlineVariant.withValues(
                      alpha: 0.5,
                    ),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      size: 18,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.kmpMigrationKeepBothNote,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (_isWorking) ...[
              const SizedBox(height: 16),
              Text(
                _statusText ?? l10n.kmpMigrationFetchingRelease,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: _downloadProgress > 0 ? _downloadProgress : null,
                borderRadius: BorderRadius.circular(4),
              ),
            ],
            if (_errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ],
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: _openGithub,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              icon: const Icon(Icons.open_in_new_rounded, size: 16),
              label: Text(l10n.kmpMigrationViewOnGithub),
            ),
          ],
        ),
      ),
      actionsAlignment: MainAxisAlignment.end,
      actionsOverflowButtonSpacing: 8,
      actions: [
        if (_isWorking)
          TextButton(
            onPressed: () => Navigator.of(context).pop(
              widget.isStartupPrompt
                  ? KmpMigrationDialogResult.dismissed
                  : KmpMigrationDialogResult.closed,
            ),
            child: Text(l10n.cancel),
          )
        else ...[
          if (widget.isStartupPrompt && widget.canSnooze)
            TextButton(
              onPressed: () =>
                  Navigator.of(context).pop(KmpMigrationDialogResult.snoozed),
              child: Text(l10n.kmpMigrationHideFor30Days),
            ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(
              widget.isStartupPrompt
                  ? KmpMigrationDialogResult.dismissed
                  : KmpMigrationDialogResult.closed,
            ),
            child: Text(
              widget.isStartupPrompt ? l10n.kmpMigrationNotNow : l10n.close,
            ),
          ),
          if (_isInstalled) ...[
            OutlinedButton.icon(
              onPressed: () async {
                await (widget.uninstallOld ??
                    KmpMigrationService.uninstallOldSonora)();
              },
              icon: const Icon(Icons.delete_outline_rounded, size: 18),
              label: Text(l10n.kmpMigrationUninstallOld),
            ),
            FilledButton.icon(
              onPressed: () async {
                await (widget.openKmp ?? KmpMigrationService.openKmp)();
              },
              icon: const Icon(Icons.open_in_new_rounded, size: 18),
              label: Text(l10n.kmpMigrationOpenKmp),
            ),
          ] else
            FilledButton.icon(
              onPressed: _startInstallFlow,
              icon: Icon(
                _isAndroid ? Icons.download_rounded : Icons.open_in_new_rounded,
                size: 18,
              ),
              label: Text(
                _isAndroid
                    ? l10n.kmpMigrationInstallButton
                    : l10n.kmpMigrationGetOnGithub,
              ),
            ),
        ],
      ],
    );
  }
}
