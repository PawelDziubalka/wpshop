# 🚀 START HERE - ASCII Art Shop

Welcome to your WordPress + WooCommerce ASCII Art Shop!

## ⚡ Quick Start (Choose One)

### Option A: Automated Setup (Easiest)

**Windows PowerShell:**
```powershell
Copy-Item env.template .env
.\start.ps1
```

**Mac/Linux:**
```bash
cp env.template .env
chmod +x start.sh
./start.sh
```

### Option B: Manual Setup

```bash
# 1. Create environment file
cp env.template .env   # Windows: Copy-Item env.template .env

# 2. Start services
docker-compose up -d

# 3. Wait 30 seconds, then initialize
docker-compose exec wpcli sh /var/www/scripts/init-shop.sh
```

## ⏱️ Timing

- First time: ~5 minutes (downloads Docker images)
- After first time: ~1 minute

## 🌐 Access After Setup

| What | Where | Login |
|------|-------|-------|
| **Shop** | http://localhost:8000 | Browse as customer |
| **Admin** | http://localhost:8000/wp-admin | admin / admin123 |
| **Database** | http://localhost:8080 | root / rootpassword123 |
| **Emails** | http://localhost:8025 | View all test emails |

## 📦 What You Get

- ✅ 16 ASCII art products ready to buy
- ✅ 5 product categories (Animals, Nature, Tech, Abstract, Symbols)
- ✅ 3 test customer accounts (john_doe, jane_smith, ascii_fan / password123)
- ✅ Fully configured WooCommerce shop
- ✅ Storefront theme activated
- ✅ Email testing with MailHog

## 🛠️ Useful Commands

```bash
# Check status
docker-compose ps

# View logs
docker-compose logs -f wordpress

# Stop (keeps data)
docker-compose stop

# Start again
docker-compose start

# Reset everything
docker-compose down -v
```

## 📚 Documentation

- **QUICKSTART.md** - 3-minute setup guide
- **README.md** - Complete documentation
- **USAGE_EXAMPLES.md** - 22 practical examples
- **TROUBLESHOOTING.md** - Fix common issues
- **CONTRIBUTING.md** - Add more ASCII art

## 🆘 Having Problems?

1. Make sure Docker Desktop is running
2. Check ports 8000, 8080, 8025 are free
3. See **TROUBLESHOOTING.md** for solutions
4. Try `docker-compose down -v` and start fresh

## 🎯 What to Try First

1. Browse the shop: http://localhost:8000/shop
2. Add products to cart
3. Complete a test checkout
4. Check MailHog for order email: http://localhost:8025
5. Login to admin and explore: http://localhost:8000/wp-admin

## 🎨 Next Steps

- Browse all 16 ASCII art products
- Test the checkout process
- Create your own products
- Customize the theme
- Develop plugins
- Explore WooCommerce settings
- Test the REST API

---

**Ready? Create your .env file and run the start script! 🚀**

Questions? Check README.md for detailed documentation.

