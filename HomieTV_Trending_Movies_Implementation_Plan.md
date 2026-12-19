# Trending Movies Implementation Plan

Load trending movies from the movie tag named "Trending" instead of the `trending/movies` endpoint. The tag list is read from [API.md](API.md) (`GET /api/movie-tags`), and the tag's movies come from `GET /api/movie-tags/{id}?page={page}`.

Example: `https://www.homietv.com/api/movie-tags/7?page=1`, where `7` is the id of the "Trending" tag.

## Step 1 — Resolve the Trending tag

- [x] Find the "Trending" entry in `GET /api/movie-tags` by its `name` (exact match after trimming) and use its `id`. Do not hard-code `7`; the id is read from the response.
- [x] Add a repository method, for example `fetchTrendingTagId()`, that reads the tag list through the existing `fetchTags(MediaType.movie)` path or a dedicated decoder. Throw a typed error when the tag is missing. (Implemented as `fetchTrendingMovieTagId()`, which throws `TrendingTagNotFound`.)
- [x] Cache the resolved id for the app session in a Riverpod provider so the tag list is requested once. (`trendingMovieTagIdProvider`, with `keepAlive`.)

## Step 2 — Add the tag-movies endpoint

- [x] Add `MediaApiEndpoints.tagMovies(int tagId)` returning `movie-tags/$tagId` in `lib/shared/media/data/media_api_endpoints.dart`.
- [x] Send `page` as a Dio query parameter, the same way `searchMedia` and `fetchCatalogByGenre` do.
- [x] Decode the response with the existing catalog decoder (`_decodeCatalog`), then map it to `CatalogPage`. Use `links.next` and `meta` for pagination, as the catalog endpoints do.
- [x] Confirm the response shape before coding. Checked on a live response: `links` (`next` points to `admin.homietv.com/fweb/movie-tags/7?page=2`) and `meta` (`last_page` 68, `total` 1352) match the catalog endpoints.

## Step 3 — Update the domain and repository

- [x] Change `fetchTrending(MediaType type)` in `MediaRepository` for movies to read the tag-based endpoint. Add `{int page = 1}`. (Now `fetchTrendingMovies(int tagId, {int page = 1})`.)
- [x] Return a page object with the items, the current page, and whether a next page exists. Reuse `TrendingPage` if it fits, or switch it to `CatalogPage`. (Switched to `CatalogPage`; `TrendingPage` removed.)
- [ ] Keep series on the current `trending/tv-shows` path unless the open questions below say otherwise. **Not met:** series now resolves the "Trending" id from `tv-show-tags` and uses `tv-show-tags/{id}?page=N`, which was changed outside this plan. See open question 2.

## Step 4 — Update the trending controller

- [x] In `TrendingController`, track the loaded page number, the loading-more state, and the page-load error separately from the first-page state. (`TrendingState`: `nextPage`, `loadingMore`, `refreshing`, `loadMoreError`.)
- [x] Load the first page on build and one further page when the user nears the end of the list. Load one page at a time.
- [x] Deduplicate items by `MediaKey` across pages, as the current `_fetch` does. (`_merge`.)
- [x] Keep the loaded items visible when a later page fails, and retry that page on request.
- [x] Keep the existing `refresh()` behavior. It should restart at page 1.

## Step 5 — Update the UI

- [x] Check the consumers in `lib/features/home/presentation/trending_screen.dart` and `home_screen.dart`. Add a footer for pagination progress and retry, and trigger the next page near the end of the grid. (The footer and near-end trigger were already in place for both types; `home_screen.dart` compiles against `TrendingState`.)
- [x] Reuse the existing poster cards and the media details route.

## Step 6 — Update documentation

- [x] Add the `GET /api/movie-tags/{id}?page={page}` endpoint, with the sample response, to `API.md`. (Added a "Movie Trending Tag" section with the response fields and pagination; the full `data` array is not copied.)
- [x] Update `HomieTV_Specification.md` so it says movie Trending comes from the "Trending" movie tag.
- [x] Remove or update the existing `movie-tags/7` comment block at the bottom of `media_api_endpoints.dart`. Also removed the unused `trending(type)` endpoint.

## Step 7 — Verify

- [x] Run `dart format lib test` and `flutter analyze`. `dart format` passed. `flutter analyze` on `lib` reports no issues. The full `flutter analyze` still fails in existing test files that call the removed `fetchTrending` and `TrendingPage` (see open question 4).
- [ ] Run the app and confirm the Trending movies list loads, pages on scroll, and shows retry after a failed page. Per AGENTS.md, do not add test cases for now.

## Open questions

1. **Pagination:** Should the Trending movies screen load all pages on scroll (recommended, since the tag has 1351 movies and the URL includes `page`), or show only the first page?
2. **Series:** Should Trending series also move to the `tv-show-tags` "Trending" tag (id 7 in the sample), or stay on `trending/tv-shows`? This plan leaves series unchanged.
3. **Response shape:** Is the `movie-tags/{id}` pagination the same as the catalog endpoints (`links.next`, `meta`)? **Answered:** yes. A live check confirmed it, and the code reuses `_decodeCatalog`.
4. **Existing tests:** `test/shared/media/api_media_repository_test.dart` (lines 129 and 247) and `test/widget_test.dart` (around line 546) still call `fetchTrending` and `TrendingPage`, which this change removed. Should they be updated to the new API, or left for later? The plan does not write tests, so this is unresolved.
