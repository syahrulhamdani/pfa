.PHONY: prepare-dev
prepare-dev:
	@echo "Preparing your local development environment..."; \
	uv sync --dev

.PHONY: lint
lint:
	@tput bold; echo "Running linter..."; tput sgr0; \
	uv run ruff check app/

.PHONY: lint-fix
lint-fix:
	@tput bold; echo "Running linter..."; tput sgr0; \
	uv run ruff check --fix app/

.PHONY: build-mcp
docker:
	@tput bold; echo "Building a docker image..."; tput sgr0; \
	docker compose build mcp


.PHONY: build
docker:
	@tput bold; echo "Building a docker image..."; tput sgr0; \
	docker compose build

.PHONY: run
run:
	@tput bold; echo "Running a docker image..."; tput sgr0; \
		docker run -it -d --name $(DOCKER_CONTAINER) --restart on-failure --env-file .env -v $(shell pwd)/secrets:/code/secrets -p $(PORT):$(PORT) $(DOCKER_IMAGE)
