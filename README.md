# This repo was almost exclusively AI generated, with some manual adjustments. I made it to both train working with AI coding agent and learn about WordPress and WooCommerce


# ASCII Art Shop - WordPress + WooCommerce

A fully containerized WordPress + WooCommerce shop featuring downloadable ASCII art products. Perfect for local development, testing, or learning WooCommerce.

## 🎨 Features

- **Complete Docker Stack**: WordPress, MySQL, phpMyAdmin, MailHog
- **Pre-populated Shop**: 16 ASCII art products across 5 categories
- **Zero Configuration**: One command to get started
- **Email Testing**: All emails captured by MailHog
- **Sample Data**: Products, customers, and orders ready to explore
- **Downloadable Products**: Each ASCII art available as .txt file

## 📋 Prerequisites

- Docker Desktop (Windows, Mac, or Linux)
- Docker Compose v2.0+
- 2GB free RAM
- Ports available: 8000, 8025, 8080, 1025

## 🚀 Quick Start

### 1. Setup Environment

First, create your `.env` file from the template:

```bash
# Windows PowerShell
Copy-Item env.template .env

# Linux/Mac
cp env.template .env
```

### 2. Start the Stack

```bash
docker-compose up -d
```

This will:
- Start MySQL database
- Start WordPress
- Start phpMyAdmin
- Start MailHog email server
- Download all necessary Docker images (first time only)

### 3. Initialize the Shop

Once containers are running, initialize WordPress and populate products:

```bash
# Windows PowerShell
docker-compose exec wpcli sh /var/www/scripts/init-shop.sh

# Linux/Mac
docker-compose exec wpcli /var/www/scripts/init-shop.sh
```

The initialization script will:
- Install WordPress
- Install and configure WooCommerce
- Install Storefront theme
- Create product categories
- Create 16 ASCII art products
- Create sample customer accounts
- Generate sample orders

**Expected time**: 3-5 minutes

### 4. Access Your Shop

Once initialization completes:

| Service | URL | Credentials |
|---------|-----|-------------|
| **Shop Frontend** | http://localhost:8000 | N/A |
| **WP Admin** | http://localhost:8000/wp-admin | admin / admin123 |
| **phpMyAdmin** | http://localhost:8080 | root / rootpassword123 |
| **MailHog** | http://localhost:8025 | N/A |

## 📦 What's Included

### ASCII Art Products

The shop includes 16 unique ASCII art designs:

**Animals** (4 products)
- Adorable Cat ($3.99)
- Loyal Dog ($3.99)
- Wise Owl ($4.99)
- Epic Dragon ($6.99)

**Nature** (3 products)
- Majestic Tree ($4.99)
- Mountain Peak ($5.99)
- Ocean Wave ($4.99)

**Tech** (3 products)
- Space Rocket ($5.99)
- Retro Computer ($4.99)
- Friendly Robot ($5.99)

**Abstract** (2 products)
- Sacred Mandala ($6.99)
- Geometric Pattern ($4.99)

**Symbols** (4 products)
- Love Heart ($3.99)
- Shining Star ($4.99)
- Coffee Cup ($3.99)
- Legendary Sword ($5.99)

### Sample Customers

Three test customer accounts are created:

| Username | Password | Email |
|----------|----------|-------|
| john_doe | password123 | john@example.com |
| jane_smith | password123 | jane@example.com |
| ascii_fan | password123 | fan@example.com |

## 🛠️ Development Workflow

### Viewing Logs

```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f wordpress
docker-compose logs -f db
```

### Accessing WP-CLI

```bash
# Run any WP-CLI command
docker-compose exec wpcli wp --info --allow-root

# List all products
docker-compose exec wpcli wp post list --post_type=product --allow-root

# Create a new admin user
docker-compose exec wpcli wp user create johndoe john@example.com --role=administrator --allow-root
```

### Accessing MySQL

```bash
# Via command line
docker-compose exec db mysql -u wpuser -pwppassword123 wordpress

# Or use phpMyAdmin at http://localhost:8080
```

### Testing Emails

All WordPress emails are caught by MailHog. Visit http://localhost:8025 to see:
- New account emails
- Order confirmations
- Password resets
- Admin notifications

### Stopping the Stack

```bash
# Stop containers (data persists)
docker-compose stop

# Stop and remove containers (data persists in volumes)
docker-compose down

# Nuclear option: Remove everything including data
docker-compose down -v
```

## 🔄 Resetting the Shop

To start fresh:

```bash
# Remove all containers and data
docker-compose down -v

# Start again
docker-compose up -d

# Re-initialize
docker-compose exec wpcli sh /var/www/scripts/init-shop.sh
```

## 📁 Project Structure

```
WPShop/
├── docker-compose.yml          # Docker services configuration
├── env.template                # Environment variables template
├── .env                        # Your local environment (create from template)
├── .gitignore                  # Git ignore rules
├── README.md                   # This file
│
├── assets/
│   └── ascii-art/              # 16 ASCII art .txt files
│       ├── cat.txt
│       ├── dragon.txt
│       ├── rocket.txt
│       └── ...
│
├── scripts/
│   ├── init-shop.sh            # Master initialization script
│   ├── setup-woocommerce.sh    # WooCommerce configuration
│   └── populate-products.php   # Product creation script
│
└── wp-ascii.plan.md            # Development plan (for reference)
```

## 🎯 Use Cases

- **Learning WooCommerce**: Explore a fully populated shop
- **Plugin Development**: Test WooCommerce extensions
- **Theme Development**: Build custom WooCommerce themes
- **API Testing**: Test WooCommerce REST API
- **Training**: Teach WordPress/WooCommerce development
- **Prototyping**: Quick shop prototype for client demos

## 🐛 Troubleshooting

### Containers won't start

```bash
# Check if ports are in use
netstat -an | findstr "8000 8080 8025"  # Windows
lsof -i :8000,8080,8025                  # Mac/Linux

# Check Docker status
docker-compose ps
```

### WordPress shows database error

```bash
# Wait longer for MySQL to initialize (first run takes time)
docker-compose logs db

# Verify database is ready
docker-compose exec db mysql -uroot -prootpassword123 -e "SHOW DATABASES;"
```

### Initialization script fails

```bash
# Check if WordPress files are present
docker-compose exec wordpress ls -la /var/www/html/

# Check WP-CLI access
docker-compose exec wpcli wp --info --allow-root

# Re-run initialization
docker-compose exec wpcli sh /var/www/scripts/init-shop.sh
```

### Products not showing

```bash
# Verify products were created
docker-compose exec wpcli wp post list --post_type=product --allow-root

# Check permalinks
docker-compose exec wpcli wp rewrite flush --allow-root
```

### Permission errors

```bash
# Fix WordPress file permissions
docker-compose exec wordpress chown -R www-data:www-data /var/www/html
```

## 🔧 Customization

### Adding More Products

1. Create a new ASCII art file in `assets/ascii-art/`
2. Add product data to `scripts/populate-products.php`
3. Run: `docker-compose exec wpcli wp eval-file /var/www/scripts/populate-products.php --allow-root`

### Changing Admin Credentials

Edit `.env` file before first initialization:

```env
WORDPRESS_ADMIN_USER=myadmin
WORDPRESS_ADMIN_PASSWORD=securepassword
WORDPRESS_ADMIN_EMAIL=admin@example.com
```

### Using Different Ports

Edit `docker-compose.yml`:

```yaml
wordpress:
  ports:
    - "9000:80"  # Access via localhost:9000
```

### Installing Additional Plugins

```bash
docker-compose exec wpcli wp plugin install plugin-name --activate --allow-root
```

## 📊 Performance

- **Cold Start**: ~2 minutes (first time, downloads images)
- **Warm Start**: ~15 seconds
- **Initialization**: ~3-5 minutes
- **Memory Usage**: ~800MB
- **Disk Usage**: ~2GB (including Docker images)

## 🔐 Security Notes

**This setup is for LOCAL DEVELOPMENT ONLY**

- Weak default passwords
- Debug mode enabled
- No SSL/HTTPS
- Root database access exposed
- No security hardening

**Never use this configuration in production!**

## 📚 Resources

- [WordPress Documentation](https://wordpress.org/support/)
- [WooCommerce Docs](https://woocommerce.com/documentation/)
- [WP-CLI Handbook](https://make.wordpress.org/cli/handbook/)
- [Docker Compose Docs](https://docs.docker.com/compose/)

## 🤝 Contributing

Feel free to:
- Add more ASCII art designs
- Improve the setup scripts
- Enhance documentation
- Report issues
- Submit pull requests

## 📄 License

This project is provided as-is for educational and development purposes.

## 🎉 Credits

- WordPress Core Team
- WooCommerce/Automattic
- Storefront Theme
- ASCII Art Community
- Docker Community

---

**Happy ASCII Shopping! 🛒**

For questions or issues, check the troubleshooting section or review the logs.

