# Mika-chan Android

Project Android native wrapper (Java + WebView) for an offline virtual companion. Minimum Android: 9 (API 28), compatible with Android 10. App data is stored locally in WebView localStorage. No API key or internet connection is required.

## Build APK

Open this folder in Android Studio (JDK 17), allow Gradle sync, then choose **Build > Build Bundle(s) / APK(s) > Build APK(s)**.

Or push this project to GitHub. The workflow at `.github/workflows/android.yml` builds a debug APK and publishes it as a workflow artifact.

Output path: `app/build/outputs/apk/debug/app-debug.apk`.

Note: This source project is not itself a compiled APK. Build it with Android Studio or the included GitHub Actions workflow to produce the installable APK.
