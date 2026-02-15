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
