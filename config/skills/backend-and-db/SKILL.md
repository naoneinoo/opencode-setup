---
name: backend-and-db
description: "Backend, API, and relational database engineering. Use when designing or changing REST endpoints, auth and authorization, request validation, SQL schema, migrations, indexes, or transactions."
---

# Backend and database

Applies to endpoint design, auth, validation, schema, and migrations. The
frontend is somebody else's problem; do not drift into UI here.

## Endpoint design

Write the contract before the handler.

- One resource per route. Verb goes in the method, not the path: `POST /invoices`,
  not `POST /createInvoice`.
- Status codes carry meaning: 201 create, 204 delete, 400 malformed, 401 no
  identity, 403 identity but no permission, 404 missing or hidden, 409 conflict,
  422 valid syntax but failed business rule, 429 rate limited.
- Every list endpoint takes `limit` with a server-side cap (default 20, hard max
  100) and a stable sort. Unbounded lists are a bug, not a feature.
- Error body is one shape everywhere:
  `{ "error": { "code": "invoice_already_paid", "message": "...", "fields": {...} } }`
  Clients should branch on `code`, never parse `message`.
- Never leak internals: stack traces, SQL, and file paths stay in the server log
  with a request id; the client gets the request id only.

## Auth and authorization

- Authentication answers *who*. Authorization answers *what*. They are separate
  checks and both must exist on every protected route.
- Check authorization on the server per object, not per route: fetching
  `/invoices/:id` must also verify the caller owns invoice `:id`. IDOR (changing
  an id in the URL) is the most common real-world hole.
- Passwords: hash with bcrypt/argon2, never store or log plaintext, never email
  passwords. Sessions expire; refresh tokens rotate and are revocable.
- Secrets come from env vars only. Nothing secret in the repo, in client
  bundles, or in commit history. Grep for keys before declaring auth done.
- Constant response time for login failures; the same message for "no user" and
  "wrong password".

## Validation

- Validate at the trust boundary: every field body/query/param, with a schema
  library, before it touches business logic.
- Reject unknown fields on write rather than silently dropping them.
- Types are not enough: check ranges, lengths, enums, and formats. Trim strings;
  reject control characters where they make no sense.
- Never build SQL by string concatenation. Parameterized queries only — this
  also covers `ORDER BY` and column names, which need an allowlist, not a bind.

## Schema

- Normalize first; denormalize only with a measured reason and a comment saying
  which query it serves.
- `NOT NULL` by default. Nullable needs a reason. Defaults belong in the schema
  when they are business rules.
- Every foreign key gets an index. Most query bugs are a missing index on the
  join or filter column — check `EXPLAIN QUERY PLAN` (SQLite) or `EXPLAIN
  ANALYZE` (Postgres) before guessing.
- Timestamps: store UTC, `created_at`/`updated_at` on every mutable table.
- Money: integer minor units or decimal, never float.
- Unique constraints enforce uniqueness, not `SELECT`-then-`INSERT` race-prone
  checks.

## Migrations

- One migration = one reversible change, numbered, committed with the code that
  needs it.
- Never edit a migration that has already run in an environment. Add a new one.
- Order for a breaking change: add new column → backfill in batches → switch
  reads → switch writes → drop old in a later migration.
- Backfills on live data are batched and resumable; no single `UPDATE` over a
  whole table.
- Write the down-migration even when you expect never to use it.

## Transactions and concurrency

- Wrap multi-statement invariants in a transaction; read-modify-write without
  one loses updates under load.
- Prefer `UPDATE ... WHERE balance >= amount` (conditional write) over read,
  compare in code, then write.
- Set a statement timeout; a hung query should fail, not hold the pool.

## Definition of done

1. Contract documented (route, method, auth requirement, body, responses, error
   codes).
2. Validation present for every input.
3. Authorization checked per object.
4. Migration written and applied to a scratch database, then queried back.
5. At least one test per new endpoint: happy path, unauthenticated, forbidden,
   invalid input.
6. No secret in the diff; `git diff` reviewed for `.env` and keys.

## Host notes (Termux)

- `sqlite3` CLI is not installed; use `python3 -c "import sqlite3, ..."` to
  create and inspect databases, or `pkg install sqlite` if you need the shell.
- Postgres/MySQL servers are not local. Test SQL against SQLite and state the
  dialect assumptions when targeting Postgres.
