# ReLoop AI: setup and project notes

## Requirements
Python 3.11+, Node.js LTS, a browser.

## Run (Windows)
Run `start.bat`, then open http://localhost:5173. API documentation: http://127.0.0.1:8000/docs

## Sample accounts (password `Reloop@123`)
Sender `arun@reloop.app`, Receiver `ajay@reloop.app`, Admin `admin@reloop.app`

## Architecture
React + TypeScript (Vite) -> REST API (FastAPI) -> SQLAlchemy -> SQLite (`reloop_v4.db`)

## Tables
users, resources, requests (orders and payment status), wishes, wants, notes, reviews

## Modules
Accounts and roles, listings and search, orders, Cash/UPI payment tracking, receipts, order chat,
reviews, wishlist, wanted board with title matching, price suggestion (category average),
reuse leaderboard, admin reports. Recommendations and matching are rule-based, not machine learning.

## Limits
Payments are recorded and confirmed by users, not verified by a gateway. Sample data is made up.

## Start without sample data
Delete `reloop_v4.db`, then in PowerShell run `$env:SEED_SAMPLE="0"; .\start.bat`. This creates no accounts; register your own.
