# DocScan AI Flutter MVP - Migration Notes

This project is an Android-focused adaptation of the ScanPDF Flutter client.

## Changes in this adaptation
- Flutter client is placed at the repository root for simpler GitHub Actions builds.
- Dart package name changed from `scanpdf` to `docscan_ai`.
- Android application ID / namespace changed to `com.docscan.ai`.
- Android launcher label changed to `DocScan AI`.
- Retained the upstream MIT license and original feature modules.
- Added an Android-only GitHub Actions workflow that builds a debug APK.

## Important limitations
- This is a migration baseline, not a verified production release.
- The upstream camera screen's periodic `takePicture()` edge-detection loop is not a proper real-time image-stream pipeline. It needs a dedicated camera image-stream / document-scanner implementation before claiming reliable automatic capture.
- The upstream perspective-correction code contains simplified crop/transform logic and needs algorithmic validation.
- OCR currently uses the upstream Tesseract plugin and language configuration; it has not yet been replaced with ML Kit.
- The app has not been built or tested on a physical Android device in this environment.

## Build
The GitHub Actions workflow builds a debug APK on every push to `main`/`master`, and can also be started manually from Actions.
