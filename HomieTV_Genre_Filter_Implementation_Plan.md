# Genre Filter Implementation Plan

Replace the local Movie and Series filters with paginated genre results from the endpoints documented in [API.md](API.md).

## Step 1 — Simplify the filter sheets

- [x] Show only **Genres** in the Movie and Series filter sheets. Load names and counts from each catalog’s genre endpoint.
- [x] Remove year controls, year requests from the filter sheets, and the **Loaded titles only** label.
- [x] Keep one selected genre per tab. **Apply** loads that genre’s results. **Reset**, followed by **Apply**, returns to the unfiltered catalog.

## Step 2 — Connect the genre results APIs

- [x] Add `fetchCatalogByGenre(type, genreId, {page = 1})` to the media repository and reuse the existing catalog response parser.
- [x] Use `GET /api/movie-genres/{id}?page=N` for Movies and `GET /api/tv-show-genres/{id}?page=N` for Series. Use the genre ID from the corresponding genre list.
- [x] Extract the page number from `links.next` and request it from the same public genre endpoint. Stop when the next link is missing or repeats a page.

## Step 3 — Wire genre results into the catalogs

- [x] Key requests and scroll position by media type and genre ID. Show the selected genre’s results with loading, empty, and retry states.
- [x] Keep refresh and load-more scoped to the selected genre. Reuse request deduplication and footer retry. Keep responses for previous selections out of the active grid.
- [x] Keep Home on the unfiltered catalogs. Include already-loaded results for active genres in local search.

## Step 4 — Update project docs

- [x] Update the specification and main implementation checklist to describe server-backed, genre-only filtering.
- [x] Run `flutter analyze`.
