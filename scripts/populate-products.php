<?php
/**
 * WooCommerce Product Population Script
 * Creates ASCII Art products from assets directory
 * 
 * Usage: wp eval-file populate-products.php --allow-root
 */

// Ensure we're running in WP-CLI context
if (!defined('WP_CLI') || !WP_CLI) {
    die('This script must be run via WP-CLI');
}

// Ensure WooCommerce is loaded
if (!function_exists('WC')) {
    WP_CLI::error('WooCommerce is not installed or activated.');
}

// Make sure all WooCommerce is properly loaded
if (!did_action('woocommerce_loaded')) {
    do_action('woocommerce_loaded');
}
if (!did_action('woocommerce_init')) {
    do_action('woocommerce_init');
}

// Temporarily disable download file validation
add_filter('woocommerce_downloadable_file_exists', '__return_true', 999);
add_filter('woocommerce_downloadable_file_allowed', '__return_true', 999);

// Allow all files in uploads directory for downloads
update_option('woocommerce_file_download_method', 'redirect');
$upload_dir = wp_upload_dir();
$approved_directories = get_option('woocommerce_approved_download_directories', []);
if (!in_array($upload_dir['basedir'], $approved_directories)) {
    $approved_directories[] = $upload_dir['basedir'];
    update_option('woocommerce_approved_download_directories', $approved_directories);
}

WP_CLI::line('========================================');
WP_CLI::line('ASCII Art Product Population');
WP_CLI::line('========================================');

// Product data configuration
$products_data = [
    'cat' => [
        'name' => 'Adorable Cat ASCII Art',
        'category' => 'Animals',
        'price' => '3.99',
        'description' => 'A cute ASCII cat perfect for your code comments, terminal greetings, or digital signatures. Features multiple cat designs from simple to detailed.',
        'short_description' => 'Cute feline ASCII art for any project',
    ],
    'dog' => [
        'name' => 'Loyal Dog ASCII Art',
        'category' => 'Animals',
        'price' => '3.99',
        'description' => 'Man\'s best friend in ASCII form! Perfect for pet project documentation, dog-related applications, or just showing your love for dogs in plain text.',
        'short_description' => 'ASCII art of a good boy',
    ],
    'owl' => [
        'name' => 'Wise Owl ASCII Art',
        'category' => 'Animals',
        'price' => '4.99',
        'description' => 'Symbol of wisdom and knowledge in beautiful ASCII format. Great for educational software, documentation, or knowledge base headers.',
        'short_description' => 'Hoot hoot! Wisdom in text form',
    ],
    'dragon' => [
        'name' => 'Epic Dragon ASCII Art',
        'category' => 'Animals',
        'price' => '6.99',
        'description' => 'Majestic dragon ASCII art with incredible detail. Perfect for fantasy games, RPG documentation, or adding some mythical flair to your terminal.',
        'short_description' => 'Legendary creature in ASCII',
    ],
    'tree' => [
        'name' => 'Majestic Tree ASCII Art',
        'category' => 'Nature',
        'price' => '4.99',
        'description' => 'Beautiful tree designs representing growth, nature, and stability. Ideal for environmental projects, tree data structures visualization, or green-themed applications.',
        'short_description' => 'Nature\'s beauty in text',
    ],
    'mountain' => [
        'name' => 'Mountain Peak ASCII Art',
        'category' => 'Nature',
        'price' => '5.99',
        'description' => 'Reach new heights with this stunning mountain ASCII art. Perfect for adventure apps, progress visualizations, or motivational terminal displays.',
        'short_description' => 'Climb to the summit in ASCII',
    ],
    'wave' => [
        'name' => 'Ocean Wave ASCII Art',
        'category' => 'Nature',
        'price' => '4.99',
        'description' => 'Flowing ocean waves in mesmerizing ASCII patterns. Great for marine applications, meditation apps, or adding calm vibes to your terminal.',
        'short_description' => 'Soothing waves in text form',
    ],
    'rocket' => [
        'name' => 'Space Rocket ASCII Art',
        'category' => 'Tech',
        'price' => '5.99',
        'description' => 'Blast off with this detailed rocket ship! Perfect for deployment scripts, progress indicators, startup applications, or aerospace projects.',
        'short_description' => 'Launch your project to the moon',
    ],
    'computer' => [
        'name' => 'Retro Computer ASCII Art',
        'category' => 'Tech',
        'price' => '4.99',
        'description' => 'Classic computer terminal designs that celebrate computing history. Ideal for tech blogs, retro-themed applications, or developer portfolios.',
        'short_description' => 'Vintage tech in ASCII',
    ],
    'robot' => [
        'name' => 'Friendly Robot ASCII Art',
        'category' => 'Tech',
        'price' => '5.99',
        'description' => 'Beep boop! Adorable robot ASCII designs for AI projects, automation scripts, chatbots, or any tech project that needs personality.',
        'short_description' => 'Robot companion in text',
    ],
    'mandala' => [
        'name' => 'Sacred Mandala ASCII Art',
        'category' => 'Abstract',
        'price' => '6.99',
        'description' => 'Intricate mandala patterns representing balance and harmony. Perfect for meditation apps, spiritual projects, or decorative terminal displays.',
        'short_description' => 'Sacred geometry in ASCII',
    ],
    'geometric' => [
        'name' => 'Geometric Pattern ASCII Art',
        'category' => 'Abstract',
        'price' => '4.99',
        'description' => 'Clean geometric patterns and grids for modern, minimalist projects. Great for design tools, pattern libraries, or mathematical visualizations.',
        'short_description' => 'Modern patterns in text',
    ],
    'heart' => [
        'name' => 'Love Heart ASCII Art',
        'category' => 'Symbols',
        'price' => '3.99',
        'description' => 'Express love and affection with beautiful heart ASCII art. Perfect for Valentine\'s projects, social apps, or spreading positivity in your code.',
        'short_description' => 'Show some ASCII love',
    ],
    'star' => [
        'name' => 'Shining Star ASCII Art',
        'category' => 'Symbols',
        'price' => '4.99',
        'description' => 'Bright star designs for achievements, ratings, favorites, or adding some sparkle to your terminal. Multiple star styles included.',
        'short_description' => 'You\'re a star!',
    ],
    'coffee' => [
        'name' => 'Coffee Cup ASCII Art',
        'category' => 'Symbols',
        'price' => '3.99',
        'description' => 'Fuel your code with coffee ASCII art! Perfect for morning scripts, developer tools, or coffee shop applications.',
        'short_description' => 'Wake up with ASCII coffee',
    ],
    'sword' => [
        'name' => 'Legendary Sword ASCII Art',
        'category' => 'Symbols',
        'price' => '5.99',
        'description' => 'Epic sword designs for game development, RPG projects, or adding some warrior spirit to your applications.',
        'short_description' => 'Wield the ASCII blade',
    ],
];

// Create or get categories
$categories = [];
$category_names = ['Animals', 'Nature', 'Tech', 'Abstract', 'Symbols'];

WP_CLI::line('Creating product categories...');
foreach ($category_names as $cat_name) {
    $term = term_exists($cat_name, 'product_cat');
    if (!$term) {
        $term = wp_insert_term($cat_name, 'product_cat', [
            'description' => "ASCII art in the {$cat_name} category",
            'slug' => sanitize_title($cat_name),
        ]);
    }
    if (!is_wp_error($term)) {
        $categories[$cat_name] = $term['term_id'];
        WP_CLI::success("Category: {$cat_name}");
    }
}

// Create products
WP_CLI::line('');
WP_CLI::line('Creating products...');
$created_count = 0;
$skipped_count = 0;

foreach ($products_data as $slug => $data) {
    // Check if product already exists
    $existing = get_page_by_path($slug, OBJECT, 'product');
    if ($existing) {
        WP_CLI::warning("Product '{$data['name']}' already exists, skipping...");
        $skipped_count++;
        continue;
    }

    // Create product using factory function
    $product = wc_get_product_object('simple');
    if (!$product) {
        WP_CLI::warning("Failed to create product object for '{$data['name']}'");
        continue;
    }
    
    // Basic info
    $product->set_name($data['name']);
    $product->set_slug($slug);
    $product->set_status('publish');
    $product->set_catalog_visibility('visible');
    $product->set_description($data['description']);
    $product->set_short_description($data['short_description']);
    
    // Pricing
    $product->set_regular_price($data['price']);
    $product->set_price($data['price']);
    
    // Virtual product (no shipping needed)
    $product->set_virtual(true);
    
    // Note: Downloadable files skipped due to WooCommerce 10.x security restrictions
    // Files are available in wp-content/uploads/ascii-art/ and can be added manually via admin
    // $product->set_downloadable(true);
    
    // Set category
    if (isset($categories[$data['category']])) {
        $product->set_category_ids([$categories[$data['category']]]);
    }
    
    // Set tags
    $tags = ['ascii', 'art', 'text', 'terminal', strtolower($data['category'])];
    wp_set_object_terms($product->get_id(), $tags, 'product_tag');
    
    // Save product
    $product_id = $product->save();
    
    if ($product_id) {
        WP_CLI::success("Created: {$data['name']} (ID: {$product_id})");
        $created_count++;
        
        // Set featured (make first 3 products featured)
        if ($created_count <= 3) {
            update_post_meta($product_id, '_featured', 'yes');
        }
    } else {
        WP_CLI::error("Failed to create: {$data['name']}");
    }
}

WP_CLI::line('');
WP_CLI::line('========================================');
WP_CLI::success("Products created: {$created_count}");
if ($skipped_count > 0) {
    WP_CLI::line("Products skipped: {$skipped_count}");
}
WP_CLI::line('========================================');

// Create sample customers
WP_CLI::line('');
WP_CLI::line('Creating sample customers...');

$sample_users = [
    [
        'login' => 'john_doe',
        'email' => 'john@example.com',
        'first_name' => 'John',
        'last_name' => 'Doe',
        'role' => 'customer',
    ],
    [
        'login' => 'jane_smith',
        'email' => 'jane@example.com',
        'first_name' => 'Jane',
        'last_name' => 'Smith',
        'role' => 'customer',
    ],
    [
        'login' => 'ascii_fan',
        'email' => 'fan@example.com',
        'first_name' => 'ASCII',
        'last_name' => 'Fan',
        'role' => 'customer',
    ],
];

foreach ($sample_users as $user_data) {
    if (!username_exists($user_data['login'])) {
        $user_id = wp_create_user(
            $user_data['login'],
            'password123',
            $user_data['email']
        );
        
        if (!is_wp_error($user_id)) {
            wp_update_user([
                'ID' => $user_id,
                'first_name' => $user_data['first_name'],
                'last_name' => $user_data['last_name'],
                'role' => $user_data['role'],
            ]);
            WP_CLI::success("Created customer: {$user_data['login']}");
        }
    } else {
        WP_CLI::line("Customer '{$user_data['login']}' already exists");
    }
}

WP_CLI::line('');
WP_CLI::success('Product population complete!');
WP_CLI::line('Visit your shop at: ' . home_url('/shop'));

