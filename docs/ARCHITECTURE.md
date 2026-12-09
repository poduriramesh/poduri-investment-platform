# Architecture

## High-Level Design

```text
          Fidelity / Akoya
                 │
                 ▼

      Portfolio Data Platform

      ├── Accounts
      ├── Positions
      ├── Tax Lots
      ├── Transactions
      ├── Dividends
      └── Snapshots

                 │
 ┌──────────────┼──────────────┐
 ▼                             ▼

Tax Alpha Engine      Shadow Portfolio

                 │
                 ▼

          AI Copilot Layer

                 │
                 ▼

            Dashboard
```

---

# Technology Stack

## Frontend

- Next.js
- TypeScript
- Tailwind

## Backend

- Python
- FastAPI

## Database

- PostgreSQL

## AI

- Azure OpenAI

## Hosting

- Azure

---

# Processing Flow

1. Pull Fidelity data
2. Normalize positions
3. Store tax lots
4. Run Tax Alpha engine
5. Run Shadow Portfolio engine
6. Generate dashboard metrics
7. Generate AI insights
