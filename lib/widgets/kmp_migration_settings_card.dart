import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:sonora/services/kmp_migration_service.dart';
import 'package:sonora/services/native_bridge.dart';
import 'package:sonora/utils/l10n_extension.dart';
import 'package:sonora/widgets/kmp_migration_dialog.dart';

/// Prominent spotlight card at the top of Settings reminding users to switch
/// to Sonora KMP.
class KmpMigrationSettingsCard extends StatefulWidget {
  const KmpMigrationSettingsCard({
    super.key,
    this.isAndroidOverride,
    this.checkInstalled,
    this.openUrl,
    this.openKmp,
    this.uninstallOld,
  });

  final bool? isAndroidOverride;
  final Future<bool> Function()? checkInstalled;
  final Future<bool> Function(String url)? openUrl;
  final Future<bool> Function()? openKmp;
  final Future<bool> Function()? uninstallOld;

  @override
  State<KmpMigrationSettingsCard> createState() =>
      _KmpMigrationSettingsCardState();
}

class _KmpMigrationSettingsCardState extends State<KmpMigrationSettingsCard>
    with WidgetsBindingObserver {
  var _isInstalled = false;

  bool get _isAndroid => widget.isAndroidOverride ?? Platform.isAndroid;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refreshInstalledState();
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
      });
    }
  }

  Future<void> _openInstallDialog() async {
    if (!_isAndroid) {
      await (widget.openUrl ?? NativeBridge.openUrl)(
        KmpMigrationService.repoUrl,
      );
      return;
    }

    await KmpMigrationDialog.show(
      context,
      canSnooze: false,
      initiallyInstalled: _isInstalled,
      isStartupPrompt: false,
      autoStartInstall: true,
    );
    await _refreshInstalledState();
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
      child: Card(
        elevation: 0,
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.45),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: theme.colorScheme.primary.withValues(alpha: 0.45),
            width: 1.2,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _isInstalled
                          ? Icons.check_circle_rounded
                          : Icons.auto_awesome_rounded,
                      color: theme.colorScheme.onPrimary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.kmpMigrationBadge.toUpperCase(),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.6,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.kmpMigrationSettingsTitle,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                _isInstalled
                    ? l10n.kmpMigrationSettingsInstalledSubtitle
                    : l10n.kmpMigrationSettingsSubtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (_isInstalled) ...[
                    FilledButton.icon(
                      onPressed: () async {
                        await (widget.openKmp ?? KmpMigrationService.openKmp)();
                      },
                      icon: const Icon(Icons.open_in_new_rounded, size: 18),
                      label: Text(l10n.kmpMigrationOpenKmp),
                    ),
                    OutlinedButton.icon(
                      onPressed: () async {
                        await (widget.uninstallOld ??
                            KmpMigrationService.uninstallOldSonora)();
                      },
                      icon: const Icon(Icons.delete_outline_rounded, size: 18),
                      label: Text(l10n.kmpMigrationUninstallOld),
                    ),
                  ] else
                    FilledButton.icon(
                      onPressed: _openInstallDialog,
                      icon: Icon(
                        _isAndroid
                            ? Icons.download_rounded
                            : Icons.open_in_new_rounded,
                        size: 18,
                      ),
                      label: Text(
                        _isAndroid
                            ? l10n.kmpMigrationInstallButton
                            : l10n.kmpMigrationGetOnGithub,
                      ),
                    ),
                  TextButton.icon(
                    onPressed: () async {
                      await (widget.openUrl ?? NativeBridge.openUrl)(
                        KmpMigrationService.repoUrl,
                      );
                    },
                    icon: const Icon(Icons.open_in_new_rounded, size: 16),
                    label: Text(l10n.kmpMigrationViewOnGithub),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
