# Changelog

> [!WARNING]
> **Deprecated — Not in Active Development:** This Flutter version of Sonora is no longer in active development. Please switch to its Kotlin Multiplatform successor, **[Sonora KMP](https://github.com/yurtemre7/SonoraKMP)**, for ongoing updates and new features.

All notable changes to the Sonora music player project are documented in this file.

## [1.33.0] - 2026-12-31
### Added
* Add Sonora KMP migration prompt on startup and spotlight card in Settings with in-app APK install and one-tap uninstall
### Changed
* Mark Sonora (Flutter) as deprecated in favor of [Sonora KMP](https://github.com/yurtemre7/SonoraKMP) in README and changelog

## [1.32.1] - 2026-12-29
### Changed
* Chore: Update packages
* Chore: Format .fvmrc file
* Chore: Refresh lockfile with flutter 3.50.4 (#27)
* Chore: Update dependencies (#26)
* Chore: Use flutter 3.50.3

## [1.32.0] - 2026-12-08
### Changed
* Merge pull request #25 from yurtemre7/chore/flutter-3.50.2-and-deps
* Chore: Update Flutter to 3.50.2, upgrade packages, and replace getDirectoryPath

## [1.31.0] - 2026-12-03
### Changed
* Chore: Update packages and flutter
* Merge pull request #24 from yurtemre7/ci/artifact-retention
* Set short artifact retention

## [1.30.0] - 2026-11-14
### Changed
* Chore: Update to flutter 3.50.0 and migrate accordingly

## [1.28.1] - 2026-11-07
### Changed
* Chore: Update dependencies

## [1.28.0] - 2026-11-05
### Added
* Add blurred backgrounds setting and cheaper blur
* Improve thumbnail generation
### Changed
* Docs: Shorten and sharpen agent rules
* Chore: Separate token on image preflight service
* Chore: Update dependencies
* Chore: Update flutter to 3.47.9
* Chore: Update readme

## [1.27.0] - 2026-11-01
### Added
* Add iOS support
* Update the app's icon
### Fixed
* Pause immediately at the end of the finishing song
* Localize sleep timer UI and stop per-second provider rebuilds
* Restore user volume after sleep timer fade
* Reset sleep timer state before awaiting pause
* Close sink and delete partial apk on failed download
* Keep songs added to queue when unshuffling
* Drop deprecated saveFile args in backup export
### Changed
* Docs: Add iOS build, sideloading and add-music guides
* Build an unsigned iOS IPA and attach it to releases
* Chore: Remove unused EqualizerService
* Refactor: Reuse one http client in update service
* Chore: Trim dependencies and bundle fonts
* Chore: Update readme to state windows version exists, but self-building is required
* Chore: Update packages

## [1.26.2] - 2026-10-29
### Changed
* Chore: Update packages

## [1.26.1] - 2026-10-23
### Changed
* Chore: Use flutter 3.47.8

## [1.26.0] - 2026-10-22
### Added
* Add now playing home screen widget
* Add ReplayGain volume levelling
* Add backup and restore of playlists, favorites, stats and settings
### Fixed
* Keep current track in sync when a gapless transition races a queue edit
* Render home widget off the main thread and keep reflected fields
* Retry ReplayGain reads after I/O errors and refresh queued gains
* Make backup restore safe against empty library and partial failure
### Changed
* Style: Format up_next_queue_view
* Refactor: Extract lyrics overlay and up-next view from now playing
* Refactor: Extract sort sheet, sync banner and create dialog from home screen
* Refactor: Split MusicScanner into part files by concern
* Refactor: Split PlayerProvider into part files by concern
* Chore: Update packages
* Chore: Use flutter 3.47.7

## [1.25.1] - 2026-10-18
### Added
* Improve kotlin scan of files
### Fixed
* Stop progress bar jitter at song start
* Dont try to extract a color on songs with no song cover
### Changed
* Chore: Improve album cache at stats screen
* Perf: Only use file to hold copy of imported songs instead of shared preferences

## [1.25.0] - 2026-10-17
### Changed
* Perf: Cut playback wakeups for stats and progress

## [1.24.2] - 2026-10-15
### Added
* Add thank you note in app info settings
### Changed
* Chore: Format files
* Chore: Update readme files
* Chore: Update packages

## [1.24.1] - 2026-10-12
### Changed
* Chore: Add NDK caching

## [1.24.0] - 2026-10-12
### Fixed
* Dismiss system media notification cleanly when tapping close button
### Changed
* Chore: Add cmake 3.22.1 cache

## [1.23.1] - 2026-10-12
### Changed
* Chore: Update dependencies

## [1.23.0] - 2026-10-12
### Added
* Add Bluetooth audio device patch toggle to optimize filter headroom and volume
* Add quick music effects presets using an enhanced enum with matching speed, pitch, and percentage labels

## [1.22.0] - 2026-10-12
### Fixed
* Prevent silent playback after background interruptions on Android 14+

## [1.21.1] - 2026-10-10
### Fixed
* Preserve notification drawables in release builds and safeguard transport volume

## [1.21.0] - 2026-10-10
### Added
* Add scroll to current track in queue and haptic playback toggles
* Add in-app dev indicator badge for debug builds
* Add copy path, share file, and tap-to-copy in song info sheet
### Fixed
* Improve open folder intent compatibility across android file managers
* Resolve UnsupportedOperationException when opening song folder
* Include material_ui localization delegates for multi-language support
### Changed
* Chore: Format files
* Perf: Pre-warm image cache on library scan and sync completion
* Chore: Add .dev suffix to debug applicationId
* Perf: Add background image cache pre-flight service

## [1.20.0] - 2026-10-10
### Added
* Improve scan
* Add player close button
* Add pause/play audio transition
### Fixed
* Reset application button now feels more like 3 seconds hold
* Music discovery fixed
* Synching reminder button stuck
### Changed
* Chore: Bump image cache to 150 MB or 250 images
* Perf: Improve performance of sync
* Chore: Updated packages
* Chore: Migrate to material_ui
* Chore: Update dependencies
* Chore: Update flutter to 3.47.6

## [1.19.8] - 2026-09-05
### Added
* Add play count and add history view + improve sorting view
### Changed
* Unify Favorites screen routing with GoRouter shell navigation and persistent mini-player
* Chore: Update dependencies

## [1.19.7] - 2026-08-29
### Changed
* Chore: Add workflow status badge

## [1.19.6] - 2026-08-29
### Changed
* Chore: Update release.yml for improved CI/CD pipeline

## [1.19.5] - 2026-08-29
### Changed
* Chore: Update flutter to 3.47.2 and use in release.yml build apk step

## [1.19.4] - 2026-08-29
### Fixed
* Playlist cover and reorder #21

## [1.19.3] - 2026-08-29
### Fixed
* Re-apply wallpaper color extraction
### Changed
* Remove ambient glow
* Chore: Update dependencies

## [1.19.2] - 2026-08-28
### Fixed
* Sleep timer not working issue
### Changed
* Chore: Update readme files

## [1.19.1] - 2026-08-27
### Changed
* Chore: Update packages

## [1.19.0] - 2026-08-27
### Added
* Improve app colors, music tile multi select actions

## [1.18.4] - 2026-08-23
### Added
* Add open file folder action in song info sheet
* Show duration change in the mfx settings
### Fixed
* Statistics screen with wrong data and information missing

## [1.18.3] - 2026-08-23
### Fixed
* Only use cachedWidth as it messed up the aspect ratio of the album/song cover image

## [1.8.2] - 2026-08-22
### Fixed
* Queue reorder, queue position and queue items adapted
### Changed
* Chore: Update packages

## [1.18.1] - 2026-08-16
### Fixed
* Overflow at playlist cover image
### Changed
* Chore: Update dependencies, sdk and analysis options
* Chore: Format dart code
* Chore: Use flutter 3.47.0
* Chore: New images
* Chore: Update dependencies
* Chore: Use flutter 3.44.9

## [1.18.0] - 2026-08-04
### Fixed
* Improve queue reorder
* Overflow on debug settings
* Make hintTextStyle same so the searchbar does not have variable height
* Add loading screen timeout with error recovery to prevent infinite hang

## [1.17.0] - 2026-08-02
### Added
* Improve sync directory search algorithm
* Add toggle to remember last played song on startup (defaults to on)
* Persist and restore last played song, position, and queue state on app reopen
### Fixed
* Sync native and Dart multi-artist image resolution and fallback logic
### Changed
* Chore: Update packages
* Docs: Update CHANGELOG.md with setting toggle feature
* Docs: Update CHANGELOG.md with last played song persistence feature
* Docs: Update CHANGELOG.md with artist image resolution fix

## [1.16.4] - 2026-07-31
### Fixed
* Align MFX speed preset card heights when title text overflows
* Defer notification permission request to onboarding permissions slide
* Smooth out cover art scaling during immersive mode toggle and quantize cache dimensions
### Changed
* Docs: Regenerate CHANGELOG.md using scripts/generate_changelog.py
* Docs: Update CHANGELOG.md with recent fixes and dependency upgrades
* Chore: Upgrade permission_handler to ^13.0.0

## [1.16.3] - 2026-07-29
### Fixed
* Add full EN/JA localization for Song Info, MFX, Stats, Now Playing, empty states, and M3U actions
* Improve album and artist detection
### Changed
* Docs: Update CHANGELOG.md with recent fixes and l10n additions
* Perf: Optimize DebugCacheInfo screen with virtualized slivers for large libraries

## [1.16.2] - 2026-07-27
### Added
* Add android auto support

## [1.16.1] - 2026-07-27
### Added
* Add sleep timer push notification with actions and improve sleep timer bottom sheet UI
### Fixed
* Add isCoreLibraryDesugaringEnabled for push notifications package

## [1.16.0] - 2026-07-27
### Changed
* Chore: Update packages

## [1.13.1] - 2026-07-25
### Fixed
* Offload, deduplicate, and defer background album artwork color extraction (runs as second-priority background task 3 seconds after library is fully playable)

## [1.13.0] - 2026-07-25
### Added
* Add automatic CPU ABI detection and in-app APK auto-download updates
* Improve app update with better direct links
* Improve statistics
* Improve sorting, image caching and seekbar animation
* Improve music library scanning
### Changed
* Chore: Update README.md and add japanese README_JP.md
* Chore: Update flutter to 3.44.8

## [1.12.2] - 2026-07-24
### Added
* Improve japanese translations
### Fixed
* Language not updating
### Changed
* Chore: Localize more
* Chore: Remove german language

## [1.12.1] - 2026-07-24
### Added
* Add custom EQ, queue saving, and unify playlist actions
### Changed
* Chore: Autogenerate changelog

## [1.12.0] - 2026-07-24
### Added
* Add ability to edit playlist description
* Add sorting by duration and date favorited
* Add persistent alphabetical sort action to favorites screen
* Display language names in their native forms
* Promote language selector to main settings screen
* Use plural formatting keys for track/song/album counts
* Finalize missing UI strings translations
* Complete localization of all settings screens and favorites
### Fixed
* Update german translation for date favorited
* Standardize German Play and Shuffle translations to Wiedergabe and Zufall
* Shorten Play All translation in German
* Localize MFX bottom sheet title and Experimental label
* Localize Sleep Timer chip label and active stop time string
* Localize all remaining hardcoded UI strings
* Complete German du-form pass and localize all remaining screens
### Changed
* Refactor: Use bottom sheet for sorting instead of popup menu
* Chore: Clean up temporary python script
* Chore: Add some padding on chips

## [1.11.0] - 2026-07-23
### Added
* Implement low-res playlist cover cropping, 1:1 scrollbar drag, shuffle seek fix, and update settings
### Fixed
* Unify home screen tab bar text font size across all tabs
* Add READ_MEDIA_IMAGES permission and fix artist image discovery
### Changed
* Chore: Add new tests
* Chore: Format files

## [1.10.1] - 2026-07-22
### Fixed
* Implement custom draggable scrollbar to resolve transition crashes
* Page animation glitching

## [1.10.0] - 2026-07-22
### Added
* Add nightcore, lo-fi, bass boost and mfx persistence
* Add tab and track skipping transitions
### Fixed
* Bottom sheet scroll and height

## [1.9.2] - 2026-07-22
### Fixed
* Restore miniplayer padding in privacy and formatting settings screens
* Resolve settings persistence and UI safe area issues
### Changed
* Perf: Downscale playlist cover images to prevent memory bloat
* Perf: Downscale album and artist images to prevent memory bloat and scrolling lag

## [1.9.1] - 2026-07-21
### Fixed
* Resolve navigation bar transparency, sorting, and playlist cover deletion

## [1.9.0] - 2026-07-21
### Added
* Show counts for each section in favorites screen
* Highlight MFX icon button when custom speed is selected
* Change playlist cover image from home screen playlists tab
* Custom playlist cover images via file_picker
* Add experimental MFX (Slowed, Sped Up, Reverb EQ) to now playing
* Add playback speed controls to now playing screen
* Redesign song info bottom sheet with categorized groups and max height constraint
* Move favorites icon to SliverAppBar actions and revert dedicated tab
* Move favorites to a dedicated tab instead of persistent appbar button
* Standardise artist avatar UI across list, favorites, and detail screens
* Hide home screen actions when search is focused and dismiss keyboard on tap outside
* Add dedicated Favorites screen with animated button, remove legacy favorites playlist
* Add 3-dot menu to song tiles in album, artist, and playlist views
* Add amoled pure black toggle for dark mode
* Add customizable home screen title greeting and username
* Allow renaming playlists
* Display total listening time alongside song counts
* Tap active tab to scroll list to top
* Show replay icon when playlist is completed
* Add library formatting settings to toggle feat/artist stripping
* Parse genre, year, and track number from metadata and filenames
### Fixed
* Resolve analysis warnings and move speed slider to MFX sheet
* Scanner dropping metadata like trackNumber and genre on lyric updates
* Resolve string interpolation syntax error in favorites screen preventing albums from showing
* Restore missing artist detail screen favorite button and ensure preferences save modifiable lists
* Fix appearance settings screen state updates
* Move personalization settings to appearance screen
* Remove found string from artists albums playlists tabs
* Format listening time accurately without rounding and simplify text
* Calculate progress bar gradient in mini player
* Calculate seekbar gradient and thumb color based on progress
* Reset playback immediately on replay icon tap
* Remove canLaunchUrl check for opening links
* Use default LaunchMode for url_launcher
* Add Library Formatting to settings screen
* Resolve static analyzer issues
### Changed
* Style: Refine favorites screen section headers
* Style: Apply filled styling for active action chips
* Refactor: Remove legacy favorites playlist checks
* Chore: Sort the imports
* Chore: Less horizontal padding
* Revert "feat: move favorites to a dedicated tab instead of persistent appbar button"
* Refactor: Simplify SongTile and internalize menu logic, add hideMenu flag
* Style: Move info and support to bottom of settings list
* Style: Reduce title font size for home screen greeting
* Style: Use back button instead of X in Settings AppBar
* Refactor: Migrate all settings to SettingsProvider singleton

## [1.8.3] - 2026-07-21
### Added
* Add dedicated privacy and permissions setting screen
### Fixed
* Internet permission, stats playtime calculation, and theme mode toggle

## [1.8.1] - 2026-07-21
### Fixed
* Address user feedback on navigation bar, track sorting, playlist reordering, and local artist images
### Changed
* Chore: Add build number +1 back

## [1.8.0] - 2026-07-20
### Added
* Add community and support section to settings
* Redesign and enforce onboarding completion
* Highlight update tile when update is pending
* Add changelog viewer
* Add automatic GitHub release checker
* Support sidecar cover.jpg as album artwork fallback
### Fixed
* Default pause on duck to false
* Add safe area
* Update the launchUrl to not check the Url as this leads to an error
* Add safe area to changelog screen
* Playlist reordering UI flash
* Disable automatic update check in debug mode
### Changed
* Refactor: Introduce SettingsProvider for eager setting loads
* Refactor: Split settings into sub-screens and add danger zone logic
* Chore: Update flutter to 3.44.7

## [1.7.0] - 2026-07-20
### Added
* Add setting to select default start page
* Sort album tracks by disc and track number
* Add reordering support to playlists
* Use local artist images
* Add 'Recently Added' sorting option to albums view
### Fixed
* Make system navigation bar edge-to-edge and transparent

## [1.6.2] - 2026-07-19
### Added
* Add default app color picker based on extracted themes
### Fixed
* Restore useSafeArea: true to bottom sheets
* Now playing sheet safe areas and overlapping elements
* Apply proper safe area on stats screen
### Changed
* Restore useSafeArea: true on all bottom sheets
* Chore: Improve stats screen bottom padding while player is active
* Refactor: Apply formatting and resolve all static analysis issues

## [1.6.1] - 2026-07-19
### Added
* Add setting to pause music on notifications
* Display shuffle sessions, skips, and restarts in stats UI
* Add tracking for shuffle sessions, song skips, and song restarts
### Fixed
* Resolve playback quirks (shuffle mutation, skip/seek analytics) and dynamic stats padding
* Show replay icon and restart queue when playback completes
* Add bottom padding to statistics page to prevent miniplayer overlap
* Correct playback time tracking rate for analytics
### Changed
* Style: Rework sleep timer setting UI and sync button padding
* Chore: Add MIT license
* Chore: Improve changelog generation script
* Chore: Rename AGENTS.md to agents.md and update content
* Chore: Improve README.md

## [1.6.0] - 2026-07-17
### Added
* Add listening statistics screen with cumulative play tracking

## [1.5.1] - 2026-07-17
### Added
* Make immersive mode persistent
* Add real-time active worker indicator next to Unique Themes in settings sync panel
* Implement background theme color extractor to dynamically populate unique themes and album colors
### Fixed
* Load sort preferences before HomeScreen mounts to eliminate sort flash on cold start
* Dismiss Now Playing sheet before popping nested routes on Android back gesture
* Close Now Playing sheet before popping nested routes on Android back gesture
* Make song sorting stable with title and ID fallback comparisons for matching timestamps
* Group dynamic colors into visual HSL buckets to show realistic unique themes count
* Prevent vertical overflow in album detail screen appbar
* Pre-sort files by tab-specific song setting and fix initial sync lyrics detection path
* Make sequential sync the default and sole option, simplify settings UI
* Apply saved tab sorting on app start and group duplicate album names by artist
### Changed
* Chore: Remove wrong popscopes
* Chore: Refresh changelog with router refresh dedup fix
* Perf: Only refresh go_router when gate state actually changes to eliminate startup route log spam
* Chore: Refresh changelog with Now Playing back gesture fix
* Chore: Refresh changelog with dart format updates
* Chore: Run dart format to apply standard formatting style across all files
* Chore: Refresh changelog with lint fixes
* Chore: Fix minor dart lint warnings to ensure clean static analysis
* Chore: Refresh changelog with benchmark tests removal
* Chore: Remove redundant and slow benchmark tests to speed up test runs
* Chore: Refresh changelog with stable sorting fix
* Chore: Refresh changelog with unique themes bucketing fix
* Chore: Refresh changelog with extractor performance optimizations
* Perf: Batch disk writes and defer library updates in color extractor to prevent lag
* Chore: Refresh changelog with layout overflow fix
* Chore: Refresh changelog with active theme extraction spinner
* Chore: Refresh changelog with background color extractor feature
* Chore: Refresh changelog with sorting and lyrics updates
* Chore: Refresh changelog with sequential sync update
* Chore: Refresh changelog
* Chore: Fix folder name on README.md
* Chore: Add cupertino icons dependency for flutter build warning to disappear

## [1.4.5] - 2026-07-16
### Added
* Add sync method selector setting with timing benchmarks and warnings

## [1.4.4] - 2026-07-16
### Added
* Toggle back to music player view when pressing active bottom tab a second time
* Add confirm dialog for destructive actions and delete button in playlist detail view
### Fixed
* Correct favorite button state, playlist count, and add file info to song info sheet
### Changed
* Perf: Support configurable maxWorkers and run comparative benchmarks up to 5k songs
* Perf: Add on-device comparative integration test benchmark
* Perf: Add consolidated filesystem discovery and sync benchmark test
* Perf: Parallelize metadata reading and artwork extraction in background isolates
* Perf: Precompute and cache themes, optimize sorting, and update settings stats

## [1.4.3] - 2026-07-16
### Fixed
* Update playlists info on "add to playlist" sheet

## [1.4.2] - 2026-07-15
### Added
* Implement performance optimizations: pre-normalized lowercase keys and lifted filtered lists
### Fixed
* Sync audio handler _rawPlaylist after resync and eliminate redundant filtered list recomputation per build frame
### Changed
* Reduce max benchmark size from 100k to 10k songs (more realistic)
* Perf: Cache lowercase keys on Song/AlbumGroup/ArtistGroup; lift filtered list computation to one per rebuild
* Add library benchmark tests for 100/500/5000/100k song libraries

## [1.4.1] - 2026-07-15
### Added
* Upgrade to android 37, kotlin 2.4.10 and agp 9.3 / gradle 9.6.1
### Changed
* Chore: Update packages

## [1.4.0] - 2026-07-14
### Added
* Make miniplayer global
* Improve routing with deep links for albums, artists and playlists + logging
* Change now playing state after a new song was selected in the related tab
* Add new routing
### Fixed
* Playlist add and delete
* Shuffle not toggled if shuffle play was selected for a list of songs
* Playing 2 songs after each other fast crashed the app
* Let taps go through the audio visualizer
* Reverse swipe on mini player
### Changed
* Chore: Improving dialog actions
* Chore: Add logging
* Chore: Safe area on settings and change back icon
* Chore: Improve back icon
* Chore: Fix icon in the Android system media player
* Chore: Fix margins/paddings

## [1.3.2] - 2026-07-13
### Added
* Improve now playing UI once more
* Improve now playing UI
* Add like animation
* Add artist and album onTap on now playing screen
* Add immersive mode
### Fixed
* Marquee text now reset properly upon song change
* Refreshing while having a queue with changes elements, does not reset the queue
### Changed
* Chore: Format files

## [1.3.1] - 2026-07-12
### Added
* Add correct app icon at info
* Add simple app icon
### Fixed
* Improve seek bar
* Scroll bar up scrolling buggy behaviour
### Changed
* Chore: Format files

## [1.3.0] - 2026-07-12
### Added
* Switch TabBarView to conditional rendering with PageStorageKeys to enable Scrollbars without PrimaryScrollController conflicts
* Display actual app version and build number in settings screen using package_info_plus
### Fixed
* Remove Scrollbar widgets to prevent PrimaryScrollController multi-position crash in TabBarView
### Changed
* Docs: Add AI disclaimer to README.md
* Chore: Set pubspec build number to placeholder +1

## [1.2.2] - 2026-07-12
### Added
* Move RefreshIndicator to individual tab lists for reliable overscroll triggering
* Implement floating app bar and pull-to-refresh library synchronization
* Display sync library details and statistics on settings panel
* Strip featuring artist details from displayTitle in Song model
### Fixed
* Extract dynamic theme color when a song is tapped directly in the list view
* Remove obsolete scroll-to-active logic in queue screen
### Changed
* Refactor: Replace CustomScrollView with NestedScrollView for coordinated app bar collapsing
* Style: Sort dependencies and dev_dependencies alphabetically in pubspec.yaml

## [1.2.1] - 2026-07-11
### Fixed
* Resolve background playback silence and audio focus session conflicts
* Queue shows only one previous song in UI, fix ReorderableListView key

## [1.2.0] - 2026-07-11
### Added
* Add scrollbars, search & sort to albums/artists/playlists tabs

## [1.1.17] - 2026-07-11
### Added
* Animate audio visualizer smoothly to rest when playback pauses
* Implement dynamic Material You themes, animated visualizer, and Sleep Timer with media notification actions
* Implement Android background playback settings, scrollable albums/artists tabs, details screens, and subtle ambient glow
* Add sorting preference saving subtitle to home sort sheet
* Show and style Favorites playlist inside PlaylistSelectorBottomSheet
* Make playlist states reactive and implement a premium bottom-sheet selector
* Add horizontal marquee scrolling text support for long titles and subtitles
### Fixed
* Make audio visualizer wave loop perfectly seamless with integer multiplier frequencies
* Clamp textScaler in MiniPlayer to prevent bottom overflow on high text scaling settings
* Correct Song artwork property usage, remove unnecessary final keywords, and add missing imports
* Resolve ListTile background/splash assertion error inside PlaylistSelectorBottomSheet
* Populate PlayerProvider playlists on app startup and onboarding completion
* Fix quickShuffle original order preservation and make LRC tag regex case-insensitive
### Changed
* Style: Increase audio visualizer height to 80dp, reduce bar count to 20 for wider bars, and raise color opacity to 80%
* Style: Position visualizer at the absolute bottom of now playing screen with rounded phone corner clipping
* Style: Wrap TabBar items in FittedBox to auto-scale on smaller screen widths
* Style: Stretch TabBar segments to fill the outer capsule exactly
* Style: Shrink-wrap TabBar container to wrap tab items exactly
* Style: Center scrollable TabBar items and add horizontal padding to tabs
* Chore: Require hot reload on Dart code changes inside AGENTS.md
* Chore: Add Dart MCP guidelines to workspace AGENTS.md

## [1.1.16] - 2026-07-11
### Changed
* Chore: Add windows support

## [1.1.14] - 2026-07-10
### Changed
* Chore: Add GitHub auto-generated release notes to release tags
* Chore: Revert build-apk runner back to ubuntu-latest
* Chore: Switch build-apk runner to macos-latest for faster builds

## [1.1.13] - 2026-07-10
### Added
* Support both synchronized LRC and plain text TXT lyrics file loading

## [1.1.12] - 2026-07-10
### Added
* Add tap-to-seek lyrics navigation and restore large thumbnail size

## [1.1.11] - 2026-07-10
### Added
* Seek to beginning on back button if song has played more than 3 seconds

## [1.1.10] - 2026-07-10
### Fixed
* Resolve placeholder sizing collapse when size is double.maxFinite
* Catch just_audio loading interrupted exceptions during rapid track changes

## [1.1.8] - 2026-07-10
### Fixed
* Maintain AlbumArt placeholder dimensions when sizing is infinite

## [1.1.7] - 2026-07-10
### Fixed
* Check for lyrics file status change during fast-path cache validation

## [1.1.6] - 2026-07-10
### Fixed
* Resolve light mode text legibility and prevent vertical layout overflow on small screens

## [1.1.5] - 2026-07-10
### Added
* Detect lyrics file existence during library sync to avoid UI thread I/O checks

## [1.1.3] - 2026-07-10
### Added
* Implement synchronized lrc lyrics overlay with auto-scrolling centering
### Changed
* Chore: Support unreleased commits section in generate_changelog.py
* Chore: Add generate_changelog.py helper script and document usage in AGENTS.md
* Docs: Remove wavy progress bar mentions from CHANGELOG.md
* Docs: Condense changelog entries for minimal and concise formatting
* Chore: Clarify changelog brevity and code analysis thoroughness in AGENTS.md
* Chore: Document minimal changes and conventional commits guidelines in AGENTS.md

## [1.1.0] - 2026-07-10
### Added
* Implement Material 3 Expressive wavy slider indicator (squirly snake) on NowPlaying SeekBar
* Implement sliding capsule tab bar indicator for premium navigation layout
* Add GitHub Actions workflow to build release APKs on pushes to main containing 'release:'
* Implement manual library synchronization model, age-warning banner prompt on HomeScreen, redesigned Settings sync panel, and fixed status bar icon brightness overlay issues
* Implement premium Material 3 Expressive onboarding experience with PageView sliders and integrated permissions/folder setup
* Add full music actions dropdown menu (Play Next, Add to Queue, Add to Playlist, Song Info, Favorite Song) to PlaylistDetailScreen
* Add sorting by 'Recently Added' based on cached file modification time
* Implement fully incremental file sync check using file size and modification timestamps to skip parsing unchanged files
* Add global GestureDetector in MaterialApp builder to dismiss keyboard on tapping outside inputs
* Add theme mode settings (system/light/dark) with persistence, app info dialog, and licenses page
* Implement vertical and horizontal swipe gestures on bottom MiniPlayer (swipe up/down to open/close player, swipe left/right to skip track)
* Implement song favorite states, default Favorites playlist, player screen actions (info, add to queue, add to playlist), and grammatically correct pluralization count
* Implement search, sort, song info details bottom sheet, linear syncing indicator, and music count header
* Implement ID3 metadata tag parsing, artwork disk caching, and support wide variety of formats including opus
### Fixed
* Fix release workflow: replace indented heredoc with echo lines to prevent bash parsing errors
* Fix blank NowPlayingScreen deadlock: add close buttons when player queue is empty
* Fix quick shuffle visual glitch: force shuffle active state immediately before loading playlist
* Fix playlist sync: maintain local playlist state and map song IDs sequentially to ensure instant updates on dismiss and reorder
* Optimize startup sorting: load sorting settings on app init and pre-sort JSON index cache to prevent visual layout jumps
* Fix bitrate formatting display to show native kbps values directly instead of dividing by 1000
* Optimize audio queue loading with sliding window strategy to prevent lag with 10k+ songs, and remove openFolder feature
* Fix 'Show in Folder' to properly open containing directory using FileProvider and DocumentsUI fallback strategies
* Fix now playing overlay gradient to use theme-aware surface colors instead of hardcoded black (light mode fix)
* Enforce bottom MiniPlayer on playlists detail view and increase bottom padding of Lists and FABs to prevent overlapping with bottom bar
* Fix shuffle bug to update concatenating audio sources dynamically in-place, and add Quick Shuffle buttons to HomeScreen and playlists detail views
* Fix state update on song favorited to reactively sync playlists tab during app lifecycle and clean up remaining song(s) pluralization copies
* Fix analysis warnings, clean unused imports, and optimize tag parsing code
### Changed
* Enable tabular figures font features on elapsed and remaining duration labels inside SeekBar
* Remove wavy progress indicator track and fix SeekBar duration label clamping and negative formatting bugs
* Configure splashBorderRadius on custom TabBar to resolve rectangular overlay outline on tap/longpress
* Reposition Change button directly next to Sync Folder Path inside SettingsScreen
* Chore: Add signature on apk release builds
* Migrate theme preference storage to SharedPreferencesAsync with automatic legacy JSON fallback
* Update app reset handler to completely delete all saved preferences from SharedPreferencesAsync and delete theme preference file
* Update fallback namespace, notification channel ID, and platform MethodChannel to use de.yurtemre.sonora
* Change Android package application ID and namespace to de.yurtemre.sonora
* Replace NowPlayingScreen AnimatedVinyl disk with a premium larger AlbumArt Card
* Stop player background playback when app is swiped away from Android recent tasks screen
* Use modern filled/toggled Material icon states for active shuffle and repeat player control actions
* Support instant optimistic updates and favorite status synchronization inside Favorites playlist
* Migrate all settings and persistence logic to SharedPreferencesAsync
* Save sorting options (sortBy and sortAscending) persistently in settings.json
* Migrate deprecated members to RadioGroup and onReorderItem according to modern Flutter guidelines
* Optimize library sync by offloading dir listing, tag parsing, and artwork caching to background Isolate, and use direct FFI duration parsing to skip player init lag
* Highlight active song in main library Songs tab and add global thicc premium Scrollbars to all long lists
* Update QueueScreen to show positions, dim older tracks, auto-scroll to active track, and highlight the current track cleanly
* Refactor HomeScreen to use Scaffold floatingActionButton and bottomNavigationBar slots so add-playlist FAB auto-adjusts above MiniPlayer
* Round corners of media player sheet, and optimize paddings and FAB margins to fit bottom player bar cleanly
* Enrich existing cached songs with dynamic ID3 tags migration on syncLibrary
* Remove forceCompileSdk from build.gradle.kts
* Replace audiotags with audio_tags_lofty for 16KB Android page alignment compatibility
* Configure dynamic compileSdk upgrade for audiotags plugin compatibility, stage build changes
* Chore: Init
* Initial commit
