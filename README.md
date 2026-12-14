# NYC Property Sales Scraper: ACRIS Deeds, Mortgages and Company Buyers

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/nyc-property-sales)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20record-brightgreen)](#pricing)

**Export New York City property sales and mortgages with price, address, property type, buyer company, buyer address, seller company, lender and a link to the deed.** Filter by borough, price, building type or company name. Data comes from the official ACRIS records. No API key.

In November 2026, companies bought 883 New York City properties for $100,000 or more, worth $5.8 billion in total. 119 of the sales were $5 million or more. Brooklyn had 309 and Manhattan 178.

**Try it now →** [apify.com/Turboextract/nyc-property-sales](https://apify.com/Turboextract/nyc-property-sales)

---

## Why this exists

- ACRIS splits each deed across three tables: the document, the property and the parties.
- Property types are two letter codes.
- Company buyers are mixed with private people.
- Lenders, contractors and insurers want new company owners with a mailing address.

---

## Who this is for

- **Commercial lenders and mortgage brokers** looking for active buyers
- **Contractors, architects and property managers** who want new owners early
- **Property insurance** agents
- **Real estate brokers and investors** tracking prices and buyers
- **Analysts and journalists** covering the New York market

---

## What you get

```json
{
  "recordType": "Sale",
  "amount": 6650000,
  "documentDate": "2026-11-18",
  "recordedDate": "2026-11-30",
  "address": "31-80 43 Street",
  "unit": null,
  "borough": "Queens",
  "propertyType": "Apartment building",
  "buyerCompanies": [
    "W2 43RD STREET LLC"
  ],
  "buyerAddress": "2 UNIVERSITY PLAZA, DR SUITE 100, HACKENSACK, NJ 07601",
  "buyerIsIndividual": false,
  "sellerCompanies": [
    "31-80 43RD STREET LLC"
  ],
  "sellerIsIndividual": false,
  "percentTransferred": 100,
  "lotCount": 1,
  "block": 692,
  "lot": 76,
  "bbl": "4006920076",
  "documentId": "2026112500964001",
  "documentUrl": "https://a836-acris.nyc.gov/DS/DocumentSearch/DocumentDetail?doc_id=2026112500964001"
}
```

---

## How it works

```mermaid
flowchart LR
    A[Sales or mortgages and filters] --> B[NYC ACRIS document records] --> C[Joined to property and parties] --> D[One row per document]
```

---

## Quick start

1. Click **Try for free**.
2. Pick **Sales** or **Mortgages** and set a **Minimum amount**.
3. Add **Boroughs** or **Property types**, like Multifamily.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~nyc-property-sales/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"propertyTypes":["multifamily"],"minAmount":2000000,"maxResults":500}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/nyc-property-sales").call(run_input={"recordType":"mortgages","boroughs":["Brooklyn"],"minAmount":1000000})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["address"], row["amount"], row["borrowerCompanies"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `recordType` | sales | Sales (deeds) or mortgages |
| `recordedWithinDays` | 30 | Counted back from the newest record |
| `minAmount` | 100000 | Minimum price or loan amount |
| `maxAmount` | 0 | Maximum amount, 0 for no limit |
| `boroughs` | – | One or more boroughs |
| `propertyTypes` | – | Multifamily, commercial, house, condo, coop or land |
| `buyerKeywords` | – | Words in the buyer or borrower company |
| `sellerKeywords` | – | Words in the seller company or lender |
| `includeIndividualBuyers` | false | Also return sales to private people, without names |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per record delivered.** 1,000 records cost $2.

| Option | Cost |
|---|---|
| **NYC Property Sales Scraper** | **$2 per 1,000 records** |
| Paid NYC property data services | $100s per month |
| Searching ACRIS document by document | hours every week |

---

## Common use cases

- **New owner lists** by borough and building type
- **Lender activity** with the mortgage record type
- **Comparable sales** with exact price and date
- **Buyer tracking** by company name
- **Datasets** on New York real estate for research or AI

---

## Tips for best results

- The city updates the open data about once a month, so run it monthly and keep **Recorded within days** at 30.
- Use Mortgages to see which lenders are active in a borough. Most commercial loans name the lender.
- One sale can cover several lots. `lotCount` shows how many.

---

## Pairs well with

- [Building Code Violations](https://apify.com/Turboextract/building-code-violations): NYC buildings with open violations and owners
- [NYC New Business Licenses](https://apify.com/Turboextract/nyc-new-business-licenses): new licensed businesses in New York
- [UCC Filings Scraper](https://apify.com/Turboextract/ucc-filings): businesses and their secured lenders

---

## FAQ

**Do I need a key?** No. The actor reads ACRIS on NYC Open Data.

**Are private buyers and sellers named?** No. Only company names are returned. `buyerIsIndividual` and `sellerIsIndividual` show when a private person was involved.

**Is Staten Island covered?** No. Staten Island keeps its own land records outside ACRIS.

**Why does a price look low?** The amount is what the deed states. Transfers between related companies can be below market.

**How fresh is the data?** The city publishes records about once a month. `recordedDate` shows when each deed was filed.

---

## SEO keywords

NYC property sales, ACRIS scraper, ACRIS API, NYC deeds data, New York property sales data, NYC real estate buyers list, NYC mortgage records, Manhattan property sales, Brooklyn multifamily sales, NYC property owner leads, NYC commercial real estate data

---

## Support

- Actor page: https://apify.com/Turboextract/nyc-property-sales
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
