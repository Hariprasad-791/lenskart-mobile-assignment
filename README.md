# Lenskart - Mobile Dev Assignment (Flutter)

## Overview
Simple Movies app implementing:
- Splash screen -> Home
- Bottom navigation: Movies, Favourites, Watchlist
- Movies list with search
- Movie details with: banner, name, overview, release date, genre, circular progress rating and Play Now (in-app notification)
- Favourites & Watchlist persisted locally per device

This app uses TMDB for movies data.

## Requirements
- Flutter SDK (>= 3.0)
- Android Studio / VS Code (or use CLI)
- TMDB API key (optional - mock data fallback included)

## Setup
1. Clone this repo:
git clone https://github.com/Hariprasad-791/lenskart-mobile-assignment.git
cd lenskart-mobile-assignment


2. Add TMDB API key:
- Open `lib/config.dart` and replace `YOUR_TMDB_API_KEY_HERE` with your TMDB API key.
- If you don't have a key, the app will still run using local/mock logic (you can modify `MovieService` to return mock JSON).

3. Install dependencies:


flutter pub get


## Run locally
- Run on emulator / connected device:


flutter run

flutter clean
flutter pub get
flutter run

## Build APK (for Android)


flutter build apk --release

The APK will be at build/app/outputs/flutter-apk/app-release.apk

## What I implemented (requirements checklist)
- Splash screen ✓
- Bottom navigation (Movies / Favourites / Watchlist) ✓
- Movies screen with images, title, genre (IDs shown), search ✓
- Favourites and Watchlist (unique per device via shared_preferences) ✓
- Movie details: banner, name, overview, release date, genre, user rating as circular progress ✓
- Play Now → in-app notification (SnackBar) ✓
- Loading / Empty / Error states ✓
- Responsive for common phone sizes (basic) ✓
- Clean folder structure & readable code ✓

## Known limitations / assumptions
- No authentication: favourites/watchlist saved locally per device (acceptable given "No authentication" rule).
- Genre names are currently shown as IDs (mapping to names requires an additional API call — can add if needed).
- In-app notification is a SnackBar; can add system/local notifications if required.

