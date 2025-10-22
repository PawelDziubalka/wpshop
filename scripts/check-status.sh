#!/bin/bash
# Quick status check script

echo "╔════════════════════════════════════════╗"
echo "║   ASCII ART SHOP - STATUS CHECK       ║"
echo "╔════════════════════════════════════════╗"
echo ""

# Check Docker containers
echo "📦 Docker Containers:"
docker-compose ps
echo ""

# Check if WordPress is accessible
echo "🌐 WordPress Status:"
if curl -s http://localhost:8000 > /dev/null; then
    echo "✓ WordPress is accessible at http://localhost:8000"
else
    echo "✗ WordPress is not accessible"
fi
echo ""

# Check if WP is installed
echo "🔧 WordPress Installation:"
docker-compose exec -T wpcli wp core is-installed --allow-root 2>/dev/null && \
    echo "✓ WordPress is installed" || \
    echo "✗ WordPress is not installed"
echo ""

# Check products
echo "📦 Products:"
PRODUCT_COUNT=$(docker-compose exec -T wpcli wp post list --post_type=product --format=count --allow-root 2>/dev/null)
if [ ! -z "$PRODUCT_COUNT" ]; then
    echo "✓ Found $PRODUCT_COUNT products"
else
    echo "✗ No products found"
fi
echo ""

# Check users
echo "👥 Users:"
USER_COUNT=$(docker-compose exec -T wpcli wp user list --format=count --allow-root 2>/dev/null)
if [ ! -z "$USER_COUNT" ]; then
    echo "✓ Found $USER_COUNT users"
else
    echo "✗ No users found"
fi
echo ""

echo "╔════════════════════════════════════════╗"
echo "Access URLs:"
echo "  • Shop:        http://localhost:8000"
echo "  • Admin:       http://localhost:8000/wp-admin"
echo "  • phpMyAdmin:  http://localhost:8080"
echo "  • MailHog:     http://localhost:8025"
echo "╔════════════════════════════════════════╗"

