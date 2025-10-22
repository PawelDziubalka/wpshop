# ⚡ Quick Start Guide

Get your ASCII Art Shop running in 3 simple steps!

## Prerequisites

- ✅ Docker Desktop installed and running
- ✅ Ports 8000, 8080, 8025, 1025 available

## Steps

### 1️⃣ Create Environment File

**Windows PowerShell:**
```powershell
Copy-Item env.template .env
```

**Mac/Linux:**
```bash
cp env.template .env
```

### 2️⃣ Start Everything

**Automated (Recommended):**

Windows:
```powershell
.\start.ps1
```

Mac/Linux:
```bash
chmod +x start.sh
./start.sh
```

**Manual:**

```bash
# Start containers
docker-compose up -d

# Wait 30 seconds for MySQL to initialize
# Then run initialization

docker-compose exec wpcli sh /var/www/scripts/init-shop.sh
```

### 3️⃣ Access Your Shop

🛍️ **Shop**: http://localhost:8000

🔧 **Admin**: http://localhost:8000/wp-admin
- Username: `admin`
- Password: `admin123`

📊 **phpMyAdmin**: http://localhost:8080
- Username: `root`
- Password: `rootpassword123`

📧 **MailHog**: http://localhost:8025

## What You Get

- ✅ 16 ASCII art products
- ✅ 5 product categories
- ✅ 3 sample customers
- ✅ Sample orders
- ✅ Email testing with MailHog
- ✅ Storefront theme activated

## Check Status

```bash
# Check everything is running
docker-compose ps

# View logs
docker-compose logs -f wordpress
```

## Need Help?

See the full [README.md](README.md) for:
- Detailed documentation
- Troubleshooting
- Development workflows
- Customization options

## Stop/Reset

**Stop (keep data):**
```bash
docker-compose stop
```

**Remove everything:**
```bash
docker-compose down -v
```

---

**Enjoy your ASCII Art Shop! 🎨**

