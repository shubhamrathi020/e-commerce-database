USE ecommerce;

INSERT INTO categories (name, slug, description, image_url) VALUES
('Electronics', 'electronics', 'Gadgets and electronic devices', 'https://images.unsplash.com/photo-1498049794561-7780e7231661?w=400'),
('Clothing', 'clothing', 'Fashion and apparel for all seasons', 'https://images.unsplash.com/photo-1445205170230-053b83016050?w=400'),
('Home & Kitchen', 'home-kitchen', 'Everything for your home', 'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=400'),
('Books', 'books', 'Books across all genres', 'https://images.unsplash.com/photo-1495446815901-a7297e633e8d?w=400');

INSERT INTO products (category_id, name, slug, description, price, stock, image_url) VALUES
(1, 'Wireless Headphones', 'wireless-headphones', 'Premium noise-cancelling wireless headphones with 30hr battery.', 149.99, 50, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400'),
(1, 'Smart Watch', 'smart-watch', 'Fitness tracking smart watch with heart rate monitor.', 199.99, 30, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400'),
(1, 'Bluetooth Speaker', 'bluetooth-speaker', 'Portable waterproof bluetooth speaker.', 79.99, 100, 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=400'),
(2, 'Classic T-Shirt', 'classic-t-shirt', 'Comfortable cotton t-shirt available in multiple colors.', 24.99, 200, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400'),
(2, 'Denim Jeans', 'denim-jeans', 'Slim fit denim jeans with stretch comfort.', 59.99, 150, 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=400'),
(2, 'Winter Jacket', 'winter-jacket', 'Warm insulated winter jacket for cold weather.', 129.99, 75, 'https://images.unsplash.com/photo-1551028711-22cb8fa4da9d?w=400'),
(3, 'Coffee Maker', 'coffee-maker', 'Programmable drip coffee maker with thermal carafe.', 89.99, 40, 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=400'),
(3, 'Non-stick Pan Set', 'non-stick-pan-set', '3-piece non-stick cookware set.', 49.99, 60, 'https://images.unsplash.com/photo-1584990347449-8c5a0a0a0a0a?w=400'),
(4, 'The Great Novel', 'the-great-novel', 'Bestselling fiction novel by acclaimed author.', 14.99, 300, 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=400'),
(4, 'Programming Guide', 'programming-guide', 'Complete guide to modern web development.', 39.99, 120, 'https://images.unsplash.com/photo-1532012197267-da84d127e765?w=400');
