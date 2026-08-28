# E-commerce Database

MySQL database schema and seed data for the e-commerce application. Contains tables for users, products, categories, orders, payments, and more.

## Database Schema

### Tables Overview

#### **users**
Stores user account information and authentication data.

| Column | Type | Description |
|--------|------|-------------|
| `id` | INT | Primary key |
| `email` | VARCHAR(255) | Unique email address |
| `password_hash` | VARCHAR(255) | Hashed password |
| `name` | VARCHAR(255) | User full name |
| `role` | ENUM | 'admin' or 'customer' |
| `created_at` | TIMESTAMP | Account creation time |

#### **categories**
Product categories for organizing inventory.

| Column | Type | Description |
|--------|------|-------------|
| `id` | INT | Primary key |
| `name` | VARCHAR(255) | Category name |
| `slug` | VARCHAR(255) | URL-friendly name (unique) |
| `description` | TEXT | Category description |
| `image_url` | VARCHAR(500) | Category image |
| `created_at` | TIMESTAMP | Creation time |

#### **products**
Product catalog with pricing and inventory.

| Column | Type | Description |
|--------|------|-------------|
| `id` | INT | Primary key |
| `category_id` | INT | Foreign key to categories |
| `name` | VARCHAR(255) | Product name |
| `slug` | VARCHAR(255) | URL-friendly name (unique) |
| `description` | TEXT | Product description |
| `price` | DECIMAL(10,2) | Product price |
| `stock` | INT | Quantity in stock |
| `image_url` | VARCHAR(500) | Product image |
| `created_at` | TIMESTAMP | Creation time |

**Indexes:** `category_id`, `price`

#### **favorites**
User's favorite/wishlist items.

| Column | Type | Description |
|--------|------|-------------|
| `id` | INT | Primary key |
| `user_id` | INT | Foreign key to users |
| `product_id` | INT | Foreign key to products |
| `created_at` | TIMESTAMP | When added to favorites |

**Indexes:** `user_id` | **Unique constraint:** `(user_id, product_id)`

#### **cart_items**
Shopping cart items for users.

| Column | Type | Description |
|--------|------|-------------|
| `id` | INT | Primary key |
| `user_id` | INT | Foreign key to users |
| `product_id` | INT | Foreign key to products |
| `quantity` | INT | Item quantity |
| `created_at` | TIMESTAMP | When added to cart |

**Indexes:** `user_id`

#### **orders**
Customer orders and order tracking.

| Column | Type | Description |
|--------|------|-------------|
| `id` | INT | Primary key |
| `user_id` | INT | Foreign key to users |
| `total_amount` | DECIMAL(10,2) | Order total |
| `status` | ENUM | 'pending', 'confirmed', 'shipped', 'delivered', 'cancelled' |
| `shipping_address` | TEXT | Delivery address |
| `created_at` | TIMESTAMP | Order date |
| `updated_at` | TIMESTAMP | Last update |

**Indexes:** `user_id`

#### **order_items**
Individual items in an order (line items).

| Column | Type | Description |
|--------|------|-------------|
| `id` | INT | Primary key |
| `order_id` | INT | Foreign key to orders |
| `product_id` | INT | Foreign key to products |
| `quantity` | INT | Quantity ordered |
| `price` | DECIMAL(10,2) | Price at time of purchase |

**Indexes:** `order_id`

#### **payments**
Payment transaction records.

| Column | Type | Description |
|--------|------|-------------|
| `id` | INT | Primary key |
| `order_id` | INT | Foreign key to orders |
| `amount` | DECIMAL(10,2) | Payment amount |
| `method` | VARCHAR(50) | Payment method |
| `status` | ENUM | 'pending', 'completed', 'failed' |
| `transaction_id` | VARCHAR(255) | External transaction ID |
| `created_at` | TIMESTAMP | Payment time |

**Indexes:** `order_id`

#### **billing_info**
User billing and shipping addresses.

| Column | Type | Description |
|--------|------|-------------|
| `id` | INT | Primary key |
| `user_id` | INT | Foreign key to users |
| `address` | TEXT | Street address |
| `city` | VARCHAR(255) | City |
| `state` | VARCHAR(255) | State/Province |
| `zip_code` | VARCHAR(10) | Postal code |
| `country` | VARCHAR(255) | Country |
| `phone` | VARCHAR(20) | Phone number |
| `created_at` | TIMESTAMP | Creation time |

**Indexes:** `user_id`

## Database Setup

### Create Database
```sql
CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;
```

### Import Schema
```bash
mysql -u root -p ecommerce < schema.sql
```

### Seed Sample Data
```bash
mysql -u root -p ecommerce < seed.sql
```

Or use the backend seed script:
```bash
cd ../backend
npm run seed
```

## Connection Information

- **Host:** `localhost`
- **Port:** `3306` (default)
- **Database:** `ecommerce`
- **Username:** `root`
- **Password:** (your MySQL password)

**Update environment variables accordingly in the backend.**

## Sample Data

The seed script inserts:
- 1 admin user (`admin@shop.com` / `admin123`)
- 5 product categories
- 20 sample products
- Sample orders and payments

## Foreign Key Relationships

```
users
  ├─ favorites (user_id)
  ├─ cart_items (user_id)
  ├─ orders (user_id)
  │   └─ order_items (order_id)
  │       └─ payments (order_id)
  └─ billing_info (user_id)

categories
  └─ products (category_id)
      ├─ favorites (product_id)
      ├─ cart_items (product_id)
      └─ order_items (product_id)
```

## Indexes

Indexes are defined on foreign keys and frequently queried columns for performance optimization:
- `users.email` (unique)
- `categories.slug` (unique)
- `products.slug` (unique)
- `products.category_id`
- `products.price`
- `favorites.user_id`
- `cart_items.user_id`
- `orders.user_id`
- `order_items.order_id`
- `payments.order_id`
- `billing_info.user_id`

## Maintenance

### Backup Database
```bash
mysqldump -u root -p ecommerce > backup.sql
```

### Reset Database
```bash
mysql -u root -p ecommerce < schema.sql
mysql -u root -p ecommerce < seed.sql
```

## Notes

- All timestamps use UTC
- Prices use DECIMAL(10,2) for currency accuracy
- Foreign keys use CASCADE on delete for referential integrity
- Passwords are stored as hashes using bcryptjs, never in plain text

## License

All rights reserved.
