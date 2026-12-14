#!/usr/bin/env bash
# NYC Property Sales Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~nyc-property-sales"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Multifamily sales of $2 million or more (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "propertyTypes": [
      "multifamily"
    ],
    "minAmount": 2000000,
    "maxResults": 500
  }'

# 2. New mortgages in Brooklyn (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "recordType": "mortgages",
    "boroughs": [
      "Brooklyn"
    ],
    "minAmount": 1000000,
    "maxResults": 500
  }'

# 3. Commercial sales in Manhattan (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "propertyTypes": [
      "commercial"
    ],
    "boroughs": [
      "Manhattan"
    ],
    "maxResults": 200
  }'
