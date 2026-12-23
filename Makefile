# Docker Compose workflow for the learning-rust playground.
# Run `make help` to see available targets.

export COMPOSE_MENU := 0
COMPOSE := docker compose
DEV := $(COMPOSE) --profile dev

.DEFAULT_GOAL := help
.PHONY: help build rebuild up up-d down restart run logs ps shell cargo test clippy fmt clean

help: ## Show available targets
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-10s\033[0m %s\n", $$1, $$2}'

build: ## Build all images (app + playground)
	$(DEV) build

rebuild: ## Rebuild all images without using the cache
	$(DEV) build --no-cache

up: ## Build and run the app in the foreground
	$(COMPOSE) up --build

up-d: ## Build and run the app in the background
	$(COMPOSE) up --build -d

down: ## Stop and remove containers and networks
	$(COMPOSE) down

restart: ## Restart containers
	$(COMPOSE) restart

run: ## Run the release binary in a one-off container
	$(COMPOSE) run --rm app

logs: ## Follow container logs
	$(COMPOSE) logs -f

ps: ## Show container status
	$(COMPOSE) ps

shell: ## Open an interactive shell in the playground
	$(DEV) run --rm playground

cargo: ## Run a cargo command in the playground (e.g. make cargo CMD="cargo run")
	$(DEV) run --rm playground $(if $(CMD),$(CMD),cargo run)

test: ## Run cargo test in the playground
	$(DEV) run --rm playground cargo test

clippy: ## Run cargo clippy in the playground
	$(DEV) run --rm playground cargo clippy --all-targets

fmt: ## Check formatting with cargo fmt
	$(DEV) run --rm playground cargo fmt --check

clean: ## Stop containers and remove volumes, networks and local images
	$(DEV) down --rmi local -v --remove-orphans
