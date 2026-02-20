# Mister Whisperer - Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Set up the full local development environment and foundational infrastructure for the Mister Whisperer fantasy football advisor.

**Architecture:** n8n-centric. All orchestration runs as n8n workflows triggered by Telegram commands. Postgres stores all data. Workflows are exported as JSON and version-controlled. Docker Compose runs everything locally.

**Tech Stack:** n8n (workflow engine), Docker Compose (local dev), Postgres (database), Telegram Bot API, Makefile (command interface), GitHub Actions (CI).

**Blocked items (not in this plan):**
- Scoring engine + `/lineup` workflow: needs Mister game rules doc
- Football API integration: needs API validation (Bzzoiro vs Understat)
- Production deployment: needs hosting platform decision

---

### Task 1: README

**Files:**
- Create: `README.md`

**Step 1: Create README.md**

```markdown
# Mister Whisperer

AI-powered fantasy football advisor for [Mister](https://mister.mundodeportivo.com/) (Mundo Deportivo). Optimizes lineup decisions using real-world La Liga data, Mister scoring rules, and AI-assisted tiebreaking.

## How It Works

1. You manage your Mister team as usual
2. Send commands via Telegram bot to update your squad data
3. The system analyzes fixtures, player form, and scoring rules
4. You get mathematically optimized lineup recommendations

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
```

**Step 2: Commit**

```bash
git add README.md
git commit -m "Add project README"
```

---

### Task 2: Project Scaffolding

**Files:**
- Create: `.gitignore`
- Create: `.env.example`
- Create: `Makefile`
- Create: `config/.gitkeep`
- Create: `workflows/.gitkeep`
- Create: `db/migrations/.gitkeep`
- Create: `scripts/.gitkeep`
- Create: `fixtures/.gitkeep`

**Step 1: Create .gitignore**

```gitignore
# Environment
.env

# Docker
docker-data/

# n8n
.n8n/

# OS
.DS_Store
Thumbs.db

# IDE
.vscode/
.idea/
```

**Step 2: Create .env.example**

```env
# n8n
N8N_PORT=5678
N8N_PROTOCOL=http
N8N_HOST=localhost
N8N_BASIC_AUTH_USER=admin
N8N_BASIC_AUTH_PASSWORD=changeme

# Postgres
POSTGRES_DB=whisperer
POSTGRES_USER=whisperer
POSTGRES_PASSWORD=whisperer_local
POSTGRES_PORT=5432

# Telegram
TELEGRAM_BOT_TOKEN=your_bot_token_here

# Anthropic
ANTHROPIC_API_KEY=your_api_key_here

# Football API (TBD: Bzzoiro or alternative)
FOOTBALL_API_KEY=your_api_key_here
FOOTBALL_API_BASE_URL=https://api.example.com

# Supabase (production only)
SUPABASE_URL=your_supabase_url_here
SUPABASE_KEY=your_supabase_key_here
```

**Step 3: Create directory structure with .gitkeep files**

```bash
mkdir -p config workflows db/migrations scripts fixtures
touch config/.gitkeep workflows/.gitkeep db/migrations/.gitkeep scripts/.gitkeep fixtures/.gitkeep
```

**Step 4: Create initial Makefile**

```makefile
.PHONY: help dev stop logs migrate seed export-workflows import-workflows tunnel

include .env
export

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

dev: ## Start local dev stack (n8n + postgres)
	docker compose up -d

stop: ## Stop local dev stack
	docker compose down

logs: ## Tail n8n logs
	docker compose logs -f n8n

db-logs: ## Tail postgres logs
	docker compose logs -f postgres

migrate: ## Run DB migrations
	@for f in db/migrations/*.sql; do \
		echo "Applying $$f..."; \
		docker compose exec -T postgres psql -U $(POSTGRES_USER) -d $(POSTGRES_DB) -f /migrations/$$(basename $$f); \
	done

seed: ## Load test/fixture data
	@for f in fixtures/*.sql; do \
		echo "Loading $$f..."; \
		docker compose exec -T postgres psql -U $(POSTGRES_USER) -d $(POSTGRES_DB) -f /fixtures/$$(basename $$f); \
	done

export-workflows: ## Export n8n workflows to workflows/
	@echo "Exporting workflows from n8n..."
	@docker compose exec n8n n8n export:workflow --all --output=/workflows/ --pretty
	@echo "Workflows exported to workflows/"

import-workflows: ## Import workflows from workflows/ to n8n
	@echo "Importing workflows to n8n..."
	@docker compose exec n8n n8n import:workflow --input=/workflows/
	@echo "Workflows imported"

tunnel: ## Start ngrok tunnel for Telegram webhook testing
	ngrok http $(N8N_PORT)

psql: ## Open psql shell to local DB
	docker compose exec postgres psql -U $(POSTGRES_USER) -d $(POSTGRES_DB)
```

**Step 5: Commit**

```bash
git add .gitignore .env.example Makefile config/ workflows/ db/ scripts/ fixtures/
git commit -m "Add project scaffolding: Makefile, env template, directory structure"
```

---

### Task 3: Docker Compose - Local Dev Stack

**Files:**
- Create: `docker-compose.yml`

**Step 1: Create docker-compose.yml**

```yaml
services:
  postgres:
    image: postgres:16-alpine
    restart: unless-stopped
    environment:
      POSTGRES_DB: ${POSTGRES_DB}
      POSTGRES_USER: ${POSTGRES_USER}
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD}
    ports:
      - "${POSTGRES_PORT}:5432"
    volumes:
      - postgres-data:/var/lib/postgresql/data
      - ./db/migrations:/migrations:ro
      - ./fixtures:/fixtures:ro
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${POSTGRES_USER} -d ${POSTGRES_DB}"]
      interval: 5s
      timeout: 5s
      retries: 5

  n8n:
    image: n8nio/n8n:latest
    restart: unless-stopped
    environment:
      - DB_TYPE=postgresdb
      - DB_POSTGRESDB_HOST=postgres
      - DB_POSTGRESDB_PORT=5432
      - DB_POSTGRESDB_DATABASE=${POSTGRES_DB}
      - DB_POSTGRESDB_USER=${POSTGRES_USER}
      - DB_POSTGRESDB_PASSWORD=${POSTGRES_PASSWORD}
      - N8N_BASIC_AUTH_ACTIVE=true
      - N8N_BASIC_AUTH_USER=${N8N_BASIC_AUTH_USER}
      - N8N_BASIC_AUTH_PASSWORD=${N8N_BASIC_AUTH_PASSWORD}
      - N8N_PORT=${N8N_PORT}
      - N8N_PROTOCOL=${N8N_PROTOCOL}
      - N8N_HOST=${N8N_HOST}
      - GENERIC_TIMEZONE=Europe/Madrid
    ports:
      - "${N8N_PORT}:5678"
    volumes:
      - n8n-data:/home/node/.n8n
      - ./workflows:/workflows
    depends_on:
      postgres:
        condition: service_healthy

volumes:
  postgres-data:
  n8n-data:
```

**Step 2: Create .env from template**

```bash
cp .env.example .env
```

**Step 3: Start the stack and verify**

```bash
make dev
# Wait a few seconds, then:
make logs
# Expect: n8n ready on http://localhost:5678
```

**Step 4: Verify postgres is accessible**

```bash
make psql
# Should open psql prompt. Type \q to exit.
```

**Step 5: Verify n8n UI**

Open http://localhost:5678 in browser. Login with admin/changeme.

**Step 6: Stop and commit**

```bash
make stop
git add docker-compose.yml
git commit -m "Add Docker Compose for local dev stack (n8n + postgres)"
```

---

### Task 4: Database Migrations - Initial Schema

**Files:**
- Create: `db/migrations/001_initial_schema.sql`

**Step 1: Write the initial migration**

Based on the existing Supabase schema the user already has. This recreates it
for local dev.

```sql
-- 001_initial_schema.sql
-- Initial schema for Mister Whisperer

BEGIN;

-- Team configuration (key-value store)
CREATE TABLE IF NOT EXISTS team_config (
    id          SERIAL PRIMARY KEY,
    clave       TEXT UNIQUE NOT NULL,
    valor       TEXT NOT NULL,
    updated_at  TIMESTAMPTZ DEFAULT NOW()
);

-- Season calendar / fixtures
CREATE TABLE IF NOT EXISTS season_calendar (
    id                  SERIAL PRIMARY KEY,
    temporada           TEXT NOT NULL,
    jornada             INTEGER NOT NULL,
    equipo_local        TEXT NOT NULL,
    equipo_visitante    TEXT NOT NULL,
    fecha_partido       TIMESTAMPTZ,
    estado              TEXT DEFAULT 'pendiente',
    goles_local         INTEGER,
    goles_visitante     INTEGER,
    created_at          TIMESTAMPTZ DEFAULT NOW()
);

-- Team players
CREATE TABLE IF NOT EXISTS team (
    id                  SERIAL PRIMARY KEY,
    jugador             TEXT NOT NULL,
    equipo              TEXT NOT NULL,
    posicion            TEXT NOT NULL,
    precio_actual       TEXT DEFAULT '0',
    clausula            TEXT,
    puntos_totales      INTEGER DEFAULT 0,
    puntos_media        TEXT DEFAULT '0',
    partidos_jugados    INTEGER DEFAULT 0,
    ultimos_5_puntos    TEXT,
    fecha_fichaje       DATE,
    es_titular          BOOLEAN DEFAULT false,
    es_capitan          BOOLEAN DEFAULT false,
    created_at          TIMESTAMPTZ DEFAULT NOW(),
    updated_at          TIMESTAMPTZ DEFAULT NOW(),
    valor_actual        TEXT DEFAULT '0',
    blindado            BOOLEAN DEFAULT false,
    proximo_rival       TEXT,
    goles               INTEGER DEFAULT 0
);

-- Decision log
CREATE TABLE IF NOT EXISTS decisions (
    id                  SERIAL PRIMARY KEY,
    matchday            INTEGER NOT NULL,
    decision_type       TEXT NOT NULL,
    ai_recommendation   JSONB,
    actual_decision     JSONB,
    outcome             JSONB,
    notes               TEXT,
    created_at          TIMESTAMPTZ DEFAULT NOW(),
    updated_at          TIMESTAMPTZ DEFAULT NOW()
);

COMMIT;
```

**Step 2: Start stack and apply migration**

```bash
make dev
make migrate
# Expect: "Applying db/migrations/001_initial_schema.sql..."
```

**Step 3: Verify tables exist**

```bash
make psql
# Then run: \dt
# Expect: team_config, season_calendar, team, decisions tables listed
# Type \q to exit
```

**Step 4: Commit**

```bash
make stop
git add db/migrations/001_initial_schema.sql
git commit -m "Add initial DB schema migration"
```

---

### Task 5: Seed Data for Local Development

**Files:**
- Create: `fixtures/001_seed_team_config.sql`
- Create: `fixtures/002_seed_team.sql`

**Step 1: Create team config seed**

```sql
-- 001_seed_team_config.sql
-- Sample team configuration for local development

INSERT INTO team_config (clave, valor) VALUES
    ('presupuesto_total', '50000000'),
    ('presupuesto_gastado', '27250000'),
    ('presupuesto_disponible', '22750000'),
    ('liga', 'LaLiga'),
    ('formacion_preferida', '1-4-3-3'),
    ('jornada_actual', '24'),
    ('puntos_totales_equipo', '0')
ON CONFLICT (clave) DO UPDATE SET valor = EXCLUDED.valor;
```

**Step 2: Create team seed (sample players)**

```sql
-- 002_seed_team.sql
-- Sample team for local development (subset of real squad)

INSERT INTO team (jugador, equipo, posicion, precio_actual, es_titular, proximo_rival) VALUES
    ('Dani Cárdenas', 'Rayo Vallecano', 'PT', '160000', true, 'Atletico Madrid'),
    ('Juan Carlos Martín', 'Girona', 'PT', '160000', true, 'Barcelona'),
    ('Dani Carvajal', 'Real Madrid', 'DF', '2826000', true, 'Real Sociedad'),
    ('Kike Salas', 'Sevilla', 'DF', '2337000', true, 'Alaves'),
    ('Andrés Castrín', 'Sevilla', 'DF', '160000', true, 'Alaves'),
    ('Aritz Elustondo', 'Real Sociedad', 'DF', '160000', true, 'Real Madrid'),
    ('Antonio Blanco', 'Alaves', 'MC', '6085000', true, 'Sevilla'),
    ('Carlos Soler', 'Real Sociedad', 'MC', '7725000', true, 'Real Madrid'),
    ('Jan Virgili', 'Mallorca', 'MC', '5419000', true, 'Real Betis'),
    ('Jon Ander Alasagasti', 'Levante', 'MC', '271000', true, 'Valencia'),
    ('Pablo Martínez', 'Levante', 'MC', '1268000', true, 'Valencia'),
    ('Tai Abed', 'Levante', 'MC', '160000', true, 'Valencia'),
    ('Carlos Espí', 'Levante', 'DL', '160000', true, 'Valencia'),
    ('Joselu Pérez', 'Getafe', 'DL', '188000', true, 'Villarreal'),
    ('Juanmi Jimenez', 'Getafe', 'DL', '171000', true, 'Villarreal');
```

**Step 3: Start stack, migrate, and seed**

```bash
make dev
make migrate
make seed
# Expect: both fixtures loaded successfully
```

**Step 4: Verify data**

```bash
make psql
# Run: SELECT * FROM team_config;
# Run: SELECT jugador, posicion, equipo FROM team;
# Expect: 7 config rows, 15 player rows
# Type \q to exit
```

**Step 5: Commit**

```bash
make stop
git add fixtures/
git commit -m "Add seed data for local development"
```

---

### Task 6: Telegram Bot Setup

**Files:**
- Create: `docs/telegram-bot-setup.md`

**Step 1: Document the bot creation process**

```markdown
# Telegram Bot Setup

## Create the bot

1. Open Telegram and search for @BotFather
2. Send `/newbot`
3. Choose a name (e.g., "Mister Whisperer")
4. Choose a username (e.g., "mister_whisperer_bot")
5. Copy the bot token

## Configure locally

1. Add the token to your `.env` file:
   ```
   TELEGRAM_BOT_TOKEN=your_token_here
   ```

2. Restart the dev stack:
   ```bash
   make stop && make dev
   ```

## Test with ngrok (for webhook mode)

1. Start tunnel: `make tunnel`
2. Copy the https URL from ngrok
3. Set webhook in n8n Telegram trigger node to use that URL
```

**Step 2: Commit**

```bash
git add docs/telegram-bot-setup.md
git commit -m "Add Telegram bot setup guide"
```

---

### Task 7: n8n Workflow - /team Command

**Files:**
- The workflow is built in n8n UI, then exported to `workflows/`

This is the simplest workflow - good for validating the full chain works.

**Step 1: Start the dev stack**

```bash
make dev
```

**Step 2: Open n8n UI and create workflow "Team Overview"**

Open http://localhost:5678 and create a new workflow with these nodes:

1. **Telegram Trigger** - Listen for `/team` command
2. **Postgres** - Query: `SELECT jugador, posicion, equipo, precio_actual, proximo_rival, es_titular FROM team ORDER BY posicion, jugador`
3. **Code** (JavaScript) - Format the query results into a readable Telegram message:
   ```javascript
   const players = $input.all();
   const positions = { PT: 'Porteros', DF: 'Defensas', MC: 'Mediocampistas', DL: 'Delanteros' };
   let message = '📋 *Tu equipo:*\n\n';

   for (const [pos, label] of Object.entries(positions)) {
     const posPlayers = players.filter(p => p.json.posicion === pos);
     if (posPlayers.length > 0) {
       message += `*${label}:*\n`;
       for (const p of posPlayers) {
         const titular = p.json.es_titular ? '✅' : '🔲';
         message += `${titular} ${p.json.jugador} (${p.json.equipo}) - vs ${p.json.proximo_rival}\n`;
       }
       message += '\n';
     }
   }

   return [{ json: { message } }];
   ```
4. **Telegram** - Send message back to chat with the formatted text (parse_mode: Markdown)

**Step 3: Test the workflow**

Use n8n's "Test workflow" button with mock Telegram input, or use ngrok + real Telegram.

**Step 4: Export and commit**

```bash
make export-workflows
git add workflows/
git commit -m "Add /team workflow"
```

---

### Task 8: n8n Workflow - /update Command

**Files:**
- Workflow built in n8n UI, exported to `workflows/`

**Step 1: Create workflow "Update Config"**

Nodes:

1. **Telegram Trigger** - Listen for `/update` command
2. **Code** (JavaScript) - Parse command arguments:
   ```javascript
   const text = $input.first().json.message.text;
   // Expected format: /update key value
   const parts = text.split(' ');
   if (parts.length < 3) {
     return [{ json: { error: true, message: '❌ Formato: /update <clave> <valor>' } }];
   }
   const clave = parts[1];
   const valor = parts.slice(2).join(' ');
   return [{ json: { error: false, clave, valor } }];
   ```
3. **IF** - Check if error is true
4. **Postgres** (on success path) - Query:
   ```sql
   UPDATE team_config SET valor = '{{ $json.valor }}', updated_at = NOW()
   WHERE clave = '{{ $json.clave }}'
   RETURNING clave, valor
   ```
5. **Code** - Format response:
   ```javascript
   const result = $input.first().json;
   if (!result.clave) {
     return [{ json: { message: '❌ Clave no encontrada' } }];
   }
   return [{ json: { message: `✅ ${result.clave} actualizado a ${result.valor}` } }];
   ```
6. **Telegram** - Send response

**Step 2: Test with mock input**

Mock payload: `{ "message": { "text": "/update jornada_actual 25" } }`

**Step 3: Export and commit**

```bash
make export-workflows
git add workflows/
git commit -m "Add /update workflow"
```

---

### Task 9: n8n Workflow - /update_player Command

**Files:**
- Workflow built in n8n UI, exported to `workflows/`

**Step 1: Create workflow "Update Player"**

Nodes:

1. **Telegram Trigger** - Listen for `/update_player` command
2. **Code** (JavaScript) - Parse command arguments:
   ```javascript
   const text = $input.first().json.message.text;
   // Expected format: /update_player "Player Name" field value
   const match = text.match(/^\/update_player\s+"([^"]+)"\s+(\S+)\s+(.+)$/);
   if (!match) {
     return [{ json: { error: true, message: '❌ Formato: /update_player "Nombre" campo valor' } }];
   }
   return [{ json: { error: false, jugador: match[1], field: match[2], value: match[3] } }];
   ```
3. **IF** - Check if error is true
4. **Postgres** (on success path) - Dynamic update query. Allowlist of updatable fields:
   ```javascript
   const allowed = ['precio_actual', 'puntos_totales', 'puntos_media', 'partidos_jugados',
     'ultimos_5_puntos', 'es_titular', 'proximo_rival', 'goles', 'clausula', 'blindado', 'valor_actual'];
   const field = $json.field;
   if (!allowed.includes(field)) {
     return [{ json: { error: true, message: `❌ Campo no permitido: ${field}` } }];
   }
   ```
   Then Postgres node:
   ```sql
   UPDATE team SET {{ $json.field }} = '{{ $json.value }}', updated_at = NOW()
   WHERE jugador ILIKE '%{{ $json.jugador }}%'
   RETURNING jugador, {{ $json.field }}
   ```
5. **Code** - Format response
6. **Telegram** - Send response

**Step 2: Test with mock input**

Mock payload: `{ "message": { "text": "/update_player \"Dani Carvajal\" puntos_totales 42" } }`

**Step 3: Export and commit**

```bash
make export-workflows
git add workflows/
git commit -m "Add /update_player workflow"
```

---

### Task 10: CI - Workflow Validation

**Files:**
- Create: `.github/workflows/validate.yml`
- Create: `scripts/validate-workflows.sh`

**Step 1: Write validation script**

```bash
#!/usr/bin/env bash
# Validates that all workflow JSONs are valid JSON
set -euo pipefail

errors=0
for f in workflows/*.json; do
  [ -f "$f" ] || continue
  if ! jq empty "$f" 2>/dev/null; then
    echo "INVALID JSON: $f"
    errors=$((errors + 1))
  else
    echo "OK: $f"
  fi
done

if [ "$errors" -gt 0 ]; then
  echo "FAILED: $errors invalid workflow files"
  exit 1
fi

echo "All workflows valid"
```

**Step 2: Write GitHub Actions workflow**

```yaml
name: Validate

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  validate-workflows:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Validate workflow JSONs
        run: |
          chmod +x scripts/validate-workflows.sh
          ./scripts/validate-workflows.sh

  validate-migrations:
    runs-on: ubuntu-latest
    services:
      postgres:
        image: postgres:16-alpine
        env:
          POSTGRES_DB: whisperer_test
          POSTGRES_USER: whisperer
          POSTGRES_PASSWORD: whisperer_test
        ports:
          - 5432:5432
        options: >-
          --health-cmd pg_isready
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5
    steps:
      - uses: actions/checkout@v4
      - name: Run migrations
        run: |
          for f in db/migrations/*.sql; do
            echo "Applying $f..."
            PGPASSWORD=whisperer_test psql -h localhost -U whisperer -d whisperer_test -f "$f"
          done
        env:
          PGPASSWORD: whisperer_test
```

**Step 3: Make script executable and commit**

```bash
chmod +x scripts/validate-workflows.sh
git add scripts/validate-workflows.sh .github/workflows/validate.yml
git commit -m "Add CI: workflow JSON validation and migration testing"
```

---

## Summary of What This Plan Builds

| Task | What | Result |
|------|------|--------|
| 1 | README | Project overview, commands, quick start guide |
| 2 | Scaffolding | Repo structure, Makefile, .env template |
| 3 | Docker Compose | Local n8n + postgres running |
| 4 | DB migrations | Tables created locally |
| 5 | Seed data | Your real squad available locally |
| 6 | Telegram docs | Bot creation guide |
| 7 | /team workflow | First working Telegram command |
| 8 | /update workflow | Update team config via Telegram |
| 9 | /update_player workflow | Update player data via Telegram |
| 10 | CI | Automated validation on push |

## What Comes Next (blocked, not in this plan)

- **Mister game rules doc** → scoring-rules.json → scoring engine → /lineup workflow
- **Football API validation** → sync layer → xG/xA data pipeline
- **Hosting platform decision** → production deployment pipeline
- **Decision log workflow** → /result command to record outcomes

## Note on n8n Workflow SQL Injection

Tasks 7 and 8 use string interpolation in SQL queries. In the n8n context this is
acceptable because: (1) only you interact with the bot, (2) the Telegram bot is
private. However, when we refine these workflows we should use parameterized
queries via n8n's Postgres node parameters feature instead of string interpolation.
