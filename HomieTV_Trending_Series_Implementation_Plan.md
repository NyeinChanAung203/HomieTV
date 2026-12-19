# Trending Series Implementation Plan

Load trending series from the TV show tag named "Trending" instead of the `trending/tv-shows` endpoint. The tag list comes from `GET /api/tv-show-tags` in [API.md](API.md), and the tag's series come from `GET /api/tv-show-tags/{id}?page={page}`.

Example: `https://www.homietv.com/api/tv-show-tags/7?page=1`, where `7` is the id of the "Trending" tag in the series tag list.

This plan mirrors [HomieTV_Trending_Movies_Implementation_Plan.md](HomieTV_Trending_Movies_Implementation_Plan.md). Keep the two changes in the same shared code where possible.

## Step 1 — Resolve the Trending tag

- [x] Find the "Trending" entry in `GET /api/tv-show-tags` by its `name` (exact match after trimming) and use its `id`. Do not hard-code `7`.
- [x] Add a repository method, for example `fetchTrendingSeriesTagId()`, that reads the series tag list through the existing `fetchTags(MediaType.series)` path or a dedicated decoder. Throw a typed error when the tag is missing. (`fetchTrendingSeriesTagId()` throws `TrendingTagNotFound`.)
- [x] Cache the resolved id for the app session in a Riverpod provider so the tag list is requested once. (`trendingSeriesTagIdProvider`, with `keepAlive`.)

## Step 2 — Add the tag-series endpoint

- [x] Add `MediaApiEndpoints.tvShowTag(int tagId)` returning `tv-show-tags/$tagId` in `lib/shared/media/data/media_api_endpoints.dart`.
- [x] Send `page` as a Dio query parameter, the same way `searchMedia` and `fetchCatalogByGenre` do.
- [x] Decode the response with the existing catalog decoder (`_decodeCatalog`) and map it to `CatalogPage`. Use `links.next` and `meta` for pagination.
- [x] Confirm the response shape on a live call. Checked: `links` (`next` is `admin.homietv.com/fweb/tv-show-tags/7?page=2`) and `meta` (`last_page` 20, `total` 398) are present, and items carry `type: "tv-show"`.
- [x] Note that the sample's `message` says "Movies All by Tag ID" even though it is the TV show endpoint. Do not rely on `message` for anything. Check `type` on each item instead.

## Step 3 — Update the domain and repository

- [x] Add a series path for trending in `MediaRepository`, or make `fetchTrending(MediaType type, {int page = 1})` branch on the type. Movies and series should use the same signature. (Separate `fetchTrendingSeries(int tagId, {int page = 1})`, parallel to `fetchTrendingMovies`.)
- [x] Return a page object with the items, the current page, and whether a next page exists. Reuse `TrendingPage` if it fits, or switch it to `CatalogPage` as in the movies plan. (`CatalogPage`.)
- [x] Map each item with `_toSummary`. Series items must keep `MediaType.series`, which the `tv-show` check already does.

## Step 4 — Update the trending controller

- [x] The controller is already a family keyed by `MediaType`. Add the same page, loading-more, and page-error state for series that the movies plan adds. (Shared `TrendingState`.)
- [x] Load the first page on build and one further page when the user nears the end of the list. Load one page at a time.
- [x] Deduplicate items by `MediaKey` across pages. (`_merge`.)
- [x] Keep loaded items visible when a later page fails, and retry that page on request.
- [x] Keep `refresh()` restarting at page 1.

## Step 5 — Update the UI

- [x] Check `lib/features/home/presentation/trending_screen.dart` and `home_screen.dart`, which the series Trending view uses. Add the pagination footer and the near-end trigger, the same as for movies. (Both screens are shared by type, so the footer and near-end trigger already apply to series.)
- [x] Reuse the poster cards and the media details route for series.

## Step 6 — Update documentation

- [x] Add `GET /api/tv-show-tags/{id}?page={page}`, with the sample response, to `API.md`. (Added a "TV Show Trending Tag" section with the response fields and pagination; the full `data` array is not copied.)
- [x] Update `HomieTV_Specification.md` so series Trending comes from the "Trending" TV show tag. (Also replaced the `trending/tv-shows` row with a legacy note.)
- [x] Update the `tv-show-tags/7` comment block at the bottom of `media_api_endpoints.dart`.

## Step 7 — Verify

- [x] Run `dart format lib test` and `flutter analyze`. `dart format` passed; `flutter analyze lib` reports no issues. The full `flutter analyze` still fails in existing test files that call the removed `fetchTrending` and `TrendingPage` (left as-is per your instruction).
- [ ] Run the app and confirm the Trending series list loads, pages on scroll, and shows retry after a failed page. Per AGENTS.md, do not add test cases for now.

## Open questions

1. **Shared work:** Should the movies and series changes go in one branch? Both need the same controller and footer changes, so one pass avoids duplicate work. **Answered:** done in one pass, in the same shared code.
2. **Pagination:** Same as movies. **Answered:** pages load on scroll, one page at a time (398 series, 20 per page, 20 pages).
3. **Response shape:** **Answered:** yes. A live check confirmed `links` and `meta` on `tv-show-tags/7?page=1`.
