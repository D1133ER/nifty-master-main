-- Add performance indexes
CREATE INDEX idx_customer_email ON customer(email);
CREATE INDEX idx_product_category ON product(categoryId);
CREATE INDEX idx_product_price ON product(price);
CREATE INDEX idx_order_customer ON `order`(customerId);
CREATE INDEX idx_order_status ON `order`(status);
CREATE INDEX idx_cart_customer ON cartItem(customerId);
