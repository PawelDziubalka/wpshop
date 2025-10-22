#!/bin/bash
# Master Initialization Script for ASCII Art Shop
# Orchestrates complete shop setup

set -e

echo ""
echo "╔════════════════════════════════════════╗"
echo "║   ASCII ART SHOP - INITIALIZATION     ║"
echo "╔════════════════════════════════════════╗"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if running in WP-CLI container
if ! command -v wp &> /dev/null; then
    echo -e "${RED}Error: WP-CLI not found. This script should run in the wpcli container.${NC}"
    echo "Run: docker-compose exec wpcli /var/www/scripts/init-shop.sh"
    exit 1
fi

# Change to WordPress directory
cd /var/www/html

echo -e "${YELLOW}Step 1: Waiting for WordPress to be accessible...${NC}"
# Wait for WordPress files to be present
max_attempts=60
attempt=0
while [ ! -f "wp-config.php" ] && [ $attempt -lt $max_attempts ]; do
    echo "Waiting for WordPress files... ($attempt/$max_attempts)"
    sleep 2
    attempt=$((attempt + 1))
done

if [ ! -f "wp-config.php" ]; then
    echo -e "${RED}WordPress files not found after waiting. Please check the WordPress container.${NC}"
    exit 1
fi

echo -e "${GREEN}✓ WordPress files detected${NC}"
echo ""

# Wait for database to be ready
echo -e "${YELLOW}Step 2: Waiting for database connection...${NC}"
attempt=0
while ! wp db check --allow-root 2>/dev/null && [ $attempt -lt $max_attempts ]; do
    echo "Waiting for database connection... ($attempt/$max_attempts)"
    sleep 3
    attempt=$((attempt + 1))
done

if ! wp db check --allow-root 2>/dev/null; then
    echo -e "${RED}Database not accessible. Please check MySQL container.${NC}"
    exit 1
fi

echo -e "${GREEN}✓ Database connection established${NC}"
echo ""

# Run WooCommerce setup
echo -e "${YELLOW}Step 3: Setting up WooCommerce...${NC}"
if [ -f "/var/www/scripts/setup-woocommerce.sh" ]; then
    bash /var/www/scripts/setup-woocommerce.sh
    echo -e "${GREEN}✓ WooCommerce setup complete${NC}"
else
    echo -e "${RED}Setup script not found: /var/www/scripts/setup-woocommerce.sh${NC}"
    exit 1
fi
echo ""

# Populate products
echo -e "${YELLOW}Step 4: Populating ASCII Art products...${NC}"
if [ -f "/var/www/scripts/populate-products.php" ]; then
    wp eval-file /var/www/scripts/populate-products.php --allow-root
    echo -e "${GREEN}✓ Products populated${NC}"
else
    echo -e "${RED}Population script not found: /var/www/scripts/populate-products.php${NC}"
    exit 1
fi
echo ""

# Create sample orders (optional)
echo -e "${YELLOW}Step 5: Creating sample orders...${NC}"

# Get some product IDs
PRODUCT_IDS=$(wp post list --post_type=product --posts_per_page=5 --format=ids --allow-root)
USER_ID=$(wp user get john_doe --field=ID --allow-root 2>/dev/null || echo "1")

if [ ! -z "$PRODUCT_IDS" ]; then
    # Create 2-3 sample orders
    for i in {1..3}; do
        ORDER_ID=$(wp wc shop_order create \
            --user_id=$USER_ID \
            --status=completed \
            --allow-root \
            --porcelain 2>/dev/null || echo "")
        
        if [ ! -z "$ORDER_ID" ]; then
            # Add a random product to the order
            RANDOM_PRODUCT=$(echo $PRODUCT_IDS | cut -d' ' -f$i)
            wp wc shop_order_item create $ORDER_ID \
                --type=line_item \
                --product_id=$RANDOM_PRODUCT \
                --quantity=1 \
                --allow-root 2>/dev/null || true
            
            echo "Created sample order #$ORDER_ID"
        fi
    done
    echo -e "${GREEN}✓ Sample orders created${NC}"
else
    echo -e "${YELLOW}⚠ No products found, skipping sample orders${NC}"
fi
echo ""

# Flush rewrite rules
echo -e "${YELLOW}Step 6: Finalizing setup...${NC}"
wp rewrite flush --allow-root
wp cache flush --allow-root 2>/dev/null || true
echo -e "${GREEN}✓ Setup finalized${NC}"
echo ""

# Display summary
echo ""
echo "╔════════════════════════════════════════╗"
echo "║         SETUP COMPLETE! 🎉            ║"
echo "╔════════════════════════════════════════╗"
echo ""
echo -e "${GREEN}Your ASCII Art Shop is ready!${NC}"
echo ""
echo "Access URLs:"
echo "  • Shop Frontend:    http://localhost:8000"
echo "  • Admin Dashboard:  http://localhost:8000/wp-admin"
echo "  • phpMyAdmin:       http://localhost:8080"
echo "  • MailHog:          http://localhost:8025"
echo ""
echo "Credentials:"
echo "  • Username: ${WORDPRESS_ADMIN_USER:-admin}"
echo "  • Password: ${WORDPRESS_ADMIN_PASSWORD:-admin123}"
echo ""
echo "Sample Customers:"
echo "  • john_doe / password123"
echo "  • jane_smith / password123"
echo "  • ascii_fan / password123"
echo ""
echo -e "${YELLOW}Tip: Visit /shop to browse all ASCII art products!${NC}"
echo ""

