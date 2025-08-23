# TikTok Guide App (Flutter Starter)

This is a ready-to-run Flutter starter project for Android that mirrors the structure of the TikTok Guide App we discussed.

## Features
- Bottom navigation: Home, Categories, Saved, Profile (+ optional AI).
- Category-wise guides with dummy data.
- Guide detail page with step-by-step content.
- Save/Unsave guides (in-memory for demo).
- Search bar on Home.
- Placeholder buttons for AdMob ads & AI Assistant.
- Open TikTok/video links using `url_launcher`.

## How to Run (Android)
1. Install Flutter SDK and Android Studio.
2. In terminal:
   ```bash
   flutter pub get
   flutter run
   ```
3. Build release APK:
   ```bash
   flutter build apk --release
   ```
   The APK will be at `build/app/outputs/flutter-apk/app-release.apk`.

> Note: AdMob & AI are placeholders to keep this starter dependency-light. You can wire them later.