.PHONY: help install start stop restart build logs shell migrate seed fresh test clear docs

help: ## Tampilkan help
	@echo "Available commands:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

install: ## Install project (first time setup)
	@echo "🚀 Installing Laravel SSO API..."
	cp .env.example .env
	docker-compose up -d
	@sleep 5
	docker-compose exec app composer install
	docker-compose exec app php artisan key:generate
	docker-compose exec app php artisan jwt:secret
	docker-compose exec app php artisan migrate --seed
	docker-compose exec app php artisan l5-swagger:generate
	docker-compose exec app chmod -R 777 storage bootstrap/cache
	@echo "✅ Installation complete!"
	@echo "🌐 API: http://localhost:8000"
	@echo "📚 Docs: http://localhost:8000/api/documentation"

start: ## Start all services
	docker-compose up -d
	@echo "✅ Services started"

stop: ## Stop all services
	docker-compose stop
	@echo "⏸️  Services stopped"

restart: ## Restart all services
	docker-compose restart
	@echo "🔄 Services restarted"

down: ## Stop and remove all containers
	docker-compose down
	@echo "🛑 Services stopped and removed"

build: ## Build Docker images
	docker-compose build --no-cache
	@echo "🔨 Images built"

logs: ## Show logs
	docker-compose logs -f

shell: ## Access app container shell
	docker-compose exec app bash

migrate: ## Run database migrations
	docker-compose exec app php artisan migrate

seed: ## Seed database
	docker-compose exec app php artisan db:seed

fresh: ## Fresh migration with seed
	docker-compose exec app php artisan migrate:fresh --seed

test: ## Run tests
	docker-compose exec app php artisan test

clear: ## Clear all cache
	docker-compose exec app php artisan cache:clear
	docker-compose exec app php artisan config:clear
	docker-compose exec app php artisan route:clear
	docker-compose exec app php artisan view:clear
	@echo "🧹 Cache cleared"

docs: ## Generate Swagger documentation
	docker-compose exec app php artisan l5-swagger:generate
	@echo "📚 Documentation generated"

optimize: ## Optimize application
	docker-compose exec app php artisan config:cache
	docker-compose exec app php artisan route:cache
	docker-compose exec app php artisan view:cache
	docker-compose exec app composer dump-autoload -o
	@echo "⚡ Application optimized"

permissions: ## Fix permissions
	docker-compose exec app chmod -R 777 storage bootstrap/cache
	@echo "🔧 Permissions fixed"

status: ## Show container status
	docker-compose ps

