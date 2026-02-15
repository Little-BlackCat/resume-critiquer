PROJECT_NAME=resume-app
MODEL=llama3:8b

.PHONY: setup build up down logs rebuild clean clean-all docker-reset

# First-time setup (start ollama + pull model)
setup-native:
	ollama pull $(MODEL)

setup-docker:
	docker compose --profile with-ollama up -d ollama
	@sleep 5
	docker exec ollama ollama pull $(MODEL)

# Build images
build:
	docker compose build

# Start full system
up-native:
	LLM_BASE_URL=http://host.docker.internal:11434 docker compose up -d

up-docker:
	LLM_BASE_URL=http://ollama:11434 docker compose --profile with-ollama up -d

# Stop containers
down:
	docker compose down

# View logs
logs:
	docker compose logs -f

# Rebuild app image (no cache)
rebuild:
	docker compose build --no-cache

# Remove containers only
clean:
	docker compose down --remove-orphans

# Remove containers + volumes + dangling images
clean-all:
	docker compose down -v --remove-orphans
	docker image prune -f

# Nuclear option (free max disk + ram)
docker-reset:
	docker system prune -a --volumes -f
