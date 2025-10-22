# WordPress ASCII Art Shop - Docker Development Environment

## Architecture Overview

A containerized local development environment featuring:

- **WordPress 6.x** with WooCommerce plugin
- **MySQL 8.0** database with persistent storage
- **phpMyAdmin** for database management
- **MailHog** for email testing
- **Nginx** reverse proxy (optional, or use WordPress built-in)
- Pre-populated ASCII art products with images and metadata

## Implementation Structure

### 1. Docker Infrastructure

**File: `docker-compose.yml`**

- WordPress service (official image, PHP 8.1+)
- MySQL 8.0 service with named volume
- phpMyAdmin service (linked to MySQL)
- MailHog service (ports 1025 for SMTP, 8025 for web UI)
- Network configuration for inter-service communication
- Volume mounts for WordPress content persistence

**File: `.env`**

- Database credentials (MYSQL_ROOT_PASSWORD, MYSQL_DATABASE, MYSQL_USER, MYSQL_PASSWORD)
- WordPress admin credentials (WORDPRESS_ADMIN_USER, WORDPRESS_ADMIN_PASSWORD, WORDPRESS_ADMIN_EMAIL)
- Site URL and configuration
- Environment-specific settings

### 2. WordPress Configuration

**File: `wordpress/wp-config-custom.php`** (optional overrides)

- WP_DEBUG enabled for local development
- SMTP configuration pointing to MailHog
- Memory limits and upload size configurations
- WooCommerce-specific constants

**File: `wordpress/.htaccess`** (if needed)

- Pretty permalinks configuration
- Security headers

### 3. ASCII Art Product Assets

**Directory: `assets/ascii-art/`**

- Collection of 10-15 ASCII art designs in `.txt` files
- Categories: Animals, Nature, Tech, Abstract, Emoji-style
- Each art piece: 20-80 lines, suitable for terminal display

**Directory: `assets/product-images/`**

- PNG screenshots of each ASCII art (800x600px)
- Terminal-style background (black/dark theme)
- Syntax-highlighted or monospaced font rendering

### 4. Data Population Scripts

**File: `scripts/setup-woocommerce.sh`**

- Wait for WordPress to be ready
- Install and activate WooCommerce via WP-CLI
- Install and activate Storefront theme
- Configure WooCommerce settings (currency, tax, shipping disabled)
- Set product type to "downloadable" by default

**File: `scripts/populate-products.php`**

- WP-CLI PHP script or REST API calls
- Parse ASCII art files from assets directory
- Create WooCommerce products programmatically:
  - Title: ASCII art name
  - Description: Brief description and dimensions
  - Price: $2.99 - $9.99 range
  - Categories: assign based on art type
  - Downloadable file: attach .txt file
  - Product image: attach PNG screenshot
- Create 12-20 products total

**File: `scripts/init-shop.sh`**

- Master initialization script
- Orchestrates WordPress setup, plugin installation, and data population
- Creates sample customer accounts (2-3 users)
- Generates sample orders with "completed" status
- Sets up shop pages (Shop, Cart, Checkout, My Account)

### 5. Documentation

**File: `README.md`**

- Quick start guide (docker-compose up -d)
- Access URLs:
  - WordPress: http://localhost:8000
  - phpMyAdmin: http://localhost:8080
  - MailHog: http://localhost:8025
- Default credentials table
- Development workflow instructions
- How to add more products
- Troubleshooting common issues

**File: `.gitignore`**

- WordPress core files
- wp-content/uploads (except sample images)
- Database volumes
- .env file (with .env.example provided)
- node_modules if any build tools added

**File: `.env.example`**

- Template for environment variables
- Safe defaults for local development
- Comments explaining each variable

### 6. Sample ASCII Art Collection

Create original designs or curated classics:

1. **Animals**: Cat, Dog, Owl, Dragon
2. **Nature**: Tree, Mountain, Ocean Wave
3. **Tech**: Computer, Rocket, Robot
4. **Abstract**: Geometric patterns, Mandalas
5. **Pop Culture**: Game characters (ensure no copyright issues)

Each product will include:

- High-quality ASCII art (tested for line wrapping)
- Engaging product description
- Usage suggestions (signatures, code comments, terminal art)
- Tags for searchability

## Directory Structure

```
WPShop/
├── docker-compose.yml
├── .env.example
├── .env (git-ignored)
├── .gitignore
├── README.md
├── assets/
│   ├── ascii-art/
│   │   ├── cat.txt
│   │   ├── dragon.txt
│   │   ├── rocket.txt
│   │   └── ... (10-15 files)
│   └── product-images/
│       ├── cat.png
│       ├── dragon.png
│       ├── rocket.png
│       └── ... (matching images)
├── scripts/
│   ├── init-shop.sh
│   ├── setup-woocommerce.sh
│   └── populate-products.php
└── wordpress-data/ (created by Docker, git-ignored)
```

## Workflow

1. **Initial Setup**: `docker-compose up -d` (starts all services)
2. **Auto-Configuration**: Init script runs, configures WP + WooCommerce
3. **Product Population**: Script creates all ASCII art products
4. **Access Shop**: Browse http://localhost:8000 to see live shop
5. **Database Management**: Use phpMyAdmin for direct DB access
6. **Email Testing**: Check MailHog for order confirmation emails
7. **Development**: Make changes, they persist in Docker volumes

## Key Features

- **Zero-config startup**: Single command gets everything running
- **Persistent data**: Database and uploads survive container restarts
- **Email testing**: All WordPress emails caught by MailHog
- **Pre-populated**: Shop ready to browse immediately
- **Realistic simulation**: Sample orders, customers, and product reviews
- **Easy reset**: `docker-compose down -v` for clean slate

## Technical Decisions

- **Storefront Theme**: Official WooCommerce theme, well-maintained, clean design
- **Downloadable Products**: ASCII art delivered as .txt files upon "purchase"
- **No Payment Gateway**: Test mode, orders auto-complete (can enable Stripe test mode later)
- **WP-CLI Integration**: WordPress CLI in container for automation
- **Named Volumes**: Better performance and explicit data management vs bind mounts