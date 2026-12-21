# HomieTV

HomieTV is a dark-themed Flutter app for discovering movies and TV series on Android and iOS. Browse trending titles, explore paginated catalogs, filter by genre, search the catalog, view detailed metadata and episodes, and keep a local watchlist—no account required.

## Screenshots

| Home | Movies | Series |
|:---:|:---:|:---:|
| <img src="screenshots/home_screen.jpeg" width="240" alt="Home screen" /> | <img src="screenshots/movie_screen.jpeg" width="240" alt="Movies screen" /> | <img src="screenshots/series_screen.jpeg" width="240" alt="Series screen" /> |

| Search | Details | Watchlist |
|:---:|:---:|:---:|
| <img src="screenshots/search_screen.jpeg" width="240" alt="Search screen" /> | <img src="screenshots/detail_screen.jpeg" width="240" alt="Media details screen" /> | <img src="screenshots/watchlist_screen.jpeg" width="240" alt="Watchlist screen" /> |

## Features

- **Home** — Featured movie or series banner, trending movie and series rails, and catalog previews with pull-to-refresh.
- **Movies & Series** — Two- or three-column poster grids with infinite scroll, image caching and fallbacks, loading skeletons, error retries, and genre filters sourced from the API.
- **Search** — Server-backed search across movies and series with 300 ms debounce, immediate keyboard submit, pagination, and duplicate-result removal.
- **Media details** — Summary information, artwork, overview, cast, tags, download links, runtime, release date, and season/episode browsing for series. Includes full-screen error retry handling and a local watchlist action.
- **Watchlist** — Offline-ready saved titles persisted with Hive CE, filterable by All, Movies, and Series.
- **Navigation** — Persistent bottom navigation for Home, Movies, Series, and Watchlist, with details and search pushed above the shell so tab state and scroll positions are preserved. On Android, pressing back at the root prompts to press back again to exit.
- **Design** — Dark theme, Inter typography, cached posters, skeleton loading states, semantic labels, and adaptive layouts for phones and tablets.

## Tech stack

- Flutter 3.47.9 / Dart 3.13.7 (project SDK constraint: `^3.12.0`)
- Riverpod for state management
- GoRouter for navigation
- Dio for API requests
- Freezed and json_serializable for models
- Hive CE for local watchlist storage
- cached_network_image, skeletonizer, url_launcher, and carousel_slider for UI and interactions

## Project structure

```text
lib/
├── main.dart
├── app/                  # App bootstrap, router, and navigation shell
├── core/                 # Theme, errors, and shared widgets
├── features/
│   ├── home/
│   ├── movies/
│   ├── series/
│   ├── media_details/
│   ├── search/
│   └── watchlist/        # Hive CE repository and local watchlist state
└── shared/
    └── media/            # API client, DTOs, repository, cards, catalogs, and paging
test/
├── features/
├── shared/media/
└── fixtures/api/         # Documented API response samples
```

## Getting started

### Prerequisites

- Flutter SDK with Dart `^3.12.0` installed
- Android Studio and/or Xcode configured for Android/iOS development

### Setup

```bash
flutter pub get
flutter run
```

### Code generation

DTOs and serialization code can be regenerated with:

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Verification

```bash
dart format lib test
flutter analyze
flutter test
```

### Builds

```bash
flutter build apk
flutter build ios --simulator
```

## API and documentation

The app uses the HomieTV API documented in [API.md](API.md). Product and implementation details are available in [HomieTV_Specification.md](HomieTV_Specification.md) and the implementation plans in the repository root.


## Download

[Download APK file](https://github.com/NyeinChanAung203/HomieTV/releases/download/v1.0.0/app-arm64-v8a-release.apk)
