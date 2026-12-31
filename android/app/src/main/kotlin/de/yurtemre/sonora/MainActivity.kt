package de.yurtemre.sonora

import android.content.ContentUris
import android.content.Context
import android.media.AudioManager
import android.media.MediaScannerConnection
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.provider.DocumentsContract
import android.provider.MediaStore
import android.provider.OpenableColumns
import androidx.core.view.WindowCompat
import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import android.util.Size
import java.io.File
import java.io.FileOutputStream
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit

class MainActivity : AudioServiceActivity() {
    companion object {
        // Prevent R8 / ProGuard from tree-shaking resources referenced dynamically via reflection in AudioService
        @JvmStatic
        private val KEEP_RESOURCES = intArrayOf(
            R.drawable.ic_close,
            R.drawable.ic_launcher_monochrome,
        )

        private const val ALBUM_ART_MAX_PX = 720
    }

    private val VOLUME_CHANNEL = "de.yurtemre.sonora/volume"
    private val MEDIASTORE_CHANNEL = "de.yurtemre.sonora/mediastore"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        WindowCompat.setDecorFitsSystemWindows(window, false)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        NowPlayingWidget.registerChannel(flutterEngine.dartExecutor.binaryMessenger, applicationContext)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, VOLUME_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "ensureMediaVolume" -> {
                    val wasRaised = ensureMediaVolume()
                    result.success(wasRaised)
                }
                "getMediaVolume" -> {
                    val audioManager = getSystemService(Context.AUDIO_SERVICE) as AudioManager
                    val currentVol = audioManager.getStreamVolume(AudioManager.STREAM_MUSIC)
                    val maxVol = audioManager.getStreamMaxVolume(AudioManager.STREAM_MUSIC)
                    result.success(mapOf("current" to currentVol, "max" to maxVol))
                }
                "getAndroidSdk" -> {
                    result.success(Build.VERSION.SDK_INT)
                }
                "getDeviceAbi" -> {
                    val abis = Build.SUPPORTED_ABIS
                    val primaryAbi = if (abis != null && abis.isNotEmpty()) abis[0] else ""
                    val normalizedAbi = when {
                        primaryAbi.contains("arm64", ignoreCase = true) || primaryAbi.contains("aarch64", ignoreCase = true) -> "arm64-v8a"
                        primaryAbi.contains("v7", ignoreCase = true) || primaryAbi.contains("arm", ignoreCase = true) -> "armeabi-v7a"
                        primaryAbi.contains("x86_64", ignoreCase = true) -> "x86_64"
                        primaryAbi.contains("x86", ignoreCase = true) -> "x86"
                        else -> primaryAbi
                    }
                    result.success(normalizedAbi)
                }
                "installApk" -> {
                    val filePath = call.argument<String>("filePath")
                    if (filePath == null) {
                        result.error("INVALID_PATH", "File path cannot be null", null)
                        return@setMethodCallHandler
                    }
                    val file = File(filePath)
                    if (!file.exists()) {
                        result.error("FILE_NOT_FOUND", "APK file does not exist", null)
                        return@setMethodCallHandler
                    }

                    try {
                        val context = applicationContext
                        val apkUri: Uri = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                            androidx.core.content.FileProvider.getUriForFile(
                                context,
                                "${context.packageName}.fileprovider",
                                file
                            )
                        } else {
                            Uri.fromFile(file)
                        }

                        val intent = android.content.Intent(android.content.Intent.ACTION_VIEW).apply {
                            setDataAndType(apkUri, "application/vnd.android.package-archive")
                            flags = android.content.Intent.FLAG_ACTIVITY_NEW_TASK or android.content.Intent.FLAG_GRANT_READ_URI_PERMISSION
                        }
                        context.startActivity(intent)
                        result.success(true)
                    } catch (e: Exception) {
                        result.error("INSTALL_ERROR", e.message, null)
                    }
                }
                "openUrl" -> {
                    val url = call.argument<String>("url")
                    if (url.isNullOrBlank()) {
                        result.success(false)
                        return@setMethodCallHandler
                    }
                    try {
                        val intent = android.content.Intent(android.content.Intent.ACTION_VIEW, Uri.parse(url)).apply {
                            flags = android.content.Intent.FLAG_ACTIVITY_NEW_TASK
                        }
                        startActivity(intent)
                        result.success(true)
                    } catch (_: Exception) {
                        result.success(false)
                    }
                }
                "isPackageInstalled" -> {
                    val targetPackage = call.argument<String>("packageName")
                    if (targetPackage.isNullOrBlank()) {
                        result.success(false)
                        return@setMethodCallHandler
                    }
                    try {
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                            packageManager.getPackageInfo(
                                targetPackage,
                                android.content.pm.PackageManager.PackageInfoFlags.of(0),
                            )
                        } else {
                            @Suppress("DEPRECATION")
                            packageManager.getPackageInfo(targetPackage, 0)
                        }
                        result.success(true)
                    } catch (_: Exception) {
                        result.success(false)
                    }
                }
                "launchApp" -> {
                    val targetPackage = call.argument<String>("packageName")
                    if (targetPackage.isNullOrBlank()) {
                        result.success(false)
                        return@setMethodCallHandler
                    }
                    try {
                        val intent = packageManager.getLaunchIntentForPackage(targetPackage)
                        if (intent == null) {
                            result.success(false)
                            return@setMethodCallHandler
                        }
                        intent.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK)
                        startActivity(intent)
                        result.success(true)
                    } catch (_: Exception) {
                        result.success(false)
                    }
                }
                "uninstallSelf" -> {
                    try {
                        val intent = android.content.Intent(
                            android.content.Intent.ACTION_DELETE,
                            Uri.parse("package:$packageName"),
                        ).apply {
                            flags = android.content.Intent.FLAG_ACTIVITY_NEW_TASK
                        }
                        startActivity(intent)
                        result.success(true)
                    } catch (_: Exception) {
                        result.success(false)
                    }
                }
                "getPackageInfo" -> {
                    try {
                        val pInfo = packageManager.getPackageInfo(packageName, 0)
                        val versionName = pInfo.versionName ?: "1.0.0"
                        val versionCode = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                            pInfo.longVersionCode
                        } else {
                            @Suppress("DEPRECATION")
                            pInfo.versionCode.toLong()
                        }
                        result.success(mapOf(
                            "appName" to "Sonora",
                            "packageName" to packageName,
                            "version" to versionName,
                            "buildNumber" to versionCode.toString()
                        ))
                    } catch (e: Exception) {
                        result.error("PACKAGE_INFO_ERROR", e.message, null)
                    }
                }
                "shareFiles" -> {
                    val filePaths = call.argument<List<String>>("filePaths")
                    val text = call.argument<String>("text")
                    val title = call.argument<String>("title") ?: "Share"

                    if (filePaths.isNullOrEmpty()) {
                        result.success(false)
                        return@setMethodCallHandler
                    }

                    try {
                        val context = applicationContext
                        val uris = ArrayList<Uri>()
                        for (path in filePaths) {
                            val file = File(path)
                            if (file.exists()) {
                                val uri = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                                    androidx.core.content.FileProvider.getUriForFile(
                                        context,
                                        "${context.packageName}.fileprovider",
                                        file
                                    )
                                } else {
                                    Uri.fromFile(file)
                                }
                                uris.add(uri)
                            }
                        }

                        if (uris.isEmpty()) {
                            result.success(false)
                            return@setMethodCallHandler
                        }

                        val intent = if (uris.size == 1) {
                            android.content.Intent(android.content.Intent.ACTION_SEND).apply {
                                type = "*/*"
                                putExtra(android.content.Intent.EXTRA_STREAM, uris[0])
                                if (!text.isNullOrBlank()) {
                                    putExtra(android.content.Intent.EXTRA_TEXT, text)
                                }
                                flags = android.content.Intent.FLAG_ACTIVITY_NEW_TASK or android.content.Intent.FLAG_GRANT_READ_URI_PERMISSION
                            }
                        } else {
                            android.content.Intent(android.content.Intent.ACTION_SEND_MULTIPLE).apply {
                                type = "*/*"
                                putParcelableArrayListExtra(android.content.Intent.EXTRA_STREAM, uris)
                                if (!text.isNullOrBlank()) {
                                    putExtra(android.content.Intent.EXTRA_TEXT, text)
                                }
                                flags = android.content.Intent.FLAG_ACTIVITY_NEW_TASK or android.content.Intent.FLAG_GRANT_READ_URI_PERMISSION
                            }
                        }

                        val chooser = android.content.Intent.createChooser(intent, title).apply {
                            flags = android.content.Intent.FLAG_ACTIVITY_NEW_TASK
                        }
                        startActivity(chooser)
                        result.success(true)
                    } catch (_: Exception) {
                        result.success(false)
                    }
                }
                "stopForegroundService" -> {
                    try {
                        val audioServiceClass = Class.forName("com.ryanheise.audioservice.AudioService")
                        val instanceField = audioServiceClass.getDeclaredField("instance")
                        instanceField.isAccessible = true
                        val service = instanceField.get(null) as? android.app.Service
                        if (service != null) {
                            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                                service.stopForeground(android.app.Service.STOP_FOREGROUND_REMOVE)
                            } else {
                                @Suppress("DEPRECATION")
                                service.stopForeground(true)
                            }
                        }
                        val notificationManager = getSystemService(Context.NOTIFICATION_SERVICE) as android.app.NotificationManager
                        notificationManager.cancel(1124)
                        result.success(true)
                    } catch (_: Exception) {
                        result.success(false)
                    }
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, MEDIASTORE_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "scanMediaStore" -> {
                    val folderPath = call.argument<String>("folderPath")
                    val isFast = call.argument<Boolean>("isFast") ?: false
                    Thread {
                        val songs = queryMediaStore(folderPath, isFast)
                        runOnUiThread {
                            result.success(songs)
                        }
                    }.start()
                }
                "scanFile" -> {
                    val path = call.argument<String>("path")
                    if (path != null) {
                        MediaScannerConnection.scanFile(this, arrayOf(path), null, null)
                    }
                    result.success(true)
                }
                "openFileFolder" -> {
                    val filePath = call.argument<String>("filePath")
                    if (filePath == null) {
                        result.error("INVALID_PATH", "File path cannot be null", null)
                        return@setMethodCallHandler
                    }
                    val opened = openFileFolder(filePath)
                    result.success(opened)
                }
                "resolveTreeUri" -> {
                    val uriString = call.argument<String>("uri")
                    if (uriString == null) {
                        result.success(null)
                        return@setMethodCallHandler
                    }
                    result.success(resolveTreeUri(uriString))
                }
                "getDynamicWallpaperColor" -> {
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                        try {
                            val color = getColor(android.R.color.system_accent1_600)
                            result.success(color)
                        } catch (e: Exception) {
                            result.success(null)
                        }
                    } else {
                        result.success(null)
                    }
                }
                "cropAndResizeImage" -> {
                    val sourcePath = call.argument<String>("sourcePath")
                    val targetPath = call.argument<String>("targetPath")
                    val targetSize = call.argument<Int>("targetSize") ?: 512
                    val quality = call.argument<Int>("quality") ?: 85

                    if (sourcePath == null || targetPath == null) {
                        result.success(false)
                        return@setMethodCallHandler
                    }

                    Thread {
                        try {
                            val srcFile = File(sourcePath)
                            if (!srcFile.exists()) {
                                runOnUiThread { result.success(false) }
                                return@Thread
                            }
                            val bitmap = android.graphics.BitmapFactory.decodeFile(sourcePath)
                            if (bitmap == null) {
                                runOnUiThread { result.success(false) }
                                return@Thread
                            }

                            val width = bitmap.width
                            val height = bitmap.height
                            val cropSize = if (width < height) width else height
                            val offsetX = (width - cropSize) / 2
                            val offsetY = (height - cropSize) / 2

                            val cropped = android.graphics.Bitmap.createBitmap(bitmap, offsetX, offsetY, cropSize, cropSize)
                            val scaled = if (cropSize > targetSize) {
                                android.graphics.Bitmap.createScaledBitmap(cropped, targetSize, targetSize, true)
                            } else {
                                cropped
                            }

                            val outFile = File(targetPath)
                            outFile.parentFile?.mkdirs()
                            FileOutputStream(outFile).use { out ->
                                scaled.compress(android.graphics.Bitmap.CompressFormat.JPEG, quality, out)
                            }

                            runOnUiThread { result.success(true) }
                        } catch (_: Exception) {
                            runOnUiThread { result.success(false) }
                        }
                    }.start()
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun openFileFolder(filePath: String): Boolean {
        try {
            val targetFile = File(filePath)
            val folder = if (targetFile.isDirectory) targetFile else (targetFile.parentFile ?: targetFile)
            val context = this

            // Build relative path and document identifier for DocumentsUI / Storage Access Framework
            val normPath = folder.absolutePath.replace('\\', '/')
            val primaryPrefixes = listOf("/storage/emulated/0/", "/sdcard/", "/storage/emulated/0", "/sdcard")
            val authority = "com.android.externalstorage.documents"
            var documentId = "primary:"
            var isPrimary = false
            for (p in primaryPrefixes) {
                if (normPath.startsWith(p, ignoreCase = true)) {
                    val relPath = normPath.substring(p.length).trimStart('/')
                    documentId = "primary:$relPath"
                    isPrimary = true
                    break
                }
            }
            if (!isPrimary && normPath.startsWith("/storage/", ignoreCase = true)) {
                val parts = normPath.removePrefix("/storage/").split('/', limit = 2)
                val volume = parts.firstOrNull() ?: ""
                if (volume.isNotEmpty() && volume != "emulated") {
                    val subPath = if (parts.size > 1) parts[1] else ""
                    documentId = "$volume:$subPath"
                }
            }

            // Strategy 1: Samsung My Files dedicated intent (One UI)
            try {
                val samsungIntent = android.content.Intent("samsung.myfiles.intent.action.LAUNCH_MY_FILES").apply {
                    setPackage("com.sec.android.app.myfiles")
                    putExtra("samsung.myfiles.intent.extra.START_PATH", folder.absolutePath)
                    flags = android.content.Intent.FLAG_ACTIVITY_NEW_TASK
                }
                context.startActivity(samsungIntent)
                return true
            } catch (_: Exception) {}

            // FileProvider URI for the folder
            val folderUri: Uri = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                try {
                    androidx.core.content.FileProvider.getUriForFile(
                        context,
                        "${context.packageName}.fileprovider",
                        folder
                    )
                } catch (_: Exception) {
                    Uri.fromFile(folder)
                }
            } else {
                Uri.fromFile(folder)
            }

            // Strategy 2: Third-party file managers (Solid Explorer, MiXplorer, Total Commander, etc.)
            // Check for handlers registered for "resource/folder" or "vnd.android.document/directory", excluding DocumentsUI
            val mimeTypes = listOf("resource/folder", "vnd.android.document/directory")
            for (mime in mimeTypes) {
                try {
                    val dirIntent = android.content.Intent(android.content.Intent.ACTION_VIEW).apply {
                        setDataAndType(folderUri, mime)
                        flags = android.content.Intent.FLAG_ACTIVITY_NEW_TASK or android.content.Intent.FLAG_GRANT_READ_URI_PERMISSION
                    }
                    val resolveList = context.packageManager.queryIntentActivities(dirIntent, 0)
                    val targetActivity = resolveList.firstOrNull {
                        val pkg = it.activityInfo.packageName.lowercase()
                        !pkg.contains("documentsui") && !pkg.contains("android.intent")
                    }
                    if (targetActivity != null) {
                        dirIntent.setClassName(targetActivity.activityInfo.packageName, targetActivity.activityInfo.name)
                        context.startActivity(dirIntent)
                        return true
                    }
                } catch (_: Exception) {}
            }

            // Strategy 3: Storage Access Framework via ACTION_OPEN_DOCUMENT_TREE
            // This is the native, official Android API supported across all devices (Pixel, Xiaomi, Motorola, etc.)
            // Navigates directly to the folder with EXTRA_INITIAL_URI without throwing UnsupportedOperationException.
            try {
                val treeIntent = android.content.Intent(android.content.Intent.ACTION_OPEN_DOCUMENT_TREE).apply {
                    addCategory(android.content.Intent.CATEGORY_DEFAULT)
                    flags = android.content.Intent.FLAG_ACTIVITY_NEW_TASK or
                            android.content.Intent.FLAG_GRANT_READ_URI_PERMISSION or
                            android.content.Intent.FLAG_GRANT_PREFIX_URI_PERMISSION
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        val treeUri = android.provider.DocumentsContract.buildTreeDocumentUri(authority, documentId)
                        putExtra(android.provider.DocumentsContract.EXTRA_INITIAL_URI, treeUri)
                    }
                }
                context.startActivity(treeIntent)
                return true
            } catch (_: Exception) {}

            // Strategy 4: Launch installed OEM or popular file managers directly
            val commonFileManagers = listOf(
                "com.google.android.apps.nbu.files",
                "com.mi.android.globalFileexplorer",
                "com.android.fileexplorer",
                "com.coloros.filemanager",
                "com.oplus.filemanager",
                "com.oneplus.filemanager",
                "com.sec.android.app.myfiles",
                "pl.solidexplorer2",
                "com.ghisler.android.TotalCommander",
                "com.mixplorer",
                "com.mixplorer.silver",
                "com.cxinventor.file.explorer",
                "me.zhanghai.android.files",
                "ru.zdevs.zarchiver",
                "nextapp.fx",
                "com.amaze.filemanager",
                "com.alphainventor.filemanager"
            )
            for (pkg in commonFileManagers) {
                try {
                    val launchIntent = context.packageManager.getLaunchIntentForPackage(pkg)
                    if (launchIntent != null) {
                        launchIntent.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK)
                        context.startActivity(launchIntent)
                        return true
                    }
                } catch (_: Exception) {}
            }

            // Strategy 5: Generic folder chooser with FileProvider
            try {
                val genericIntent = android.content.Intent(android.content.Intent.ACTION_VIEW).apply {
                    setDataAndType(folderUri, "*/*")
                    flags = android.content.Intent.FLAG_ACTIVITY_NEW_TASK or android.content.Intent.FLAG_GRANT_READ_URI_PERMISSION
                }
                val chooser = android.content.Intent.createChooser(genericIntent, null).apply {
                    flags = android.content.Intent.FLAG_ACTIVITY_NEW_TASK
                }
                context.startActivity(chooser)
                return true
            } catch (_: Exception) {}

            // Strategy 6: Storage settings fallback
            try {
                val storageIntent = android.content.Intent(android.provider.Settings.ACTION_INTERNAL_STORAGE_SETTINGS).apply {
                    flags = android.content.Intent.FLAG_ACTIVITY_NEW_TASK
                }
                context.startActivity(storageIntent)
                return true
            } catch (_: Exception) {}

            return false
        } catch (e: Exception) {
            e.printStackTrace()
            return false
        }
    }

    private fun parseIndividualArtistsKotlin(artistString: String): List<String> {
        val trimmed = artistString.trim()
        if (trimmed.isEmpty()) return listOf("unknown artist")
        val rawList = trimmed.split(Regex("[,;/&\\\\]|\\s+(?:feat\\.?|ft\\.?|featuring|vs\\.?|with|[xX\\+])\\s+", RegexOption.IGNORE_CASE))
        val result = mutableListOf<String>()
        val seen = mutableSetOf<String>()
        for (name in rawList) {
            var clean = name.trim().replace(Regex("^[(\\[\\s]+|[)\\]\\s]+$"), "").trim()
            if (clean.isNotEmpty()) {
                val lower = clean.lowercase()
                if (!seen.contains(lower)) {
                    seen.add(lower)
                    result.add(clean)
                }
            }
        }
        return if (result.isEmpty()) listOf("unknown artist") else result
    }

    private fun resolveArtistImageFast(songFile: File, artistName: String, rootFolderPath: String?, folderFilesMap: MutableMap<String, Set<String>>): String? {
        val lowerArtist = artistName.lowercase().trim()
        val normRoot = rootFolderPath?.trimEnd('/', '\\')?.replace('\\', '/')

        var current: File? = songFile.parentFile
        while (current != null) {
            val normCurrent = current.absolutePath.replace('\\', '/')
            val filesInDir = folderFilesMap.getOrPut(normCurrent) {
                current.listFiles { file -> file.isFile }?.map { it.name.lowercase() }?.toSet() ?: emptySet()
            }

            if (filesInDir.isNotEmpty()) {
                val candidateNames = listOf("artist.jpg", "artist.png", "artist.webp", "artist.jpeg", "$lowerArtist.jpg", "$lowerArtist.png", "$lowerArtist.webp", "$lowerArtist.jpeg")
                for (cand in candidateNames) {
                    if (filesInDir.contains(cand)) {
                        return File(current, cand).absolutePath
                    }
                }
                val dirName = current.name.lowercase().trim()
                if (dirName == lowerArtist) {
                    val firstImage = current.listFiles { f -> f.isFile && f.extension.lowercase() in listOf("jpg", "jpeg", "png", "webp") }?.firstOrNull()
                    if (firstImage != null) {
                        return firstImage.absolutePath
                    }
                }
            }

            if (!normRoot.isNullOrEmpty() && normCurrent.equals(normRoot, ignoreCase = true)) break
            val parent = current.parentFile
            if (parent == null || parent.absolutePath == current.absolutePath) break
            current = parent
        }
        return null
    }

    private fun queryMediaStore(folderPath: String?, isFast: Boolean = false): Map<String, Any> {
        val totalStart = System.currentTimeMillis()
        val songsList = mutableListOf<Map<String, Any?>>()
        val artistImageMap = mutableMapOf<String, String>()
        val searchedArtists = mutableSetOf<String>()
        val folderFilesMap = mutableMapOf<String, Set<String>>()
        val missingAlbumIds = mutableListOf<Long>()
        val albumSongIndexes = mutableMapOf<Long, MutableList<Int>>()
        val uri = MediaStore.Audio.Media.EXTERNAL_CONTENT_URI

        val projection = mutableListOf(
            MediaStore.Audio.Media._ID,
            MediaStore.Audio.Media.TITLE,
            MediaStore.Audio.Media.ARTIST,
            MediaStore.Audio.Media.ALBUM,
            MediaStore.Audio.Media.DURATION,
            MediaStore.Audio.Media.DATA,
            MediaStore.Audio.Media.ALBUM_ID,
            MediaStore.Audio.Media.TRACK,
            MediaStore.Audio.Media.YEAR,
            MediaStore.Audio.Media.DATE_MODIFIED,
            MediaStore.Audio.Media.SIZE
        )

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            projection.add(MediaStore.Audio.Media.COMPOSER)
        }

        val normFolderPath = folderPath?.trimEnd('/', '\\')?.replace('\\', '/')
        val folderPathVariants = linkedSetOf<String>()
        if (!normFolderPath.isNullOrEmpty()) {
            folderPathVariants.add(normFolderPath)
            when {
                normFolderPath.equals("/sdcard", ignoreCase = true) ||
                    normFolderPath.startsWith("/sdcard/", ignoreCase = true) -> {
                    folderPathVariants.add(
                        normFolderPath.replaceFirst("/sdcard", "/storage/emulated/0", ignoreCase = true)
                    )
                }
                normFolderPath.equals("/storage/emulated/0", ignoreCase = true) ||
                    normFolderPath.startsWith("/storage/emulated/0/", ignoreCase = true) -> {
                    folderPathVariants.add(
                        normFolderPath.replaceFirst("/storage/emulated/0", "/sdcard", ignoreCase = true)
                    )
                }
            }
        }

        fun escapeLikeValue(value: String): String = value
            .replace("\\", "\\\\")
            .replace("%", "\\%")
            .replace("_", "\\_")

        val folderSelection = if (folderPathVariants.isEmpty()) {
            ""
        } else {
            folderPathVariants.joinToString(
                separator = " OR ",
                prefix = " AND (",
                postfix = ")",
            ) { "${MediaStore.Audio.Media.DATA} LIKE ? ESCAPE '\\'" }
        }
        val selection = "${MediaStore.Audio.Media.IS_MUSIC} != 0$folderSelection"
        val selectionArgs = folderPathVariants
            .map { "${escapeLikeValue(it)}/%" }
            .toTypedArray()
        val sortOrder: String? = null

        val albumArtFileMap = mutableMapOf<Long, String?>()
        val cacheArtDir = File(cacheDir, "album_art")
        if (!cacheArtDir.exists()) {
            cacheArtDir.mkdirs()
        }

        var queryCursorMs: Long = 0
        var cursorLoopMs: Long = 0
        var querySucceeded = false

        try {
            val queryStart = System.currentTimeMillis()
            val cursor = contentResolver.query(
                uri,
                projection.toTypedArray(),
                selection,
                selectionArgs,
                sortOrder
            )
            queryCursorMs = System.currentTimeMillis() - queryStart

            cursor?.use { c ->
                val loopStart = System.currentTimeMillis()
                val idCol = c.getColumnIndexOrThrow(MediaStore.Audio.Media._ID)
                val titleCol = c.getColumnIndexOrThrow(MediaStore.Audio.Media.TITLE)
                val artistCol = c.getColumnIndexOrThrow(MediaStore.Audio.Media.ARTIST)
                val albumCol = c.getColumnIndexOrThrow(MediaStore.Audio.Media.ALBUM)
                val durationCol = c.getColumnIndexOrThrow(MediaStore.Audio.Media.DURATION)
                val dataCol = c.getColumnIndexOrThrow(MediaStore.Audio.Media.DATA)
                val albumIdCol = c.getColumnIndexOrThrow(MediaStore.Audio.Media.ALBUM_ID)
                val trackCol = c.getColumnIndexOrThrow(MediaStore.Audio.Media.TRACK)
                val yearCol = c.getColumnIndexOrThrow(MediaStore.Audio.Media.YEAR)
                val dateModifiedCol = c.getColumnIndexOrThrow(MediaStore.Audio.Media.DATE_MODIFIED)
                val sizeCol = c.getColumnIndexOrThrow(MediaStore.Audio.Media.SIZE)

                while (c.moveToNext()) {
                    val filePath = c.getString(dataCol) ?: continue
                    if (filePath.isEmpty()) continue

                    if (!normFolderPath.isNullOrEmpty()) {
                        val normFilePath = filePath.replace('\\', '/')
                        val isInSelectedFolder = folderPathVariants.any { path ->
                            normFilePath.startsWith("$path/", ignoreCase = true)
                        }
                        if (!isInSelectedFolder) {
                            continue
                        }
                    }

                    val id = c.getLong(idCol)
                    val rawTitle = c.getString(titleCol) ?: ""
                    val rawArtist = c.getString(artistCol) ?: ""
                    val rawAlbum = c.getString(albumCol) ?: ""
                    val duration = c.getLong(durationCol)
                    val albumId = c.getLong(albumIdCol)
                    val track = c.getInt(trackCol)
                    val year = c.getInt(yearCol)
                    val dateModified = c.getLong(dateModifiedCol) * 1000L
                    val size = c.getLong(sizeCol)

                    val title = if (rawTitle.isNotEmpty()) rawTitle else File(filePath).nameWithoutExtension
                    val artist = if (rawArtist.isNotEmpty() && rawArtist != "<unknown>") rawArtist else "Unknown Artist"
                    val album = if (rawAlbum.isNotEmpty() && rawAlbum != "<unknown>") rawAlbum else "Unknown Album"

                    // Resolve album art JPEG instantly from cache without blocking IO
                    if (!albumArtFileMap.containsKey(albumId)) {
                        val cachedArtFile = albumArtFile(cacheArtDir, albumId)
                        if (cachedArtFile.exists() && cachedArtFile.length() > 0) {
                            albumArtFileMap[albumId] = cachedArtFile.absolutePath
                        } else {
                            albumArtFileMap[albumId] = null
                            // Albums already known to have no art are not retried.
                            if (albumId > 0 && !noAlbumArtMarker(cacheArtDir, albumId).exists()) {
                                missingAlbumIds.add(albumId)
                            }
                        }
                    }
                    val artworkPath = albumArtFileMap[albumId]

                    // If not in fast mode, perform local artist image resolution
                    if (!isFast) {
                        val parsedArtists = parseIndividualArtistsKotlin(artist)
                        val songFile = File(filePath)
                        for (artistName in parsedArtists) {
                            val lowerArtist = artistName.lowercase().trim()
                            if (lowerArtist.isNotEmpty() && lowerArtist != "unknown artist" && !searchedArtists.contains(lowerArtist)) {
                                searchedArtists.add(lowerArtist)
                                val match = resolveArtistImageFast(songFile, artistName, normFolderPath, folderFilesMap)
                                if (match != null) {
                                    artistImageMap[lowerArtist] = match
                                }
                            }
                        }
                    }

                    val dotIdx = filePath.lastIndexOf('.')
                    val hasLyrics = if (dotIdx > 0) {
                        val prefix = filePath.substring(0, dotIdx)
                        File("$prefix.lrc").exists() || File("$prefix.txt").exists()
                    } else false

                    val songMap = mapOf(
                        "id" to id,
                        "title" to title,
                        "artist" to artist,
                        "album" to album,
                        "duration_ms" to duration,
                        "file_path" to filePath,
                        "artwork_path" to artworkPath,
                        "track_number" to track,
                        "year" to year,
                        "last_modified_ms" to dateModified,
                        "file_size" to size,
                        "album_id" to albumId,
                        "has_lyrics" to hasLyrics
                    )
                    val songIndex = songsList.size
                    songsList.add(songMap)
                    albumSongIndexes.getOrPut(albumId) { mutableListOf() }.add(songIndex)
                }
                cursorLoopMs = System.currentTimeMillis() - loopStart
                querySucceeded = true
            }
        } catch (e: Exception) {
            e.printStackTrace()
        }

        // Determine if this is a first scan (cache is cold — no album art files exist yet)
        val cacheWasEmpty = albumArtFileMap.values.all { it == null } && missingAlbumIds.isNotEmpty()

        if (cacheWasEmpty) {
            // First scan: extract album art AND resolve artist images synchronously.
            // Albums are extracted in parallel so a large library doesn't wait on
            // one album at a time.
            val workers = Runtime.getRuntime().availableProcessors().coerceIn(1, 4)
            val pool = Executors.newFixedThreadPool(workers)
            val extracted = java.util.concurrent.ConcurrentHashMap<Long, String>()
            for (aId in missingAlbumIds.distinct()) {
                pool.execute {
                    val artFile = albumArtFile(cacheArtDir, aId)
                    if (extractAlbumArt(aId, cacheArtDir)) {
                        extracted[aId] = artFile.absolutePath
                    }
                }
            }
            pool.shutdown()
            pool.awaitTermination(5, TimeUnit.MINUTES)
            // Patch artworkPath in songsList for each extracted album
            for ((aId, artPath) in extracted) {
                albumArtFileMap[aId] = artPath
                for (songIndex in albumSongIndexes[aId].orEmpty()) {
                    songsList[songIndex] = songsList[songIndex].toMutableMap().also {
                        it["artwork_path"] = artPath
                    }
                }
            }
            // Also resolve artist images on first scan
            for (song in songsList) {
                val fPath = song["file_path"] as? String ?: continue
                val rArtist = song["artist"] as? String ?: continue
                val parsed = parseIndividualArtistsKotlin(rArtist)
                for (aName in parsed) {
                    val lower = aName.lowercase().trim()
                    if (lower.isNotEmpty() && lower != "unknown artist" && !searchedArtists.contains(lower)) {
                        searchedArtists.add(lower)
                        val match = resolveArtistImageFast(File(fPath), aName, normFolderPath, folderFilesMap)
                        if (match != null) artistImageMap[lower] = match
                    }
                }
            }
        } else if (isFast && missingAlbumIds.isNotEmpty()) {
            // Subsequent scans: extract missing artwork + artist images in background (non-blocking)
            val songsCopy = ArrayList(songsList)
            Thread {
                for (aId in missingAlbumIds.distinct()) {
                    extractAlbumArt(aId, cacheArtDir)
                }
                // Resolve artist images and persist results so Dart can read them next scan
                val bgArtistMap = mutableMapOf<String, String>()
                val bgSearched = mutableSetOf<String>()
                for (song in songsCopy) {
                    val fPath = song["file_path"] as? String ?: continue
                    val rArtist = song["artist"] as? String ?: continue
                    val parsed = parseIndividualArtistsKotlin(rArtist)
                    for (aName in parsed) {
                        val lower = aName.lowercase().trim()
                        if (lower.isNotEmpty() && lower != "unknown artist" && !bgSearched.contains(lower)) {
                            bgSearched.add(lower)
                            val match = resolveArtistImageFast(File(fPath), aName, normFolderPath, folderFilesMap)
                            if (match != null) bgArtistMap[lower] = match
                        }
                    }
                }
                // Persist to artist_images.json for Dart to read on next loadLocalArtistImages()
                if (bgArtistMap.isNotEmpty()) {
                    try {
                        val appDocDir = applicationContext.getExternalFilesDir(null)
                            ?: applicationContext.filesDir
                        val imagesFile = java.io.File(appDocDir, "artist_images.json")
                        val existing = if (imagesFile.exists()) {
                            try {
                                org.json.JSONObject(imagesFile.readText())
                            } catch (_: Exception) { org.json.JSONObject() }
                        } else org.json.JSONObject()
                        for ((k, v) in bgArtistMap) existing.put(k, v)
                        imagesFile.writeText(existing.toString())
                    } catch (_: Exception) {}
                }
            }.start()
        }

        // Drop cached art for albums no longer in the library. Only after a
        // successful query: a failed or empty one must not wipe the cache.
        if (querySucceeded && songsList.isNotEmpty()) {
            val liveAlbumIds = albumSongIndexes.keys.toSet()
            Thread { pruneAlbumArtCache(cacheArtDir, liveAlbumIds) }.start()
        }

        val totalKotlinMs = System.currentTimeMillis() - totalStart

        return mapOf(
            "songs" to songsList,
            "artist_images" to artistImageMap,
            "perf_query_cursor_ms" to queryCursorMs,
            "perf_cursor_loop_ms" to cursorLoopMs,
            "perf_total_kotlin_ms" to totalKotlinMs
        )
    }

    private fun albumArtFile(cacheArtDir: File, albumId: Long) =
        File(cacheArtDir, "art_album_$albumId.jpg")

    /// Empty marker for an album MediaStore has no art for, so it is not
    /// retried on every scan.
    private fun noAlbumArtMarker(cacheArtDir: File, albumId: Long) =
        File(cacheArtDir, "art_album_$albumId.none")

    /// Writes the album's cover to the cache, or a no-art marker when it has
    /// none. Returns true when a cover was written. Android 10+ asks
    /// MediaStore for a thumbnail capped at [ALBUM_ART_MAX_PX], so huge
    /// embedded covers don't cost memory and decode time on every display.
    private fun extractAlbumArt(albumId: Long, cacheArtDir: File): Boolean {
        val artFile = albumArtFile(cacheArtDir, albumId)
        if (artFile.exists() && artFile.length() > 0) return true
        val temp = File(cacheArtDir, "${artFile.name}.tmp")
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                val albumUri = ContentUris.withAppendedId(
                    MediaStore.Audio.Albums.EXTERNAL_CONTENT_URI,
                    albumId
                )
                val bitmap = contentResolver.loadThumbnail(
                    albumUri,
                    Size(ALBUM_ART_MAX_PX, ALBUM_ART_MAX_PX),
                    null
                )
                FileOutputStream(temp).use { out ->
                    bitmap.compress(android.graphics.Bitmap.CompressFormat.JPEG, 90, out)
                }
                bitmap.recycle()
            } else {
                val albumUri = ContentUris.withAppendedId(
                    Uri.parse("content://media/external/audio/albumart"),
                    albumId
                )
                contentResolver.openInputStream(albumUri)?.use { input ->
                    FileOutputStream(temp).use { output -> input.copyTo(output) }
                }
            }
            if (temp.exists() && temp.length() > 0 && temp.renameTo(artFile)) {
                return true
            }
        } catch (_: java.io.FileNotFoundException) {
            // MediaStore has no art for this album.
        } catch (_: Exception) {
            // Transient failure: leave no marker so the next scan retries.
            temp.delete()
            return false
        }
        temp.delete()
        try {
            noAlbumArtMarker(cacheArtDir, albumId).createNewFile()
        } catch (_: Exception) {}
        return false
    }

    private fun pruneAlbumArtCache(cacheArtDir: File, liveAlbumIds: Set<Long>) {
        val pattern = Regex("""^art_album_(\d+)\.(jpg|none|jpg\.tmp)$""")
        cacheArtDir.listFiles()?.forEach { file ->
            val id = pattern.find(file.name)?.groupValues?.get(1)?.toLongOrNull()
            if (id != null && id !in liveAlbumIds) file.delete()
        }
    }

    private fun resolveTreeUri(uriString: String): String? {
        return try {
            val treeUri = Uri.parse(uriString)
            val docId = DocumentsContract.getTreeDocumentId(treeUri)
            if (treeUri.authority == "com.android.providers.downloads.documents") {
                val downloadsPath =
                    Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS).path
                return when {
                    docId == "downloads" -> downloadsPath
                    docId.startsWith("raw:") -> docId.removePrefix("raw:")
                    docId.matches("^ms[df]:.*".toRegex()) -> {
                        val docUri = DocumentsContract.buildDocumentUriUsingTree(treeUri, docId)
                        val name = contentResolver.query(
                            docUri,
                            arrayOf(OpenableColumns.DISPLAY_NAME),
                            null,
                            null,
                            null
                        )?.use { cursor ->
                            if (cursor.moveToFirst()) cursor.getString(0) else null
                        }
                        if (!name.isNullOrEmpty()) "$downloadsPath/$name" else null
                    }
                    else -> null
                }
            }

            val externalRoot = Environment.getExternalStorageDirectory().path.trimEnd('/')
            val parts = docId.split(":", limit = 2)
            if (parts.size == 2) {
                val volumeId = parts[0]
                val relativePath = parts[1].trimStart('/').trimEnd('/')
                val base = if (volumeId.equals("primary", ignoreCase = true)) {
                    externalRoot
                } else {
                    "/storage/$volumeId"
                }
                if (relativePath.isEmpty()) base else "$base/$relativePath"
            } else {
                val relativePath = docId.trimStart('/').trimEnd('/')
                if (relativePath.isEmpty()) externalRoot else "$externalRoot/$relativePath"
            }
        } catch (_: Exception) {
            null
        }
    }

    private fun ensureMediaVolume(): Boolean {
        val audioManager = getSystemService(Context.AUDIO_SERVICE) as AudioManager
        val currentVol = audioManager.getStreamVolume(AudioManager.STREAM_MUSIC)
        if (currentVol == 0) {
            val maxVol = audioManager.getStreamMaxVolume(AudioManager.STREAM_MUSIC)
            val targetVol = maxVol / 3
            audioManager.setStreamVolume(
                AudioManager.STREAM_MUSIC,
                if (targetVol > 0) targetVol else 1,
                0
            )
            return true
        }
        return false
    }
}
