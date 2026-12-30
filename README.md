# ReLoop AI
Marketplace to sell, share and donate reusable goods.

**Stack:** React, TypeScript, Vite, FastAPI, SQLAlchemy, SQLite (PostgreSQL-ready via `DATABASE_URL`).

**Features:** registration and sign-in (PBKDF2 password hashing, signed tokens), 16 categories, search, filters, sorting, pagination, seller pages, item recommendations (rule-based), request and accept/decline flow with stock updates.

## Run
Windows: run `start.bat`, then open http://localhost:5173

## Database
`reloop_v2.db` is created and filled with sample data on first start: `users`, `resources`, `requests`.
Sample sign-in: `arun@reloop.app` / `Reloop@123` (any seeded first name works).
Receiver sign-in: `ajay@reloop.app`, same password. Delete `reloop_v2.db` to reset. Set `SECRET_KEY` to keep sign-ins across backend restarts.

## Before public deployment
Remove the sample accounts, set `SECRET_KEY`, use PostgreSQL. No online payments or photo uploads yet.
