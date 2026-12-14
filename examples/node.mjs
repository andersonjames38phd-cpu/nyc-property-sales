// NYC Property Sales Scraper - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// New mortgages in Brooklyn
const run = await client.actor('Turboextract/nyc-property-sales').call({
    "recordType": "mortgages",
    "boroughs": [
        "Brooklyn"
    ],
    "minAmount": 1000000,
    "maxResults": 500
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.address, item.amount, item.propertyType);
}
