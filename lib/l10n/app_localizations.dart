import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
  ];

  /// No description provided for @aboutSonora.
  ///
  /// In en, this message translates to:
  /// **'About Sonora'**
  String get aboutSonora;

  /// No description provided for @accessAudioAndImageFiles.
  ///
  /// In en, this message translates to:
  /// **'Access Audio & Image Files'**
  String get accessAudioAndImageFiles;

  /// No description provided for @accessAudioSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Required to index audio tracks and scan local cover images (artist.jpg / cover.jpg) on your device.'**
  String get accessAudioSubtitle;

  /// No description provided for @activeSyncLocation.
  ///
  /// In en, this message translates to:
  /// **'Active sync location'**
  String get activeSyncLocation;

  /// No description provided for @addToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Add to playlist'**
  String get addToPlaylist;

  /// No description provided for @addToQueue.
  ///
  /// In en, this message translates to:
  /// **'Add to Queue'**
  String get addToQueue;

  /// No description provided for @albumCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 album} other{{count} albums}}'**
  String albumCount(int count);

  /// No description provided for @albums.
  ///
  /// In en, this message translates to:
  /// **'Albums'**
  String get albums;

  /// No description provided for @allPermissionsGranted.
  ///
  /// In en, this message translates to:
  /// **'All Permissions Granted'**
  String get allPermissionsGranted;

  /// No description provided for @alreadyOnLatest.
  ///
  /// In en, this message translates to:
  /// **'You are already on the latest version.'**
  String get alreadyOnLatest;

  /// No description provided for @amoledDark.
  ///
  /// In en, this message translates to:
  /// **'AMOLED Pure Black'**
  String get amoledDark;

  /// No description provided for @amoledDarkSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use pitch black backgrounds in dark mode instead of dark gray'**
  String get amoledDarkSubtitle;

  /// No description provided for @blurredBackgrounds.
  ///
  /// In en, this message translates to:
  /// **'Blurred backgrounds'**
  String get blurredBackgrounds;

  /// No description provided for @blurredBackgroundsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show a blurred cover behind the player and detail screens. Uses more GPU on weak phones'**
  String get blurredBackgroundsSubtitle;

  /// No description provided for @appDescription.
  ///
  /// In en, this message translates to:
  /// **'A beautiful local music player for Android, built with Flutter and Material 3 Expressive design.'**
  String get appDescription;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get appLanguage;

  /// App title
  ///
  /// In en, this message translates to:
  /// **'Sonora'**
  String get appTitle;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @appearanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Theme, colors, visualizer, local images'**
  String get appearanceSubtitle;

  /// No description provided for @arbLanguage.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get arbLanguage;

  /// No description provided for @artistCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 artist} other{{count} artists}}'**
  String artistCount(int count);

  /// No description provided for @artists.
  ///
  /// In en, this message translates to:
  /// **'Artists'**
  String get artists;

  /// No description provided for @autoCheckUpdates.
  ///
  /// In en, this message translates to:
  /// **'Automatically Check for Updates'**
  String get autoCheckUpdates;

  /// No description provided for @autoCheckUpdatesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check GitHub for releases every time the app opens'**
  String get autoCheckUpdatesSubtitle;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @cancelTimer.
  ///
  /// In en, this message translates to:
  /// **'Cancel Timer'**
  String get cancelTimer;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @changeCover.
  ///
  /// In en, this message translates to:
  /// **'Change Cover'**
  String get changeCover;

  /// No description provided for @changeFolder.
  ///
  /// In en, this message translates to:
  /// **'Change Folder'**
  String get changeFolder;

  /// No description provided for @changelogLabel.
  ///
  /// In en, this message translates to:
  /// **'Changelog:'**
  String get changelogLabel;

  /// No description provided for @changelogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View what\'s new'**
  String get changelogSubtitle;

  /// No description provided for @changelogTitle.
  ///
  /// In en, this message translates to:
  /// **'Changelog'**
  String get changelogTitle;

  /// No description provided for @checkForUpdates.
  ///
  /// In en, this message translates to:
  /// **'Check for Updates'**
  String get checkForUpdates;

  /// No description provided for @checkForUpdatesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check GitHub for a new release'**
  String get checkForUpdatesSubtitle;

  /// No description provided for @chooseMusicFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose the primary folder containing your audio tracks (MP3, FLAC, M4A, etc.) to build your initial library database.'**
  String get chooseMusicFolder;

  /// No description provided for @chooseSquareImage.
  ///
  /// In en, this message translates to:
  /// **'For best results, choose a square image.'**
  String get chooseSquareImage;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @communityAndSupport.
  ///
  /// In en, this message translates to:
  /// **'Community & Support'**
  String get communityAndSupport;

  /// No description provided for @configurePermissions.
  ///
  /// In en, this message translates to:
  /// **'Configure Permissions'**
  String get configurePermissions;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @createPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Create a playlist'**
  String get createPlaylist;

  /// No description provided for @customSpeed.
  ///
  /// In en, this message translates to:
  /// **'Custom Speed'**
  String get customSpeed;

  /// No description provided for @dangerZone.
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get dangerZone;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @dataManagement.
  ///
  /// In en, this message translates to:
  /// **'Data Management'**
  String get dataManagement;

  /// No description provided for @dateCreated.
  ///
  /// In en, this message translates to:
  /// **'Date Created'**
  String get dateCreated;

  /// No description provided for @dateModified.
  ///
  /// In en, this message translates to:
  /// **'Date Modified'**
  String get dateModified;

  /// No description provided for @defaultSleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Default Sleep Timer'**
  String get defaultSleepTimer;

  /// No description provided for @defaultSleepTimerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Default duration selected when opening the sleep timer'**
  String get defaultSleepTimerSubtitle;

  /// No description provided for @defaultStartPage.
  ///
  /// In en, this message translates to:
  /// **'Default Start Page'**
  String get defaultStartPage;

  /// No description provided for @defaultStartPageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Page to show when the app starts'**
  String get defaultStartPageSubtitle;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deletePlaylist.
  ///
  /// In en, this message translates to:
  /// **'Delete Playlist'**
  String get deletePlaylist;

  /// No description provided for @deletePlaylistConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? This cannot be undone.'**
  String deletePlaylistConfirmMessage(String name);

  /// No description provided for @deletePlaylistConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Playlist?'**
  String get deletePlaylistConfirmTitle;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @developerProfile.
  ///
  /// In en, this message translates to:
  /// **'Developer Profile'**
  String get developerProfile;

  /// No description provided for @developerProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check out yurtemre7 on GitHub'**
  String get developerProfileSubtitle;

  /// No description provided for @disableShuffle.
  ///
  /// In en, this message translates to:
  /// **'Disable shuffle'**
  String get disableShuffle;

  /// No description provided for @displayedAs.
  ///
  /// In en, this message translates to:
  /// **'Displayed As:'**
  String get displayedAs;

  /// No description provided for @editDescription.
  ///
  /// In en, this message translates to:
  /// **'Edit description'**
  String get editDescription;

  /// No description provided for @enableShuffle.
  ///
  /// In en, this message translates to:
  /// **'Enable shuffle'**
  String get enableShuffle;

  /// No description provided for @enterYourName.
  ///
  /// In en, this message translates to:
  /// **'Enter Your Name'**
  String get enterYourName;

  /// No description provided for @experimental.
  ///
  /// In en, this message translates to:
  /// **'Experimental'**
  String get experimental;

  /// No description provided for @exportToM3u.
  ///
  /// In en, this message translates to:
  /// **'Export to M3U'**
  String get exportToM3u;

  /// No description provided for @exportedPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Exported playlist: {name}'**
  String exportedPlaylist(String name);

  /// No description provided for @failedToExport.
  ///
  /// In en, this message translates to:
  /// **'Failed to export'**
  String get failedToExport;

  /// No description provided for @failedToLoadChangelog.
  ///
  /// In en, this message translates to:
  /// **'Failed to load changelog.'**
  String get failedToLoadChangelog;

  /// No description provided for @failedToSelectDirectory.
  ///
  /// In en, this message translates to:
  /// **'Failed to select directory. Please try again.'**
  String get failedToSelectDirectory;

  /// No description provided for @favoriteRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove Favorite'**
  String get favoriteRemove;

  /// No description provided for @favoriteSong.
  ///
  /// In en, this message translates to:
  /// **'Favorite Song'**
  String get favoriteSong;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @fileSize.
  ///
  /// In en, this message translates to:
  /// **'File Size'**
  String get fileSize;

  /// No description provided for @filterTitleArtist.
  ///
  /// In en, this message translates to:
  /// **'Remove artist from titles'**
  String get filterTitleArtist;

  /// No description provided for @filterTitleArtistSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hides \"Artist - \" from the beginning of song titles.'**
  String get filterTitleArtistSubtitle;

  /// No description provided for @filterTitleFeatures.
  ///
  /// In en, this message translates to:
  /// **'Remove (feat.) from titles'**
  String get filterTitleFeatures;

  /// No description provided for @filterTitleFeaturesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hides featured artists from the song title if present.'**
  String get filterTitleFeaturesSubtitle;

  /// No description provided for @formattingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Configure how song titles are displayed'**
  String get formattingSubtitle;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon, {name}'**
  String goodAfternoon(String name);

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening, {name}'**
  String goodEvening(String name);

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning, {name}'**
  String goodMorning(String name);

  /// No description provided for @infoSettings.
  ///
  /// In en, this message translates to:
  /// **'Info & Support'**
  String get infoSettings;

  /// No description provided for @infoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'About, updates, changelog, danger zone'**
  String get infoSubtitle;

  /// No description provided for @keepPlayingOnClose.
  ///
  /// In en, this message translates to:
  /// **'Keep playing on app close'**
  String get keepPlayingOnClose;

  /// No description provided for @keepPlayingOnCloseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep playing music in the background when swiped away'**
  String get keepPlayingOnCloseSubtitle;

  /// No description provided for @restoreLastPlayedSong.
  ///
  /// In en, this message translates to:
  /// **'Remember last played song'**
  String get restoreLastPlayedSong;

  /// No description provided for @restoreLastPlayedSongSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Automatically restore the last played song and queue when opening Sonora'**
  String get restoreLastPlayedSongSubtitle;

  /// No description provided for @lastSync.
  ///
  /// In en, this message translates to:
  /// **'Last Sync'**
  String get lastSync;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @libraryFormatting.
  ///
  /// In en, this message translates to:
  /// **'Library Formatting'**
  String get libraryFormatting;

  /// No description provided for @librarySync.
  ///
  /// In en, this message translates to:
  /// **'Library Sync'**
  String get librarySync;

  /// No description provided for @licenses.
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get licenses;

  /// No description provided for @licensesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open source licenses'**
  String get licensesSubtitle;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @listeningStatistics.
  ///
  /// In en, this message translates to:
  /// **'Listening Statistics'**
  String get listeningStatistics;

  /// No description provided for @lyrics.
  ///
  /// In en, this message translates to:
  /// **'Lyrics'**
  String get lyrics;

  /// No description provided for @lyricsCaps.
  ///
  /// In en, this message translates to:
  /// **'LYRICS'**
  String get lyricsCaps;

  /// No description provided for @madeWithLove.
  ///
  /// In en, this message translates to:
  /// **'Made with ❤️ by yurtemre'**
  String get madeWithLove;

  /// No description provided for @mfx.
  ///
  /// In en, this message translates to:
  /// **'MFX'**
  String get mfx;

  /// No description provided for @mfxBassBoosted.
  ///
  /// In en, this message translates to:
  /// **'Bass Boosted'**
  String get mfxBassBoosted;

  /// No description provided for @mfxBassBoostedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Strong low-frequency bump (+80%)'**
  String get mfxBassBoostedSubtitle;

  /// No description provided for @mfxLoFi.
  ///
  /// In en, this message translates to:
  /// **'Lo-Fi / Vintage Room'**
  String get mfxLoFi;

  /// No description provided for @mfxLoFiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Aggressive high-cut filter'**
  String get mfxLoFiSubtitle;

  /// No description provided for @mfxResetAll.
  ///
  /// In en, this message translates to:
  /// **'Reset All Effects'**
  String get mfxResetAll;

  /// No description provided for @mfxWarmth.
  ///
  /// In en, this message translates to:
  /// **'Warmth (Reverb)'**
  String get mfxWarmth;

  /// No description provided for @mfxWarmthSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Simulated via EQ (Bass boost, High cut)'**
  String get mfxWarmthSubtitle;

  /// No description provided for @mfxBluetoothPatch.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth Audio Device Patch'**
  String get mfxBluetoothPatch;

  /// No description provided for @mfxBluetoothPatchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Prevents volume drop and distortion in effects on Bluetooth headsets'**
  String get mfxBluetoothPatchSubtitle;

  /// No description provided for @minuteAbbr.
  ///
  /// In en, this message translates to:
  /// **'{min} min'**
  String minuteAbbr(int min);

  /// No description provided for @musicEffects.
  ///
  /// In en, this message translates to:
  /// **'Music Effects'**
  String get musicEffects;

  /// No description provided for @neverSynced.
  ///
  /// In en, this message translates to:
  /// **'Never synced'**
  String get neverSynced;

  /// No description provided for @nextTooltip.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextTooltip;

  /// No description provided for @noAlbumsFound.
  ///
  /// In en, this message translates to:
  /// **'No albums found'**
  String get noAlbumsFound;

  /// No description provided for @noArtistsFound.
  ///
  /// In en, this message translates to:
  /// **'No artists found'**
  String get noArtistsFound;

  /// No description provided for @noFavoritesYet.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet'**
  String get noFavoritesYet;

  /// No description provided for @noLyricsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No lyrics available'**
  String get noLyricsAvailable;

  /// No description provided for @noLyricsFound.
  ///
  /// In en, this message translates to:
  /// **'No lyrics found'**
  String get noLyricsFound;

  /// No description provided for @noMatchingAlbumsFound.
  ///
  /// In en, this message translates to:
  /// **'No matching albums found'**
  String get noMatchingAlbumsFound;

  /// No description provided for @noMatchingArtistsFound.
  ///
  /// In en, this message translates to:
  /// **'No matching artists found'**
  String get noMatchingArtistsFound;

  /// No description provided for @noMatchingPlaylistsFound.
  ///
  /// In en, this message translates to:
  /// **'No matching playlists found'**
  String get noMatchingPlaylistsFound;

  /// No description provided for @noMatchingSongsFound.
  ///
  /// In en, this message translates to:
  /// **'No matching songs found'**
  String get noMatchingSongsFound;

  /// No description provided for @noMusicFilesFound.
  ///
  /// In en, this message translates to:
  /// **'No music files found'**
  String get noMusicFilesFound;

  /// No description provided for @noRelatedSongs.
  ///
  /// In en, this message translates to:
  /// **'No related songs'**
  String get noRelatedSongs;

  /// No description provided for @onboardingDescription.
  ///
  /// In en, this message translates to:
  /// **'A premium offline music experience built with beautiful Material 3 Expressive elements.\n\nEnjoy fluid, stutter-free playback and fast background syncing.'**
  String get onboardingDescription;

  /// No description provided for @openGithubReleases.
  ///
  /// In en, this message translates to:
  /// **'Open GitHub Releases'**
  String get openGithubReleases;

  /// No description provided for @originalMetadata.
  ///
  /// In en, this message translates to:
  /// **'Original Metadata:'**
  String get originalMetadata;

  /// No description provided for @pauseOnDuck.
  ///
  /// In en, this message translates to:
  /// **'Pause on notifications'**
  String get pauseOnDuck;

  /// No description provided for @pauseOnDuckSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pause music instead of lowering volume when a notification arrives'**
  String get pauseOnDuckSubtitle;

  /// No description provided for @pauseTooltip.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pauseTooltip;

  /// No description provided for @permissionsExplained.
  ///
  /// In en, this message translates to:
  /// **'Permissions Explained'**
  String get permissionsExplained;

  /// No description provided for @permissionsExplanation.
  ///
  /// In en, this message translates to:
  /// **'To play and control your music, Sonora needs runtime authorization permissions from your device.'**
  String get permissionsExplanation;

  /// No description provided for @permissionsNeeded.
  ///
  /// In en, this message translates to:
  /// **'Permissions Needed'**
  String get permissionsNeeded;

  /// No description provided for @personalization.
  ///
  /// In en, this message translates to:
  /// **'Personalization'**
  String get personalization;

  /// No description provided for @placeLrcFile.
  ///
  /// In en, this message translates to:
  /// **'Place a .lrc or .txt file with the same name next to the audio file to load lyrics.'**
  String get placeLrcFile;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @playNext.
  ///
  /// In en, this message translates to:
  /// **'Play Next'**
  String get playNext;

  /// No description provided for @playTooltip.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get playTooltip;

  /// No description provided for @playback.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get playback;

  /// No description provided for @playbackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer, start page, background play'**
  String get playbackSubtitle;

  /// No description provided for @playlistCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 playlist} other{{count} playlists}}'**
  String playlistCount(int count);

  /// No description provided for @playlistName.
  ///
  /// In en, this message translates to:
  /// **'Playlist name'**
  String get playlistName;

  /// No description provided for @playlists.
  ///
  /// In en, this message translates to:
  /// **'Playlists'**
  String get playlists;

  /// No description provided for @plusOneMin.
  ///
  /// In en, this message translates to:
  /// **'+1 min'**
  String get plusOneMin;

  /// No description provided for @preferLocalArtistImages.
  ///
  /// In en, this message translates to:
  /// **'Prefer Local Artist Images'**
  String get preferLocalArtistImages;

  /// No description provided for @preferLocalArtistImagesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use local artist.jpg files from your music folders when available'**
  String get preferLocalArtistImagesSubtitle;

  /// No description provided for @presetSpeedAndPitch.
  ///
  /// In en, this message translates to:
  /// **'Preset Speed & Pitch'**
  String get presetSpeedAndPitch;

  /// No description provided for @preview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get preview;

  /// No description provided for @previousTooltip.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previousTooltip;

  /// No description provided for @privacyCardDataContent.
  ///
  /// In en, this message translates to:
  /// **'This app operates entirely offline and communicates with no servers, with the exception of checking GitHub for app updates. All of your library statistics, preferences, and playtime data stay strictly on your device and are never sent anywhere. \n\nYou can trust that your listening habits remain private.'**
  String get privacyCardDataContent;

  /// No description provided for @privacyCardDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Data is Yours'**
  String get privacyCardDataTitle;

  /// No description provided for @privacyCardDeleteDataContent.
  ///
  /// In en, this message translates to:
  /// **'You have full control. You can wipe all app settings, statistics, and caches instantly at any time from the Danger Zone located at the bottom of the Info & Support tab.'**
  String get privacyCardDeleteDataContent;

  /// No description provided for @privacyCardDeleteDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete All Data'**
  String get privacyCardDeleteDataTitle;

  /// No description provided for @privacyCardInternetContent.
  ///
  /// In en, this message translates to:
  /// **'Only used to fetch the latest release version and changelog from GitHub to notify you of available updates.'**
  String get privacyCardInternetContent;

  /// No description provided for @privacyCardInternetTitle.
  ///
  /// In en, this message translates to:
  /// **'Internet'**
  String get privacyCardInternetTitle;

  /// No description provided for @privacyCardNotificationsContent.
  ///
  /// In en, this message translates to:
  /// **'Used to display the media player controls in your notification shade and lock screen. A foreground service is required to keep the music playing continuously in the background when the app is closed.'**
  String get privacyCardNotificationsContent;

  /// No description provided for @privacyCardNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications & Foreground Service'**
  String get privacyCardNotificationsTitle;

  /// No description provided for @privacyCardStorageContent.
  ///
  /// In en, this message translates to:
  /// **'Used to scan your selected music folder for audio tracks and local artist/album artwork (e.g., artist.jpg or cover.png).\n\nTransparent Privacy Guarantee: Although Android prompts for \"Photos & Media\" access, Sonora strictly scans files inside your designated music directory. We NEVER read, inspect, or access your personal photo gallery, camera roll, or private images.'**
  String get privacyCardStorageContent;

  /// No description provided for @privacyCardStorageTitle.
  ///
  /// In en, this message translates to:
  /// **'Storage, Audio & Cover Images'**
  String get privacyCardStorageTitle;

  /// No description provided for @privacyCardWakeLockContent.
  ///
  /// In en, this message translates to:
  /// **'Prevents your device from sleeping and abruptly stopping the music playback while you are listening.'**
  String get privacyCardWakeLockContent;

  /// No description provided for @privacyCardWakeLockTitle.
  ///
  /// In en, this message translates to:
  /// **'Wake Lock'**
  String get privacyCardWakeLockTitle;

  /// No description provided for @privacySettings.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Permissions'**
  String get privacySettings;

  /// No description provided for @privacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Data management and required permissions'**
  String get privacySubtitle;

  /// No description provided for @queue.
  ///
  /// In en, this message translates to:
  /// **'Queue'**
  String get queue;

  /// No description provided for @queueEmpty.
  ///
  /// In en, this message translates to:
  /// **'Queue is empty'**
  String get queueEmpty;

  /// No description provided for @queueNOfM.
  ///
  /// In en, this message translates to:
  /// **'Queue ({current} of {total})'**
  String queueNOfM(int current, int total);

  /// No description provided for @scrollToCurrentTrack.
  ///
  /// In en, this message translates to:
  /// **'Scroll to current track'**
  String get scrollToCurrentTrack;

  /// No description provided for @rateLimitMessage.
  ///
  /// In en, this message translates to:
  /// **'GitHub API rate limit (60 requests/hour for anonymous requests) has been reached.\n\nPlease open the GitHub repository directly to check for new releases.'**
  String get rateLimitMessage;

  /// No description provided for @rateLimitTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate Limit Exceeded'**
  String get rateLimitTitle;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @related.
  ///
  /// In en, this message translates to:
  /// **'Related'**
  String get related;

  /// No description provided for @relatedCaps.
  ///
  /// In en, this message translates to:
  /// **'RELATED'**
  String get relatedCaps;

  /// No description provided for @removeCover.
  ///
  /// In en, this message translates to:
  /// **'Remove Cover'**
  String get removeCover;

  /// No description provided for @removeFromPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Remove from playlist'**
  String get removeFromPlaylist;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @renamePlaylist.
  ///
  /// In en, this message translates to:
  /// **'Rename Playlist'**
  String get renamePlaylist;

  /// No description provided for @repeatAll.
  ///
  /// In en, this message translates to:
  /// **'Repeat all'**
  String get repeatAll;

  /// No description provided for @repeatOff.
  ///
  /// In en, this message translates to:
  /// **'Repeat off'**
  String get repeatOff;

  /// No description provided for @repeatOne.
  ///
  /// In en, this message translates to:
  /// **'Repeat one'**
  String get repeatOne;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @resetAll.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetAll;

  /// No description provided for @resetApplication.
  ///
  /// In en, this message translates to:
  /// **'Reset Application'**
  String get resetApplication;

  /// No description provided for @resetApplicationConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete all imported audio files and clear your library. This cannot be undone.'**
  String get resetApplicationConfirmMessage;

  /// No description provided for @resetApplicationConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Application?'**
  String get resetApplicationConfirmTitle;

  /// No description provided for @resetApplicationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hold for 3 seconds to wipe all data.'**
  String get resetApplicationSubtitle;

  /// No description provided for @resetSpeed.
  ///
  /// In en, this message translates to:
  /// **'Reset to 1.0x'**
  String get resetSpeed;

  /// No description provided for @resetStatistics.
  ///
  /// In en, this message translates to:
  /// **'Reset Statistics'**
  String get resetStatistics;

  /// No description provided for @resetStatisticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Statistics?'**
  String get resetStatisticsTitle;

  /// No description provided for @resetStatisticsWarning.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete all your listening statistics, including total time, play counts, and top charts. This cannot be undone.'**
  String get resetStatisticsWarning;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saveAsPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Save as Playlist'**
  String get saveAsPlaylist;

  /// No description provided for @saveQueueAsPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Save Queue as Playlist'**
  String get saveQueueAsPlaylist;

  /// No description provided for @searchAlbumsHint.
  ///
  /// In en, this message translates to:
  /// **'Search albums...'**
  String get searchAlbumsHint;

  /// No description provided for @searchArtistsHint.
  ///
  /// In en, this message translates to:
  /// **'Search artists...'**
  String get searchArtistsHint;

  /// No description provided for @searchPlaylistsHint.
  ///
  /// In en, this message translates to:
  /// **'Search playlists...'**
  String get searchPlaylistsHint;

  /// No description provided for @searchSongsHint.
  ///
  /// In en, this message translates to:
  /// **'Search songs, artists...'**
  String get searchSongsHint;

  /// No description provided for @selectFolder.
  ///
  /// In en, this message translates to:
  /// **'Select Folder'**
  String get selectFolder;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @selectedDirectory.
  ///
  /// In en, this message translates to:
  /// **'Selected Directory:'**
  String get selectedDirectory;

  /// No description provided for @setMusicDirectory.
  ///
  /// In en, this message translates to:
  /// **'Set Music Directory'**
  String get setMusicDirectory;

  /// No description provided for @setSyncFolder.
  ///
  /// In en, this message translates to:
  /// **'Set Sync Folder'**
  String get setSyncFolder;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @setupMusicDirectory.
  ///
  /// In en, this message translates to:
  /// **'Setup Music Directory'**
  String get setupMusicDirectory;

  /// No description provided for @showAudioVisualizer.
  ///
  /// In en, this message translates to:
  /// **'Show Audio Visualizer'**
  String get showAudioVisualizer;

  /// No description provided for @showAudioVisualizerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Animate audio wave visualizer inside player screen'**
  String get showAudioVisualizerSubtitle;

  /// No description provided for @showNotifications.
  ///
  /// In en, this message translates to:
  /// **'Show Notifications'**
  String get showNotifications;

  /// No description provided for @showNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Required to show lockscreen & notification shade media playback controls.'**
  String get showNotificationsSubtitle;

  /// No description provided for @shuffle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get shuffle;

  /// No description provided for @shufflePlay.
  ///
  /// In en, this message translates to:
  /// **'Shuffle Play'**
  String get shufflePlay;

  /// No description provided for @sleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Sleep Timer'**
  String get sleepTimer;

  /// No description provided for @songCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 song} other{{count} songs}}'**
  String songCount(int count);

  /// No description provided for @songInfo.
  ///
  /// In en, this message translates to:
  /// **'Song Info'**
  String get songInfo;

  /// No description provided for @songInformation.
  ///
  /// In en, this message translates to:
  /// **'Song Information'**
  String get songInformation;

  /// No description provided for @songs.
  ///
  /// In en, this message translates to:
  /// **'Songs'**
  String get songs;

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// No description provided for @sortAlbumsBy.
  ///
  /// In en, this message translates to:
  /// **'Sort Albums By'**
  String get sortAlbumsBy;

  /// No description provided for @sortArtistsBy.
  ///
  /// In en, this message translates to:
  /// **'Sort Artists By'**
  String get sortArtistsBy;

  /// No description provided for @sortAscending.
  ///
  /// In en, this message translates to:
  /// **'Sort Ascending'**
  String get sortAscending;

  /// No description provided for @sortByAlbumCount.
  ///
  /// In en, this message translates to:
  /// **'Album Count'**
  String get sortByAlbumCount;

  /// No description provided for @sortByAlbumName.
  ///
  /// In en, this message translates to:
  /// **'Album Name'**
  String get sortByAlbumName;

  /// No description provided for @sortByArtist.
  ///
  /// In en, this message translates to:
  /// **'Artist'**
  String get sortByArtist;

  /// No description provided for @sortByArtistName.
  ///
  /// In en, this message translates to:
  /// **'Artist Name'**
  String get sortByArtistName;

  /// No description provided for @sortByDateFavorited.
  ///
  /// In en, this message translates to:
  /// **'Date Favorited'**
  String get sortByDateFavorited;

  /// No description provided for @sortByDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get sortByDuration;

  /// No description provided for @sortByName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sortByName;

  /// No description provided for @sortByPlaylistName.
  ///
  /// In en, this message translates to:
  /// **'Playlist Name'**
  String get sortByPlaylistName;

  /// No description provided for @sortByRecentlyAdded.
  ///
  /// In en, this message translates to:
  /// **'Recently Added'**
  String get sortByRecentlyAdded;

  /// No description provided for @sortBySongCount.
  ///
  /// In en, this message translates to:
  /// **'Song Count'**
  String get sortBySongCount;

  /// No description provided for @sortByTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get sortByTitle;

  /// No description provided for @sortByTrackCount.
  ///
  /// In en, this message translates to:
  /// **'Track Count'**
  String get sortByTrackCount;

  /// No description provided for @sortDescending.
  ///
  /// In en, this message translates to:
  /// **'Sort Descending'**
  String get sortDescending;

  /// No description provided for @sortPlaylistsBy.
  ///
  /// In en, this message translates to:
  /// **'Sort Playlists By'**
  String get sortPlaylistsBy;

  /// No description provided for @sortSongsBy.
  ///
  /// In en, this message translates to:
  /// **'Sort Songs By'**
  String get sortSongsBy;

  /// No description provided for @sortSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your sorting preference will be saved per tab and automatically applied on next startup.'**
  String get sortSubtitle;

  /// No description provided for @sourceCode.
  ///
  /// In en, this message translates to:
  /// **'Source Code'**
  String get sourceCode;

  /// No description provided for @sourceCodeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View the GitHub repository'**
  String get sourceCodeSubtitle;

  /// No description provided for @startTimer.
  ///
  /// In en, this message translates to:
  /// **'Start Timer'**
  String get startTimer;

  /// No description provided for @stats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get stats;

  /// No description provided for @stopInX.
  ///
  /// In en, this message translates to:
  /// **'Stop in {duration}'**
  String stopInX(String duration);

  /// No description provided for @syncDuration.
  ///
  /// In en, this message translates to:
  /// **' in {duration}ms'**
  String syncDuration(String duration);

  /// No description provided for @syncExplanation.
  ///
  /// In en, this message translates to:
  /// **'Sonora plays your files locally and offline. When you copy new tracks into this folder, run a sync below to add them to your library.'**
  String get syncExplanation;

  /// No description provided for @syncLibraryDatabase.
  ///
  /// In en, this message translates to:
  /// **'Sync Library Database?'**
  String get syncLibraryDatabase;

  /// No description provided for @syncLibraryDatabaseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'It\'s been at least a month since your last library synchronization. Sonora runs offline—if you have loaded new music files into your device folder, run a sync now to discover and listen to them.'**
  String get syncLibraryDatabaseSubtitle;

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync Now'**
  String get syncNow;

  /// No description provided for @syncedXSongs.
  ///
  /// In en, this message translates to:
  /// **'Synced {count} songs{duration}.'**
  String syncedXSongs(int count, String duration);

  /// No description provided for @syncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get syncing;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get systemDefault;

  /// No description provided for @telegramContact.
  ///
  /// In en, this message translates to:
  /// **'Telegram Contact'**
  String get telegramContact;

  /// No description provided for @telegramContactSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reach out via @emredev'**
  String get telegramContactSubtitle;

  /// No description provided for @thankYouTitle.
  ///
  /// In en, this message translates to:
  /// **'Thank you'**
  String get thankYouTitle;

  /// No description provided for @thankYouTitleWithName.
  ///
  /// In en, this message translates to:
  /// **'Thank you, {name}'**
  String thankYouTitleWithName(String name);

  /// No description provided for @thankYouMessage.
  ///
  /// In en, this message translates to:
  /// **'Thank you for supporting Sonora. You mean the world to me. I appreciate you and hope you enjoy Sonora as much as I do.'**
  String get thankYouMessage;

  /// No description provided for @themeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme Mode'**
  String get themeMode;

  /// No description provided for @timer.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get timer;

  /// No description provided for @titleFilters.
  ///
  /// In en, this message translates to:
  /// **'Title Filters'**
  String get titleFilters;

  /// No description provided for @trackCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 track} other{{count} tracks}}'**
  String trackCount(int count);

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @upNext.
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get upNext;

  /// No description provided for @upNextCaps.
  ///
  /// In en, this message translates to:
  /// **'UP NEXT'**
  String get upNextCaps;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Update Available'**
  String get updateAvailable;

  /// No description provided for @updateAvailableMessage.
  ///
  /// In en, this message translates to:
  /// **'Version {version} is now available!'**
  String updateAvailableMessage(String version);

  /// No description provided for @updateCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to check for updates. Check your internet connection.'**
  String get updateCheckFailed;

  /// No description provided for @useGreetingTitle.
  ///
  /// In en, this message translates to:
  /// **'Use Greeting Title'**
  String get useGreetingTitle;

  /// No description provided for @useGreetingTitleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show a time-based greeting on the home screen instead of the app name'**
  String get useGreetingTitleSubtitle;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String version(String version);

  /// No description provided for @viewStatistics.
  ///
  /// In en, this message translates to:
  /// **'View Statistics'**
  String get viewStatistics;

  /// No description provided for @viewStatisticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'See your playback history and stats'**
  String get viewStatisticsSubtitle;

  /// No description provided for @welcomeToSonora.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Sonora'**
  String get welcomeToSonora;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @yourName.
  ///
  /// In en, this message translates to:
  /// **'Your Name'**
  String get yourName;

  /// No description provided for @yourNameOptional.
  ///
  /// In en, this message translates to:
  /// **'Your Name (Optional)'**
  String get yourNameOptional;

  /// No description provided for @yourOwnPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Your own playlist'**
  String get yourOwnPlaylist;

  /// No description provided for @metadataGroup.
  ///
  /// In en, this message translates to:
  /// **'Metadata'**
  String get metadataGroup;

  /// No description provided for @fileInfoGroup.
  ///
  /// In en, this message translates to:
  /// **'File Info'**
  String get fileInfoGroup;

  /// No description provided for @audioPropertiesGroup.
  ///
  /// In en, this message translates to:
  /// **'Audio Properties'**
  String get audioPropertiesGroup;

  /// No description provided for @titleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get titleLabel;

  /// No description provided for @artistLabel.
  ///
  /// In en, this message translates to:
  /// **'Artist'**
  String get artistLabel;

  /// No description provided for @albumLabel.
  ///
  /// In en, this message translates to:
  /// **'Album'**
  String get albumLabel;

  /// No description provided for @trackLabel.
  ///
  /// In en, this message translates to:
  /// **'Track'**
  String get trackLabel;

  /// No description provided for @genreLabel.
  ///
  /// In en, this message translates to:
  /// **'Genre'**
  String get genreLabel;

  /// No description provided for @yearLabel.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get yearLabel;

  /// No description provided for @durationLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get durationLabel;

  /// No description provided for @filePathLabel.
  ///
  /// In en, this message translates to:
  /// **'File Path'**
  String get filePathLabel;

  /// No description provided for @openFolder.
  ///
  /// In en, this message translates to:
  /// **'Open Folder'**
  String get openFolder;

  /// No description provided for @openFolderError.
  ///
  /// In en, this message translates to:
  /// **'Could not open folder'**
  String get openFolderError;

  /// No description provided for @copyPath.
  ///
  /// In en, this message translates to:
  /// **'Copy Path'**
  String get copyPath;

  /// No description provided for @shareFile.
  ///
  /// In en, this message translates to:
  /// **'Share File'**
  String get shareFile;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @formatLabel.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get formatLabel;

  /// No description provided for @bitrateLabel.
  ///
  /// In en, this message translates to:
  /// **'Bitrate'**
  String get bitrateLabel;

  /// No description provided for @sampleRateLabel.
  ///
  /// In en, this message translates to:
  /// **'Sample Rate'**
  String get sampleRateLabel;

  /// No description provided for @mfxSuperSlowed.
  ///
  /// In en, this message translates to:
  /// **'Super Slowed'**
  String get mfxSuperSlowed;

  /// No description provided for @mfxSlowed.
  ///
  /// In en, this message translates to:
  /// **'Slowed'**
  String get mfxSlowed;

  /// No description provided for @mfxNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get mfxNormal;

  /// No description provided for @mfxSpedUp.
  ///
  /// In en, this message translates to:
  /// **'Sped Up'**
  String get mfxSpedUp;

  /// No description provided for @mfxNightcore.
  ///
  /// In en, this message translates to:
  /// **'Nightcore'**
  String get mfxNightcore;

  /// No description provided for @mfxSuperSpedUp.
  ///
  /// In en, this message translates to:
  /// **'Super Sped Up'**
  String get mfxSuperSpedUp;

  /// No description provided for @mfxPercentSlower.
  ///
  /// In en, this message translates to:
  /// **'{percent}% slower'**
  String mfxPercentSlower(String percent);

  /// No description provided for @mfxPercentFaster.
  ///
  /// In en, this message translates to:
  /// **'{percent}% faster'**
  String mfxPercentFaster(String percent);

  /// No description provided for @mfxSpeedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{speed}x Speed'**
  String mfxSpeedSubtitle(String speed);

  /// No description provided for @customEqualizer.
  ///
  /// In en, this message translates to:
  /// **'Custom Equalizer'**
  String get customEqualizer;

  /// No description provided for @eqFlat.
  ///
  /// In en, this message translates to:
  /// **'Flat'**
  String get eqFlat;

  /// No description provided for @eqPop.
  ///
  /// In en, this message translates to:
  /// **'Pop'**
  String get eqPop;

  /// No description provided for @eqRock.
  ///
  /// In en, this message translates to:
  /// **'Rock'**
  String get eqRock;

  /// No description provided for @eqJazz.
  ///
  /// In en, this message translates to:
  /// **'Jazz'**
  String get eqJazz;

  /// No description provided for @eqClassical.
  ///
  /// In en, this message translates to:
  /// **'Classical'**
  String get eqClassical;

  /// No description provided for @addToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get addToFavorites;

  /// No description provided for @removeFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get removeFromFavorites;

  /// No description provided for @noPlaylistsYet.
  ///
  /// In en, this message translates to:
  /// **'No playlists yet'**
  String get noPlaylistsYet;

  /// No description provided for @noPlaylistsYetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create custom playlists to group and organize your synced music files.'**
  String get noPlaylistsYetSubtitle;

  /// No description provided for @completeListens.
  ///
  /// In en, this message translates to:
  /// **'Complete\nListens'**
  String get completeListens;

  /// No description provided for @skips.
  ///
  /// In en, this message translates to:
  /// **'Skips'**
  String get skips;

  /// No description provided for @restarts.
  ///
  /// In en, this message translates to:
  /// **'Restarts'**
  String get restarts;

  /// No description provided for @funFacts.
  ///
  /// In en, this message translates to:
  /// **'Fun Facts'**
  String get funFacts;

  /// No description provided for @firstSongPlayed.
  ///
  /// In en, this message translates to:
  /// **'First Song Played'**
  String get firstSongPlayed;

  /// No description provided for @mostPlayedSong.
  ///
  /// In en, this message translates to:
  /// **'Most Played Song'**
  String get mostPlayedSong;

  /// No description provided for @uniqueSongsPlayed.
  ///
  /// In en, this message translates to:
  /// **'Unique Songs Played'**
  String get uniqueSongsPlayed;

  /// No description provided for @shuffleSessions.
  ///
  /// In en, this message translates to:
  /// **'Shuffle Sessions'**
  String get shuffleSessions;

  /// No description provided for @mostActiveDay.
  ///
  /// In en, this message translates to:
  /// **'Most Active Day'**
  String get mostActiveDay;

  /// No description provided for @mostPlayedSongs.
  ///
  /// In en, this message translates to:
  /// **'Most Played Songs'**
  String get mostPlayedSongs;

  /// No description provided for @noSongStatsYet.
  ///
  /// In en, this message translates to:
  /// **'No listening data yet.\nStart playing music to see your top songs!'**
  String get noSongStatsYet;

  /// No description provided for @mostPlayedAlbums.
  ///
  /// In en, this message translates to:
  /// **'Most Played Albums'**
  String get mostPlayedAlbums;

  /// No description provided for @noAlbumStatsYet.
  ///
  /// In en, this message translates to:
  /// **'No listening data yet.\nStart playing music to see your top albums!'**
  String get noAlbumStatsYet;

  /// No description provided for @mostPlayedArtists.
  ///
  /// In en, this message translates to:
  /// **'Most Played Artists'**
  String get mostPlayedArtists;

  /// No description provided for @noArtistStatsYet.
  ///
  /// In en, this message translates to:
  /// **'No listening data yet.\nStart playing music to see your top artists!'**
  String get noArtistStatsYet;

  /// No description provided for @mostPlayedPlaylists.
  ///
  /// In en, this message translates to:
  /// **'Most Played Playlists'**
  String get mostPlayedPlaylists;

  /// No description provided for @noPlaylistStatsYet.
  ///
  /// In en, this message translates to:
  /// **'No listening data yet.\nPlay music from playlists to see them here!'**
  String get noPlaylistStatsYet;

  /// No description provided for @playsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 play} other{{count} plays}}'**
  String playsCount(int count);

  /// No description provided for @songsCountShort.
  ///
  /// In en, this message translates to:
  /// **'{count} songs'**
  String songsCountShort(int count);

  /// No description provided for @importM3u.
  ///
  /// In en, this message translates to:
  /// **'Import M3U'**
  String get importM3u;

  /// No description provided for @importedPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Playlist imported'**
  String get importedPlaylist;

  /// No description provided for @playlistIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Playlist is empty'**
  String get playlistIsEmpty;

  /// No description provided for @playlistIsEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Go to the Songs list and use the song menu to add music to this playlist.'**
  String get playlistIsEmptySubtitle;

  /// No description provided for @playlistDeleted.
  ///
  /// In en, this message translates to:
  /// **'Playlist \"{name}\" deleted.'**
  String playlistDeleted(String name);

  /// No description provided for @chooseFolderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a folder directory on your device to scan and play music from.'**
  String get chooseFolderSubtitle;

  /// No description provided for @noMusicFilesInFolderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Please put some audio files (e.g. .mp3, .m4a) in the folder:\n\n{folder}'**
  String noMusicFilesInFolderSubtitle(String folder);

  /// No description provided for @removedFromQueue.
  ///
  /// In en, this message translates to:
  /// **'Removed \"{title}\" from queue'**
  String removedFromQueue(String title);

  /// No description provided for @nowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now Playing'**
  String get nowPlaying;

  /// No description provided for @fromThisAlbum.
  ///
  /// In en, this message translates to:
  /// **'From this album'**
  String get fromThisAlbum;

  /// No description provided for @moreByArtist.
  ///
  /// In en, this message translates to:
  /// **'More by {artist}'**
  String moreByArtist(String artist);

  /// No description provided for @savedPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Saved {name}'**
  String savedPlaylist(String name);

  /// No description provided for @collapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get collapse;

  /// No description provided for @debugCacheInfo.
  ///
  /// In en, this message translates to:
  /// **'Debug Cache Info'**
  String get debugCacheInfo;

  /// No description provided for @pauseOnDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Pause on Disconnect'**
  String get pauseOnDisconnect;

  /// No description provided for @pauseOnDisconnectSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pause playback when headphones or Bluetooth disconnect'**
  String get pauseOnDisconnectSubtitle;

  /// No description provided for @resumeOnConnect.
  ///
  /// In en, this message translates to:
  /// **'Resume on Connect'**
  String get resumeOnConnect;

  /// No description provided for @resumeOnConnectSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Automatically resume playback when reconnecting audio device'**
  String get resumeOnConnectSubtitle;

  /// No description provided for @sleepTimerFadeOut.
  ///
  /// In en, this message translates to:
  /// **'Sleep Timer Fade Out'**
  String get sleepTimerFadeOut;

  /// No description provided for @sleepTimerFadeOutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Gradually reduce volume before timer ends'**
  String get sleepTimerFadeOutSubtitle;

  /// No description provided for @finishCurrentSong.
  ///
  /// In en, this message translates to:
  /// **'Finish current song before sleeping'**
  String get finishCurrentSong;

  /// No description provided for @finishCurrentSongSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Wait for currently playing song to finish before stopping'**
  String get finishCurrentSongSubtitle;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @nowPlayingStyle.
  ///
  /// In en, this message translates to:
  /// **'Now Playing Style'**
  String get nowPlayingStyle;

  /// No description provided for @nowPlayingStyleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the visual design of the player screen'**
  String get nowPlayingStyleSubtitle;

  /// No description provided for @styleModern.
  ///
  /// In en, this message translates to:
  /// **'Modern'**
  String get styleModern;

  /// No description provided for @styleVinyl.
  ///
  /// In en, this message translates to:
  /// **'Vinyl Turntable'**
  String get styleVinyl;

  /// No description provided for @styleMinimalist.
  ///
  /// In en, this message translates to:
  /// **'Minimalist'**
  String get styleMinimalist;

  /// No description provided for @secondsAbbr.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String secondsAbbr(int seconds);

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String selectedCount(int count);

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectAll;

  /// No description provided for @deselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect All'**
  String get deselectAll;

  /// No description provided for @batchAddedToQueue.
  ///
  /// In en, this message translates to:
  /// **'Added {count} songs to queue'**
  String batchAddedToQueue(int count);

  /// No description provided for @batchAddedToPlayNext.
  ///
  /// In en, this message translates to:
  /// **'Added {count} songs to play next'**
  String batchAddedToPlayNext(int count);

  /// No description provided for @batchAddedToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Added {count} songs to {playlist}'**
  String batchAddedToPlaylist(int count, String playlist);

  /// No description provided for @batchFavorited.
  ///
  /// In en, this message translates to:
  /// **'Added {count} songs to favorites'**
  String batchFavorited(int count);

  /// No description provided for @batchUnfavorited.
  ///
  /// In en, this message translates to:
  /// **'Removed {count} songs from favorites'**
  String batchUnfavorited(int count);

  /// No description provided for @batchRemovedFromPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Removed {count} songs from {playlist}'**
  String batchRemovedFromPlaylist(int count, String playlist);

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @themeColorsHeader.
  ///
  /// In en, this message translates to:
  /// **'Theme Colors & Accent'**
  String get themeColorsHeader;

  /// No description provided for @displayAndContrast.
  ///
  /// In en, this message translates to:
  /// **'Display & Contrast'**
  String get displayAndContrast;

  /// No description provided for @playerScreenAesthetics.
  ///
  /// In en, this message translates to:
  /// **'Player Screen Aesthetics'**
  String get playerScreenAesthetics;

  /// No description provided for @wallpaperColorActive.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper Palette Active'**
  String get wallpaperColorActive;

  /// No description provided for @colorSourceMaterialYou.
  ///
  /// In en, this message translates to:
  /// **'Material You'**
  String get colorSourceMaterialYou;

  /// No description provided for @colorSourceAlbumArt.
  ///
  /// In en, this message translates to:
  /// **'Album Art'**
  String get colorSourceAlbumArt;

  /// No description provided for @colorSourceCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get colorSourceCustom;

  /// No description provided for @colorSourceMaterialYouDesc.
  ///
  /// In en, this message translates to:
  /// **'Theme colors are extracted from your system wallpaper (Android 12+)'**
  String get colorSourceMaterialYouDesc;

  /// No description provided for @colorSourceAlbumArtDesc.
  ///
  /// In en, this message translates to:
  /// **'Theme colors dynamically adapt to the currently playing song\'s artwork'**
  String get colorSourceAlbumArtDesc;

  /// No description provided for @colorSourceCustomDesc.
  ///
  /// In en, this message translates to:
  /// **'Theme colors use your chosen static accent color'**
  String get colorSourceCustomDesc;

  /// No description provided for @fallbackColorHeader.
  ///
  /// In en, this message translates to:
  /// **'Fallback Color (when no song is playing)'**
  String get fallbackColorHeader;

  /// No description provided for @customColorHeader.
  ///
  /// In en, this message translates to:
  /// **'Choose Accent Color'**
  String get customColorHeader;

  /// No description provided for @allSongs.
  ///
  /// In en, this message translates to:
  /// **'All Songs'**
  String get allSongs;

  /// No description provided for @recentlyPlayed.
  ///
  /// In en, this message translates to:
  /// **'Recently Played'**
  String get recentlyPlayed;

  /// No description provided for @recentlyPlayedActivitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Songs you listened to recently'**
  String get recentlyPlayedActivitySubtitle;

  /// No description provided for @mostPlayed.
  ///
  /// In en, this message translates to:
  /// **'Most Played'**
  String get mostPlayed;

  /// No description provided for @leastPlayed.
  ///
  /// In en, this message translates to:
  /// **'Least Played'**
  String get leastPlayed;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get thisWeek;

  /// No description provided for @noRecentlyPlayedSongs.
  ///
  /// In en, this message translates to:
  /// **'No recently played songs'**
  String get noRecentlyPlayedSongs;

  /// No description provided for @noRecentlyPlayedSongsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Listen to a song for a little while and it will appear here.'**
  String get noRecentlyPlayedSongsSubtitle;

  /// No description provided for @listensCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Never played} =1{1 listen} other{{count} listens}}'**
  String listensCount(int count);

  /// No description provided for @backupRestore.
  ///
  /// In en, this message translates to:
  /// **'Backup & restore'**
  String get backupRestore;

  /// No description provided for @backupRestoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save playlists, favorites, stats and settings to a file'**
  String get backupRestoreSubtitle;

  /// No description provided for @backupContentsTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s in a backup'**
  String get backupContentsTitle;

  /// No description provided for @backupContentsContent.
  ///
  /// In en, this message translates to:
  /// **'Playlists, favorite songs, albums and artists, listening stats and your settings. Music files, playlist cover images and the library cache are not included; the library is rescanned on the new device.'**
  String get backupContentsContent;

  /// No description provided for @backupExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export backup'**
  String get backupExportTitle;

  /// No description provided for @backupExportDescription.
  ///
  /// In en, this message translates to:
  /// **'Save your personal data to a JSON file you can keep somewhere safe.'**
  String get backupExportDescription;

  /// No description provided for @backupImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore backup'**
  String get backupImportTitle;

  /// No description provided for @backupImportDescription.
  ///
  /// In en, this message translates to:
  /// **'Load a Sonora backup file, for example after reinstalling the app or on a new phone.'**
  String get backupImportDescription;

  /// No description provided for @backupExportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Backup saved'**
  String get backupExportSuccess;

  /// No description provided for @backupExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the backup'**
  String get backupExportFailed;

  /// No description provided for @backupRestoreConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore this backup?'**
  String get backupRestoreConfirmTitle;

  /// No description provided for @backupRestoreConfirmContent.
  ///
  /// In en, this message translates to:
  /// **'Backup from {date}.\n\n• Settings from the backup replace your current ones.\n• Playlists are merged. A playlist that exists in both is overwritten by the backup version.\n• Favorites are added to your current favorites.\n• Listening stats are replaced completely.\n\nSongs are matched to your current library. Songs that can\'t be found are skipped.'**
  String backupRestoreConfirmContent(String date);

  /// No description provided for @backupRestoreAction.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get backupRestoreAction;

  /// No description provided for @backupRestoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Backup restored'**
  String get backupRestoreSuccess;

  /// No description provided for @backupRestoredFavorites.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 favorite song} other{{count} favorite songs}}'**
  String backupRestoredFavorites(int count);

  /// No description provided for @backupUnmatchedSongs.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 song not found in your library} other{{count} songs not found in your library}}'**
  String backupUnmatchedSongs(int count);

  /// No description provided for @backupErrorInvalidFile.
  ///
  /// In en, this message translates to:
  /// **'This file is not a valid Sonora backup'**
  String get backupErrorInvalidFile;

  /// No description provided for @backupErrorUnsupportedVersion.
  ///
  /// In en, this message translates to:
  /// **'This backup was made by a newer version of Sonora. Update the app and try again.'**
  String get backupErrorUnsupportedVersion;

  /// No description provided for @backupErrorRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not restore the backup'**
  String get backupErrorRestoreFailed;

  /// No description provided for @replayGain.
  ///
  /// In en, this message translates to:
  /// **'Volume levelling'**
  String get replayGain;

  /// No description provided for @replayGainSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use ReplayGain tags to play tracks at a consistent loudness. Untagged tracks play unchanged.'**
  String get replayGainSubtitle;

  /// No description provided for @replayGainTrack.
  ///
  /// In en, this message translates to:
  /// **'Track'**
  String get replayGainTrack;

  /// No description provided for @replayGainAlbum.
  ///
  /// In en, this message translates to:
  /// **'Album'**
  String get replayGainAlbum;

  /// No description provided for @replayGainTrackGainLabel.
  ///
  /// In en, this message translates to:
  /// **'Track gain'**
  String get replayGainTrackGainLabel;

  /// No description provided for @replayGainAlbumGainLabel.
  ///
  /// In en, this message translates to:
  /// **'Album gain'**
  String get replayGainAlbumGainLabel;

  /// No description provided for @backupErrorLibraryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your music library is empty. Scan your music folder first, then try again.'**
  String get backupErrorLibraryEmpty;

  /// No description provided for @backupErrorNoMatchingSongs.
  ///
  /// In en, this message translates to:
  /// **'None of the songs in this backup are in your library. Check that the right music folder is selected and scanned.'**
  String get backupErrorNoMatchingSongs;

  /// No description provided for @backupErrorRolledBack.
  ///
  /// In en, this message translates to:
  /// **'Could not restore the backup. Your previous data was kept.'**
  String get backupErrorRolledBack;

  /// No description provided for @backupErrorFilePicker.
  ///
  /// In en, this message translates to:
  /// **'Could not open the file. Please try again.'**
  String get backupErrorFilePicker;

  /// No description provided for @backupRestartNeeded.
  ///
  /// In en, this message translates to:
  /// **'Restart the app to see all changes'**
  String get backupRestartNeeded;

  /// No description provided for @sleepTimerMusicStopsIn.
  ///
  /// In en, this message translates to:
  /// **'Music stops in'**
  String get sleepTimerMusicStopsIn;

  /// No description provided for @sleepTimerFinishingSong.
  ///
  /// In en, this message translates to:
  /// **'Finishing song...'**
  String get sleepTimerFinishingSong;

  /// No description provided for @sleepTimerDragHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to set timer (1 to 60 minutes)'**
  String get sleepTimerDragHint;

  /// No description provided for @sleepTimerMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String sleepTimerMinutes(int minutes);

  /// No description provided for @sleepTimerRemaining.
  ///
  /// In en, this message translates to:
  /// **'{time} remaining'**
  String sleepTimerRemaining(String time);

  /// No description provided for @endTimer.
  ///
  /// In en, this message translates to:
  /// **'End timer'**
  String get endTimer;

  /// No description provided for @addMusic.
  ///
  /// In en, this message translates to:
  /// **'Add music'**
  String get addMusic;

  /// No description provided for @addMusicHint.
  ///
  /// In en, this message translates to:
  /// **'Add songs with the button below, or copy them into Sonora\'s folder in the Files app (On My iPhone > Sonora > Music).'**
  String get addMusicHint;

  /// No description provided for @kmpMigrationBadge.
  ///
  /// In en, this message translates to:
  /// **'New successor'**
  String get kmpMigrationBadge;

  /// No description provided for @kmpMigrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Meet Sonora KMP'**
  String get kmpMigrationTitle;

  /// No description provided for @kmpMigrationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Active development has moved to Sonora KMP, rebuilt with Kotlin Multiplatform.'**
  String get kmpMigrationSubtitle;

  /// No description provided for @kmpMigrationBody.
  ///
  /// In en, this message translates to:
  /// **'Your music stays right where it is, and everything you love works the same way — now with a refreshed, more intuitive UI and lots of new features. You\'ll feel right at home.'**
  String get kmpMigrationBody;

  /// No description provided for @kmpMigrationKeepBothNote.
  ///
  /// In en, this message translates to:
  /// **'You can keep both apps installed, though they currently share the same icon. To avoid confusion, you can uninstall this older Sonora app once Sonora KMP is set up.'**
  String get kmpMigrationKeepBothNote;

  /// No description provided for @kmpMigrationInstalledTitle.
  ///
  /// In en, this message translates to:
  /// **'Sonora KMP is installed!'**
  String get kmpMigrationInstalledTitle;

  /// No description provided for @kmpMigrationInstalledBody.
  ///
  /// In en, this message translates to:
  /// **'You\'re ready to switch. Since both apps currently share the same icon, you can uninstall this older Sonora app now to avoid confusion — your music files will not be touched.'**
  String get kmpMigrationInstalledBody;

  /// No description provided for @kmpMigrationInstallButton.
  ///
  /// In en, this message translates to:
  /// **'Install Sonora KMP'**
  String get kmpMigrationInstallButton;

  /// No description provided for @kmpMigrationGetOnGithub.
  ///
  /// In en, this message translates to:
  /// **'Get on GitHub'**
  String get kmpMigrationGetOnGithub;

  /// No description provided for @kmpMigrationViewOnGithub.
  ///
  /// In en, this message translates to:
  /// **'View on GitHub'**
  String get kmpMigrationViewOnGithub;

  /// No description provided for @kmpMigrationOpenKmp.
  ///
  /// In en, this message translates to:
  /// **'Open Sonora KMP'**
  String get kmpMigrationOpenKmp;

  /// No description provided for @kmpMigrationUninstallOld.
  ///
  /// In en, this message translates to:
  /// **'Uninstall old Sonora'**
  String get kmpMigrationUninstallOld;

  /// No description provided for @kmpMigrationNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get kmpMigrationNotNow;

  /// No description provided for @kmpMigrationHideFor30Days.
  ///
  /// In en, this message translates to:
  /// **'Hide for 30 days'**
  String get kmpMigrationHideFor30Days;

  /// No description provided for @kmpMigrationFetchingRelease.
  ///
  /// In en, this message translates to:
  /// **'Finding latest release...'**
  String get kmpMigrationFetchingRelease;

  /// No description provided for @kmpMigrationDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading Sonora KMP... {percent}%'**
  String kmpMigrationDownloading(int percent);

  /// No description provided for @kmpMigrationOpeningInstaller.
  ///
  /// In en, this message translates to:
  /// **'Opening installer...'**
  String get kmpMigrationOpeningInstaller;

  /// No description provided for @kmpMigrationInstallError.
  ///
  /// In en, this message translates to:
  /// **'Could not download automatically. You can install Sonora KMP from GitHub instead.'**
  String get kmpMigrationInstallError;

  /// No description provided for @kmpMigrationSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Switch to Sonora KMP'**
  String get kmpMigrationSettingsTitle;

  /// No description provided for @kmpMigrationSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Active development has moved to the new Kotlin Multiplatform app — same music, familiar experience, more features.'**
  String get kmpMigrationSettingsSubtitle;

  /// No description provided for @kmpMigrationSettingsInstalledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sonora KMP is installed on your device. Open it or remove this older version to avoid duplicate icons.'**
  String get kmpMigrationSettingsInstalledSubtitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
