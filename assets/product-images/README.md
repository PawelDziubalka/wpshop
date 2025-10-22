# Product Images

This directory should contain product images for the ASCII art. Since we're working with text-based art, there are several approaches:

## Option 1: Use Placeholder Images (Simplest)

The WooCommerce default placeholder will be used automatically if no images are uploaded.

## Option 2: Generate Screenshots (Recommended)

Use the provided HTML preview generator to create screenshots:

1. Open `generate-preview.html` in a browser
2. It will display each ASCII art on a terminal-style background
3. Take screenshots (800x600px recommended)
4. Save as: `cat.png`, `dragon.png`, etc.

## Option 3: Use WP-CLI to Set Placeholders

```bash
# Generate placeholder images using ImageMagick in WordPress container
docker-compose exec wordpress bash -c "
apt-get update && apt-get install -y imagemagick
cd /var/www/html/wp-content/uploads
mkdir -p ascii-art-images

# Generate simple colored placeholders
for color in red blue green yellow purple orange; do
    convert -size 800x600 xc:\$color placeholder-\$color.png
done
"
```

## Option 4: Manual Upload via WP Admin

1. Login to http://localhost:8000/wp-admin
2. Go to Products → All Products
3. Edit each product
4. Click "Set product image"
5. Upload your custom ASCII art screenshots

## Tips for Best Results

- Use a dark terminal-style background (black or dark blue)
- Use monospaced fonts (Courier New, Consolas, Monaco)
- Recommended size: 800x600px or 1200x900px
- Save as PNG for best quality
- Keep file sizes under 200KB

## Current Status

Product images are optional. The shop works perfectly without them, using WooCommerce's default placeholder images.

