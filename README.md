<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Vivanuncios Scraper API by Piloterr – scrape Vivanuncios data as JSON" width="100%"></a>
</p>

# Vivanuncios Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Vivanuncios Scraper API** lets you extract public data from Vivanuncios as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Vivanuncios Ad API** — Vivanuncios listing API: read one Mexican property listing from its URL, with the price, covered area, address and full listing description.
- **Vivanuncios Search API** — Search Vivanuncios property listings in Mexico by place or results URL.

Use it for property price monitoring, market analytics, investment sourcing or rental yield models.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Vivanuncios Ad API](#vivanuncios-ad-api) | `/v2/vivanuncios/ad` | 200 | Vivanuncios listing API |
| [Vivanuncios Search API](#vivanuncios-search-api) | `/v2/vivanuncios/search` | 200 | Search Vivanuncios property listings in Mexico by place or results URL. Returns the asking price in MXN or USD, location, area and pagination. |

## Table of contents

- [How it works](#how-it-works)
- [Vivanuncios Ad API](#vivanuncios-ad-api)
- [Vivanuncios Search API](#vivanuncios-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Vivanuncios Ad API

Vivanuncios listing API: read one Mexican property listing from its URL, with the price, covered area, address and full listing description.

`GET | POST https://api.piloterr.com/v2/vivanuncios/ad` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Listing URL from search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/vivanuncios/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.vivanuncios.com.mx/a-venta-casa-en-condominio/condominio-fuentes-del-lago/casa-en-condominio-en-condominio-fuentes-del-lago/151361871",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type VivanunciosAd = {
  id?: string;
  url?: string;
  area?: number;
  city?: string;
  image?: string;
  price?: number;
  rooms?: unknown;
  state?: string;
  title?: string;
  address?: string;
  bedrooms?: number;
  currency?: string;
  features?: string[];
  bathrooms?: number;
  operation?: string;
  description?: string;
  neighborhood?: string;
  price_display?: string;
  property_type?: string;
};

const params = new URLSearchParams({
  "query": "https://www.vivanuncios.com.mx/a-venta-casa-en-condominio/condominio-fuentes-del-lago/casa-en-condominio-en-condominio-fuentes-del-lago/151361871",
});

const response = await fetch(`https://api.piloterr.com/v2/vivanuncios/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as VivanunciosAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/vivanuncios/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.vivanuncios.com.mx/a-venta-casa-en-condominio/condominio-fuentes-del-lago/casa-en-condominio-en-condominio-fuentes-del-lago/151361871"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "151361871",
  "url": "https://www.vivanuncios.com.mx/a-venta-casa-en-condominio/condominio-fuentes-del-lago/casa-en-condominio-en-condominio-fuentes-del-lago/1…",
  "area": 180,
  "city": "Aguascalientes",
  "image": "https://img10.naventcdn.com/avisos/18/01/51/36/18/64/720x532/1637412491.jpg?rapc=bXZhX2ltYWdl?isFirstImage=true",
  "price": 2250000,
  "rooms": null,
  "state": "Aguascalientes",
  "title": "Casa en Condominio en Condominio Fuentes del Lago",
  "address": "1857",
  "bedrooms": 3,
  "currency": "MXN",
  "features": [
    "Terraza",
    "Mascotas"
  ],
  "bathrooms": 2,
  "operation": "venta",
  "description": "¡Bienvenido a Condominio Fuentes del Lago en Aguascalientes! Esta casa en condominio de tres pisos es perfecta para quienes buscan comodi…",
  "neighborhood": "Condominio Fuentes del Lago",
  "price_display": "MN 2,250,000",
  "property_type": "Casa en condominio"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `area` | integer |  |
| `city` | string |  |
| `image` | string |  |
| `price` | integer |  |
| `rooms` | null |  |
| `state` | string |  |
| `title` | string |  |
| `address` | string |  |
| `bedrooms` | integer |  |
| `currency` | string |  |
| `features` | string[] |  |
| `bathrooms` | integer |  |
| `operation` | string |  |
| `description` | string |  |
| `neighborhood` | string |  |
| `price_display` | string |  |
| `property_type` | string |  |

## Vivanuncios Search API

Search Vivanuncios property listings in Mexico by place or results URL. Returns the asking price in MXN or USD, location, area and pagination.

`GET | POST https://api.piloterr.com/v2/vivanuncios/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A place or a full vivanuncios.com.mx results URL. |
| `page` | number | — | Page from 1. Replaces the trailing pN token, so p1 becomes p2. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/vivanuncios/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.vivanuncios.com.mx/s-venta-inmuebles/aguascalientes/v1c1097l1000p1",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type VivanunciosSearch = {
  results?: {
    id?: string;
    url?: string;
    area?: number;
    image?: string;
    price?: number;
    title?: string;
    parking?: number;
    bedrooms?: number;
    currency?: string;
    location?: string;
    bathrooms?: number;
    area_display?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "https://www.vivanuncios.com.mx/s-venta-inmuebles/aguascalientes/v1c1097l1000p1",
});

const response = await fetch(`https://api.piloterr.com/v2/vivanuncios/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as VivanunciosSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/vivanuncios/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.vivanuncios.com.mx/s-venta-inmuebles/aguascalientes/v1c1097l1000p1"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "151361871",
      "url": "https://www.vivanuncios.com.mx/a-venta-casa-en-condominio/condominio-fuentes-del-lago/casa-en-condominio-en-condominio-fuentes-del-lago/1…",
      "area": 100,
      "image": "https://img10.naventcdn.com/avisos/18/01/51/36/18/64/360x266/1637412491.jpg",
      "price": 2250000,
      "title": "Casa en condominio en Condominio Fuentes del Lago",
      "parking": 2,
      "bedrooms": 3,
      "currency": "MXN",
      "location": "Condominio Fuentes del Lago, Aguascalientes",
      "bathrooms": 2,
      "area_display": "100 m² lote",
      "price_display": "MN 2,250,000"
    }
  ],
  "pagination": {
    "next": "https://www.vivanuncios.com.mx/s-venta-inmuebles/aguascalientes/v1c1097l1000p2",
    "page": 1,
    "per_page": 30,
    "total_pages": 95,
    "total_results": 2839
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].area` | integer |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].title` | string |  |
| `results[].parking` | integer |  |
| `results[].bedrooms` | integer |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].bathrooms` | integer |  |
| `results[].area_display` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Price monitoring** — Track asking prices and price drops per area.
- **Market analytics** — Measure inventory, days on market and price per m² / sqft.
- **Investment sourcing** — Detect undervalued properties as soon as they are listed.
- **Rental yield models** — Combine sale and rent listings to estimate yields.
- **Proptech products** — Power portals, valuation tools and alerts with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Vivanuncios plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Vivanuncios?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/vivanuncios/ad` **200**, `/v2/vivanuncios/search` **200**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Vivanuncios API return?

Each endpoint returns structured JSON: **Vivanuncios Ad** — `id`, `url`, `area`, `city`, `image`, `price`; **Vivanuncios Search** — `results[]`, `results[].id`, `results[].url`, `results[].area`, `results[].image`, `results[].price`.

### How do I paginate Vivanuncios results?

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

- [Apartments Scraper API](https://github.com/piloterr/apartments-scraper)
- [Argenprop Scraper API](https://github.com/piloterr/argenprop-scraper)
- [Centris Scraper API](https://github.com/piloterr/centris-scraper)
- [Daft Scraper API](https://github.com/piloterr/daft-scraper)
- [Domain.com.au Scraper API](https://github.com/piloterr/domaincomau-scraper)
- [Fotocasa Scraper API](https://github.com/piloterr/fotocasa-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Vivanuncios is a trademark of its respective owner. This repository is not affiliated with or endorsed by Vivanuncios. Examples are released under the MIT license.</sub>
