#!/bin/bash

echo "🚀 Starting Laravel SSO API Setup..."

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

# Copy .env file if not exists
if [ ! -f .env ]; then
    echo "📄 Copying .env.example to .env..."
    cp .env.example .env
else
    echo "✅ .env file already exists"
fi

# Build and start Docker containers
echo "🐳 Building and starting Docker containers..."
docker-compose up -d

# Wait for containers to be ready
echo "⏳ Waiting for containers to be ready..."
sleep 10

# Install dependencies
echo "📦 Installing Composer dependencies..."
docker-compose exec -T app composer install --no-interaction --prefer-dist --optimize-autoloader

# Generate application key
echo "🔑 Generating application key..."
docker-compose exec -T app php artisan key:generate

# Generate JWT secret
echo "🔐 Generating JWT secret..."
docker-compose exec -T app php artisan jwt:secret

# Run migrations
echo "🗄️  Running database migrations..."
docker-compose exec -T app php artisan migrate --force

# Seed database
echo "🌱 Seeding database..."
docker-compose exec -T app php artisan db:seed --force

# Generate Swagger documentation
echo "📚 Generating API documentation..."
docker-compose exec -T app php artisan l5-swagger:generate

# Set permissions
echo "🔧 Setting permissions..."
docker-compose exec -T app chmod -R 777 storage bootstrap/cache

echo ""
echo "✅ Setup completed successfully!"
echo ""
echo "📝 Next steps:"
echo "   1. Update Google & Facebook OAuth credentials in .env"
echo "   2. Access the API: http://localhost:8000"
echo "   3. View API docs: http://localhost:8000/api/documentation"
echo "   4. Import postman_collection.json to Postman"
echo ""
echo "🔐 Default credentials:"
echo "   Admin - Email: admin@example.com, Password: password"
echo "   User  - Email: user@example.com, Password: password"
echo ""
echo "🐳 Docker commands:"
echo "   Stop:    docker-compose stop"
echo "   Start:   docker-compose start"
echo "   Down:    docker-compose down"
echo "   Logs:    docker-compose logs -f"
echo ""

