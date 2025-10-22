#!/bin/bash
# WooCommerce Setup Script
# Installs and configures WooCommerce for ASCII Art Shop

set -e

echo "========================================"
echo "WooCommerce Setup Starting..."
echo "========================================"

# Wait for WordPress files to be ready
echo "Waiting for WordPress files to be ready..."
until wp core version --allow-root 2>/dev/null; do
    echo "WordPress files not ready yet, waiting 5 seconds..."
    sleep 5
done

echo "✓ WordPress files are ready!"

# Install WordPress if not already installed
echo "Checking if WordPress is installed..."
if ! wp core is-installed --allow-root 2>/dev/null; then
    echo "Installing WordPress..."
    wp core install \
        --url="${WORDPRESS_SITE_URL:-http://localhost:8000}" \
        --title="${WORDPRESS_SITE_TITLE:-ASCII Art Shop}" \
        --admin_user="${WORDPRESS_ADMIN_USER:-admin}" \
        --admin_password="${WORDPRESS_ADMIN_PASSWORD:-admin123}" \
        --admin_email="${WORDPRESS_ADMIN_EMAIL:-admin@wpshop.local}" \
        --allow-root
    echo "✓ WordPress installed!"
else
    echo "✓ WordPress already installed"
fi

# Update permalink structure
echo "Setting permalink structure..."
wp rewrite structure '/%postname%/' --allow-root
wp rewrite flush --allow-root
echo "✓ Permalinks configured"

# Install and activate WooCommerce
echo "Installing WooCommerce plugin..."
if ! wp plugin is-installed woocommerce --allow-root; then
    wp plugin install woocommerce --activate --allow-root
    echo "✓ WooCommerce installed and activated"
else
    wp plugin activate woocommerce --allow-root 2>/dev/null || true
    echo "✓ WooCommerce already installed"
fi

# Install and activate Storefront theme
echo "Installing Storefront theme..."
if ! wp theme is-installed storefront --allow-root; then
    wp theme install storefront --activate --allow-root
    echo "✓ Storefront theme installed and activated"
else
    wp theme activate storefront --allow-root
    echo "✓ Storefront theme activated"
fi

# Install WP Mail SMTP plugin for MailHog integration
echo "Installing WP Mail SMTP..."
if ! wp plugin is-installed wp-mail-smtp --allow-root; then
    wp plugin install wp-mail-smtp --activate --allow-root
    echo "✓ WP Mail SMTP installed"
else
    wp plugin activate wp-mail-smtp --allow-root 2>/dev/null || true
    echo "✓ WP Mail SMTP already installed"
fi

# Configure WP Mail SMTP for MailHog
echo "Configuring SMTP for MailHog..."
wp option update wp_mail_smtp '{"mail":{"from_email":"shop@wpshop.local","from_name":"ASCII Art Shop","mailer":"smtp","return_path":true},"smtp":{"host":"mailhog","port":"1025","encryption":"none","auth":false,"autotls":false}}' --format=json --allow-root

# Configure WooCommerce basic settings
echo "Configuring WooCommerce settings..."

# Set store address
wp option update woocommerce_store_address "123 ASCII Street" --allow-root
wp option update woocommerce_store_city "Digital City" --allow-root
wp option update woocommerce_default_country "US:CA" --allow-root
wp option update woocommerce_store_postcode "94000" --allow-root

# Set currency
wp option update woocommerce_currency "${WOOCOMMERCE_CURRENCY:-USD}" --allow-root
wp option update woocommerce_currency_pos "left" --allow-root

# Disable shipping (digital products)
wp option update woocommerce_ship_to_countries "" --allow-root
wp option update woocommerce_shipping_cost_requires_address "no" --allow-root

# Disable tax
wp option update woocommerce_calc_taxes "no" --allow-root

# Enable guest checkout
wp option update woocommerce_enable_guest_checkout "yes" --allow-root
wp option update woocommerce_enable_signup_and_login_from_checkout "yes" --allow-root

# Set up pages
echo "Setting up WooCommerce pages..."
wp wc tool run install_pages --user=1 --allow-root 2>/dev/null || true

# Disable cart fragments for better performance
wp option update woocommerce_cart_redirect_after_add "yes" --allow-root
wp option update woocommerce_enable_ajax_add_to_cart "yes" --allow-root

# Set products per page
wp option update woocommerce_catalog_rows "3" --allow-root
wp option update woocommerce_catalog_columns "3" --allow-root

# Configure account settings
wp option update woocommerce_enable_myaccount_registration "yes" --allow-root
wp option update woocommerce_registration_generate_username "no" --allow-root
wp option update woocommerce_registration_generate_password "no" --allow-root

echo "✓ WooCommerce configured"

echo "========================================"
echo "WooCommerce Setup Complete!"
echo "========================================"
echo "Site URL: ${WORDPRESS_SITE_URL:-http://localhost:8000}"
echo "Admin: ${WORDPRESS_ADMIN_USER:-admin}"
echo "Password: ${WORDPRESS_ADMIN_PASSWORD:-admin123}"
echo "========================================"

