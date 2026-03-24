# Scrapling Quick Reference

## Install

```bash
pip install scrapling
# Optional extras depend on fetcher usage; install project extras when needed.
```

## Minimal static fetch

```python
from scrapling.fetchers import Fetcher

page = Fetcher.fetch("https://example.com")
title = page.css("title::text").get()
print(title)
```

## Stealthy fetch

```python
from scrapling.fetchers import StealthyFetcher

StealthyFetcher.adaptive = True
page = StealthyFetcher.fetch(
    "https://example.com",
    headless=True,
    network_idle=True,
)
cards = page.css(".product", auto_save=True)
```

## Adaptive re-selection after layout changes

```python
# Later runs can try adaptive=True if original selectors break
cards = page.css(".product", adaptive=True)
```

## Basic spider skeleton

```python
from scrapling.spiders import Spider, Response

class DemoSpider(Spider):
    name = "demo"
    start_urls = ["https://example.com"]

    async def parse(self, response: Response):
        for card in response.css(".product"):
            yield {
                "title": card.css("h2::text").get(),
                "price": card.css(".price::text").get(),
            }

DemoSpider().start()
```

## Practical selector strategy

1. Container first: `.item` / `.card` / row selector.
2. Child fields second: title, link, price, date.
3. Prefer specific selectors over deep brittle chains.
4. Keep fallback selectors for critical fields.

## Common debugging checklist

- Empty fields: check rendered HTML vs response HTML.
- Dynamic page mismatch: switch to `DynamicFetcher`.
- Block/challenge pages: switch to `StealthyFetcher`, reduce rate, rotate proxy/session.
- Flaky selectors: capture robust anchors (attributes/text patterns), then add adaptive selection.
