part of 'music_scanner.dart';

/// Folder selection and audio import across platforms.
extension ScannerImport on MusicScanner {
  static const _importExtensions = ['mp3', 'm4a', 'aac', 'flac', 'wav'];

  /// Opens the platform directory picker (or imports audio files into the
  /// sandbox on iOS) and returns a filesystem path, or `null` when canceled.
  Future<String?> pickScanFolder() async {
    if (Platform.isIOS) {
      return pickAudioFilesIntoLibrary();
    }
    var uri = await FilePicker.pickDirectory();
    if (uri == null) return null;
    return resolvePickedDirectoryUri(uri);
  }

  /// Resolves a [Uri] returned by [FilePicker.pickDirectory] into a local
  /// filesystem path, converting Android SAF `content://` tree URIs natively.
  static Future<String?> resolvePickedDirectoryUri(Uri uri) async {
    if (uri.scheme == 'file') {
      return uri.toFilePath();
    }
    if (uri.scheme == 'content' &&
        (Platform.isAndroid ||
            Platform.environment.containsKey('FLUTTER_TEST'))) {
      return MusicScanner._mediastoreChannel.invokeMethod<String>(
        'resolveTreeUri',
        {'uri': uri.toString()},
      );
    }
    if (uri.scheme.isEmpty && uri.path.isNotEmpty) {
      return uri.path;
    }
    return null;
  }

  /// Lets the user pick audio files and copies them into the scan folder.
  /// Files that already exist there are left alone.
  /// Returns the scan folder, or null when nothing was picked.
  Future<String?> pickAudioFilesIntoLibrary() async {
    var folder = await getScanFolder();
    if (folder == null) return null;

    var picked = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: _importExtensions,
    );
    if (picked.isEmpty) return null;

    for (var file in picked) {
      var source = file.path;
      if (source == null) continue;
      var target = File('$folder/${file.name}');
      if (!target.existsSync()) await File(source).copy(target.path);
    }
    return folder;
  }
}
