# Quick status check script (PowerShell)

Write-Host "╔════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   ASCII ART SHOP - STATUS CHECK       ║" -ForegroundColor Cyan
Write-Host "╔════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host ""

# Check Docker containers
Write-Host "📦 Docker Containers:" -ForegroundColor Yellow
docker-compose ps
Write-Host ""

# Check if WordPress is accessible
Write-Host "🌐 WordPress Status:" -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "http://localhost:8000" -UseBasicParsing -TimeoutSec 5
    Write-Host "✓ WordPress is accessible at http://localhost:8000" -ForegroundColor Green
} catch {
    Write-Host "✗ WordPress is not accessible" -ForegroundColor Red
}
Write-Host ""

# Check if WP is installed
Write-Host "🔧 WordPress Installation:" -ForegroundColor Yellow
try {
    docker-compose exec -T wpcli wp core is-installed --allow-root 2>$null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ WordPress is installed" -ForegroundColor Green
    } else {
        Write-Host "✗ WordPress is not installed" -ForegroundColor Red
    }
} catch {
    Write-Host "✗ Cannot check WordPress installation" -ForegroundColor Red
}
Write-Host ""

# Check products
Write-Host "📦 Products:" -ForegroundColor Yellow
try {
    $productCount = docker-compose exec -T wpcli wp post list --post_type=product --format=count --allow-root 2>$null
    if ($productCount) {
        Write-Host "✓ Found $productCount products" -ForegroundColor Green
    } else {
        Write-Host "✗ No products found" -ForegroundColor Red
    }
} catch {
    Write-Host "✗ Cannot check products" -ForegroundColor Red
}
Write-Host ""

# Check users
Write-Host "👥 Users:" -ForegroundColor Yellow
try {
    $userCount = docker-compose exec -T wpcli wp user list --format=count --allow-root 2>$null
    if ($userCount) {
        Write-Host "✓ Found $userCount users" -ForegroundColor Green
    } else {
        Write-Host "✗ No users found" -ForegroundColor Red
    }
} catch {
    Write-Host "✗ Cannot check users" -ForegroundColor Red
}
Write-Host ""

Write-Host "╔════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "Access URLs:" -ForegroundColor White
Write-Host "  • Shop:        http://localhost:8000" -ForegroundColor Cyan
Write-Host "  • Admin:       http://localhost:8000/wp-admin" -ForegroundColor Cyan
Write-Host "  • phpMyAdmin:  http://localhost:8080" -ForegroundColor Cyan
Write-Host "  • MailHog:     http://localhost:8025" -ForegroundColor Cyan
Write-Host "╔════════════════════════════════════════╗" -ForegroundColor Cyan

