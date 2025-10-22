#!/bin/bash
# Quick start script for ASCII Art Shop

echo "╔════════════════════════════════════════╗"
echo "║   ASCII ART SHOP - QUICK START        ║"
echo "╔════════════════════════════════════════╗"
echo ""

# Check if .env exists
if [ ! -f ".env" ]; then
    echo "Creating .env from template..."
    cp env.template .env
    echo "✓ .env file created"
    echo ""
fi

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker Desktop and try again."
    exit 1
fi

echo "Starting Docker containers..."
docker-compose up -d

echo ""
echo "Waiting for services to be ready (30 seconds)..."
sleep 30

echo ""
echo "Initializing WordPress and WooCommerce..."
docker-compose exec wpcli sh /var/www/scripts/init-shop.sh

echo ""
echo "╔════════════════════════════════════════╗"
echo "║         ALL DONE! 🎉                  ║"
echo "╔════════════════════════════════════════╗"
echo ""
echo "Your shop is ready at: http://localhost:8000"
echo ""

