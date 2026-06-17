# Determine the operating system
OS := $(shell uname)

# Docker Compose V2 command
DOCKER_COMPOSE := docker compose

# Service name (optional)
SERVICE_NAME := web

# Declare phony targets
.PHONY: build run stop clean restart logs

# Build Docker images
build:
	@echo "Building on $(OS)..."
	$(DOCKER_COMPOSE) build

# Start containers
run:
	@echo "Starting containers on $(OS)..."
	$(DOCKER_COMPOSE) up -d

# Stop containers
stop:
	@echo "Stopping containers..."
	$(DOCKER_COMPOSE) down

# Restart containers
restart: stop run

# View logs
logs:
	$(DOCKER_COMPOSE) logs -f

# Clean up containers and unused Docker resources
clean: stop
	@echo "Cleaning Docker resources..."
	$(DOCKER_COMPOSE) rm -f
	docker system prune -f
