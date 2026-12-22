# Ravel

A Build Bros showcase for a fictional knitwear label. The scroll film, original artwork, embedded fonts and inline interface remain in one HTML page. The two product rows now offer a size guide and shopping bag. The shop supports changing sizes, quantity, removing items, persistence after reload, sample checkout, delivery choices, and downloading or reopening a receipt.

## What is real?

The bag and pricing are functional. Orders are validated and recorded by a Cloudflare Pages Function in D1, with unique references and idempotent retries. Receipts are readable only with the matching private key retained on the buyer’s device. No name, email, address or card data is requested. This is explicitly a showcase shop: no payment is taken and no goods ship. The order interface offers collection or tracked delivery only as sample pricing options. Do not use it to process real-world sales.

## Run or deploy

1. Run `sh prepare-media.sh` (requires curl and FFmpeg) to reproduce the AVC fallback from the original film. The original HEVC source is referenced directly by the page. Byte-identical local copies in `media/` cover slow source CDN connections. Reduced-motion and missing-frame-callback modes do not request either film.
2. Configure a Cloudflare Pages project with a D1 binding named `RAVEL_ORDERS`. Initialize the bound database with `schema.sql`.
3. Publish `index.html`, `ravel-avc.mp4`, `media/`, `_worker.js`, and `_routes.json` at the project root. The function handles only `/api/*` paths. A plain static server supports the storefront and bag preview, but cannot submit an order without the API.

## Order data

Price and delivery totals are calculated on the server, not accepted from the client. A matching retry returns the same receipt. A different payload with the same key is refused. Only the most recent three receipt references are kept on a device; server records expire after 30 days and expired rows are cleaned when new orders arrive. The sample service caps order quantities and daily requests that create records.
