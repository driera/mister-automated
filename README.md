# Mister Whisperer

Your secret edge for [Mister](https://mister.mundodeportivo.com/) fantasy football. Analyzes real-world La Liga data, applies Mister scoring rules, and whispers the optimal lineup — so you always know what your rivals don't.

## How It Works

1. You manage your Mister team as usual
2. Send commands via Telegram — your private line to the Whisperer
3. It crunches fixtures, form, and scoring rules behind the scenes
4. You get direct lineup recommendations. No fluff, no maybes.

## Tech Stack

- **n8n** - Workflow orchestration (self-hosted)
- **Postgres** - Data storage (Supabase in production)
- **Telegram Bot** - Command interface
- **Anthropic Claude** - AI tiebreaker (only when scoring engine can't decide)
- **Football Data API** - Real-world stats (xG, xA, form)
- **Docker Compose** - Local development

## Telegram Commands

| Command | Description |
|---------|-------------|
| `/lineup` | Get optimized lineup for next matchday |
| `/team` | Show current squad overview |
| `/update_player "Name" field value` | Update a player's data |
| `/update key value` | Update team config |

## Quick Start

### Prerequisites

- Docker and Docker Compose
- A Telegram bot token (see `docs/telegram-bot-setup.md`)

### Setup

```bash
# Clone the repo
git clone <repo-url>
cd mister-whisperer

# Create your environment file
cp .env.example .env
# Edit .env with your secrets

# Start the local dev stack
make dev

# Apply database migrations
make migrate

# Load sample data
make seed
```

### Available Make Commands

```bash
make help               # Show all available commands
make dev                # Start local dev stack (n8n + postgres)
make stop               # Stop local dev stack
make logs               # Tail n8n logs
make migrate            # Run DB migrations
make seed               # Load test/fixture data
make export-workflows   # Export n8n workflows to repo
make import-workflows   # Import workflows into n8n
make tunnel             # Start ngrok for Telegram webhook testing
make psql               # Open psql shell to local DB
```

## Project Structure

```
mister-whisperer/
├── docker-compose.yml           # Local dev stack
├── Makefile                     # All commands
├── config/                      # Scoring rules and configuration
├── workflows/                   # n8n workflow JSONs (version-controlled)
├── db/migrations/               # SQL migrations
├── fixtures/                    # Test/seed data
├── scripts/                     # Helper scripts
├── docs/                        # Documentation and design plans
└── .github/workflows/           # CI pipelines
```

## Architecture

See `docs/plans/2026-02-15-mister-whisperer-design.md` for the full system design.
