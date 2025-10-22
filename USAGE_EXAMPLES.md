# Usage Examples

Practical examples of using the ASCII Art Shop for various scenarios.

## For Learning WooCommerce

### Example 1: Understanding Product Types

```bash
# List all products
docker-compose exec wpcli wp post list --post_type=product --allow-root

# Check a specific product's downloadable status
docker-compose exec wpcli wp post meta get <PRODUCT_ID> _downloadable --allow-root

# See product downloads
docker-compose exec wpcli wp post meta get <PRODUCT_ID> _downloadable_files --allow-root
```

### Example 2: Testing Order Flow

1. Visit http://localhost:8000/shop
2. Add products to cart
3. Go to checkout
4. Use test customer credentials: `john_doe` / `password123`
5. Complete order (no payment needed in test mode)
6. Check MailHog at http://localhost:8025 for confirmation email
7. View order in admin: http://localhost:8000/wp-admin/edit.php?post_type=shop_order

### Example 3: WooCommerce REST API Testing

```bash
# Get WordPress admin user (usually ID 1)
docker-compose exec wpcli wp user get admin --allow-root

# Create REST API keys via WP Admin:
# Visit: http://localhost:8000/wp-admin/admin.php?page=wc-settings&tab=advanced&section=keys

# Test API with curl (replace with your generated keys)
curl -u consumer_key:consumer_secret \
  http://localhost:8000/wp-json/wc/v3/products
```

## For Plugin Development

### Example 4: Installing Your Custom Plugin

```bash
# Copy your plugin to WordPress
docker cp ./my-plugin wpshop_wordpress:/var/www/html/wp-content/plugins/

# Activate it
docker-compose exec wpcli wp plugin activate my-plugin --allow-root

# View plugin info
docker-compose exec wpcli wp plugin get my-plugin --allow-root
```

### Example 5: Testing Plugin Hooks

Create a test plugin that modifies product display:

```php
// wp-content/plugins/ascii-art-enhancements/ascii-art-enhancements.php
<?php
/**
 * Plugin Name: ASCII Art Enhancements
 * Description: Custom enhancements for ASCII Art Shop
 */

add_filter('woocommerce_product_tabs', 'add_ascii_preview_tab');

function add_ascii_preview_tab($tabs) {
    $tabs['ascii_preview'] = array(
        'title'    => 'ASCII Preview',
        'priority' => 50,
        'callback' => 'ascii_preview_tab_content'
    );
    return $tabs;
}

function ascii_preview_tab_content() {
    global $product;
    echo '<h2>ASCII Art Preview</h2>';
    echo '<pre style="background:#000;color:#0f0;padding:20px;">';
    // Display ASCII art here
    echo '</pre>';
}
```

## For Theme Development

### Example 6: Installing a Custom Theme

```bash
# Copy theme files
docker cp ./my-theme wpshop_wordpress:/var/www/html/wp-content/themes/

# Activate theme
docker-compose exec wpcli wp theme activate my-theme --allow-root
```

### Example 7: Live Theme Development

Mount your theme directory for live editing:

Add to `docker-compose.yml` under wordpress volumes:
```yaml
volumes:
  - wordpress_data:/var/www/html
  - ./my-theme:/var/www/html/wp-content/themes/my-theme
```

Now edit files locally and see changes immediately!

## For Testing

### Example 8: Load Testing

```bash
# Install Apache Bench (if not already installed)
# Then test shop page performance

ab -n 1000 -c 10 http://localhost:8000/shop/

# Or use curl for simple response testing
time curl -s http://localhost:8000/shop/ > /dev/null
```

### Example 9: Email Testing Scenarios

```bash
# Trigger different email types

# 1. New account email
docker-compose exec wpcli wp user create testuser test@example.com \
  --user_pass=password123 \
  --role=customer \
  --send-email \
  --allow-root

# 2. Password reset
docker-compose exec wpcli wp user reset-password testuser \
  --send-email \
  --allow-root

# 3. View all emails in MailHog
# Visit: http://localhost:8025
```

### Example 10: Testing Payment Gateways

```bash
# Enable Stripe test mode
docker-compose exec wpcli wp plugin install woocommerce-gateway-stripe --activate --allow-root

# Configure via admin or WP-CLI
docker-compose exec wpcli wp option update woocommerce_stripe_settings \
  '{"enabled":"yes","testmode":"yes","test_publishable_key":"pk_test_xxx","test_secret_key":"sk_test_xxx"}' \
  --format=json \
  --allow-root
```

## Database Operations

### Example 11: Direct Database Queries

```bash
# Connect to MySQL
docker-compose exec db mysql -uwpuser -pwppassword123 wordpress

# Or run single query
docker-compose exec db mysql -uwpuser -pwppassword123 wordpress \
  -e "SELECT ID, post_title, post_type FROM wp_posts WHERE post_type='product';"
```

### Example 12: Backup Before Testing

```bash
# Create backup
bash scripts/backup.sh

# Make your changes/tests

# Restore if needed
bash scripts/restore.sh backups/wpshop_backup_TIMESTAMP.sql.gz
```

## WP-CLI Recipes

### Example 13: Bulk Product Updates

```bash
# Update all product prices by 20%
docker-compose exec wpcli wp post list --post_type=product --format=ids --allow-root | \
  xargs -I {} docker-compose exec wpcli wp post meta update {} _regular_price 5.99 --allow-root

# Add tag to all products
docker-compose exec wpcli wp post list --post_type=product --format=ids --allow-root | \
  xargs -I {} docker-compose exec wpcli wp post term add {} product_tag "featured" --allow-root
```

### Example 14: Generate Test Orders

```bash
# Create random orders for testing
for i in {1..10}; do
  docker-compose exec wpcli wp wc shop_order create \
    --user_id=1 \
    --status=processing \
    --allow-root
done
```

### Example 15: Export Products to CSV

```bash
# Export all products
docker-compose exec wpcli wp post list \
  --post_type=product \
  --format=csv \
  --fields=ID,post_title,post_status \
  --allow-root > products.csv
```

## Debugging

### Example 16: Enable Debug Logging

```bash
# Enable WordPress debug mode
docker-compose exec wpcli wp config set WP_DEBUG true --raw --allow-root
docker-compose exec wpcli wp config set WP_DEBUG_LOG true --raw --allow-root
docker-compose exec wpcli wp config set WP_DEBUG_DISPLAY false --raw --allow-root

# View debug log
docker-compose exec wordpress tail -f /var/www/html/wp-content/debug.log
```

### Example 17: Check for Errors

```bash
# View PHP errors in WordPress container
docker-compose logs wordpress | grep -i error

# Check MySQL slow queries
docker-compose exec db mysql -uroot -prootpassword123 \
  -e "SHOW VARIABLES LIKE 'slow_query_log%';"
```

## Advanced Scenarios

### Example 18: Multi-Site Setup

```bash
# Convert to multisite
docker-compose exec wpcli wp core multisite-convert --allow-root

# Create additional sites
docker-compose exec wpcli wp site create \
  --slug=shop2 \
  --title="Second Shop" \
  --email=admin@shop2.local \
  --allow-root
```

### Example 19: Import/Export

```bash
# Export all content
docker-compose exec wpcli wp export --allow-root

# Import from another WordPress site
docker-compose exec wpcli wp plugin install wordpress-importer --activate --allow-root
docker-compose exec wpcli wp import export.xml --authors=create --allow-root
```

### Example 20: Performance Optimization

```bash
# Install caching plugin
docker-compose exec wpcli wp plugin install w3-total-cache --activate --allow-root

# Optimize database
docker-compose exec wpcli wp db optimize --allow-root

# Regenerate thumbnails
docker-compose exec wpcli wp media regenerate --yes --allow-root
```

## Integration Examples

### Example 21: Webhooks

```bash
# Add webhook to receive order notifications
docker-compose exec wpcli wp wc webhook create \
  --name="Order Created" \
  --topic="order.created" \
  --delivery_url="https://webhook.site/your-unique-url" \
  --user=1 \
  --allow-root
```

### Example 22: Custom Endpoints

Add to your theme's `functions.php`:

```php
add_action('rest_api_init', function () {
    register_rest_route('ascii-shop/v1', '/stats', array(
        'methods' => 'GET',
        'callback' => function() {
            return array(
                'products' => wp_count_posts('product')->publish,
                'orders' => wp_count_posts('shop_order')->publish,
                'customers' => count_users()['total_users']
            );
        },
    ));
});

// Access at: http://localhost:8000/wp-json/ascii-shop/v1/stats
```

---

**These examples demonstrate the versatility of the ASCII Art Shop for learning, development, and testing!**

