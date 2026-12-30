<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=pcgamingwiki-scraper"><img src="images/banner.png" alt="PCGamingWiki Scraper API by Piloterr – scrape PCGamingWiki data as JSON" width="100%"></a>
</p>

# PCGamingWiki Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=pcgamingwiki-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr PCGamingWiki Scraper API** lets you extract public data from PCGamingWiki as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **PCGamingWiki Game API** — Read one PCGamingWiki game page by title or URL: developer, platforms, release date, genres, Metacritic score and Steam app id.
- **PCGamingWiki Search API** — Search PCGamingWiki, the wiki on PC game fixes and settings, by name: page titles, ids and URLs.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [PCGamingWiki Game API](#pcgamingwiki-game-api) | `/v2/pcgamingwiki/game` | 100 | Read one PCGamingWiki game page by title or URL |
| [PCGamingWiki Search API](#pcgamingwiki-search-api) | `/v2/pcgamingwiki/search` | 100 | Search PCGamingWiki, the wiki on PC game fixes and settings, by name |

## Table of contents

- [How it works](#how-it-works)
- [PCGamingWiki Game API](#pcgamingwiki-game-api)
- [PCGamingWiki Search API](#pcgamingwiki-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=pcgamingwiki-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## PCGamingWiki Game API

Read one PCGamingWiki game page by title or URL: developer, platforms, release date, genres, Metacritic score and Steam app id.

`GET | POST https://api.piloterr.com/v2/pcgamingwiki/game` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Exact wiki title of the game, or the URL of its /wiki/ page on pcgamingwiki.com. Up to 400 characters. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/pcgamingwiki/game",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "Celeste",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type PcgamingwikiGame = {
  id?: number;
  url?: string;
  score?: number;
  title?: string;
  genres?: string[];
  developer?: string;
  platforms?: string[];
  steam_appid?: number;
  release_date?: string;
};

const params = new URLSearchParams({
  "query": "Celeste",
});

const response = await fetch(`https://api.piloterr.com/v2/pcgamingwiki/game?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as PcgamingwikiGame;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/pcgamingwiki/game
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "Celeste"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": 61156,
  "url": "https://www.pcgamingwiki.com/wiki/Celeste",
  "score": 88,
  "title": "Celeste",
  "genres": [
    "Action",
    "Platform"
  ],
  "developer": "Extremely OK Games",
  "platforms": [
    "Windows",
    "OS X"
  ],
  "steam_appid": 504230,
  "release_date": "2018-01-25"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | integer | Wiki page number. |
| `url` | string | Wiki page URL. |
| `score` | integer | Metacritic score shown on the page, or null. |
| `title` | string | Page title. |
| `genres` | string[] | Genres listed on the page. |
| `developer` | string | Developers listed on the page, separated by commas, or null. |
| `platforms` | string[] | Platforms listed in the release dates of the page. |
| `steam_appid` | integer | Steam application id given by the page, or null. |
| `release_date` | string | Earliest readable release date, as YYYY-MM-DD, or null. |

## PCGamingWiki Search API

Search PCGamingWiki, the wiki on PC game fixes and settings, by name: page titles, ids and URLs.

`GET | POST https://api.piloterr.com/v2/pcgamingwiki/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A game name, or a pcgamingwiki.com search URL. Up to 300 characters. |
| `page` | number | — | Result page of up to 20 titles, starting at 1. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/pcgamingwiki/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "Celeste",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type PcgamingwikiSearch = {
  results?: {
    id?: number;
    url?: string;
    title?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "Celeste",
});

const response = await fetch(`https://api.piloterr.com/v2/pcgamingwiki/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as PcgamingwikiSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/pcgamingwiki/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "Celeste"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": 61156,
      "url": "https://www.pcgamingwiki.com/wiki/Celeste",
      "title": "Celeste"
    },
    {
      "id": 194526,
      "url": "https://www.pcgamingwiki.com/wiki/Celeste_64:_Fragments_of_the_Mountain",
      "title": "Celeste 64: Fragments of the Mountain"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 2,
    "total_pages": 1,
    "total_results": 2
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Matching wiki pages: id (wiki page number), title and url. |
| `results[].id` | integer |  |
| `results[].url` | string |  |
| `results[].title` | string |  |
| `pagination` | object | page, per_page (titles on this page), total_results, total_pages and next (search URL of the following page or null). |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Game | Search |
|---|---|---|
| cURL (Bash) | [`game`](examples/curl/game.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`game`](examples/php/game.php) | [`search`](examples/php/search.php) |
| C# | [`game`](examples/csharp/Game.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`game`](examples/go/game.go) | [`search`](examples/go/search.go) |
| Java | [`game`](examples/java/GameExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`game`](examples/ruby/game.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`game`](examples/nodejs/game.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — PCGamingWiki plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=pcgamingwiki-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape PCGamingWiki?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/pcgamingwiki/game` **100**, `/v2/pcgamingwiki/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=pcgamingwiki-scraper) for plans.

### What data does the PCGamingWiki API return?

Each endpoint returns structured JSON: **PCGamingWiki Game** — `id`, `url`, `score`, `title`, `genres`, `developer`; **PCGamingWiki Search** — `results[]`, `results[].id`, `results[].url`, `results[].title`, `pagination`, `pagination.next`.

### How do I paginate PCGamingWiki results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=pcgamingwiki-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=pcgamingwiki-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=pcgamingwiki-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=pcgamingwiki-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>PCGamingWiki is a trademark of its respective owner. This repository is not affiliated with or endorsed by PCGamingWiki. Examples are released under the MIT license.</sub>
