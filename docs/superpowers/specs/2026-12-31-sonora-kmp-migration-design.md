# Sonora KMP Migration Promotion Design

**Date:** 2026-12-31
**Scope:** Small change

## Intent & Why

Active development has moved from the Flutter-based Sonora (`de.yurtemre.sonora`) to its Kotlin Multiplatform successor **Sonora KMP** (`de.yurtemre.sonorakmp`, `https://github.com/yurtemre7/SonoraKMP`). This update proactively guides existing users to switch with reassuring messaging (their music and core features stay the same; the UI is refreshed and more intuitive, with new features and ongoing development) and removes friction from installing the new app and removing the old one.

## Goals, Non-Goals & Anti-Goals

- **Goals:**
  - Show a welcoming migration dialog on app open with a clear 3-dismissal → 30-day snooze cadence.
  - Display a prominent, permanent migration spotlight card at the top of Settings.
  - Let Android users download and install Sonora KMP's latest GitHub Release APK directly inside Sonora, detect when `de.yurtemre.sonorakmp` is installed, and offer one-tap **"Open Sonora KMP"** and **"Uninstall old Sonora"** actions.
  - Provide a direct link to `https://github.com/yurtemre7/SonoraKMP` in both the dialog and Settings card.
- **Non-Goals:**
  - Automatic data/backup transfer between apps (users' music files remain untouched on device storage).
  - Removing or breaking the existing Sonora update checker (only suppress its automatic startup popup on launches where the migration dialog is shown).
- **Anti-Goals:**
  - Hard-blocking the user from using Sonora or trapping them in a non-dismissible dialog.
  - Double-popping both the migration dialog and the legacy Sonora update dialog on the same launch.
  - Confusing users with two identical launcher icons without explaining how to remove the old app.

## Constraints

- Sonora KMP uses package ID `de.yurtemre.sonorakmp` and publishes a single universal APK (`sonora-<version>.apk`) alongside `.aab` and `.apk.sha256` on `https://api.github.com/repos/yurtemre7/SonoraKMP/releases/latest`.
- Android 11+ requires `<package android:name="de.yurtemre.sonorakmp" />` in `<queries>` to check installation state and launch the app.
- Android 9+ requires `<uses-permission android:name="android.permission.REQUEST_DELETE_PACKAGES" />` to trigger `Intent.ACTION_DELETE` for `package:de.yurtemre.sonora`.
- Non-Android platforms (iOS/Windows) cannot install APKs and fall back to opening `https://github.com/yurtemre7/SonoraKMP` in the browser.
- All user-facing strings must be added to both `lib/l10n/app_en.arb` and `lib/l10n/app_ja.arb` and generated via `fvm flutter gen-l10n`.

## Approaches

- **Approach A (Selected): Seamless in-app APK installer + install detection + one-tap uninstall.** Reuses `UpdateService.downloadApk` / `installApk` for Sonora KMP's GitHub Release APK, detects `de.yurtemre.sonorakmp` via `PackageManager`, and transitions the UI to "Open Sonora KMP" + "Uninstall old Sonora" once installed. Chosen because it directly solves the identical-icon confusion and makes switching effortless.
- **Approach B (Rejected): In-app APK installer + manual uninstall instructions.** Avoids ~40 lines of native Android code and `REQUEST_DELETE_PACKAGES`, but forces users to guess which identical icon to delete manually.

## Behavior & Components

1. **Native Android helpers ([MainActivity.kt](file:///Users/yurtemre/Code/antigravity/kind-salk/android/app/src/main/kotlin/de/yurtemre/sonora/MainActivity.kt), [AndroidManifest.xml](file:///Users/yurtemre/Code/antigravity/kind-salk/android/app/src/main/AndroidManifest.xml), [native_bridge.dart](file:///Users/yurtemre/Code/antigravity/kind-salk/lib/services/native_bridge.dart)):**
   - `isPackageInstalled(packageName)`: checks `packageManager.getPackageInfo`.
   - `launchApp(packageName)`: starts `packageManager.getLaunchIntentForPackage`.
   - `uninstallSelf()`: launches `Intent(Intent.ACTION_DELETE, Uri.parse("package:$packageName"))`.
   - Manifest adds `<uses-permission android:name="android.permission.REQUEST_DELETE_PACKAGES" />` and `<package android:name="de.yurtemre.sonorakmp" />` under `<queries>`.

2. **Migration service (`lib/services/kmp_migration_service.dart`):**
   - Constants: `repoUrl = 'https://github.com/yurtemre7/SonoraKMP'`, `releasesApiUrl`, `kmpPackageName = 'de.yurtemre.sonorakmp'`, `maxDirectDismissals = 3`, `snoozeDuration = Duration(days: 30)`.
   - Persistence in `SharedPreferencesAsync`: `kmp_migration_dismiss_count` (int) and `kmp_migration_snooze_until_ms` (int).
   - State logic:
     - `shouldShowStartupDialog()`: returns `true` when `now >= snoozeUntilMs`.
     - `canSnoozeFor30Days()`: returns `true` when `dismissCount >= 3` (so launches 1–3 only allow a session dismissal; launch 4+ and every reappearance after a 30-day snooze unlock **"Hide for 30 days"**).
     - `recordDismiss()`: increments `dismissCount`.
     - `snoozeFor30Days()`: sets `snoozeUntilMs = now + 30 days`.
   - `fetchLatestApk()`: queries `yurtemre7/SonoraKMP/releases/latest`, selects the `.apk` asset (ignoring `.aab` / `.apk.sha256`), and returns version + download URL (with graceful fallback to `repoUrl` on error/rate-limit).

3. **Migration dialog (`lib/widgets/kmp_migration_dialog.dart`):**
   - Welcoming, reassuring copy: Sonora KMP is the new Kotlin Multiplatform successor; your music and core functionality stay the same; refreshed, more intuitive UI with new features; active development has moved there.
   - **Before install (Android):** Primary **"Install Sonora KMP"** button (fetches latest release, downloads with inline progress bar, opens Android package installer; falls back to browser on error), secondary **"GitHub"** link to `https://github.com/yurtemre7/SonoraKMP`, plus dismissal actions (**"Not now"** on first 3 shows; **"Hide for 30 days"** unlocked after 3rd dismissal).
   - **After install detected (re-checked via `WidgetsBindingObserver` on app resume):** Switches to a confirmation state noting both apps currently share the same icon, with **"Open Sonora KMP"** and **"Uninstall old Sonora"** buttons.
   - **Non-Android:** Primary button opens `https://github.com/yurtemre7/SonoraKMP`.

4. **Startup integration ([home_screen.dart](file:///Users/yurtemre/Code/antigravity/kind-salk/lib/screens/home_screen.dart)):**
   - On `HomeScreen` init (post-frame, after onboarding is complete), check `KmpMigrationService.shouldShowStartupDialog()`. If true, show `KmpMigrationDialog` and skip `_checkUpdateAutomatically()` for that launch.

5. **Settings spotlight ([settings_screen.dart](file:///Users/yurtemre/Code/antigravity/kind-salk/lib/screens/settings_screen.dart)):**
   - Prominent Material 3 expressive highlighted card at the very top of `SettingsScreen` (above Library Sync), always visible regardless of dialog snooze state.
   - Shows the successor message, GitHub link, and either **"Install Sonora KMP"** (opens the migration dialog / starts install) or **"Open Sonora KMP"** + **"Uninstall old Sonora"** when already installed.

## Left to the Builder

- Exact visual polish, spacing, icons, and Material 3 color tokens matching existing cards/dialogs in Sonora.
- Unit tests for `KmpMigrationService` cadence (3 dismissals → 30-day snooze → reappear after 30 days → snooze again) and GitHub release asset filtering.
- `CHANGELOG.md` entry.
