# Troubleshooting Guide

Common issues and their solutions for the ASCII Art Shop.

## Installation Issues

### ❌ "docker: command not found"

**Problem**: Docker is not installed or not in PATH

**Solution**:
1. Install Docker Desktop from https://www.docker.com/products/docker-desktop
2. Restart your terminal after installation
3. Verify: `docker --version`

### ❌ "Port 8000 is already in use"

**Problem**: Another service is using the required ports

**Windows Solution**:
```powershell
# Find what's using port 8000
netstat -ano | findstr :8000

# Kill the process (replace PID)
taskkill /PID <PID> /F
```

**Mac/Linux Solution**:
```bash
# Find what's using port 8000
lsof -i :8000

# Kill the process
kill -9 <PID>
```

**Alternative**: Change ports in `docker-compose.yml`:
```yaml
wordpress:
  ports:
    - "9000:80"  # Use port 9000 instead
```

### ❌ ".env file not found"

**Problem**: Environment file wasn't created

**Solution**:
```bash
# Copy the template
cp env.template .env

# Or on Windows PowerShell
Copy-Item env.template .env
```

## Container Issues

### ❌ "docker-compose: command not found"

**Problem**: Using older Docker version

**Solution**:
```bash
# Try docker compose (without hyphen) for Docker Compose V2
docker compose up -d

# Or install docker-compose plugin
```

### ❌ Containers won't start

**Problem**: Resource constraints or previous containers

**Solution**:
```bash
# Remove old containers
docker-compose down -v

# Clean Docker system
docker system prune -f

# Try again
docker-compose up -d

# Check logs for specific errors
docker-compose logs
```

### ❌ "MySQL container keeps restarting"

**Problem**: Database initialization failed or corrupted volume

**Solution**:
```bash
# Remove database volume and start fresh
docker-compose down -v
docker volume rm wpshop_db_data
docker-compose up -d

# Wait longer for MySQL to initialize (first run can take 2-3 minutes)
docker-compose logs -f db
```

## WordPress Issues

### ❌ "Error establishing database connection"

**Problem**: WordPress can't connect to MySQL

**Solution**:
```bash
# Check if MySQL is ready
docker-compose exec db mysql -uwpuser -pwppassword123 -e "SHOW DATABASES;"

# Restart WordPress container
docker-compose restart wordpress

# Check WordPress logs
docker-compose logs wordpress
```

### ❌ "WordPress files not appearing"

**Problem**: Volume mount issue or slow download

**Solution**:
```bash
# Check if files exist
docker-compose exec wordpress ls -la /var/www/html/

# If empty, wait longer or restart
docker-compose restart wordpress

# Check WordPress logs
docker-compose logs -f wordpress
```

### ❌ "White screen / 500 error"

**Problem**: PHP error or plugin conflict

**Solution**:
```bash
# Enable debug mode
docker-compose exec wpcli wp config set WP_DEBUG true --raw --allow-root

# Check error log
docker-compose exec wordpress cat /var/www/html/wp-content/debug.log

# Disable all plugins
docker-compose exec wpcli wp plugin deactivate --all --allow-root

# Re-enable one by one to find culprit
```

## WooCommerce Issues

### ❌ "WooCommerce won't install"

**Problem**: Network issue or WP-CLI timeout

**Solution**:
```bash
# Try manual installation
docker-compose exec wpcli wp plugin install woocommerce --activate --allow-root

# Check if already installed
docker-compose exec wpcli wp plugin list --allow-root

# Reinstall if corrupted
docker-compose exec wpcli wp plugin install woocommerce --force --activate --allow-root
```

### ❌ "Products not showing in shop"

**Problem**: Permalinks not flushed or WooCommerce pages not created

**Solution**:
```bash
# Flush permalinks
docker-compose exec wpcli wp rewrite flush --allow-root

# Recreate WooCommerce pages
docker-compose exec wpcli wp wc tool run install_pages --user=1 --allow-root

# Check if products exist
docker-compose exec wpcli wp post list --post_type=product --allow-root
```

### ❌ "Can't download ASCII art files"

**Problem**: File permissions or incorrect file paths

**Solution**:
```bash
# Check file permissions
docker-compose exec wordpress ls -la /var/www/assets/ascii-art/

# Fix permissions
docker-compose exec wordpress chown -R www-data:www-data /var/www/assets/

# Verify downloads in product meta
docker-compose exec wpcli wp post meta list <PRODUCT_ID> --allow-root
```

## Initialization Issues

### ❌ "init-shop.sh fails"

**Problem**: Script errors or dependencies not ready

**Solution**:
```bash
# Run with bash explicitly
docker-compose exec wpcli bash /var/www/scripts/init-shop.sh

# Or step by step:
docker-compose exec wpcli wp core install --url=http://localhost:8000 --title="ASCII Art Shop" --admin_user=admin --admin_password=admin123 --admin_email=admin@wpshop.local --allow-root

docker-compose exec wpcli wp plugin install woocommerce --activate --allow-root

docker-compose exec wpcli wp eval-file /var/www/scripts/populate-products.php --allow-root
```

### ❌ "No products created"

**Problem**: populate-products.php failed silently

**Solution**:
```bash
# Run with verbose output
docker-compose exec wpcli wp eval-file /var/www/scripts/populate-products.php --allow-root

# Check for PHP errors
docker-compose logs wpcli

# Verify asset files exist
docker-compose exec wpcli ls -la /var/www/assets/ascii-art/

# Try creating one product manually
docker-compose exec wpcli wp wc product create --name="Test Product" --type=simple --regular_price=9.99 --user=1 --allow-root
```

## Email Issues

### ❌ "MailHog not receiving emails"

**Problem**: SMTP configuration or MailHog not running

**Solution**:
```bash
# Check MailHog is running
docker-compose ps mailhog

# Access MailHog UI
# Open: http://localhost:8025

# Test email sending
docker-compose exec wpcli wp user create testmail test@example.com --role=subscriber --send-email --allow-root

# Check WP Mail SMTP settings
docker-compose exec wpcli wp option get wp_mail_smtp --allow-root
```

### ❌ "Emails going to spam"

**Note**: MailHog is for local testing only. In MailHog, there is no spam folder - all emails appear in the inbox.

## Performance Issues

### ❌ "Site is very slow"

**Problem**: Resource constraints or inefficient queries

**Solution**:
```bash
# Check Docker resource usage
docker stats

# Increase Docker Desktop memory (Settings → Resources)
# Recommended: 4GB RAM

# Enable object caching
docker-compose exec wpcli wp plugin install redis-cache --activate --allow-root

# Optimize database
docker-compose exec wpcli wp db optimize --allow-root
```

### ❌ "Container using too much CPU"

**Problem**: Busy process or misconfiguration

**Solution**:
```bash
# Check which process
docker stats

# View WordPress processes
docker-compose exec wordpress top

# Restart containers
docker-compose restart
```

## Permission Issues

### ❌ "Permission denied" errors

**Problem**: File ownership or Docker permissions

**Windows Solution**:
```powershell
# Ensure Docker Desktop has access to C: drive
# Docker Desktop → Settings → Resources → File Sharing
```

**Mac/Linux Solution**:
```bash
# Fix WordPress file permissions
docker-compose exec wordpress chown -R www-data:www-data /var/www/html

# Fix uploads directory
docker-compose exec wordpress chmod -R 755 /var/www/html/wp-content/uploads
```

## WP-CLI Issues

### ❌ "wp: command not found" in wpcli container

**Problem**: WP-CLI not properly installed or wrong image

**Solution**:
```bash
# Verify wpcli container is running
docker-compose ps wpcli

# Pull latest WP-CLI image
docker-compose pull wpcli

# Recreate container
docker-compose up -d --force-recreate wpcli
```

### ❌ "WP-CLI commands hang"

**Problem**: Database not responding or network issue

**Solution**:
```bash
# Check database connectivity from WP-CLI
docker-compose exec wpcli wp db check --allow-root

# Restart wpcli container
docker-compose restart wpcli

# Use timeout for commands
docker-compose exec wpcli timeout 30 wp <command> --allow-root
```

## Network Issues

### ❌ "Cannot access localhost:8000"

**Problem**: Container not exposing ports correctly

**Solution**:
```bash
# Check port mapping
docker-compose ps

# Should show: 0.0.0.0:8000->80/tcp

# Try 127.0.0.1:8000 instead of localhost:8000

# On Windows, try: host.docker.internal:8000
```

### ❌ "DNS resolution failed"

**Problem**: Docker network issues

**Solution**:
```bash
# Restart Docker Desktop

# Recreate network
docker-compose down
docker network prune -f
docker-compose up -d
```

## Data Issues

### ❌ "Lost all data after restart"

**Problem**: Volumes were removed

**Solution**:
```bash
# Check volumes exist
docker volume ls | grep wpshop

# Restore from backup if available
bash scripts/restore.sh backups/wpshop_backup_*.sql.gz

# Prevention: Don't use "docker-compose down -v"
# Use "docker-compose stop" instead
```

### ❌ "Can't remove volumes"

**Problem**: Containers still using them

**Solution**:
```bash
# Stop all containers first
docker-compose down

# Then remove volumes
docker volume rm wpshop_db_data wpshop_wordpress_data

# Or force remove
docker volume rm wpshop_db_data --force
```

## Platform-Specific Issues

### Windows Issues

**WSL2 Backend Slow**:
```bash
# Move project to WSL2 filesystem
# Instead of /mnt/c/Projects/WPShop
# Use: ~/Projects/WPShop
```

**Line Ending Issues**:
```bash
# Convert scripts to Unix format
dos2unix scripts/*.sh

# Or in Git Bash
sed -i 's/\r$//' scripts/*.sh
```

### Mac M1/M2 Issues

**Platform Warning**:
```yaml
# Add to docker-compose.yml for MySQL
platform: linux/amd64
```

**Slow Performance**:
```bash
# Enable VirtioFS in Docker Desktop
# Settings → Experimental Features → VirtioFS
```

### Linux Issues

**Docker Permission Denied**:
```bash
# Add user to docker group
sudo usermod -aG docker $USER

# Logout and login again
```

## Still Having Issues?

1. **Check logs**:
   ```bash
   docker-compose logs -f
   ```

2. **Clean slate**:
   ```bash
   docker-compose down -v
   docker system prune -af
   docker volume prune -f
   docker-compose up -d
   ```

3. **Verify system requirements**:
   - Docker Desktop 20.10+
   - 4GB RAM available
   - 10GB disk space

4. **Check project files**:
   ```bash
   # Ensure all files exist
   ls -la
   ls -la scripts/
   ls -la assets/ascii-art/
   ```

5. **Review documentation**:
   - README.md
   - QUICKSTART.md
   - Docker Compose docs

---

**Still stuck? Create an issue with:**
- Error message
- Output of `docker-compose ps`
- Output of `docker-compose logs`
- Your OS and Docker version

