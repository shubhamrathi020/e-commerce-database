USE ecommerce;

INSERT INTO categories (name, slug, description, image_url) VALUES
('Electronics', 'electronics', 'Smart home gadgets, audio, and wearable tech.', 'https://placehold.co/600x400/4F46E5/FFFFFF?text=Electronics'),
('Fashion', 'fashion', 'Casual and trendy essentials for everyday wear.', 'https://placehold.co/600x400/EC4899/FFFFFF?text=Fashion'),
('Home & Kitchen', 'home-kitchen', 'Practical home upgrades and everyday kitchen tools.', 'https://placehold.co/600x400/F59E0B/FFFFFF?text=Home+Kitchen'),
('Books & Media', 'books-media', 'Curated reads, guides, and entertaining media.', 'https://placehold.co/600x400/10B981/FFFFFF?text=Books+Media'),
('Beauty & Wellness', 'beauty-wellness', 'Self-care essentials and daily wellness products.', 'https://placehold.co/600x400/8B5CF6/FFFFFF?text=Beauty'),
('Sports & Outdoors', 'sports-outdoors', 'Performance gear for movement, travel, and adventure.', 'https://placehold.co/600x400/14B8A6/FFFFFF?text=Sports');

INSERT INTO products (category_id, name, slug, description, price, stock, image_url) VALUES
(1, 'Wireless Headphones', 'wireless-headphones', 'Premium noise-cancelling wireless headphones with all-day battery life.', 149.99, 50, 'https://placehold.co/600x400/4F46E5/FFFFFF?text=Headphones'),
(1, 'Smart Watch', 'smart-watch', 'Fitness tracking smartwatch with heart rate, sleep, and notifications.', 199.99, 30, 'https://placehold.co/600x400/4F46E5/FFFFFF?text=Smart+Watch'),
(1, 'Bluetooth Speaker', 'bluetooth-speaker', 'Portable waterproof speaker with deep bass and 12-hour playtime.', 79.99, 100, 'https://placehold.co/600x400/4F46E5/FFFFFF?text=Speaker'),
(1, 'USB-C Charger', 'usb-c-charger', 'Fast-charging wall charger with dual USB-C ports.', 39.99, 120, 'https://placehold.co/600x400/4F46E5/FFFFFF?text=Charger'),
(2, 'Classic Cotton Tee', 'classic-cotton-tee', 'Soft everyday tee made from breathable organic cotton.', 24.99, 200, 'https://placehold.co/600x400/EC4899/FFFFFF?text=Tee'),
(2, 'Denim Essential Jeans', 'denim-essential-jeans', 'Slim-fit jeans designed for comfort with stretch finish.', 59.99, 150, 'https://placehold.co/600x400/EC4899/FFFFFF?text=Jeans'),
(2, 'Winter Layer Jacket', 'winter-layer-jacket', 'Lightweight insulated jacket built for cold weather layering.', 129.99, 75, 'https://placehold.co/600x400/EC4899/FFFFFF?text=Jacket'),
(2, 'Leather Casual Belt', 'leather-casual-belt', 'Premium leather belt for everyday smart casual looks.', 34.99, 90, 'https://placehold.co/600x400/EC4899/FFFFFF?text=Belt'),
(3, 'Coffee Maker', 'coffee-maker', 'Programmable coffee maker with thermal carafe and quick brew mode.', 89.99, 40, 'https://placehold.co/600x400/F59E0B/FFFFFF?text=Coffee+Maker'),
(3, 'Non-stick Pan Set', 'non-stick-pan-set', 'Three-piece cookware set for daily meals and quick cleanup.', 49.99, 60, 'https://placehold.co/600x400/F59E0B/FFFFFF?text=Pan+Set'),
(3, 'Air Fryer', 'air-fryer', 'Compact countertop appliance for quick and crisp cooking.', 119.99, 35, 'https://placehold.co/600x400/F59E0B/FFFFFF?text=Air+Fryer'),
(3, 'Ceramic Blender', 'ceramic-blender', 'Smoothies, sauces, and shakes with powerful motor and travel cup.', 69.99, 55, 'https://placehold.co/600x400/F59E0B/FFFFFF?text=Blender'),
(4, 'The Great Novel', 'the-great-novel', 'A bestselling story that keeps readers turning pages.', 14.99, 300, 'https://placehold.co/600x400/10B981/FFFFFF?text=Novel'),
(4, 'Programming Guide', 'programming-guide', 'A practical path into modern web development and backend work.', 39.99, 120, 'https://placehold.co/600x400/10B981/FFFFFF?text=Guide'),
(4, 'Design Thinking Book', 'design-thinking-book', 'Creative problem-solving strategies for real-world product teams.', 27.99, 95, 'https://placehold.co/600x400/10B981/FFFFFF?text=Design+Book'),
(4, 'Audio Story Collection', 'audio-story-collection', 'A diverse collection of short stories and interviews.', 19.99, 180, 'https://placehold.co/600x400/10B981/FFFFFF?text=Audio'),
(5, 'Hydrating Face Serum', 'hydrating-face-serum', 'Daily lightweight serum for soft, nourished skin.', 29.99, 140, 'https://placehold.co/600x400/8B5CF6/FFFFFF?text=Serum'),
(5, 'Wellness Pack', 'wellness-pack', 'A curated kit with vitamins, supplements, and daily essentials.', 54.99, 80, 'https://placehold.co/600x400/8B5CF6/FFFFFF?text=Wellness'),
(5, 'Aromatherapy Diffuser', 'aromatherapy-diffuser', 'A calming essential oil diffuser for home or office spaces.', 44.99, 70, 'https://placehold.co/600x400/8B5CF6/FFFFFF?text=Diffuser'),
(6, 'Yoga Mat', 'yoga-mat', 'Non-slip mat for workouts, stretching, and floor routines.', 32.99, 130, 'https://placehold.co/600x400/14B8A6/FFFFFF?text=Yoga+Mat'),
(6, 'Travel Backpack', 'travel-backpack', 'Lightweight backpack for commuting, travel, and daily carry.', 64.99, 110, 'https://placehold.co/600x400/14B8A6/FFFFFF?text=Backpack'),
(6, 'Running Bottle', 'running-bottle', 'Leak-proof stainless bottle designed for active days.', 18.99, 260, 'https://placehold.co/600x400/14B8A6/FFFFFF?text=Water+Bottle');
