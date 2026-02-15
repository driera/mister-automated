# Mister Automated - System Design

## Overview

AI-powered fantasy football advisor for Mister (Mundo Deportivo). The system provides
mathematically optimized lineup recommendations by combining Mister scoring rules,
real-world La Liga data (xG/xA, form, fixtures), and AI for edge-case tiebreaking.

**Goal:** Minimize manual effort. You interact via Telegram commands, the system
does the analysis, you apply decisions in the Mister app.

## Architecture

**Approach: n8n-centric.** All orchestration, API calls, DB operations, and AI
interactions run as n8n workflows. Workflows are exported as JSON and version-controlled.

```
You (Telegram) → n8n (orchestration) → DB + Football API + AI → n8n → You (Telegram)
```

### System Diagram

```
┌──────────────────────────────────────────────────────┐
│                   YOU (Telegram)                       │
│  /lineup  /team  /update_player  /update               │
└─────────────────────┬────────────────────────────────┘
                      │
             ┌────────▼────────┐
             │    n8n (Docker)  │
             │                  │
             │  Telegram Trigger │
             │        │         │
             │  Command Router   │
             │        │         │
             │  Sync Layer ─────│──→ Football API (Bzzoiro/Understat)
             │        │         │
             │  DB Layer ───────│──→ Postgres (Supabase)
             │        │         │
             │  Scoring Engine   │  ← Pure math (scoring-rules config)
             │        │         │
             │  AI Layer ────────│──→ Anthropic Claude (tiebreakers only)
             │        │         │
             │  Decision Logger  │  ← Records recommendations + outcomes
             │        │         │
             │  Telegram Response│
             └──────────────────┘
```

### Components

1. **Telegram Bot** - Command-driven interface for all interactions.
2. **n8n** - Central orchestrator. One workflow per use case.
3. **Postgres (Supabase)** - Stores squad, fixtures, stats, decisions, config.
4. **Anthropic API (Claude Haiku)** - Called only for tiebreakers when scoring engine
   can't decide. Receives scoring rules as math formulas, not subjective analysis.
5. **Football Data API** - Provides xG, xA, player form, fixtures, standings.

## AI Strategy: Two-Layer Approach

### Layer 1 - Scoring Engine (no AI, runs in n8n)

- Applies Mister scoring formulas from `config/scoring-rules.json`
- Uses xG/xA data from Football API as predictive base
- Calculates expected points per player for the matchday
- Produces a ranked list with scores
- Pure math, no credits spent

### Layer 2 - Football Context (AI, Claude Haiku)

- Only called when Layer 1 produces close scores / tiebreakers
- Receives: top candidates from Layer 1 + recent form context
- Scoring rules passed as explicit formulas, AI acts as a calculator
- Small prompt, focused question, minimal token usage

### Fine-tuning the Rules

- Scoring formulas live in `config/scoring-rules.json` (tunable without code changes)
- After each matchday, compare predicted vs actual points (via decision log)
- Adjust weights based on patterns observed over time
- The decision log is the training data for rule optimization

## Data Model

**To be finalized after Mister game rules documentation is provided.**

Current schema (already in Supabase) includes:
- Team config (key-value: budget, formation, matchday, etc.)
- Season calendar (fixtures with scores)
- Team (players with position, price, clausula, stats, etc.)

### Decision Log (new)

```sql
CREATE TABLE decisions (
    id              SERIAL PRIMARY KEY,
    matchday        INTEGER NOT NULL,
    decision_type   TEXT NOT NULL,          -- 'lineup', 'transfer', etc.
    ai_recommendation JSONB,               -- what engine/AI suggested
    actual_decision JSONB,                  -- what you actually did
    outcome         JSONB,                  -- actual points, filled post-matchday
    notes           TEXT,
    created_at      TIMESTAMPTZ DEFAULT NOW(),
    updated_at      TIMESTAMPTZ DEFAULT NOW()
);
```

## Telegram Commands (MVP)

| Command | Action |
|---|---|
| `/lineup` | Sync (if stale) + calculate + AI (if needed) + return optimized lineup |
| `/team` | Show current squad overview |
| `/update_player <name> <field> <value>` | Update a player's data |
| `/update <key> <value>` | Update team config (matchday, budget, etc.) |

Future commands: `/buy`, `/sell`, `/clausula`, `/market`, `/result`

## Sync Strategy

- Football API data is cached in the DB with a TTL
- `/lineup` checks data freshness: if stale beyond TTL threshold, auto-syncs
- A scheduled cron workflow also syncs periodically (weekly/daily TBD)
- TTL value depends on chosen API's rate limits
- API source is configurable (swap Bzzoiro for Understat without changing workflows)

## Environments

| | Local dev | Production |
|---|---|---|
| n8n | Docker Compose | Self-hosted (TBD: Railway/Render/Fly) |
| Postgres | Docker Compose | Supabase cloud (free tier) |
| Football API | Cached/mocked | Real API with TTL cache |
| Anthropic | Mocked or Haiku | Haiku (only when needed) |
| Telegram | Mock triggers OR ngrok | Webhook |

## Repo Structure

```
mister-automated/
├── docker-compose.yml           # Local dev stack (n8n + postgres)
├── Makefile                     # All commands: dev, deploy, export, migrate
├── config/
│   └── scoring-rules.json       # Mister point formulas (tunable)
├── workflows/                   # n8n workflow JSON exports
├── db/
│   └── migrations/              # Plain SQL, provider-agnostic
├── docs/
│   ├── plans/                   # Design docs
│   └── game-rules.md            # Mister rules (user documents these)
├── scripts/                     # Deploy, backup, sync helpers
├── fixtures/                    # Mock/test data for local dev
├── .github/
│   └── workflows/               # CI: validate, migrate, deploy
└── .env.example
```

## CI Pipeline

```
Push to main
  → Validate workflow JSONs (lint/schema check)
  → Run DB migrations against test DB
  → Deploy n8n workflows to prod
  → Apply DB migrations to prod Supabase
```

All secrets stored in GitHub Secrets, injected at deploy time.

## Management & Makefile

```makefile
# Local dev
make dev                 # docker compose up (n8n + postgres)
make stop                # docker compose down

# n8n workflows
make export-workflows    # export from local n8n → workflows/
make import-workflows    # import workflows/ → local n8n

# Database
make migrate             # run SQL migrations against current env
make seed                # load test/fixture data

# Deploy
make deploy              # push workflows + migrations to prod
make backup              # export prod DB + workflows

# Utils
make logs                # tail n8n logs
make tunnel              # start ngrok for Telegram testing
```

## Open Questions

1. **Football API choice** - Validate Bzzoiro (free, xG/xA, no rate limits).
   Fallback: Understat. Test both for La Liga 25/26 data quality and reliability.
2. **Hosting platform** - Railway vs Render vs Fly.io for n8n. Compare free tiers
   (sleep policy, memory, Docker support, CLI).
3. **Data model** - Finalize after Mister game rules documentation.
4. **Scoring rules format** - How to express Mister point formulas in config.
   Depends on rules doc.
5. **Sync TTL** - Cache duration depends on chosen API's rate limits.

## MVP Scope

**V1: Lineup advice only.** System designed to grow toward transfer advice,
clausulazos, budget management, and opponent tracking in future iterations.
