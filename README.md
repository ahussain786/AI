# FoodLane Restaurant OS — MongoDB Edition (v2.0)

A locally runnable multi-restaurant / multi-branch POS starter with a modern responsive UI. It is an extensible MVP, not a certified commercial POS or a guarantee of tax/security compliance.

## Included

- Restaurant registration and owner login; tenant-scoped MongoDB collections.
- Staff accounts with OWNER, MANAGER, CASHIER, KITCHEN and INVENTORY roles, JWT sessions and API permission checks.
- Branch CRUD, branch selection and branch-aware menu, category, inventory, orders and reports.
- Full add / edit / delete for menu items, categories, branches and inventory; staff create / update / deactivate/delete.
- Menu photos: upload JPG/PNG/WEBP up to 4 MB; files stored in `uploads/`.
- POS cart, customer details, discounts, cash / UPI / card recording and Razorpay test checkout.
- Orders and kitchen status workflow; printable invoice view with GST breakup.
- Inventory quantities and low-stock fields; optional menu-item stock tracking.
- Date-range reports, top-selling items, payment breakdown and CSV export.
- Offline POS queue in IndexedDB; idempotency keys and a server sync endpoint prevent duplicate orders on retry; conflicts are reported instead of silently overwritten.
- PWA shell caching, automated unit tests for GST calculations and permission matrix, MongoDB backup / restore scripts.
- Helmet security headers, auth rate limiting, bcrypt password hashes, JWT auth, tenant filtering and audit log records.

## Quick start on Windows

1. Install **Node.js 20+** and **MongoDB Community Server 7+**. Start the MongoDB Windows service.
2. Extract this ZIP to a folder such as `C:\FoodLane`.
3. Copy `.env.example` to `.env` and set a long random `JWT_SECRET` (32+ characters). Keep the MongoDB URI as `mongodb://127.0.0.1:27017/foodlane` for local use.
4. Open Command Prompt in the extracted folder and run:

   ```bat
   npm install
   npm test
   npm start
   ```

5. Open `http://localhost:8080` and create your first restaurant owner account.

`start-windows.bat` is a shortcut that checks Node, installs packages if needed and starts the app. MongoDB must already be running.

## MongoDB with Docker (optional)

If Docker Desktop is installed, run `docker compose up -d`. This starts MongoDB on `localhost:27017` with a persistent named volume. Then run `npm install`, `npm test`, `npm start` in a second terminal.

## Razorpay test mode

1. Create a Razorpay account and use **test-mode** API keys only.
2. Add `RAZORPAY_KEY_ID`, `RAZORPAY_KEY_SECRET` and `RAZORPAY_WEBHOOK_SECRET` to `.env`.
3. Restart the server. Choose Razorpay test payment at POS checkout. The server creates a Razorpay order and verifies the returned HMAC signature.
4. Configure the webhook URL as `https://YOUR_PUBLIC_TEST_HOST/api/payments/razorpay/webhook` when testing webhooks. Do not expose a local dev server publicly without a secure tunnel and access controls.

No real charge is made by test keys. Never commit `.env` or production secrets.

## Offline behaviour

The app stores queued bills in browser IndexedDB and retries when the device is online. Each mutation has a unique ID, and the server stores idempotency records. The UI surfaces conflicts (for example, stock no longer available). This is a useful single-device/offline-first foundation, **not yet a fully proven distributed sync engine**: it does not provide cross-device conflict resolution, guaranteed exactly-once delivery under every failure mode, a background service worker sync contract, or coordinated multi-terminal stock reservation. Do not run several disconnected terminals against the same stock without a transactional stock-reservation design.

## GST and invoices — important

The app records the restaurant GSTIN, address, state code, configurable item/default GST rate and computes a basic CGST+SGST or IGST split. It prints an invoice with a tax breakup. This is **not complete GST compliance**. Before live use, add and validate HSN/SAC per item, correct tax-inclusive/exclusive pricing, exemptions, place-of-supply rules, reverse charge, credit/debit notes, legally compliant invoice numbering, e-invoice IRN/QR where applicable, e-way bill workflows, returns and audit retention with a qualified Indian tax professional. The generated invoice should be treated as a development template.

## Security and production readiness

This package is designed for local evaluation. Before production: use HTTPS, strong secrets and secret management, a reverse proxy, strict CORS, MFA, password reset, session revocation, account lockout, CSRF protections for cookie auth if adopted, input/schema validation, file malware scanning and image re-encoding, immutable audit trails, monitoring, alerting, encrypted offsite backups, restore drills, dependency scanning, penetration testing, and least-privilege database credentials. JWT logout currently removes the browser token; there is no server-side token revocation. Do not expose the development instance directly to the internet.

For high-availability multi-document transactions, run MongoDB as a replica set / managed Atlas cluster and implement transactions around order creation, inventory decrement and payment state transitions. This code uses MongoDB and Mongoose, but is not a sharded / enterprise deployment architecture.

## Backup and restore

- Linux/macOS: `bash scripts/backup.sh` and `bash scripts/restore.sh <archive-file>`.
- Windows: `scripts\\backup-windows.bat` and `scripts\\restore-windows.bat <archive-file>`.
- Backups are written to `backups/`. Store copies encrypted and offsite; test restores regularly.

## Role matrix (summary)

| Role | Intended access |
|---|---|
| OWNER | Full tenant access |
| MANAGER | Menu/categories, orders, inventory, reports, staff read, branch read, settings read |
| CASHIER | Menu/category read, POS order creation and order read |
| KITCHEN | Order read and status updates |
| INVENTORY | Inventory maintenance, menu read, reports |

## Notes / known gaps

- No external food aggregator or delivery dispatch integration (intentionally outside this POS scope).
- Razorpay flow requires test credentials and a browser network connection.
- Inventory is basic quantity tracking. Recipe/BOM ingredient consumption, purchase orders, vendors, wastage, stock transfers and stocktake workflows are not implemented.
- Multi-branch data model and branch filters are included; branch-level tax/legal setup, cross-branch transfers, central menu publishing and consolidated inter-branch accounting need further implementation.
- CSV reports and printable invoice are included; scheduled email reports, Excel/PDF packs and accounting exports are future extensions.
- Automated tests currently cover core calculation and role permission helpers; add integration, UI, concurrency and payment-webhook tests before production.
