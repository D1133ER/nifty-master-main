CREATE TABLE IF NOT EXISTS admin (
    id VARCHAR(36) PRIMARY KEY,
    firstName VARCHAR(100) NOT NULL,
    lastName VARCHAR(100) NOT NULL,
    image VARCHAR(255) DEFAULT NULL,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS category (
    id VARCHAR(36) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    image VARCHAR(255) DEFAULT NULL,
    description TEXT,
    slug VARCHAR(100) NOT NULL UNIQUE,
    createdBy VARCHAR(36) DEFAULT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS customer (
    id VARCHAR(36) PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    image VARCHAR(255) DEFAULT NULL,
    phone VARCHAR(20) DEFAULT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    address TEXT,
    password VARCHAR(255) NOT NULL,
    registeredOn TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS product (
    id VARCHAR(36) PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    image VARCHAR(255) DEFAULT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    stock INT DEFAULT 0,
    categoryId VARCHAR(36) DEFAULT NULL,
    price DECIMAL(10,2) NOT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    createdBy VARCHAR(36) DEFAULT NULL,
    FOREIGN KEY (categoryId) REFERENCES category(id) ON DELETE SET NULL,
    FOREIGN KEY (createdBy) REFERENCES admin(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS payment (
    id VARCHAR(36) PRIMARY KEY,
    amount DECIMAL(10,2) NOT NULL,
    remark TEXT,
    paymentMethod VARCHAR(50) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS `order` (
    id VARCHAR(36) PRIMARY KEY,
    customerId VARCHAR(36) NOT NULL,
    paymentId VARCHAR(36) DEFAULT NULL,
    totalCost DECIMAL(10,2) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customerId) REFERENCES customer(id) ON DELETE CASCADE,
    FOREIGN KEY (paymentId) REFERENCES payment(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS orderItem (
    id VARCHAR(36) PRIMARY KEY,
    orderId VARCHAR(36) NOT NULL,
    productId VARCHAR(36) NOT NULL,
    quantity INT NOT NULL,
    priceOnOrder DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (orderId) REFERENCES `order`(id) ON DELETE CASCADE,
    FOREIGN KEY (productId) REFERENCES product(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS cartItem (
    id VARCHAR(36) PRIMARY KEY,
    customerId VARCHAR(36) NOT NULL,
    productId VARCHAR(36) NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customerId) REFERENCES customer(id) ON DELETE CASCADE,
    FOREIGN KEY (productId) REFERENCES product(id) ON DELETE CASCADE,
    UNIQUE KEY unique_cart (customerId, productId)
);

-- Insert sample admin (password: admin123)
INSERT IGNORE INTO admin (id, firstName, lastName, username, email, password) VALUES 
('a1b2c3d4-e5f6-7890-abcd-ef1234567890', 'Admin', 'User', 'admin', 'admin@nifty.com', '$2a$12$N9qo8uLOickgx2ZMRZoMyeIjZAgNI9Xf99m284p866Wst6U/E9E8G');

-- Insert sample categories
INSERT IGNORE INTO category (id, name, slug, description) VALUES 
('cat-winter', 'Winter', 'winter', 'Winter collection'),
('cat-summer', 'Summer', 'summer', 'Summer collection'),
('cat-autumn', 'Autumn', 'autumn', 'Autumn collection'),
('cat-spring', 'Spring', 'spring', 'Spring collection');

-- Insert sample products
INSERT IGNORE INTO product (id, name, slug, description, stock, categoryId, price, createdBy) VALUES 
('prod-001', 'Winter Jacket', 'winter-jacket', 'Warm and cozy winter jacket', 50, 'cat-winter', 89.99, 'a1b2c3d4-e5f6-7890-abcd-ef1234567890'),
('prod-002', 'Summer Dress', 'summer-dress', 'Light and breezy summer dress', 30, 'cat-summer', 59.99, 'a1b2c3d4-e5f6-7890-abcd-ef1234567890'),
('prod-003', 'Autumn Sweater', 'autumn-sweater', 'Comfortable autumn sweater', 40, 'cat-autumn', 45.99, 'a1b2c3d4-e5f6-7890-abcd-ef1234567890'),
('prod-004', 'Spring Blouse', 'spring-blouse', 'Fresh spring blouse', 35, 'cat-spring', 39.99, 'a1b2c3d4-e5f6-7890-abcd-ef1234567890'),
('prod-005', 'Winter Boots', 'winter-boots', 'Durable winter boots', 25, 'cat-winter', 79.99, 'a1b2c3d4-e5f6-7890-abcd-ef1234567890'),
('prod-006', 'Summer Shorts', 'summer-shorts', 'Casual summer shorts', 45, 'cat-summer', 29.99, 'a1b2c3d4-e5f6-7890-abcd-ef1234567890');
