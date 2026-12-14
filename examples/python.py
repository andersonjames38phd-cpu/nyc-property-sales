"""NYC Property Sales Scraper - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Multifamily sales of $2 million or more
run = client.actor("Turboextract/nyc-property-sales").call(run_input={
    "propertyTypes": [
        "multifamily"
    ],
    "minAmount": 2000000,
    "maxResults": 500
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("address"), item.get("amount"), item.get("propertyType"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
