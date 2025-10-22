# Quick start script for ASCII Art Shop (PowerShell)

Write-Host "╔════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   ASCII ART SHOP - QUICK START        ║" -ForegroundColor Cyan
Write-Host "╔════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host ""

# Check if .env exists
if (!(Test-Path ".env")) {
    Write-Host "Creating .env from template..." -ForegroundColor Yellow
    Copy-Item "env.template" ".env"
    Write-Host "✓ .env file created" -ForegroundColor Green
    Write-Host ""
}

# Check if Docker is running
try {
    docker info | Out-Null
} catch {
    Write-Host "❌ Docker is not running. Please start Docker Desktop and try again." -ForegroundColor Red
    exit 1
}

Write-Host "Starting Docker containers..." -ForegroundColor Yellow
docker-compose up -d

Write-Host ""
Write-Host "Waiting for services to be ready (30 seconds)..." -ForegroundColor Yellow
Start-Sleep -Seconds 30

Write-Host ""
Write-Host "Initializing WordPress and WooCommerce..." -ForegroundColor Yellow
docker-compose exec wpcli sh /var/www/scripts/init-shop.sh

Write-Host ""
Write-Host "╔════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║         ALL DONE! 🎉                  ║" -ForegroundColor Green
Write-Host "╔════════════════════════════════════════╗" -ForegroundColor Green
Write-Host ""
Write-Host "Your shop is ready at: http://localhost:8000" -ForegroundColor Cyan
Write-Host ""

