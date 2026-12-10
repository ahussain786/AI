# Before a live restaurant deployment

- [ ] Move MongoDB to an authenticated managed cluster / replica set; enable TLS, network allow-listing and least-privilege DB users.
- [ ] Set strong JWT and Razorpay secrets via a secret manager; rotate them and never commit `.env`.
- [ ] Serve only behind HTTPS and a reverse proxy; configure exact allowed origins, request size limits and rate limits.
- [ ] Add MFA, password reset, session revocation, account lockout and security event alerts.
- [ ] Validate all request schemas and uploaded image bytes; re-encode images and scan uploads.
- [ ] Add MongoDB transactions for order + stock + payment state transitions and test concurrent multi-terminal checkout.
- [ ] Complete and CA-validate GST/HSN/SAC, place-of-supply, invoice numbering, e-invoice/e-way bill and retention workflows.
- [ ] Test Razorpay test/live modes, webhook retries, duplicate events, refunds and reconciliation.
- [ ] Add integration, browser E2E, permission, tenant-isolation, concurrency, disaster-recovery and penetration tests.
- [ ] Schedule encrypted offsite backups, alert on failures, and prove restore procedures regularly.
- [ ] Configure monitoring, structured logs, audit retention, error reporting and incident response.
