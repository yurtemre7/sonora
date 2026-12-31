// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get aboutSonora => 'Sonoraについて';

  @override
  String get accessAudioAndImageFiles => '音声ファイルと画像ファイルへのアクセス';

  @override
  String get accessAudioSubtitle =>
      '音声トラックのインデックス作成と、ローカルのカバー画像（artist.jpg / cover.jpg）のスキャンに必要です。';

  @override
  String get activeSyncLocation => '現在の同期先';

  @override
  String get addToPlaylist => 'プレイリストに追加';

  @override
  String get addToQueue => 'キューに追加';

  @override
  String albumCount(int count) {
    return '$count件のアルバム';
  }

  @override
  String get albums => 'アルバム';

  @override
  String get allPermissionsGranted => 'すべての権限が許可されました';

  @override
  String get alreadyOnLatest => 'すでに最新バージョンです。';

  @override
  String get amoledDark => 'AMOLEDピュアブラック';

  @override
  String get amoledDarkSubtitle => 'ダークモード時に、ダークグレーではなく完全な黒背景を使用します';

  @override
  String get blurredBackgrounds => 'ぼかし背景';

  @override
  String get blurredBackgroundsSubtitle =>
      'プレーヤーと詳細画面の背後にぼかしたカバーを表示します。低性能な端末ではGPU負荷が高くなります';

  @override
  String get appDescription =>
      'FlutterとMaterial 3 Expressiveデザインで構築された、Android向けの美しいローカル音楽プレーヤーです。';

  @override
  String get appLanguage => 'アプリの言語';

  @override
  String get appTitle => 'Sonora';

  @override
  String get appearance => '外観';

  @override
  String get appearanceSubtitle => 'テーマ、カラー、ビジュアライザー、ローカル画像';

  @override
  String get arbLanguage => '日本語';

  @override
  String artistCount(int count) {
    return '$count人のアーティスト';
  }

  @override
  String get artists => 'アーティスト';

  @override
  String get autoCheckUpdates => '更新を自動確認';

  @override
  String get autoCheckUpdatesSubtitle => 'アプリ起動時にGitHubで新しいリリースを確認します';

  @override
  String get back => '戻る';

  @override
  String get cancel => 'キャンセル';

  @override
  String get cancelTimer => 'タイマーをキャンセル';

  @override
  String get change => '変更';

  @override
  String get changeCover => 'カバーを変更';

  @override
  String get changeFolder => 'フォルダを変更';

  @override
  String get changelogLabel => '更新履歴:';

  @override
  String get changelogSubtitle => '新機能を確認';

  @override
  String get changelogTitle => '更新履歴';

  @override
  String get checkForUpdates => '更新を確認';

  @override
  String get checkForUpdatesSubtitle => 'GitHubで新しいリリースを確認します';

  @override
  String get chooseMusicFolder =>
      '初回ライブラリを作成するため、音声ファイル（MP3、FLAC、M4Aなど）が含まれているメインフォルダを選択してください。';

  @override
  String get chooseSquareImage => '最適な表示のため、正方形の画像を選択してください。';

  @override
  String get close => '閉じる';

  @override
  String get communityAndSupport => 'コミュニティとサポート';

  @override
  String get configurePermissions => '権限を設定';

  @override
  String get create => '作成';

  @override
  String get createPlaylist => 'プレイリストを作成';

  @override
  String get customSpeed => 'カスタム速度';

  @override
  String get dangerZone => '危険な操作';

  @override
  String get dark => 'ダーク';

  @override
  String get dataManagement => 'データ管理';

  @override
  String get dateCreated => '作成日';

  @override
  String get dateModified => '更新日';

  @override
  String get defaultSleepTimer => 'デフォルトのスリープタイマー';

  @override
  String get defaultSleepTimerSubtitle => 'スリープタイマーを開いたときに最初に選択される時間です';

  @override
  String get defaultStartPage => 'デフォルトの開始ページ';

  @override
  String get defaultStartPageSubtitle => 'アプリ起動時に表示するページです';

  @override
  String get delete => '削除';

  @override
  String get deletePlaylist => 'プレイリストを削除';

  @override
  String deletePlaylistConfirmMessage(String name) {
    return '「$name」を削除しますか？ この操作は元に戻せません。';
  }

  @override
  String get deletePlaylistConfirmTitle => 'プレイリストを削除しますか？';

  @override
  String get description => '説明';

  @override
  String get developerProfile => '開発者プロフィール';

  @override
  String get developerProfileSubtitle => 'GitHubでyurtemre7を見る';

  @override
  String get disableShuffle => 'シャッフルをオフ';

  @override
  String get displayedAs => '表示形式:';

  @override
  String get editDescription => '説明を編集';

  @override
  String get enableShuffle => 'シャッフルをオン';

  @override
  String get enterYourName => '名前を入力';

  @override
  String get experimental => '実験的';

  @override
  String get exportToM3u => 'M3Uにエクスポート';

  @override
  String exportedPlaylist(String name) {
    return 'プレイリストをエクスポートしました: $name';
  }

  @override
  String get failedToExport => 'エクスポートに失敗しました';

  @override
  String get failedToLoadChangelog => '更新履歴を読み込めませんでした。';

  @override
  String get failedToSelectDirectory => 'フォルダを選択できませんでした。もう一度お試しください。';

  @override
  String get favoriteRemove => 'お気に入りから削除';

  @override
  String get favoriteSong => 'お気に入りの曲';

  @override
  String get favorites => 'お気に入り';

  @override
  String get fileSize => 'ファイルサイズ';

  @override
  String get filterTitleArtist => 'タイトル先頭のアーティスト名を削除';

  @override
  String get filterTitleArtistSubtitle => '曲名の先頭にある「Artist - 」を非表示にします。';

  @override
  String get filterTitleFeatures => 'タイトル内の（feat.）を削除';

  @override
  String get filterTitleFeaturesSubtitle => '曲名に含まれるフィーチャリング情報を非表示にします。';

  @override
  String get formattingSubtitle => '曲名の表示方法を設定します';

  @override
  String get getStarted => 'はじめる';

  @override
  String goodAfternoon(String name) {
    return '$nameさん、こんにちは';
  }

  @override
  String goodEvening(String name) {
    return '$nameさん、こんばんは';
  }

  @override
  String goodMorning(String name) {
    return '$nameさん、おはようございます';
  }

  @override
  String get infoSettings => '情報とサポート';

  @override
  String get infoSubtitle => 'アプリ情報、更新、更新履歴、危険な操作';

  @override
  String get keepPlayingOnClose => 'アプリ終了後も再生を継続';

  @override
  String get keepPlayingOnCloseSubtitle => 'アプリをスワイプして閉じても、バックグラウンドで再生を続けます';

  @override
  String get restoreLastPlayedSong => '最後に再生した曲を記憶';

  @override
  String get restoreLastPlayedSongSubtitle =>
      'Sonora起動時に最後に再生した曲とキューを自動的に復元します';

  @override
  String get lastSync => '最終同期';

  @override
  String get later => 'あとで';

  @override
  String get libraryFormatting => 'ライブラリの表示形式';

  @override
  String get librarySync => 'ライブラリ同期';

  @override
  String get licenses => 'ライセンス';

  @override
  String get licensesSubtitle => 'オープンソースライセンス';

  @override
  String get light => 'ライト';

  @override
  String get listeningStatistics => '再生統計';

  @override
  String get lyrics => '歌詞';

  @override
  String get lyricsCaps => '歌詞';

  @override
  String get madeWithLove => 'yurtemreが❤️を込めて制作';

  @override
  String get mfx => 'MFX';

  @override
  String get mfxBassBoosted => '低音強調';

  @override
  String get mfxBassBoostedSubtitle => '低音域を強くブーストします（+80%）';

  @override
  String get mfxLoFi => 'Lo‑Fi / ヴィンテージルーム';

  @override
  String get mfxLoFiSubtitle => '高域を大きくカットするフィルターです';

  @override
  String get mfxResetAll => 'すべてのエフェクトをリセット';

  @override
  String get mfxWarmth => '暖かみ（リバーブ）';

  @override
  String get mfxWarmthSubtitle => 'EQで再現します（低音ブースト、高域カット）';

  @override
  String get mfxBluetoothPatch => 'Bluetooth機器用パッチ';

  @override
  String get mfxBluetoothPatchSubtitle => 'Bluetoothイヤホンでの音量低下や歪みを防ぎます';

  @override
  String minuteAbbr(int min) {
    return '$min分';
  }

  @override
  String get musicEffects => '音響エフェクト';

  @override
  String get neverSynced => '一度も同期していません';

  @override
  String get nextTooltip => '次へ';

  @override
  String get noAlbumsFound => 'アルバムが見つかりません';

  @override
  String get noArtistsFound => 'アーティストが見つかりません';

  @override
  String get noFavoritesYet => 'お気に入りはまだありません';

  @override
  String get noLyricsAvailable => '利用可能な歌詞はありません';

  @override
  String get noLyricsFound => '歌詞が見つかりません';

  @override
  String get noMatchingAlbumsFound => '一致するアルバムが見つかりません';

  @override
  String get noMatchingArtistsFound => '一致するアーティストが見つかりません';

  @override
  String get noMatchingPlaylistsFound => '一致するプレイリストが見つかりません';

  @override
  String get noMatchingSongsFound => '一致する曲が見つかりません';

  @override
  String get noMusicFilesFound => '音楽ファイルが見つかりません';

  @override
  String get noRelatedSongs => '関連する曲はありません';

  @override
  String get onboardingDescription =>
      '美しいMaterial 3 Expressive要素で構築された、プレミアムなオフライン音楽体験です。\n\n滑らかで途切れのない再生と、高速なバックグラウンド同期をお楽しみください。';

  @override
  String get openGithubReleases => 'GitHub Releasesを開く';

  @override
  String get originalMetadata => '元のメタデータ:';

  @override
  String get pauseOnDuck => '通知時に一時停止';

  @override
  String get pauseOnDuckSubtitle => '通知が届いたとき、音量を下げる代わりに再生を一時停止します';

  @override
  String get pauseTooltip => '一時停止';

  @override
  String get permissionsExplained => '権限の説明';

  @override
  String get permissionsExplanation => '音楽を再生・操作するために、Sonoraは端末の実行時権限を必要とします。';

  @override
  String get permissionsNeeded => '必要な権限';

  @override
  String get personalization => 'パーソナライズ';

  @override
  String get placeLrcFile =>
      '歌詞を読み込むには、音声ファイルと同じ名前の .lrc または .txt ファイルを隣に配置してください。';

  @override
  String get play => '再生';

  @override
  String get playNext => '次に再生';

  @override
  String get playTooltip => '再生';

  @override
  String get playback => '再生';

  @override
  String get playbackSubtitle => 'スリープタイマー、開始ページ、バックグラウンド再生';

  @override
  String playlistCount(int count) {
    return '$count件のプレイリスト';
  }

  @override
  String get playlistName => 'プレイリスト名';

  @override
  String get playlists => 'プレイリスト';

  @override
  String get plusOneMin => '+1分';

  @override
  String get preferLocalArtistImages => 'ローカルのアーティスト画像を優先';

  @override
  String get preferLocalArtistImagesSubtitle =>
      '利用可能な場合、音楽フォルダ内の artist.jpg を優先して使用します';

  @override
  String get presetSpeedAndPitch => '速度とピッチのプリセット';

  @override
  String get preview => 'プレビュー';

  @override
  String get previousTooltip => '前へ';

  @override
  String get privacyCardDataContent =>
      'このアプリは完全にオフラインで動作し、アプリ更新の確認のためにGitHubへアクセスする場合を除き、いかなるサーバーとも通信しません。ライブラリ統計、設定、再生時間データはすべて端末内にのみ保存され、外部へ送信されることはありません。\n\nあなたの再生履歴やリスニング習慣はプライベートに保たれます。';

  @override
  String get privacyCardDataTitle => 'データはあなたのものです';

  @override
  String get privacyCardDeleteDataContent =>
      'すべてのデータは自分で管理できます。情報とサポートタブの最下部にある危険な操作から、アプリ設定、統計、キャッシュをいつでもすぐに削除できます。';

  @override
  String get privacyCardDeleteDataTitle => 'すべてのデータを削除';

  @override
  String get privacyCardInternetContent =>
      '利用可能な更新を通知するため、GitHubから最新リリースのバージョンと更新履歴を取得する目的でのみ使用されます。';

  @override
  String get privacyCardInternetTitle => 'インターネット';

  @override
  String get privacyCardNotificationsContent =>
      '通知シェードとロック画面にメディアプレーヤーの操作を表示するために使用されます。アプリを閉じてもバックグラウンドで音楽を継続再生するには、フォアグラウンドサービスが必要です。';

  @override
  String get privacyCardNotificationsTitle => '通知とフォアグラウンドサービス';

  @override
  String get privacyCardStorageContent =>
      '選択した音楽フォルダ内の音声トラックと、ローカルのアーティスト／アルバムアートワーク（例: artist.jpg や cover.png）をスキャンするために使用されます。\n\n明確なプライバシー保証: Androidでは「写真とメディア」へのアクセス許可が表示されますが、Sonoraがスキャンするのは指定された音楽ディレクトリ内のファイルに限られます。個人の写真ギャラリー、カメラロール、プライベート画像を読み取ったり、調べたり、アクセスしたりすることは決してありません。';

  @override
  String get privacyCardStorageTitle => 'ストレージ、音声、カバー画像';

  @override
  String get privacyCardWakeLockContent => '再生中に端末がスリープして、音楽再生が突然停止しないようにします。';

  @override
  String get privacyCardWakeLockTitle => 'Wake Lock';

  @override
  String get privacySettings => 'プライバシーと権限';

  @override
  String get privacySubtitle => 'データ管理と必要な権限';

  @override
  String get queue => 'キュー';

  @override
  String get queueEmpty => 'キューは空です';

  @override
  String queueNOfM(int current, int total) {
    return 'キュー（$current / $total）';
  }

  @override
  String get scrollToCurrentTrack => '現在の曲へスクロール';

  @override
  String get rateLimitMessage =>
      'GitHub APIのレート制限（匿名リクエストは1時間あたり60回）に達しました。\n\n新しいリリースを確認するには、GitHubリポジトリを直接開いてください。';

  @override
  String get rateLimitTitle => 'レート制限を超過しました';

  @override
  String get refresh => '更新';

  @override
  String get related => '関連';

  @override
  String get relatedCaps => '関連';

  @override
  String get removeCover => 'カバーを削除';

  @override
  String get removeFromPlaylist => 'プレイリストから削除';

  @override
  String get rename => '名前を変更';

  @override
  String get renamePlaylist => 'プレイリスト名を変更';

  @override
  String get repeatAll => 'すべてリピート';

  @override
  String get repeatOff => 'リピートオフ';

  @override
  String get repeatOne => '1曲リピート';

  @override
  String get reset => 'リセット';

  @override
  String get resetAll => 'リセット';

  @override
  String get resetApplication => 'アプリをリセット';

  @override
  String get resetApplicationConfirmMessage =>
      '取り込まれたすべての音声ファイルが完全に削除され、ライブラリが消去されます。この操作は元に戻せません。';

  @override
  String get resetApplicationConfirmTitle => 'アプリをリセットしますか？';

  @override
  String get resetApplicationSubtitle => '3秒間長押しすると、すべてのデータを削除します。';

  @override
  String get resetSpeed => '1.0xに戻す';

  @override
  String get resetStatistics => '統計をリセット';

  @override
  String get resetStatisticsTitle => '統計をリセットしますか？';

  @override
  String get resetStatisticsWarning =>
      '総再生時間、再生回数、トップチャートを含むすべての再生統計が完全に削除されます。この操作は元に戻せません。';

  @override
  String get save => '保存';

  @override
  String get saveAsPlaylist => 'プレイリストとして保存';

  @override
  String get saveQueueAsPlaylist => 'キューをプレイリストとして保存';

  @override
  String get searchAlbumsHint => 'アルバムを検索...';

  @override
  String get searchArtistsHint => 'アーティストを検索...';

  @override
  String get searchPlaylistsHint => 'プレイリストを検索...';

  @override
  String get searchSongsHint => '曲名、アーティストを検索...';

  @override
  String get selectFolder => 'フォルダを選択';

  @override
  String get selectLanguage => '言語を選択';

  @override
  String get selectedDirectory => '選択したディレクトリ:';

  @override
  String get setMusicDirectory => '音楽ディレクトリを設定';

  @override
  String get setSyncFolder => '同期フォルダを設定';

  @override
  String get settings => '設定';

  @override
  String get setupMusicDirectory => '音楽ディレクトリを設定';

  @override
  String get showAudioVisualizer => '音声ビジュアライザーを表示';

  @override
  String get showAudioVisualizerSubtitle =>
      'プレーヤー画面内で音声波形ビジュアライザーをアニメーション表示します';

  @override
  String get showNotifications => '通知を表示';

  @override
  String get showNotificationsSubtitle =>
      'ロック画面と通知シェードにメディア再生コントロールを表示するために必要です。';

  @override
  String get shuffle => 'シャッフル';

  @override
  String get shufflePlay => 'シャッフル再生';

  @override
  String get sleepTimer => 'スリープタイマー';

  @override
  String songCount(int count) {
    return '$count曲';
  }

  @override
  String get songInfo => '曲情報';

  @override
  String get songInformation => '曲の情報';

  @override
  String get songs => '曲';

  @override
  String get sort => '並び替え';

  @override
  String get sortAlbumsBy => 'アルバムの並び替え';

  @override
  String get sortArtistsBy => 'アーティストの並び替え';

  @override
  String get sortAscending => '昇順';

  @override
  String get sortByAlbumCount => 'アルバム数';

  @override
  String get sortByAlbumName => 'アルバム名';

  @override
  String get sortByArtist => 'アーティスト';

  @override
  String get sortByArtistName => 'アーティスト名';

  @override
  String get sortByDateFavorited => 'お気に入り追加日';

  @override
  String get sortByDuration => '再生時間';

  @override
  String get sortByName => '名前';

  @override
  String get sortByPlaylistName => 'プレイリスト名';

  @override
  String get sortByRecentlyAdded => '最近追加した順';

  @override
  String get sortBySongCount => '曲数';

  @override
  String get sortByTitle => 'タイトル';

  @override
  String get sortByTrackCount => 'トラック数';

  @override
  String get sortDescending => '降順';

  @override
  String get sortPlaylistsBy => 'プレイリストの並び替え';

  @override
  String get sortSongsBy => '曲の並び替え';

  @override
  String get sortSubtitle => '並び替え設定はタブごとに保存され、次回起動時に自動で適用されます。';

  @override
  String get sourceCode => 'ソースコード';

  @override
  String get sourceCodeSubtitle => 'GitHubリポジトリを見る';

  @override
  String get startTimer => 'タイマーを開始';

  @override
  String get stats => '統計';

  @override
  String stopInX(String duration) {
    return '$duration後に停止';
  }

  @override
  String syncDuration(String duration) {
    return '${duration}msで完了';
  }

  @override
  String get syncExplanation =>
      'Sonoraはファイルをローカルでオフライン再生します。このフォルダに新しい曲をコピーしたら、下の同期を実行してライブラリに追加してください。';

  @override
  String get syncLibraryDatabase => 'ライブラリデータベースを同期しますか？';

  @override
  String get syncLibraryDatabaseSubtitle =>
      '前回のライブラリ同期から少なくとも1か月が経過しています。Sonoraはオフラインで動作するため、端末のフォルダに新しい音楽ファイルを追加した場合は、今すぐ同期して見つけて再生してください。';

  @override
  String get syncNow => '今すぐ同期';

  @override
  String syncedXSongs(int count, String duration) {
    return '$count曲を同期しました$duration。';
  }

  @override
  String get syncing => '同期中...';

  @override
  String get systemDefault => 'システムのデフォルト';

  @override
  String get telegramContact => 'Telegram連絡先';

  @override
  String get telegramContactSubtitle => '@emredev に連絡';

  @override
  String get thankYouTitle => 'ありがとうございます';

  @override
  String thankYouTitleWithName(String name) {
    return '$nameさん、ありがとうございます';
  }

  @override
  String get thankYouMessage =>
      'Sonoraを応援していただき、本当にありがとうございます。使ってくださるあなたの存在は、私にとってかけがえのない宝物です。心から感謝しています。私が大好きなこのSonoraを、あなたにも同じように楽しんでいただけたら嬉しいです。';

  @override
  String get themeMode => 'テーマモード';

  @override
  String get timer => 'タイマー';

  @override
  String get titleFilters => 'タイトルフィルター';

  @override
  String trackCount(int count) {
    return '$countトラック';
  }

  @override
  String get tryAgain => '再試行';

  @override
  String get upNext => '次に再生';

  @override
  String get upNextCaps => '次に再生';

  @override
  String get updateAvailable => '更新があります';

  @override
  String updateAvailableMessage(String version) {
    return 'バージョン $version が利用可能です！';
  }

  @override
  String get updateCheckFailed => '更新の確認に失敗しました。インターネット接続を確認してください。';

  @override
  String get useGreetingTitle => 'あいさつタイトルを使用';

  @override
  String get useGreetingTitleSubtitle => 'ホーム画面でアプリ名の代わりに時間帯に応じたあいさつを表示します';

  @override
  String version(String version) {
    return 'バージョン $version';
  }

  @override
  String get viewStatistics => '統計を見る';

  @override
  String get viewStatisticsSubtitle => '再生履歴と統計を確認します';

  @override
  String get welcomeToSonora => 'Sonoraへようこそ';

  @override
  String get yesterday => '昨日';

  @override
  String get yourName => 'あなたの名前';

  @override
  String get yourNameOptional => 'あなたの名前（任意）';

  @override
  String get yourOwnPlaylist => '自分のプレイリスト';

  @override
  String get metadataGroup => 'メタデータ';

  @override
  String get fileInfoGroup => 'ファイル情報';

  @override
  String get audioPropertiesGroup => 'オーディオプロパティ';

  @override
  String get titleLabel => 'タイトル';

  @override
  String get artistLabel => 'アーティスト';

  @override
  String get albumLabel => 'アルバム';

  @override
  String get trackLabel => 'トラック';

  @override
  String get genreLabel => 'ジャンル';

  @override
  String get yearLabel => '年';

  @override
  String get durationLabel => '再生時間';

  @override
  String get filePathLabel => 'ファイルパス';

  @override
  String get openFolder => 'フォルダを開く';

  @override
  String get openFolderError => 'フォルダを開けませんでした';

  @override
  String get copyPath => 'パスをコピー';

  @override
  String get shareFile => 'ファイルを共有';

  @override
  String get copiedToClipboard => 'クリップボードにコピーしました';

  @override
  String get formatLabel => 'フォーマット';

  @override
  String get bitrateLabel => 'ビットレート';

  @override
  String get sampleRateLabel => 'サンプルレート';

  @override
  String get mfxSuperSlowed => 'スーパースロード';

  @override
  String get mfxSlowed => 'スロード';

  @override
  String get mfxNormal => 'ノーマル';

  @override
  String get mfxSpedUp => 'スピードアップ';

  @override
  String get mfxNightcore => 'ナイトコア';

  @override
  String get mfxSuperSpedUp => 'スーパースピードアップ';

  @override
  String mfxPercentSlower(String percent) {
    return '$percent% スロー';
  }

  @override
  String mfxPercentFaster(String percent) {
    return '$percent% ファスト';
  }

  @override
  String mfxSpeedSubtitle(String speed) {
    return '${speed}x スピード';
  }

  @override
  String get customEqualizer => 'カスタムイコライザー';

  @override
  String get eqFlat => 'フラット';

  @override
  String get eqPop => 'ポップ';

  @override
  String get eqRock => 'ロック';

  @override
  String get eqJazz => 'ジャズ';

  @override
  String get eqClassical => 'クラシック';

  @override
  String get addToFavorites => 'お気に入りに追加';

  @override
  String get removeFromFavorites => 'お気に入りから削除';

  @override
  String get noPlaylistsYet => 'プレイリストがまだありません';

  @override
  String get noPlaylistsYetSubtitle =>
      '同期した音楽ファイルをグループ化して整理するためにカスタムプレイリストを作成しましょう。';

  @override
  String get completeListens => '完奏回数';

  @override
  String get skips => 'スキップ数';

  @override
  String get restarts => '再開数';

  @override
  String get funFacts => 'ファンファクト';

  @override
  String get firstSongPlayed => '最初に再生した曲';

  @override
  String get mostPlayedSong => '最も再生した曲';

  @override
  String get uniqueSongsPlayed => '再生したユニークな曲';

  @override
  String get shuffleSessions => 'シャッフルセッション';

  @override
  String get mostActiveDay => '最もアクティブな曜日';

  @override
  String get mostPlayedSongs => '再生数の多い曲';

  @override
  String get noSongStatsYet => '再生データがまだありません。\n音楽を聴き始めると、ここにトップ曲が表示されます！';

  @override
  String get mostPlayedAlbums => '再生数の多いアルバム';

  @override
  String get noAlbumStatsYet => '再生データがまだありません。\n音楽を聴き始めると、ここにトップアルバムが表示されます！';

  @override
  String get mostPlayedArtists => '再生数の多いアーティスト';

  @override
  String get noArtistStatsYet =>
      '再生データがまだありません。\n音楽を聴き始めると、ここにトップアーティストが表示されます！';

  @override
  String get mostPlayedPlaylists => '再生数の多いプレイリスト';

  @override
  String get noPlaylistStatsYet =>
      '再生データがまだありません。\nプレイリストから音楽を再生すると、ここに表示されます！';

  @override
  String playsCount(int count) {
    return '$count 回再生';
  }

  @override
  String songsCountShort(int count) {
    return '$count 曲';
  }

  @override
  String get importM3u => 'M3Uからインポート';

  @override
  String get importedPlaylist => 'プレイリストをインポートしました';

  @override
  String get playlistIsEmpty => 'プレイリストは空です';

  @override
  String get playlistIsEmptySubtitle => '曲一覧に移動し、曲メニューからこのプレイリストに音楽を追加してください。';

  @override
  String playlistDeleted(String name) {
    return 'プレイリスト「$name」を削除しました。';
  }

  @override
  String get chooseFolderSubtitle => '端末内のフォルダを選択して、音楽をスキャン・再生します。';

  @override
  String noMusicFilesInFolderSubtitle(String folder) {
    return 'フォルダに音声ファイル（.mp3, .m4aなど）を配置してください:\n\n$folder';
  }

  @override
  String removedFromQueue(String title) {
    return '「$title」をキューから削除しました';
  }

  @override
  String get nowPlaying => '再生中';

  @override
  String get fromThisAlbum => 'このアルバムから';

  @override
  String moreByArtist(String artist) {
    return '$artistのその他の曲';
  }

  @override
  String savedPlaylist(String name) {
    return '「$name」を保存しました';
  }

  @override
  String get collapse => '折りたたむ';

  @override
  String get debugCacheInfo => 'デバッグキャッシュ情報';

  @override
  String get pauseOnDisconnect => '切断時に一時停止';

  @override
  String get pauseOnDisconnectSubtitle => 'ヘッドフォンやBluetoothが切断されたときに再生を一時停止します';

  @override
  String get resumeOnConnect => '再接続時に再開';

  @override
  String get resumeOnConnectSubtitle => 'オーディオ機器の再接続時に自動的に再生を再開します';

  @override
  String get sleepTimerFadeOut => 'スリープタイマーのフェードアウト';

  @override
  String get sleepTimerFadeOutSubtitle => 'タイマー終了前に徐々に音量を下げます';

  @override
  String get finishCurrentSong => 'スリープ前に現在の曲を最後まで再生';

  @override
  String get finishCurrentSongSubtitle => '停止する前に再生中の曲が終わるのを待ちます';

  @override
  String get off => 'オフ';

  @override
  String get nowPlayingStyle => '再生中画面のスタイル';

  @override
  String get nowPlayingStyleSubtitle => 'プレーヤー画面のデザインを選択します';

  @override
  String get styleModern => 'モダン';

  @override
  String get styleVinyl => 'レコード盤';

  @override
  String get styleMinimalist => 'ミニマリスト';

  @override
  String secondsAbbr(int seconds) {
    return '$seconds秒';
  }

  @override
  String selectedCount(int count) {
    return '$count曲 選択中';
  }

  @override
  String get selectAll => 'すべて選択';

  @override
  String get deselectAll => '選択を解除';

  @override
  String batchAddedToQueue(int count) {
    return '$count曲をキューに追加しました';
  }

  @override
  String batchAddedToPlayNext(int count) {
    return '$count曲を次に再生に追加しました';
  }

  @override
  String batchAddedToPlaylist(int count, String playlist) {
    return '$count曲を「$playlist」に追加しました';
  }

  @override
  String batchFavorited(int count) {
    return '$count曲をお気に入りに追加しました';
  }

  @override
  String batchUnfavorited(int count) {
    return '$count曲をお気に入りから削除しました';
  }

  @override
  String batchRemovedFromPlaylist(int count, String playlist) {
    return '$count曲を「$playlist」から削除しました';
  }

  @override
  String get share => '共有';

  @override
  String get themeColorsHeader => 'テーマカラーとアクセント';

  @override
  String get displayAndContrast => 'ディスプレイとコントラスト';

  @override
  String get playerScreenAesthetics => '再生画面の表示設定';

  @override
  String get wallpaperColorActive => '壁紙パレット適用中';

  @override
  String get colorSourceMaterialYou => 'Material You';

  @override
  String get colorSourceAlbumArt => 'アルバム';

  @override
  String get colorSourceCustom => 'カスタム';

  @override
  String get colorSourceMaterialYouDesc =>
      'システムの壁紙からテーマカラーを抽出します（Android 12以降）';

  @override
  String get colorSourceAlbumArtDesc => '再生中のアルバムアートに合わせてテーマカラーを自動調整します';

  @override
  String get colorSourceCustomDesc => '選択したアクセントカラーを常に使用します';

  @override
  String get fallbackColorHeader => '待機時のフォールバックカラー';

  @override
  String get customColorHeader => 'アクセントカラーの選択';

  @override
  String get allSongs => 'すべての曲';

  @override
  String get recentlyPlayed => '最近再生した曲';

  @override
  String get recentlyPlayedActivitySubtitle => '最近聴いた曲を表示します';

  @override
  String get mostPlayed => '再生回数の多い順';

  @override
  String get leastPlayed => '再生回数の少ない順';

  @override
  String get today => '今日';

  @override
  String get thisWeek => '今週';

  @override
  String get noRecentlyPlayedSongs => '最近再生した曲はありません';

  @override
  String get noRecentlyPlayedSongsSubtitle => '曲をしばらく聴くと、ここに表示されます。';

  @override
  String listensCount(int count) {
    return '$count 回再生';
  }

  @override
  String get backupRestore => 'バックアップと復元';

  @override
  String get backupRestoreSubtitle => 'プレイリスト、お気に入り、統計、設定をファイルに保存';

  @override
  String get backupContentsTitle => 'バックアップの内容';

  @override
  String get backupContentsContent =>
      'プレイリスト、お気に入りの曲・アルバム・アーティスト、再生統計、各種設定が含まれます。音楽ファイル、プレイリストのカバー画像、ライブラリのキャッシュは含まれません。新しい端末ではライブラリが再スキャンされます。';

  @override
  String get backupExportTitle => 'バックアップを書き出す';

  @override
  String get backupExportDescription => '個人データをJSONファイルに保存します。安全な場所に保管してください。';

  @override
  String get backupImportTitle => 'バックアップから復元';

  @override
  String get backupImportDescription =>
      'アプリの再インストール後や新しいスマートフォンで、Sonoraのバックアップファイルを読み込みます。';

  @override
  String get backupExportSuccess => 'バックアップを保存しました';

  @override
  String get backupExportFailed => 'バックアップを保存できませんでした';

  @override
  String get backupRestoreConfirmTitle => 'このバックアップを復元しますか？';

  @override
  String backupRestoreConfirmContent(String date) {
    return '$date のバックアップです。\n\n• バックアップの設定で現在の設定を上書きします。\n• プレイリストは統合されます。両方にあるプレイリストはバックアップの内容で上書きされます。\n• お気に入りは現在のお気に入りに追加されます。\n• 再生統計はすべて置き換えられます。\n\n曲は現在のライブラリと照合され、見つからない曲はスキップされます。';
  }

  @override
  String get backupRestoreAction => '復元';

  @override
  String get backupRestoreSuccess => 'バックアップを復元しました';

  @override
  String backupRestoredFavorites(int count) {
    return 'お気に入りの曲 $count曲';
  }

  @override
  String backupUnmatchedSongs(int count) {
    return 'ライブラリに見つからない曲 $count曲';
  }

  @override
  String get backupErrorInvalidFile => '有効なSonoraのバックアップファイルではありません';

  @override
  String get backupErrorUnsupportedVersion =>
      'このバックアップは新しいバージョンのSonoraで作成されています。アプリを更新してから再度お試しください。';

  @override
  String get backupErrorRestoreFailed => 'バックアップを復元できませんでした';

  @override
  String get replayGain => '音量の均一化';

  @override
  String get replayGainSubtitle =>
      'ReplayGainタグを使って曲ごとの音量差をそろえます。タグのない曲はそのまま再生されます';

  @override
  String get replayGainTrack => 'トラック';

  @override
  String get replayGainAlbum => 'アルバム';

  @override
  String get replayGainTrackGainLabel => 'トラックゲイン';

  @override
  String get replayGainAlbumGainLabel => 'アルバムゲイン';

  @override
  String get backupErrorLibraryEmpty =>
      '音楽ライブラリが空です。先に音楽フォルダをスキャンしてから、もう一度お試しください。';

  @override
  String get backupErrorNoMatchingSongs =>
      'このバックアップの曲がライブラリに1曲も見つかりません。正しい音楽フォルダが選択・スキャンされているか確認してください。';

  @override
  String get backupErrorRolledBack => 'バックアップを復元できませんでした。以前のデータはそのまま保持されています。';

  @override
  String get backupErrorFilePicker => 'ファイルを開けませんでした。もう一度お試しください。';

  @override
  String get backupRestartNeeded => 'すべての変更を反映するにはアプリを再起動してください';

  @override
  String get sleepTimerMusicStopsIn => '停止まで';

  @override
  String get sleepTimerFinishingSong => '曲を最後まで再生中…';

  @override
  String get sleepTimerDragHint => 'ドラッグしてタイマーを設定（1〜60分）';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String sleepTimerRemaining(String time) {
    return '残り$time';
  }

  @override
  String get endTimer => 'タイマーを終了';

  @override
  String get addMusic => '音楽を追加';

  @override
  String get addMusicHint =>
      '下のボタンで曲を追加するか、「ファイル」アプリの「このiPhone内 > Sonora > Music」にコピーしてください。';

  @override
  String get kmpMigrationBadge => '新しい後継アプリ';

  @override
  String get kmpMigrationTitle => 'Sonora KMP が登場';

  @override
  String get kmpMigrationSubtitle =>
      '今後の開発は Kotlin Multiplatform で刷新された Sonora KMP に移行しました。';

  @override
  String get kmpMigrationBody =>
      '音楽ライブラリはそのままで、使い慣れた機能も変わりません。より直感的な新しいUIと多くの新機能を備え、これまで通り安心してお使いいただけます。';

  @override
  String get kmpMigrationKeepBothNote =>
      '両方のアプリを残すこともできますが、現在は同じアイコンが使われています。混乱を避けるため、Sonora KMP の準備ができたら古い Sonora をアンインストールすることをおすすめします。';

  @override
  String get kmpMigrationInstalledTitle => 'Sonora KMP をインストールしました！';

  @override
  String get kmpMigrationInstalledBody =>
      '移行の準備が整いました。現在は両方のアプリで同じアイコンが使われているため、混乱を避けるには古い Sonora をアンインストールしてください。音楽ファイルは削除されません。';

  @override
  String get kmpMigrationInstallButton => 'Sonora KMP をインストール';

  @override
  String get kmpMigrationGetOnGithub => 'GitHub で入手';

  @override
  String get kmpMigrationViewOnGithub => 'GitHub で見る';

  @override
  String get kmpMigrationOpenKmp => 'Sonora KMP を開く';

  @override
  String get kmpMigrationUninstallOld => '古い Sonora をアンインストール';

  @override
  String get kmpMigrationNotNow => 'あとで';

  @override
  String get kmpMigrationHideFor30Days => '30日間非表示にする';

  @override
  String get kmpMigrationFetchingRelease => '最新リリースを確認中...';

  @override
  String kmpMigrationDownloading(int percent) {
    return 'Sonora KMP をダウンロード中... $percent%';
  }

  @override
  String get kmpMigrationOpeningInstaller => 'インストーラーを起動中...';

  @override
  String get kmpMigrationInstallError =>
      '自動ダウンロードできませんでした。GitHub から Sonora KMP をインストールしてください。';

  @override
  String get kmpMigrationSettingsTitle => 'Sonora KMP に移行する';

  @override
  String get kmpMigrationSettingsSubtitle =>
      '開発は新しい Kotlin Multiplatform 版に移行しました。音楽はそのままで、より多くの機能が使えます。';

  @override
  String get kmpMigrationSettingsInstalledSubtitle =>
      'Sonora KMP はインストール済みです。起動するか、アイコンの重複を避けるため古いバージョンをアンインストールしてください。';
}
