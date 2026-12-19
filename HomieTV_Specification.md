# HomieTV — Movie & TV Series App Specification

## 1. Project overview

- Name: HomieTV
- Platform: Android and iOS
- Framework: Flutter and Dart
- Theme: Dark mode by default
- API base URL: https://www.homietv.com/api/
- Objective: Provide a cinematic movie and television discovery experience, with trending content, browsable catalogs, and local watchlists.

## 2. Visual design system

| Token | Hex |
|---|---|
| Background | #0B0D12 |
| Surface | #151922 |
| Elevated surface | #222835 |
| Primary accent | #64E5C4 |
| Primary text | #F5F7FA |
| Secondary text | #9CA3AF |
| Rating | #FBBF24 |
| Error | #F87171 |

Use Inter or Manrope, screen headings at 24–28sp, section headings at 18–20sp, titles at 14–16sp and metadata at 12–14sp. Use 16px spacing at screen edges, 12px grid gaps, 8–12px corner radii, 2:3 posters, and large featured artwork with legible gradient overlays. Use the accent for selected navigation, actions and filter chips; use dark text on accent-filled buttons. Provide an accessible contrast ratio, semantic labels, 48px touch targets, scalable text, and layouts that adapt to phone and tablet screen widths.

## 3. Navigation

Persistent bottom bar: Home, Movies, Series, Watchlist. A search action on the top app bar opens local catalog search. Tapping a media card opens its detail screen; back navigation preserves the selected tab, filters and scroll position.

## 4. Screen specifications

### Home
- Top bar: HomieTV wordmark and search action.
- Featured banner: select a valid item from the trending response; use its actual poster, title, year, rating and type. CTA: View details.
- Horizontal Trending Movies and Trending Series poster rails.
- Latest Movies and Latest Series sections showing initial catalog results. Label as “Latest” only after sort order is confirmed; otherwise label Movies and Series.
- See all opens the corresponding catalog or trending list.
- Pull-to-refresh; load and error states per section where possible.

### Movies
- Title, search and filter actions.
- Two- or three-column responsive poster grid.
- Cards: poster, title (up to two lines), year, rating, optional resolution. Use actual returned values.
- Filter sheet: genres only, loaded from the movie genres endpoint with counts beside each name. No year or tag controls.
- One selected genre per tab. **Apply** loads that genre’s paginated results from `/api/movie-genres/{id}?page=N`; **Reset** followed by **Apply** returns to the unfiltered catalog. Keep loading, empty, error retry, refresh, and scroll position scoped to the selected genre.
- Load more using `links.next`; continue requesting the same public genre endpoint and stop when the next link is null or repeats a page. Keep previous-selection responses out of the active grid.
- Home stays on the unfiltered catalogs. Local search includes loaded catalog titles and already-loaded results for active genres.

### Series
- Shared grid and layout with Movies.
- Show season count when populated, handling singular/plural.
- Use series genres from `/api/tv-show-genres` rather than movie genres. Selected genres load from `/api/tv-show-genres/{id}?page=N` with the same apply, reset, empty, retry, refresh, and pagination behavior as Movies.
- Load more using links.next; continue requesting the same public genre endpoint and stop when null or repeated.

### Media details
- Poster, title, year, rating, type, categories, resolution (if present), seasons (if present), and local Add to Watchlist/Remove action.
- Optional adult content handling policy via is_adult. Do not reveal blocked content if a content restriction is active.
- Fetch richer metadata by slug from the movie or series detail endpoint. Display overview, artwork, credits, runtime, release date, and tags when available. Show the returned seasons and episodes on Series details.
- Keep the catalog summary and local Watchlist action visible when detail loading fails. Offer an inline retry. Playback and download controls are outside the detail screen's scope.

### Search
- Search Movies and Series through the server-backed search endpoint. Requests start on page one per keyword, and the keyword is trimmed but otherwise sent unchanged.
- Debounce typing by 300 ms, submit immediately from the keyboard, and skip duplicate requests for the active keyword. Clearing the query returns to the initial prompt without a request.
- Results use the same reusable cards and details route; support initial loading, results, no results, initial failure with retry, and a clear action.
- Paginate one page at a time near the end of the results and deduplicate by media type + ID. Keep current results visible on pagination failure and offer a footer retry for the failed page.

### Watchlist
- Saved titles stored on device; no account required.
- Tabs or chips: All, Movies, Series.
- Store type + id as the composite identifier; persist media summary or refresh from an appropriate confirmed endpoint.
- Allow removal and show an empty state with Browse Movies / Browse Series.
- No synchronization or cross-device account features in MVP.

## 5. API integration

| Endpoint (GET relative to base URL) | Purpose | Model |
|---|---|---|
| movie-tags | Movie tags; used to resolve the "Trending" tag id for Trending movies | ApiResponse<MovieFilterModel> |
| tv-show-tags | Series tags; used to resolve the "Trending" tag id for Trending series | ApiResponse<TvShowFilterModel> |
| movies | Movie catalog | ApiResponse<MediaModel> |
| movies/{slug} | Movie details | Object-shaped movie detail response |
| tv-shows/{slug} | Series details and episodes | Object-shaped series detail response |
| tv-shows/all | Series catalog | ApiResponse<MediaModel> |
| trending/movies | Legacy Trending movies endpoint (unused; replaced by the movie tag) | ApiResponse<MediaModel> |
| trending/tv-shows | Legacy Trending series endpoint (unused; replaced by the TV show tag) | ApiResponse<MediaModel> |
| movie-genres | Movie genre filter names and counts | ApiResponse<MovieFilterModel> |
| tv-show-genres | Series genre filter names and counts | ApiResponse<TvShowFilterModel> |
| movie-genres/{id}?page=N | Paginated movie results for a selected genre | Catalog response with links/meta |
| tv-show-genres/{id}?page=N | Paginated series results for a selected genre | Catalog response with links/meta |
| movie-tags/{id}?page=N | Paginated movie results for a tag; Trending movies use the "Trending" tag | Catalog response with links/meta |
| tv-show-tags/{id}?page=N | Paginated series results for a tag; Trending series uses the "Trending" tag | Catalog response with links/meta |
| movie-years | Movie release years (not used by filter UI) | ApiResponse<MovieYearModel> |
| tv-show-years | Series release years (not used by filter UI) | ApiResponse<TvShowYearModel> |
| search?keyword=K&page=N | Movie and series search | Catalog response with links/meta; data items carry `type` |

- Standard response: success, message, data. Handle false success and malformed responses.
- Catalog pagination: links.next, links.prev, meta.current_page, meta.last_page, meta.total. Trigger one next request near the end of the list and prevent duplicates. Genre and tag result pages reuse the same parser; extract the next page from links.next and request it from the same public genre or tag endpoint, stopping when the link is null or does not advance past the current page. Trending series resolve the tag named "Trending" from tv-show-tags at runtime rather than hard-coding its id. Search pagination follows the same rule, but the next page is always requested from the public search endpoint with the original keyword, because the returned links point to an admin host and omit the keyword.
- Preserve year and rating as strings in API DTOs. Display valid ratings; use an unavailable label for missing/invalid values (confirm whether 0.0 is a sentinel). Format seasons when present.
- is_adult, homietv and ysflix are integer flags. Do not assume homietv/ysflix represent playable sources; confirm their semantics.
- Filtering is genre-only and server-backed through the public movie-genres/{id} and tv-show-genres/{id} endpoints. Year filters and tag filters are not offered. Search is server-backed through the search endpoint; sorting parameters remain undocumented and require confirmation before being implemented server-side.

## 6. Architecture

Recommended feature-first structure with presentation, domain and data layers:
- core: theme, networking, errors, widgets
- features/home
- features/movies
- features/series
- features/media_details
- features/search
- features/watchlist
- shared/media: reusable API models, cards, pagination, repository abstractions

Suggested libraries: dio, freezed, json_serializable, flutter_riverpod (or flutter_bloc), go_router, cached_network_image and a local persistent storage solution such as Drift or Hive CE. Reuse the existing Freezed models. Repositories should own network requests; state management should expose loading, data, error and pagination states.

## 7. Functional and nonfunctional requirements

- Pull-to-refresh; loading skeletons; actionable retry; meaningful empty states; image fallback for failed artwork.
- Cache poster images and deduplicate paginated content by type + id. Keep previously loaded content visible on pagination errors; provide a retry at the bottom.
- Avoid overlapping requests; restore grid scroll position and selected genre after navigating back. Keep requests, refresh, and pagination scoped to the selected `(media type, genre)` selection.
- Persist watchlist across app restarts. Display a network unavailable state and locally stored watchlist while offline.
- Include accessibility labels on poster cards, buttons and icons; do not rely on color alone.
- Test JSON decoding against all ten supplied response samples, including null resolution, absent seasons, nullable pagination links and empty categories.
- Test pagination termination, requests that fail, search empty states and watchlist persistence.
- Do not log private tokens or sensitive URLs; comply with content rights and regional availability requirements.

## 8. Scope and milestones

MVP: dark design system, navigation, home, movies, series, shared details, catalog pagination, server-backed genre filters, server search and watchlist. Implement filters and search according to confirmed data availability.

Future API-dependent features: sorting, year and tag filtering, trailers, authorized video playback with subtitles and quality controls, accounts, cross-device favorites and continue watching.

The supplied API examples document discovery, listing, genre filtering, search, and metadata detail endpoints. Playback, sorting parameters, authentication, and user-specific endpoints require confirmation before development. This specification assumes a Flutter implementation and proposes the design direction and local features; neither the palette nor those features were dictated by the API.
