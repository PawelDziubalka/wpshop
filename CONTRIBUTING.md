# Contributing to ASCII Art Shop

Thank you for your interest in contributing! This project is designed to be a learning resource and development environment for WordPress + WooCommerce.

## Ways to Contribute

### 1. Add More ASCII Art

We'd love more ASCII art designs! Here's how:

1. Create a new `.txt` file in `assets/ascii-art/`
2. Add your ASCII art (keep it under 80 columns wide for terminal compatibility)
3. Update `scripts/populate-products.php` with product data:
   ```php
   'your-slug' => [
       'name' => 'Your ASCII Art Name',
       'category' => 'Animals|Nature|Tech|Abstract|Symbols',
       'price' => '4.99',
       'description' => 'Detailed description...',
       'short_description' => 'Brief description',
   ],
   ```

### 2. Improve Documentation

- Fix typos or unclear instructions
- Add more troubleshooting tips
- Create video tutorials or guides
- Translate to other languages

### 3. Enhance Scripts

- Improve error handling
- Add more automation
- Better logging and feedback
- Performance optimizations

### 4. Create Themes or Plugins

- Custom WooCommerce themes optimized for ASCII art
- Plugins for better ASCII art display
- Shopping cart enhancements
- Customer experience improvements

## Guidelines

### Code Style

**Bash Scripts:**
- Use `#!/bin/bash` shebang
- Include comments for complex logic
- Use `set -e` for error handling
- Echo clear status messages

**PHP Scripts:**
- Follow WordPress coding standards
- Use WP-CLI functions where possible
- Include error handling
- Add helpful comments

**Documentation:**
- Use clear, concise language
- Include code examples
- Test all commands before documenting
- Use emoji sparingly for visual scanning

### Testing

Before submitting:

1. Test on fresh installation:
   ```bash
   docker-compose down -v
   docker-compose up -d
   docker-compose exec wpcli sh /var/www/scripts/init-shop.sh
   ```

2. Verify all products load correctly
3. Test checkout process
4. Check email delivery in MailHog
5. Ensure no console errors

### Commit Messages

Use clear, descriptive commit messages:

```
Good:
- "Add space-themed ASCII art collection"
- "Fix product population script error handling"
- "Update README with troubleshooting for M1 Macs"

Bad:
- "Update stuff"
- "Fix bug"
- "Changes"
```

## Submitting Changes

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Make your changes
4. Test thoroughly
5. Commit with clear messages
6. Push to your fork
7. Open a Pull Request

## Ideas for Contributions

- [ ] Add more ASCII art categories (food, sports, holidays)
- [ ] Create product collections/bundles
- [ ] Add product variations (different colors/styles)
- [ ] Implement coupon codes
- [ ] Add product reviews/ratings
- [ ] Create email templates
- [ ] Add search functionality
- [ ] Implement wishlist feature
- [ ] Add export functionality for orders
- [ ] Create admin dashboard widgets
- [ ] Add analytics/reporting
- [ ] Docker optimization for faster startup
- [ ] Add Redis caching layer
- [ ] Create CI/CD pipeline
- [ ] Add automated testing

## Questions?

Feel free to open an issue for:
- Questions about the codebase
- Proposed changes or features
- Bug reports
- General discussions

## Code of Conduct

- Be respectful and inclusive
- Help others learn
- Give constructive feedback
- Focus on the code, not the person
- Celebrate contributions of all sizes

## License

By contributing, you agree that your contributions will be provided under the same terms as the project.

---

**Thank you for making ASCII Art Shop better! 🎨**

