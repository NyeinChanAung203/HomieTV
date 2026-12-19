# Search API Migration Plan

Replace local title matching with the search endpoint documented in [API.md](API.md). Use the existing Search screen and media detail navigation.

## Step 1 — Add the search endpoint to the repository

- [x] Add `searchMedia(String keyword, {int page = 1})` to the media repository. Send `GET /api/search` with `keyword` and `page` as Dio query parameters so spaces and non-ASCII text are encoded correctly.
- [x] Decode the response's `data`, `links`, and `meta` using the existing catalog parser. Preserve server ordering and map supported movie and series records to `MediaSummary` using the returned media type.
- [x] Extract only the page number from `links.next`. The example uses an admin host and omits the keyword from its pagination URLs. Always request the next page from the public search endpoint with the original keyword. Stop on missing, invalid, or non-advancing next pages.

## Step 2 — Replace local matching with request state

- [x] Replace the loaded-title aggregation and substring matcher in Search with a Riverpod controller scoped to the Search screen.
- [x] Trim leading and trailing whitespace and preserve the case and content of the remaining keyword. Debounce typing by 300 ms. Submit immediately from the keyboard and avoid duplicate requests for the same active keyword.
- [x] Start each new keyword at page one and reset its results and scroll position. Clearing the field returns the screen to its initial prompt without a request. Ignore responses for superseded keywords and cancel the pending debounce when Search closes.
- [x] Track initial loading, results, no results, and initial failure. Load one page at a time near the end of the results and deduplicate by media type and ID. Keep current results visible on pagination failure and retry the failed page with the same keyword.

## Step 3 — Connect the Search screen

- [x] Update the field hint and empty prompt to describe searching Movies and Series. Remove copy that limits search to loaded titles.
- [x] Show the initial loading, no-results, and retry states. Show pagination progress and retry in a footer under the current results.
- [x] Reuse poster cards and the existing details route for both media types. Preserve the keyword, loaded pages, and scroll position when returning from details.

## Step 4 — Update documentation and verify

- [x] Update the specification and main implementation checklist to describe API-backed search. Remove the local-only search limitation.
- [x] Verify both media types against the public endpoint. Confirm page advancement with a keyword that returns multiple pages, since the supplied sample has only one result. `keyword=the` returns 2337 results over 117 pages with both types mixed, `page=2` advances correctly, and a keyword with spaces is encoded correctly.
- [x] Run `flutter analyze`.
