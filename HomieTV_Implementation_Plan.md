# HomieTV MVP Implementation Plan

Build the Android and iOS discovery app described in [HomieTV_Specification.md](HomieTV_Specification.md). Use the ten examples in [API.md](API.md) as response fixtures. The starting point is the Flutter starter screen and counter test.

Work through the steps in order. Mark each task `[x]` after implementing it and completing its verification. Leave tasks that depend on API confirmation unchecked until the contract is verified.

## Feature-first folder structure

```text
lib/
├── main.dart
├── app/                      # App bootstrap, router, and navigation shell
├── core/                     # Theme, Dio configuration, errors, and generic widgets
├── features/
│   ├── home/presentation/
│   ├── movies/presentation/
│   ├── series/presentation/
│   ├── media_details/presentation/
│   ├── search/presentation/
│   └── watchlist/
│       ├── data/             # Hive CE storage and repository implementation
│       ├── domain/           # Watchlist repository contract
│       └── presentation/
└── shared/
    └── media/
        ├── data/             # Catalog API client, DTOs, and repository implementation
        ├── domain/           # Media summaries, identity, and repository contracts
        └── presentation/     # Poster cards, catalog grid, and pagination state

test/
├── features/                 # Feature state and widget tests
├── shared/media/             # DTO, repository, and pagination tests
└── fixtures/api/             # The ten documented API response samples
```

Keep each screen and its Riverpod controllers in the feature's `presentation/` folder. Add feature-local `domain/` and `data/` folders when a feature owns a repository contract or data source. Movies and Series share catalog infrastructure while keeping their screen and filter state in their own feature folders. Mirror source paths in tests where practical.

## Step 1 — Set up the app foundation

- [x] Select Flutter 3.44.0 with Dart 3.12.0 and run `flutter pub get`. The Flutter 3.32.0 installation previously found on `PATH` does not satisfy the SDK constraint.
- [x] Keep Dio, Riverpod, Freezed, json_serializable, hive_ce, hive_ce_flutter and cached_network_image. Add go_router.
- [x] Add internet permission to the main Android manifest so release builds can load catalogs and artwork.

## Step 2 — Implement the API and repositories

- [x] Create the feature-first structure above as screens, repositories, and tests are implemented.
- [x] Generate Freezed DTOs for all ten endpoints. Decode catalog `links` and `meta` separately from trending's boolean `next`. Preserve year and rating as strings and handle nullable resolution, absent seasons, and empty categories.
- [x] Map responses to immutable media summaries keyed by `(type, id)`. Keep Dio calls inside the data layer and expose typed errors for offline requests, HTTP failures, `success: false`, and malformed responses. Keep tokens and sensitive URLs out of logs.

## Step 3 — Build the theme and navigation

- [x] Apply the specified dark palette and typography, bundle Inter, and build shared 2:3 poster cards with cached artwork and image fallbacks. Add skeletons, retry controls, and empty states.
- [x] Build an indexed navigation shell for Home, Movies, Series, and Watchlist. Push search, details, and trending lists above it so back navigation restores the tab, filters, and scroll position.
- [x] Use two grid columns on phones and three on wider layouts. Provide scalable text, semantic labels, and 48px touch targets.

## Step 4 — Implement the Movies and Series catalogs

- [x] Build a shared poster grid with separate state for Movies and Series. Display returned titles, years, ratings, and available resolution or season counts.
- [x] Load the first page on entry and refresh from page one.
- [x] Verify that the public Movies endpoint honors `page=2`. The user confirmed that `/api/movies?page=2` returned `meta.current_page: 2`.
- [x] Verify that the public Series endpoint honors `page=2`. The user confirmed that `/api/tv-shows/all?page=2` returned `meta.current_page: 2`. Use the public catalog endpoints for pagination because the sample links point to an admin host.
- [x] Trigger one next-page request near the end of the grid. Stop at a null or repeated link, deduplicate by `(type, id)`, and discard stale requests after refresh. Keep loaded cards visible and show a footer retry if pagination fails.
- [x] Fetch genre names and counts for each catalog. Filter is genre-only with one selected genre per tab. Apply loads that genre’s paginated results from the public movie-genres/{id} or tv-show-genres/{id} endpoint; Reset followed by Apply returns to the unfiltered catalog. Keep loading, empty, retry, refresh, pagination, and scroll state keyed by media type and genre ID, and keep Home on the unfiltered catalogs. Year, tag, and local loaded-title filtering are not offered.

## Step 5 — Implement Home and media details

- [x] Load the two trending rails and two catalog previews independently. Share catalog first-page data with the tabs. Give sections independent retry controls and support pull-to-refresh.
- [x] Feature the first usable trending movie or, if none is available, the first usable trending series. Use returned artwork and metadata, and open media details from the banner and cards.
- [x] Link **See all** to the appropriate catalog tab or trending list. Label the catalog previews **Movies** and **Series** until the API's sort order is confirmed.
- [x] Build details from the media summary. Show categories and available resolution or season counts, and connect the watchlist action in Step 6.

## Step 6 — Implement search and watchlist

- [x] Search Movies and Series through the server-backed search endpoint with a 300 ms debounce, immediate keyboard submit, and duplicate-request suppression. Start each keyword at page one, ignore superseded responses, handle empty queries, no results, and clearing the query, and reuse media cards.
- [x] Paginate search results one page at a time, deduplicate by media type and ID, and keep results visible with a footer retry when a page fails.
- [x] Store watchlist summaries in Hive CE using a key that combines media type and ID. Load saved summaries at startup and update visible state after successful writes.
- [x] Share watchlist state between details and Watchlist. Support Add and Remove, All/Movies/Series filters, and browse shortcuts in the empty state. Make saved titles accessible offline.

## Step 7 — Verify the MVP

- [x] Test pagination termination, one in-flight next-page request, duplicates, refresh during pagination, and retry after a failed page.
- [x] Replace the counter smoke test with app navigation coverage. Test back navigation, filter apply/reset, independent Home section failures, and search empty and no-match states.
- [x] Test watchlist persistence after reopening the database. Include a movie and series with the same numeric ID.
- [x] Run code generation, formatting, `flutter analyze`, and `flutter test`.
- [x] Build an Android release APK and an iOS simulator build. Smoke-test launch, browsing, and offline watchlist access on both platforms. Check text scaling and touch targets at phone and tablet widths.

## Movie and Series detail API follow-up

- [x] Fetch movie and series details by slug and verify the returned media identity.
- [x] Show richer metadata and artwork with summary fallback, retry, and local Watchlist access.
- [x] Show Series seasons and episodes. Cover both API fixtures and exercise Series season switching and offline retry in widget tests.

## MVP defaults and follow-up scope

Treat a rating of `0.0` as unavailable until its meaning is confirmed. Use the first trending response until the paging parameter is confirmed. Sorting, year and tag filtering, playback, accounts, and sync depend on confirmed API contracts. Adult-content restriction is optional for MVP. If it is enabled, apply it before passing media to any screen or search results.
