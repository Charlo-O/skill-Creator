---
name: scrapling
description: Build and debug Python web scraping tasks with the Scrapling framework. Use when the user asks to scrape websites, extract structured data from HTML, handle JavaScript-rendered pages, bypass common anti-bot friction, or scale from one-page extraction to multi-page crawling with Scrapling fetchers/spiders.
---

# Scrapling

Use this skill to implement practical Scrapling-based scraping workflows quickly and safely.

## Quick Start Workflow

1. Confirm scraping goal and output schema (fields, format, pagination depth).
2. Pick the lightest viable fetcher:
   - `Fetcher` for static HTML.
   - `StealthyFetcher` for protected/static-ish pages.
   - `DynamicFetcher` for JS-heavy pages.
3. Build selectors with `css()` first, then fallback to `xpath()` when needed.
4. Extract normalized fields and return JSON/JSONL-ready records.
5. If multi-page/site crawl is needed, move logic into a `Spider`.
6. Add retries, pacing, and proxy/session settings only when required.

## Fetcher Selection Rules

- Start with `Fetcher` unless evidence shows content is missing.
- Upgrade to `DynamicFetcher` if key data appears only after JS execution.
- Use `StealthyFetcher` when requests are blocked/challenged.
- Prefer deterministic waiting (`network_idle`, explicit selector checks) over blind sleeps.

For code templates and usage snippets, read `references/quick-reference.md`.

## Extraction Pattern

- Select a container list first (e.g., product cards).
- Extract child fields per container.
- Guard missing values (`get(default=None)` style patterns).
- Normalize whitespace, URLs, numeric values, and timestamps before output.
- Keep the extraction function pure (input response -> output dict/list).

## Spider Pattern

- Define `name`, `start_urls`, and async `parse`.
- Yield dict items for data and enqueue next-page requests when paginating.
- Keep parsing logic reusable between fetcher and spider paths.
- Use streaming mode for long runs when incremental results are useful.

## Reliability & Safety

- Respect robots.txt, terms of use, and legal constraints.
- Avoid aggressive concurrency by default; scale gradually.
- Avoid collecting sensitive personal data unless explicitly requested.
- Add domain-aware delays/retries for stability.

## Deliverables

When implementing for a user, return:

1. Runnable Python script(s).
2. Dependency/install commands.
3. Output example (JSON object/array).
4. Short notes on fetcher choice and anti-block assumptions.
