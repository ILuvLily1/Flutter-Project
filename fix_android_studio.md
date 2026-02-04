# Fix Android Studio Red Files Issue

## Step-by-Step Solution:

### 1. Install Flutter and Dart Plugins
1. Open Android Studio
2. Go to **File → Settings** (or **Android Studio → Preferences** on Mac)
3. Navigate to **Plugins**
4. Search for "Flutter" and install it (this will also install the Dart plugin)
5. Restart Android Studio when prompted

### 2. Configure Flutter SDK Path
1. Go to **File → Settings → Languages & Frameworks → Flutter**
2. Set the **Flutter SDK path** to: `/opt/homebrew/Caskroom/flutter/3.29.2/flutter`
3. Click **Apply** and **OK**

### 3. Configure Dart SDK (if needed)
1. Go to **File → Settings → Languages & Frameworks → Dart**
2. The Dart SDK path should auto-detect from Flutter SDK
3. If not, set it to: `/opt/homebrew/Caskroom/flutter/3.29.2/flutter/bin/cache/dart-sdk`
4. Click **Apply** and **OK**

### 4. Reload the Project
1. Close Android Studio
2. Delete the `.idea` folder in your project (or just the caches)
3. Reopen the project in Android Studio
4. Android Studio will ask to configure the project - click **Yes**
5. Wait for indexing to complete

### 5. Alternative: Invalidate Caches
If the above doesn't work:
1. Go to **File → Invalidate Caches / Restart**
2. Select **Invalidate and Restart**
3. Wait for Android Studio to restart and re-index

### 6. Run Flutter Pub Get
1. Open the terminal in Android Studio (View → Tool Windows → Terminal)
2. Run: `flutter pub get`
3. Wait for dependencies to be resolved

---

**Note:** If files are still red after these steps, it's likely an indexing issue. Wait a few minutes for Android Studio to finish indexing the project.
