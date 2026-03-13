.PHONY: up down logs ps build test-api test-front scan registry-start publish swarm-init swarm-deploy swarm-update swarm-down

REGISTRY ?= localhost:5001

up:
	docker compose up --build -d

down:
	docker compose down --remove-orphans

logs:
	docker compose logs -f --timestamps

ps:
	docker compose ps --format "table {{.Name}}\t{{.Status}}\t{{.Ports}}"

build:
	docker compose build

test-api:
	docker build -t todo-api:test --target builder api
	docker run --rm -e PYTHONPATH=. todo-api:test poetry run pytest -q

test-front:
	docker run --rm -v "$(PWD)/frontend:/app" -w /app node:20-alpine npm test

scan:
	docker build -t todo-api:latest api
	mkdir -p reports
	docker run --rm -v /var/run/docker.sock:/var/run/docker.sock -v "$(PWD)/reports:/reports" aquasec/trivy image --format table --output /reports/todo-api-trivy.txt todo-api:latest || true
	docker run --rm -v /var/run/docker.sock:/var/run/docker.sock -v "$(PWD)/reports:/reports" aquasec/trivy image --format cyclonedx --output /reports/todo-api.bom.json todo-api:latest || true

registry-start:
	docker run -d -p 5001:5000 --name registry registry:2 || true

publish:
	docker tag todo-api:latest $(REGISTRY)/todo-api:1.0.0
	docker tag todo-frontend:latest $(REGISTRY)/todo-frontend:1.0.0
	docker push $(REGISTRY)/todo-api:1.0.0
	docker push $(REGISTRY)/todo-frontend:1.0.0

swarm-init:
	docker swarm init || true
	echo "supersafe" | docker secret create db_password - || true

swarm-deploy:
	docker stack deploy -c compose.swarm.yml todo

swarm-update:
	docker service update --image todo-api:1.0.1 todo_api

swarm-down:
	docker stack rm todo
