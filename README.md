<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autovia-scraper"><img src="images/banner.png" alt="Autovia Scraper API by Piloterr – scrape Autovia data as JSON" width="100%"></a>
</p>

# Autovia Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autovia-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Autovia Scraper API** lets you extract public data from Autovia as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Autovia Ad API** — Read one car ad on Autovia.sk in Slovakia from its URL: price, year, mileage, power, engine size, fuel, gearbox, colour and seller.
- **Autovia Search API** — Search car ads on Autovia.sk, a Slovak classifieds site, by brand or listing URL and get price, year, mileage, engine and seller for each car.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Autovia Ad API](#autovia-ad-api) | `/v2/autovia/ad` | 200 | Read one car ad on Autovia.sk in Slovakia from its URL |
| [Autovia Search API](#autovia-search-api) | `/v2/autovia/search` | 200 | Search car ads on Autovia.sk, a Slovak classifieds site, by brand or listing URL and get price, year, mileage, engine and seller for each car. |

## Table of contents

- [How it works](#how-it-works)
- [Autovia Ad API](#autovia-ad-api)
- [Autovia Search API](#autovia-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autovia-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Autovia Ad API

Read one car ad on Autovia.sk in Slovakia from its URL: price, year, mileage, power, engine size, fuel, gearbox, colour and seller.

`GET | POST https://api.piloterr.com/v2/autovia/ad` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full URL of an ad on autovia.sk, with /detail/ in its path, such as a url value returned by Autovia Search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/autovia/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.autovia.sk/detail/skoda-superb-combi-20-tdi-scr-joy-4x4-dsg/AmhIjuDVXyR",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AutoviaAd = {
  id?: string;
  url?: string;
  body?: string;
  fuel?: string;
  name?: string;
  year?: number;
  color?: string;
  image?: string;
  price?: number;
  mileage?: number;
  location?: string;
  power_kw?: number;
  engine_cc?: number;
  seller_name?: string;
  transmission?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.autovia.sk/detail/skoda-superb-combi-20-tdi-scr-joy-4x4-dsg/AmhIjuDVXyR",
});

const response = await fetch(`https://api.piloterr.com/v2/autovia/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AutoviaAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/autovia/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.autovia.sk/detail/skoda-superb-combi-20-tdi-scr-joy-4x4-dsg/AmhIjuDVXyR"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "AmhIjuDVXyR",
  "url": "https://www.autovia.sk/detail/skoda-superb-combi-20-tdi-scr-joy-4x4-dsg/AmhIjuDVXyR",
  "body": "Combi",
  "fuel": "Diesel",
  "name": "Škoda Superb Combi 2.0 TDI EVO 147kW 4x4 DSG",
  "year": 2022,
  "color": "Šedá/ sivá",
  "image": "https://img.autovia.sk/foto/Njk1eDU1MC9maWx0ZXJzOndhdGVybWFyayhhZXUvUm03TDJEV1lFX2ZzcywtMjAsMjAsMTAsMjAsbm9uZSk6cXVhbGl0eSg4NSk6Zm9ybWF0K…",
  "price": 20990,
  "mileage": 112428,
  "location": "Prievidza",
  "power_kw": 147,
  "engine_cc": 1968,
  "seller_name": "example",
  "transmission": "7-st. automatická",
  "price_display": "20 990 €"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Identifier of the ad, the last part of its URL. |
| `url` | string | URL of the ad. |
| `body` | string | Body type, such as SUV or Combi. |
| `fuel` | string | Fuel type, in Slovak. |
| `name` | string | Title of the ad. |
| `year` | integer | Model year of the car. |
| `color` | string | Colour, in Slovak. |
| `image` | string | URL of the main photo. |
| `price` | integer | Asking price in euros. |
| `mileage` | integer | Odometer reading in kilometres. |
| `location` | string | Town of the seller, when published. |
| `power_kw` | integer | Engine power in kW. |
| `engine_cc` | integer | Engine displacement in cubic centimetres. |
| `seller_name` | string | Name of the seller, when published. |
| `transmission` | string | Gearbox, in Slovak. |
| `price_display` | string | Price formatted with the euro sign. |

## Autovia Search API

Search car ads on Autovia.sk, a Slovak classifieds site, by brand or listing URL and get price, year, mileage, engine and seller for each car.

`GET | POST https://api.piloterr.com/v2/autovia/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A brand, a brand and model, or the URL of a listing page on autovia.sk, which keeps its filters and page number. Up to 300 characters. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/autovia/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "skoda",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AutoviaSearch = {
  results?: {
    id?: string;
    url?: string;
    body?: string;
    fuel?: string;
    name?: string;
    year?: number;
    color?: string;
    image?: string;
    price?: number;
    mileage?: number;
    location?: string;
    power_kw?: number;
    engine_cc?: number;
    seller_name?: string;
    transmission?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "skoda",
});

const response = await fetch(`https://api.piloterr.com/v2/autovia/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AutoviaSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/autovia/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "skoda"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "AevbLbUyCqM",
      "url": "https://www.autovia.sk/detail/skoda-kodiaq-tsi-iv-150kw-dsg-sportline-plug-in-hybridmod2026-zaruke/AevbLbUyCqM",
      "body": "SUV",
      "fuel": "Plug-in hybrid",
      "name": "Škoda Kodiaq TSI iV 150kW DSG SportLine.Mod.2026 Zaruke.Panorama.PHEV..",
      "year": 2025,
      "color": "Šedá/ sivá",
      "image": "https://img.autovia.sk/foto/Njk1eDU1MC9maWx0ZXJzOnF1YWxpdHkoODUpOmZvcm1hdCh3ZWJwKS9hZXU=/BBFt_YGx7_fss?st=jlpoQ7E8rGXCWsMxQmRCvEpacOUKFKc…",
      "price": 44980,
      "mileage": 32000,
      "location": "Komárno",
      "power_kw": 150,
      "engine_cc": 1498,
      "seller_name": "example",
      "transmission": "6-st. automatická",
      "price_display": "44 980 €"
    },
    {
      "id": "AmPg2UzCWWq",
      "url": "https://www.autovia.sk/detail/skoda-fabia-combi-10-tsi-125/AmPg2UzCWWq",
      "body": "Combi",
      "fuel": "Benzín",
      "name": "Škoda Fabia Combi TOP výbava kúpená v SR",
      "year": 2021,
      "color": "Čierna",
      "image": "https://img.autovia.sk/foto/Njk1eDU1MC9maWx0ZXJzOnF1YWxpdHkoODUpOmZvcm1hdCh3ZWJwKS9hZXU=/Chr6AD9Xk_fss?st=G9QMHppGOiZ8nI3rmRVOkL_p2VjpWaD…",
      "price": 11990,
      "mileage": 118129,
      "location": "Prievidza",
      "power_kw": 70,
      "engine_cc": 999,
      "seller_name": "example",
      "transmission": "5-st. manuálna",
      "price_display": "11 990 €"
    }
  ],
  "pagination": {
    "next": "https://www.autovia.sk/vysledky/osobne-vozidla/skoda/?page=2",
    "page": 1,
    "per_page": 20,
    "total_pages": 50,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Car ads of the page: id, name, url, price in euros, price_display, year, mileage in km, power_kw, engine_cc, fuel, body, transmission, color, location, seller_n |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].body` | string |  |
| `results[].fuel` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].color` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].mileage` | integer |  |
| `results[].location` | string |  |
| `results[].power_kw` | integer |  |
| `results[].engine_cc` | integer |  |
| `results[].seller_name` | string |  |
| `results[].transmission` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page (ads on this page), total_results (always null), total_pages and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | null |  |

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

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Autovia plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=autovia-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Autovia?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/autovia/ad` **200**, `/v2/autovia/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=autovia-scraper) for plans.

### What data does the Autovia API return?

Each endpoint returns structured JSON: **Autovia Ad** — `id`, `url`, `body`, `fuel`, `name`, `year`; **Autovia Search** — `results[]`, `results[].id`, `results[].url`, `results[].body`, `results[].fuel`, `results[].name`.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=autovia-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autovia-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autovia-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autovia-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Autovia is a trademark of its respective owner. This repository is not affiliated with or endorsed by Autovia. Examples are released under the MIT license.</sub>
