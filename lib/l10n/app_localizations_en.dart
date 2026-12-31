// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get aboutSonora => 'About Sonora';

  @override
  String get accessAudioAndImageFiles => 'Access Audio & Image Files';

  @override
  String get accessAudioSubtitle =>
      'Required to index audio tracks and scan local cover images (artist.jpg / cover.jpg) on your device.';

  @override
  String get activeSyncLocation => 'Active sync location';

  @override
  String get addToPlaylist => 'Add to playlist';

  @override
  String get addToQueue => 'Add to Queue';

  @override
  String albumCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count albums',
      one: '1 album',
    );
    return '$_temp0';
  }

  @override
  String get albums => 'Albums';

  @override
  String get allPermissionsGranted => 'All Permissions Granted';

  @override
  String get alreadyOnLatest => 'You are already on the latest version.';

  @override
  String get amoledDark => 'AMOLED Pure Black';

  @override
  String get amoledDarkSubtitle =>
      'Use pitch black backgrounds in dark mode instead of dark gray';

  @override
  String get blurredBackgrounds => 'Blurred backgrounds';

  @override
  String get blurredBackgroundsSubtitle =>
      'Show a blurred cover behind the player and detail screens. Uses more GPU on weak phones';

  @override
  String get appDescription =>
      'A beautiful local music player for Android, built with Flutter and Material 3 Expressive design.';

  @override
  String get appLanguage => 'App Language';

  @override
  String get appTitle => 'Sonora';

  @override
  String get appearance => 'Appearance';

  @override
  String get appearanceSubtitle => 'Theme, colors, visualizer, local images';

  @override
  String get arbLanguage => 'English';

  @override
  String artistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artists',
      one: '1 artist',
    );
    return '$_temp0';
  }

  @override
  String get artists => 'Artists';

  @override
  String get autoCheckUpdates => 'Automatically Check for Updates';

  @override
  String get autoCheckUpdatesSubtitle =>
      'Check GitHub for releases every time the app opens';

  @override
  String get back => 'Back';

  @override
  String get cancel => 'Cancel';

  @override
  String get cancelTimer => 'Cancel Timer';

  @override
  String get change => 'Change';

  @override
  String get changeCover => 'Change Cover';

  @override
  String get changeFolder => 'Change Folder';

  @override
  String get changelogLabel => 'Changelog:';

  @override
  String get changelogSubtitle => 'View what\'s new';

  @override
  String get changelogTitle => 'Changelog';

  @override
  String get checkForUpdates => 'Check for Updates';

  @override
  String get checkForUpdatesSubtitle => 'Check GitHub for a new release';

  @override
  String get chooseMusicFolder =>
      'Choose the primary folder containing your audio tracks (MP3, FLAC, M4A, etc.) to build your initial library database.';

  @override
  String get chooseSquareImage => 'For best results, choose a square image.';

  @override
  String get close => 'Close';

  @override
  String get communityAndSupport => 'Community & Support';

  @override
  String get configurePermissions => 'Configure Permissions';

  @override
  String get create => 'Create';

  @override
  String get createPlaylist => 'Create a playlist';

  @override
  String get customSpeed => 'Custom Speed';

  @override
  String get dangerZone => 'Danger Zone';

  @override
  String get dark => 'Dark';

  @override
  String get dataManagement => 'Data Management';

  @override
  String get dateCreated => 'Date Created';

  @override
  String get dateModified => 'Date Modified';

  @override
  String get defaultSleepTimer => 'Default Sleep Timer';

  @override
  String get defaultSleepTimerSubtitle =>
      'Default duration selected when opening the sleep timer';

  @override
  String get defaultStartPage => 'Default Start Page';

  @override
  String get defaultStartPageSubtitle => 'Page to show when the app starts';

  @override
  String get delete => 'Delete';

  @override
  String get deletePlaylist => 'Delete Playlist';

  @override
  String deletePlaylistConfirmMessage(String name) {
    return 'Delete \"$name\"? This cannot be undone.';
  }

  @override
  String get deletePlaylistConfirmTitle => 'Delete Playlist?';

  @override
  String get description => 'Description';

  @override
  String get developerProfile => 'Developer Profile';

  @override
  String get developerProfileSubtitle => 'Check out yurtemre7 on GitHub';

  @override
  String get disableShuffle => 'Disable shuffle';

  @override
  String get displayedAs => 'Displayed As:';

  @override
  String get editDescription => 'Edit description';

  @override
  String get enableShuffle => 'Enable shuffle';

  @override
  String get enterYourName => 'Enter Your Name';

  @override
  String get experimental => 'Experimental';

  @override
  String get exportToM3u => 'Export to M3U';

  @override
  String exportedPlaylist(String name) {
    return 'Exported playlist: $name';
  }

  @override
  String get failedToExport => 'Failed to export';

  @override
  String get failedToLoadChangelog => 'Failed to load changelog.';

  @override
  String get failedToSelectDirectory =>
      'Failed to select directory. Please try again.';

  @override
  String get favoriteRemove => 'Remove Favorite';

  @override
  String get favoriteSong => 'Favorite Song';

  @override
  String get favorites => 'Favorites';

  @override
  String get fileSize => 'File Size';

  @override
  String get filterTitleArtist => 'Remove artist from titles';

  @override
  String get filterTitleArtistSubtitle =>
      'Hides \"Artist - \" from the beginning of song titles.';

  @override
  String get filterTitleFeatures => 'Remove (feat.) from titles';

  @override
  String get filterTitleFeaturesSubtitle =>
      'Hides featured artists from the song title if present.';

  @override
  String get formattingSubtitle => 'Configure how song titles are displayed';

  @override
  String get getStarted => 'Get Started';

  @override
  String goodAfternoon(String name) {
    return 'Good afternoon, $name';
  }

  @override
  String goodEvening(String name) {
    return 'Good evening, $name';
  }

  @override
  String goodMorning(String name) {
    return 'Good morning, $name';
  }

  @override
  String get infoSettings => 'Info & Support';

  @override
  String get infoSubtitle => 'About, updates, changelog, danger zone';

  @override
  String get keepPlayingOnClose => 'Keep playing on app close';

  @override
  String get keepPlayingOnCloseSubtitle =>
      'Keep playing music in the background when swiped away';

  @override
  String get restoreLastPlayedSong => 'Remember last played song';

  @override
  String get restoreLastPlayedSongSubtitle =>
      'Automatically restore the last played song and queue when opening Sonora';

  @override
  String get lastSync => 'Last Sync';

  @override
  String get later => 'Later';

  @override
  String get libraryFormatting => 'Library Formatting';

  @override
  String get librarySync => 'Library Sync';

  @override
  String get licenses => 'Licenses';

  @override
  String get licensesSubtitle => 'Open source licenses';

  @override
  String get light => 'Light';

  @override
  String get listeningStatistics => 'Listening Statistics';

  @override
  String get lyrics => 'Lyrics';

  @override
  String get lyricsCaps => 'LYRICS';

  @override
  String get madeWithLove => 'Made with ❤️ by yurtemre';

  @override
  String get mfx => 'MFX';

  @override
  String get mfxBassBoosted => 'Bass Boosted';

  @override
  String get mfxBassBoostedSubtitle => 'Strong low-frequency bump (+80%)';

  @override
  String get mfxLoFi => 'Lo-Fi / Vintage Room';

  @override
  String get mfxLoFiSubtitle => 'Aggressive high-cut filter';

  @override
  String get mfxResetAll => 'Reset All Effects';

  @override
  String get mfxWarmth => 'Warmth (Reverb)';

  @override
  String get mfxWarmthSubtitle => 'Simulated via EQ (Bass boost, High cut)';

  @override
  String get mfxBluetoothPatch => 'Bluetooth Audio Device Patch';

  @override
  String get mfxBluetoothPatchSubtitle =>
      'Prevents volume drop and distortion in effects on Bluetooth headsets';

  @override
  String minuteAbbr(int min) {
    return '$min min';
  }

  @override
  String get musicEffects => 'Music Effects';

  @override
  String get neverSynced => 'Never synced';

  @override
  String get nextTooltip => 'Next';

  @override
  String get noAlbumsFound => 'No albums found';

  @override
  String get noArtistsFound => 'No artists found';

  @override
  String get noFavoritesYet => 'No favorites yet';

  @override
  String get noLyricsAvailable => 'No lyrics available';

  @override
  String get noLyricsFound => 'No lyrics found';

  @override
  String get noMatchingAlbumsFound => 'No matching albums found';

  @override
  String get noMatchingArtistsFound => 'No matching artists found';

  @override
  String get noMatchingPlaylistsFound => 'No matching playlists found';

  @override
  String get noMatchingSongsFound => 'No matching songs found';

  @override
  String get noMusicFilesFound => 'No music files found';

  @override
  String get noRelatedSongs => 'No related songs';

  @override
  String get onboardingDescription =>
      'A premium offline music experience built with beautiful Material 3 Expressive elements.\n\nEnjoy fluid, stutter-free playback and fast background syncing.';

  @override
  String get openGithubReleases => 'Open GitHub Releases';

  @override
  String get originalMetadata => 'Original Metadata:';

  @override
  String get pauseOnDuck => 'Pause on notifications';

  @override
  String get pauseOnDuckSubtitle =>
      'Pause music instead of lowering volume when a notification arrives';

  @override
  String get pauseTooltip => 'Pause';

  @override
  String get permissionsExplained => 'Permissions Explained';

  @override
  String get permissionsExplanation =>
      'To play and control your music, Sonora needs runtime authorization permissions from your device.';

  @override
  String get permissionsNeeded => 'Permissions Needed';

  @override
  String get personalization => 'Personalization';

  @override
  String get placeLrcFile =>
      'Place a .lrc or .txt file with the same name next to the audio file to load lyrics.';

  @override
  String get play => 'Play';

  @override
  String get playNext => 'Play Next';

  @override
  String get playTooltip => 'Play';

  @override
  String get playback => 'Playback';

  @override
  String get playbackSubtitle => 'Sleep timer, start page, background play';

  @override
  String playlistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count playlists',
      one: '1 playlist',
    );
    return '$_temp0';
  }

  @override
  String get playlistName => 'Playlist name';

  @override
  String get playlists => 'Playlists';

  @override
  String get plusOneMin => '+1 min';

  @override
  String get preferLocalArtistImages => 'Prefer Local Artist Images';

  @override
  String get preferLocalArtistImagesSubtitle =>
      'Use local artist.jpg files from your music folders when available';

  @override
  String get presetSpeedAndPitch => 'Preset Speed & Pitch';

  @override
  String get preview => 'Preview';

  @override
  String get previousTooltip => 'Previous';

  @override
  String get privacyCardDataContent =>
      'This app operates entirely offline and communicates with no servers, with the exception of checking GitHub for app updates. All of your library statistics, preferences, and playtime data stay strictly on your device and are never sent anywhere. \n\nYou can trust that your listening habits remain private.';

  @override
  String get privacyCardDataTitle => 'Your Data is Yours';

  @override
  String get privacyCardDeleteDataContent =>
      'You have full control. You can wipe all app settings, statistics, and caches instantly at any time from the Danger Zone located at the bottom of the Info & Support tab.';

  @override
  String get privacyCardDeleteDataTitle => 'Delete All Data';

  @override
  String get privacyCardInternetContent =>
      'Only used to fetch the latest release version and changelog from GitHub to notify you of available updates.';

  @override
  String get privacyCardInternetTitle => 'Internet';

  @override
  String get privacyCardNotificationsContent =>
      'Used to display the media player controls in your notification shade and lock screen. A foreground service is required to keep the music playing continuously in the background when the app is closed.';

  @override
  String get privacyCardNotificationsTitle =>
      'Notifications & Foreground Service';

  @override
  String get privacyCardStorageContent =>
      'Used to scan your selected music folder for audio tracks and local artist/album artwork (e.g., artist.jpg or cover.png).\n\nTransparent Privacy Guarantee: Although Android prompts for \"Photos & Media\" access, Sonora strictly scans files inside your designated music directory. We NEVER read, inspect, or access your personal photo gallery, camera roll, or private images.';

  @override
  String get privacyCardStorageTitle => 'Storage, Audio & Cover Images';

  @override
  String get privacyCardWakeLockContent =>
      'Prevents your device from sleeping and abruptly stopping the music playback while you are listening.';

  @override
  String get privacyCardWakeLockTitle => 'Wake Lock';

  @override
  String get privacySettings => 'Privacy & Permissions';

  @override
  String get privacySubtitle => 'Data management and required permissions';

  @override
  String get queue => 'Queue';

  @override
  String get queueEmpty => 'Queue is empty';

  @override
  String queueNOfM(int current, int total) {
    return 'Queue ($current of $total)';
  }

  @override
  String get scrollToCurrentTrack => 'Scroll to current track';

  @override
  String get rateLimitMessage =>
      'GitHub API rate limit (60 requests/hour for anonymous requests) has been reached.\n\nPlease open the GitHub repository directly to check for new releases.';

  @override
  String get rateLimitTitle => 'Rate Limit Exceeded';

  @override
  String get refresh => 'Refresh';

  @override
  String get related => 'Related';

  @override
  String get relatedCaps => 'RELATED';

  @override
  String get removeCover => 'Remove Cover';

  @override
  String get removeFromPlaylist => 'Remove from playlist';

  @override
  String get rename => 'Rename';

  @override
  String get renamePlaylist => 'Rename Playlist';

  @override
  String get repeatAll => 'Repeat all';

  @override
  String get repeatOff => 'Repeat off';

  @override
  String get repeatOne => 'Repeat one';

  @override
  String get reset => 'Reset';

  @override
  String get resetAll => 'Reset';

  @override
  String get resetApplication => 'Reset Application';

  @override
  String get resetApplicationConfirmMessage =>
      'This will permanently delete all imported audio files and clear your library. This cannot be undone.';

  @override
  String get resetApplicationConfirmTitle => 'Reset Application?';

  @override
  String get resetApplicationSubtitle => 'Hold for 3 seconds to wipe all data.';

  @override
  String get resetSpeed => 'Reset to 1.0x';

  @override
  String get resetStatistics => 'Reset Statistics';

  @override
  String get resetStatisticsTitle => 'Reset Statistics?';

  @override
  String get resetStatisticsWarning =>
      'This will permanently delete all your listening statistics, including total time, play counts, and top charts. This cannot be undone.';

  @override
  String get save => 'Save';

  @override
  String get saveAsPlaylist => 'Save as Playlist';

  @override
  String get saveQueueAsPlaylist => 'Save Queue as Playlist';

  @override
  String get searchAlbumsHint => 'Search albums...';

  @override
  String get searchArtistsHint => 'Search artists...';

  @override
  String get searchPlaylistsHint => 'Search playlists...';

  @override
  String get searchSongsHint => 'Search songs, artists...';

  @override
  String get selectFolder => 'Select Folder';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get selectedDirectory => 'Selected Directory:';

  @override
  String get setMusicDirectory => 'Set Music Directory';

  @override
  String get setSyncFolder => 'Set Sync Folder';

  @override
  String get settings => 'Settings';

  @override
  String get setupMusicDirectory => 'Setup Music Directory';

  @override
  String get showAudioVisualizer => 'Show Audio Visualizer';

  @override
  String get showAudioVisualizerSubtitle =>
      'Animate audio wave visualizer inside player screen';

  @override
  String get showNotifications => 'Show Notifications';

  @override
  String get showNotificationsSubtitle =>
      'Required to show lockscreen & notification shade media playback controls.';

  @override
  String get shuffle => 'Shuffle';

  @override
  String get shufflePlay => 'Shuffle Play';

  @override
  String get sleepTimer => 'Sleep Timer';

  @override
  String songCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count songs',
      one: '1 song',
    );
    return '$_temp0';
  }

  @override
  String get songInfo => 'Song Info';

  @override
  String get songInformation => 'Song Information';

  @override
  String get songs => 'Songs';

  @override
  String get sort => 'Sort';

  @override
  String get sortAlbumsBy => 'Sort Albums By';

  @override
  String get sortArtistsBy => 'Sort Artists By';

  @override
  String get sortAscending => 'Sort Ascending';

  @override
  String get sortByAlbumCount => 'Album Count';

  @override
  String get sortByAlbumName => 'Album Name';

  @override
  String get sortByArtist => 'Artist';

  @override
  String get sortByArtistName => 'Artist Name';

  @override
  String get sortByDateFavorited => 'Date Favorited';

  @override
  String get sortByDuration => 'Duration';

  @override
  String get sortByName => 'Name';

  @override
  String get sortByPlaylistName => 'Playlist Name';

  @override
  String get sortByRecentlyAdded => 'Recently Added';

  @override
  String get sortBySongCount => 'Song Count';

  @override
  String get sortByTitle => 'Title';

  @override
  String get sortByTrackCount => 'Track Count';

  @override
  String get sortDescending => 'Sort Descending';

  @override
  String get sortPlaylistsBy => 'Sort Playlists By';

  @override
  String get sortSongsBy => 'Sort Songs By';

  @override
  String get sortSubtitle =>
      'Your sorting preference will be saved per tab and automatically applied on next startup.';

  @override
  String get sourceCode => 'Source Code';

  @override
  String get sourceCodeSubtitle => 'View the GitHub repository';

  @override
  String get startTimer => 'Start Timer';

  @override
  String get stats => 'Stats';

  @override
  String stopInX(String duration) {
    return 'Stop in $duration';
  }

  @override
  String syncDuration(String duration) {
    return ' in ${duration}ms';
  }

  @override
  String get syncExplanation =>
      'Sonora plays your files locally and offline. When you copy new tracks into this folder, run a sync below to add them to your library.';

  @override
  String get syncLibraryDatabase => 'Sync Library Database?';

  @override
  String get syncLibraryDatabaseSubtitle =>
      'It\'s been at least a month since your last library synchronization. Sonora runs offline—if you have loaded new music files into your device folder, run a sync now to discover and listen to them.';

  @override
  String get syncNow => 'Sync Now';

  @override
  String syncedXSongs(int count, String duration) {
    return 'Synced $count songs$duration.';
  }

  @override
  String get syncing => 'Syncing...';

  @override
  String get systemDefault => 'System Default';

  @override
  String get telegramContact => 'Telegram Contact';

  @override
  String get telegramContactSubtitle => 'Reach out via @emredev';

  @override
  String get thankYouTitle => 'Thank you';

  @override
  String thankYouTitleWithName(String name) {
    return 'Thank you, $name';
  }

  @override
  String get thankYouMessage =>
      'Thank you for supporting Sonora. You mean the world to me. I appreciate you and hope you enjoy Sonora as much as I do.';

  @override
  String get themeMode => 'Theme Mode';

  @override
  String get timer => 'Timer';

  @override
  String get titleFilters => 'Title Filters';

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tracks',
      one: '1 track',
    );
    return '$_temp0';
  }

  @override
  String get tryAgain => 'Try Again';

  @override
  String get upNext => 'Up next';

  @override
  String get upNextCaps => 'UP NEXT';

  @override
  String get updateAvailable => 'Update Available';

  @override
  String updateAvailableMessage(String version) {
    return 'Version $version is now available!';
  }

  @override
  String get updateCheckFailed =>
      'Failed to check for updates. Check your internet connection.';

  @override
  String get useGreetingTitle => 'Use Greeting Title';

  @override
  String get useGreetingTitleSubtitle =>
      'Show a time-based greeting on the home screen instead of the app name';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get viewStatistics => 'View Statistics';

  @override
  String get viewStatisticsSubtitle => 'See your playback history and stats';

  @override
  String get welcomeToSonora => 'Welcome to Sonora';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get yourName => 'Your Name';

  @override
  String get yourNameOptional => 'Your Name (Optional)';

  @override
  String get yourOwnPlaylist => 'Your own playlist';

  @override
  String get metadataGroup => 'Metadata';

  @override
  String get fileInfoGroup => 'File Info';

  @override
  String get audioPropertiesGroup => 'Audio Properties';

  @override
  String get titleLabel => 'Title';

  @override
  String get artistLabel => 'Artist';

  @override
  String get albumLabel => 'Album';

  @override
  String get trackLabel => 'Track';

  @override
  String get genreLabel => 'Genre';

  @override
  String get yearLabel => 'Year';

  @override
  String get durationLabel => 'Duration';

  @override
  String get filePathLabel => 'File Path';

  @override
  String get openFolder => 'Open Folder';

  @override
  String get openFolderError => 'Could not open folder';

  @override
  String get copyPath => 'Copy Path';

  @override
  String get shareFile => 'Share File';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get formatLabel => 'Format';

  @override
  String get bitrateLabel => 'Bitrate';

  @override
  String get sampleRateLabel => 'Sample Rate';

  @override
  String get mfxSuperSlowed => 'Super Slowed';

  @override
  String get mfxSlowed => 'Slowed';

  @override
  String get mfxNormal => 'Normal';

  @override
  String get mfxSpedUp => 'Sped Up';

  @override
  String get mfxNightcore => 'Nightcore';

  @override
  String get mfxSuperSpedUp => 'Super Sped Up';

  @override
  String mfxPercentSlower(String percent) {
    return '$percent% slower';
  }

  @override
  String mfxPercentFaster(String percent) {
    return '$percent% faster';
  }

  @override
  String mfxSpeedSubtitle(String speed) {
    return '${speed}x Speed';
  }

  @override
  String get customEqualizer => 'Custom Equalizer';

  @override
  String get eqFlat => 'Flat';

  @override
  String get eqPop => 'Pop';

  @override
  String get eqRock => 'Rock';

  @override
  String get eqJazz => 'Jazz';

  @override
  String get eqClassical => 'Classical';

  @override
  String get addToFavorites => 'Add to favorites';

  @override
  String get removeFromFavorites => 'Remove from favorites';

  @override
  String get noPlaylistsYet => 'No playlists yet';

  @override
  String get noPlaylistsYetSubtitle =>
      'Create custom playlists to group and organize your synced music files.';

  @override
  String get completeListens => 'Complete\nListens';

  @override
  String get skips => 'Skips';

  @override
  String get restarts => 'Restarts';

  @override
  String get funFacts => 'Fun Facts';

  @override
  String get firstSongPlayed => 'First Song Played';

  @override
  String get mostPlayedSong => 'Most Played Song';

  @override
  String get uniqueSongsPlayed => 'Unique Songs Played';

  @override
  String get shuffleSessions => 'Shuffle Sessions';

  @override
  String get mostActiveDay => 'Most Active Day';

  @override
  String get mostPlayedSongs => 'Most Played Songs';

  @override
  String get noSongStatsYet =>
      'No listening data yet.\nStart playing music to see your top songs!';

  @override
  String get mostPlayedAlbums => 'Most Played Albums';

  @override
  String get noAlbumStatsYet =>
      'No listening data yet.\nStart playing music to see your top albums!';

  @override
  String get mostPlayedArtists => 'Most Played Artists';

  @override
  String get noArtistStatsYet =>
      'No listening data yet.\nStart playing music to see your top artists!';

  @override
  String get mostPlayedPlaylists => 'Most Played Playlists';

  @override
  String get noPlaylistStatsYet =>
      'No listening data yet.\nPlay music from playlists to see them here!';

  @override
  String playsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plays',
      one: '1 play',
    );
    return '$_temp0';
  }

  @override
  String songsCountShort(int count) {
    return '$count songs';
  }

  @override
  String get importM3u => 'Import M3U';

  @override
  String get importedPlaylist => 'Playlist imported';

  @override
  String get playlistIsEmpty => 'Playlist is empty';

  @override
  String get playlistIsEmptySubtitle =>
      'Go to the Songs list and use the song menu to add music to this playlist.';

  @override
  String playlistDeleted(String name) {
    return 'Playlist \"$name\" deleted.';
  }

  @override
  String get chooseFolderSubtitle =>
      'Choose a folder directory on your device to scan and play music from.';

  @override
  String noMusicFilesInFolderSubtitle(String folder) {
    return 'Please put some audio files (e.g. .mp3, .m4a) in the folder:\n\n$folder';
  }

  @override
  String removedFromQueue(String title) {
    return 'Removed \"$title\" from queue';
  }

  @override
  String get nowPlaying => 'Now Playing';

  @override
  String get fromThisAlbum => 'From this album';

  @override
  String moreByArtist(String artist) {
    return 'More by $artist';
  }

  @override
  String savedPlaylist(String name) {
    return 'Saved $name';
  }

  @override
  String get collapse => 'Collapse';

  @override
  String get debugCacheInfo => 'Debug Cache Info';

  @override
  String get pauseOnDisconnect => 'Pause on Disconnect';

  @override
  String get pauseOnDisconnectSubtitle =>
      'Pause playback when headphones or Bluetooth disconnect';

  @override
  String get resumeOnConnect => 'Resume on Connect';

  @override
  String get resumeOnConnectSubtitle =>
      'Automatically resume playback when reconnecting audio device';

  @override
  String get sleepTimerFadeOut => 'Sleep Timer Fade Out';

  @override
  String get sleepTimerFadeOutSubtitle =>
      'Gradually reduce volume before timer ends';

  @override
  String get finishCurrentSong => 'Finish current song before sleeping';

  @override
  String get finishCurrentSongSubtitle =>
      'Wait for currently playing song to finish before stopping';

  @override
  String get off => 'Off';

  @override
  String get nowPlayingStyle => 'Now Playing Style';

  @override
  String get nowPlayingStyleSubtitle =>
      'Choose the visual design of the player screen';

  @override
  String get styleModern => 'Modern';

  @override
  String get styleVinyl => 'Vinyl Turntable';

  @override
  String get styleMinimalist => 'Minimalist';

  @override
  String secondsAbbr(int seconds) {
    return '${seconds}s';
  }

  @override
  String selectedCount(int count) {
    return '$count selected';
  }

  @override
  String get selectAll => 'Select All';

  @override
  String get deselectAll => 'Deselect All';

  @override
  String batchAddedToQueue(int count) {
    return 'Added $count songs to queue';
  }

  @override
  String batchAddedToPlayNext(int count) {
    return 'Added $count songs to play next';
  }

  @override
  String batchAddedToPlaylist(int count, String playlist) {
    return 'Added $count songs to $playlist';
  }

  @override
  String batchFavorited(int count) {
    return 'Added $count songs to favorites';
  }

  @override
  String batchUnfavorited(int count) {
    return 'Removed $count songs from favorites';
  }

  @override
  String batchRemovedFromPlaylist(int count, String playlist) {
    return 'Removed $count songs from $playlist';
  }

  @override
  String get share => 'Share';

  @override
  String get themeColorsHeader => 'Theme Colors & Accent';

  @override
  String get displayAndContrast => 'Display & Contrast';

  @override
  String get playerScreenAesthetics => 'Player Screen Aesthetics';

  @override
  String get wallpaperColorActive => 'Wallpaper Palette Active';

  @override
  String get colorSourceMaterialYou => 'Material You';

  @override
  String get colorSourceAlbumArt => 'Album Art';

  @override
  String get colorSourceCustom => 'Custom';

  @override
  String get colorSourceMaterialYouDesc =>
      'Theme colors are extracted from your system wallpaper (Android 12+)';

  @override
  String get colorSourceAlbumArtDesc =>
      'Theme colors dynamically adapt to the currently playing song\'s artwork';

  @override
  String get colorSourceCustomDesc =>
      'Theme colors use your chosen static accent color';

  @override
  String get fallbackColorHeader => 'Fallback Color (when no song is playing)';

  @override
  String get customColorHeader => 'Choose Accent Color';

  @override
  String get allSongs => 'All Songs';

  @override
  String get recentlyPlayed => 'Recently Played';

  @override
  String get recentlyPlayedActivitySubtitle => 'Songs you listened to recently';

  @override
  String get mostPlayed => 'Most Played';

  @override
  String get leastPlayed => 'Least Played';

  @override
  String get today => 'Today';

  @override
  String get thisWeek => 'This Week';

  @override
  String get noRecentlyPlayedSongs => 'No recently played songs';

  @override
  String get noRecentlyPlayedSongsSubtitle =>
      'Listen to a song for a little while and it will appear here.';

  @override
  String listensCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count listens',
      one: '1 listen',
      zero: 'Never played',
    );
    return '$_temp0';
  }

  @override
  String get backupRestore => 'Backup & restore';

  @override
  String get backupRestoreSubtitle =>
      'Save playlists, favorites, stats and settings to a file';

  @override
  String get backupContentsTitle => 'What\'s in a backup';

  @override
  String get backupContentsContent =>
      'Playlists, favorite songs, albums and artists, listening stats and your settings. Music files, playlist cover images and the library cache are not included; the library is rescanned on the new device.';

  @override
  String get backupExportTitle => 'Export backup';

  @override
  String get backupExportDescription =>
      'Save your personal data to a JSON file you can keep somewhere safe.';

  @override
  String get backupImportTitle => 'Restore backup';

  @override
  String get backupImportDescription =>
      'Load a Sonora backup file, for example after reinstalling the app or on a new phone.';

  @override
  String get backupExportSuccess => 'Backup saved';

  @override
  String get backupExportFailed => 'Could not save the backup';

  @override
  String get backupRestoreConfirmTitle => 'Restore this backup?';

  @override
  String backupRestoreConfirmContent(String date) {
    return 'Backup from $date.\n\n• Settings from the backup replace your current ones.\n• Playlists are merged. A playlist that exists in both is overwritten by the backup version.\n• Favorites are added to your current favorites.\n• Listening stats are replaced completely.\n\nSongs are matched to your current library. Songs that can\'t be found are skipped.';
  }

  @override
  String get backupRestoreAction => 'Restore';

  @override
  String get backupRestoreSuccess => 'Backup restored';

  @override
  String backupRestoredFavorites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favorite songs',
      one: '1 favorite song',
    );
    return '$_temp0';
  }

  @override
  String backupUnmatchedSongs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count songs not found in your library',
      one: '1 song not found in your library',
    );
    return '$_temp0';
  }

  @override
  String get backupErrorInvalidFile => 'This file is not a valid Sonora backup';

  @override
  String get backupErrorUnsupportedVersion =>
      'This backup was made by a newer version of Sonora. Update the app and try again.';

  @override
  String get backupErrorRestoreFailed => 'Could not restore the backup';

  @override
  String get replayGain => 'Volume levelling';

  @override
  String get replayGainSubtitle =>
      'Use ReplayGain tags to play tracks at a consistent loudness. Untagged tracks play unchanged.';

  @override
  String get replayGainTrack => 'Track';

  @override
  String get replayGainAlbum => 'Album';

  @override
  String get replayGainTrackGainLabel => 'Track gain';

  @override
  String get replayGainAlbumGainLabel => 'Album gain';

  @override
  String get backupErrorLibraryEmpty =>
      'Your music library is empty. Scan your music folder first, then try again.';

  @override
  String get backupErrorNoMatchingSongs =>
      'None of the songs in this backup are in your library. Check that the right music folder is selected and scanned.';

  @override
  String get backupErrorRolledBack =>
      'Could not restore the backup. Your previous data was kept.';

  @override
  String get backupErrorFilePicker =>
      'Could not open the file. Please try again.';

  @override
  String get backupRestartNeeded => 'Restart the app to see all changes';

  @override
  String get sleepTimerMusicStopsIn => 'Music stops in';

  @override
  String get sleepTimerFinishingSong => 'Finishing song...';

  @override
  String get sleepTimerDragHint => 'Drag to set timer (1 to 60 minutes)';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String sleepTimerRemaining(String time) {
    return '$time remaining';
  }

  @override
  String get endTimer => 'End timer';

  @override
  String get addMusic => 'Add music';

  @override
  String get addMusicHint =>
      'Add songs with the button below, or copy them into Sonora\'s folder in the Files app (On My iPhone > Sonora > Music).';

  @override
  String get kmpMigrationBadge => 'New successor';

  @override
  String get kmpMigrationTitle => 'Meet Sonora KMP';

  @override
  String get kmpMigrationSubtitle =>
      'Active development has moved to Sonora KMP, rebuilt with Kotlin Multiplatform.';

  @override
  String get kmpMigrationBody =>
      'Your music stays right where it is, and everything you love works the same way — now with a refreshed, more intuitive UI and lots of new features. You\'ll feel right at home.';

  @override
  String get kmpMigrationKeepBothNote =>
      'You can keep both apps installed, though they currently share the same icon. To avoid confusion, you can uninstall this older Sonora app once Sonora KMP is set up.';

  @override
  String get kmpMigrationInstalledTitle => 'Sonora KMP is installed!';

  @override
  String get kmpMigrationInstalledBody =>
      'You\'re ready to switch. Since both apps currently share the same icon, you can uninstall this older Sonora app now to avoid confusion — your music files will not be touched.';

  @override
  String get kmpMigrationInstallButton => 'Install Sonora KMP';

  @override
  String get kmpMigrationGetOnGithub => 'Get on GitHub';

  @override
  String get kmpMigrationViewOnGithub => 'View on GitHub';

  @override
  String get kmpMigrationOpenKmp => 'Open Sonora KMP';

  @override
  String get kmpMigrationUninstallOld => 'Uninstall old Sonora';

  @override
  String get kmpMigrationNotNow => 'Not now';

  @override
  String get kmpMigrationHideFor30Days => 'Hide for 30 days';

  @override
  String get kmpMigrationFetchingRelease => 'Finding latest release...';

  @override
  String kmpMigrationDownloading(int percent) {
    return 'Downloading Sonora KMP... $percent%';
  }

  @override
  String get kmpMigrationOpeningInstaller => 'Opening installer...';

  @override
  String get kmpMigrationInstallError =>
      'Could not download automatically. You can install Sonora KMP from GitHub instead.';

  @override
  String get kmpMigrationSettingsTitle => 'Switch to Sonora KMP';

  @override
  String get kmpMigrationSettingsSubtitle =>
      'Active development has moved to the new Kotlin Multiplatform app — same music, familiar experience, more features.';

  @override
  String get kmpMigrationSettingsInstalledSubtitle =>
      'Sonora KMP is installed on your device. Open it or remove this older version to avoid duplicate icons.';
}
