# Define variables at the top
PROJECT_NAME=misp

dev:
	@echo "⬇️  Pulling pre-built images for Core and Guard..."
	docker compose -p $(PROJECT_NAME) --project-directory . -f ./misp-docker/docker-compose.yml -f compose.yaml pull misp-core misp-guard db redis mail
	@echo "🏗️  Building custom misp-modules..."
	docker compose -p $(PROJECT_NAME) --project-directory . -f ./misp-docker/docker-compose.yml -f compose.yaml -f compose.dev.yaml build misp-modules
	@echo "🚀 Starting the stack..."
	docker compose -p $(PROJECT_NAME) --project-directory . -f ./misp-docker/docker-compose.yml -f compose.yaml -f compose.dev.yaml up -d

down:
	@echo "🛑 Stopping MISP..."
	docker compose -p $(PROJECT_NAME) --project-directory . down
