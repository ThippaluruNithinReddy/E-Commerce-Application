-- ========================================
-- CATEGORIES
-- ========================================
INSERT INTO categories (id, name, slug, description, sort_order, is_active) VALUES
(1, 'Electronics', 'electronics', 'Electronic items', 1, TRUE),
(2, 'Mobiles', 'mobiles', 'Smartphones and mobile devices', 2, TRUE);

-- ========================================
-- DISCOUNTS
-- ========================================
INSERT INTO discounts (id, name, description, type, value, start_date, end_date, is_active) VALUES
(1, 'New Year Offer', '10% off on selected items', 'PERCENT', 10.00, NOW(), DATE_ADD(NOW(), INTERVAL 30 DAY), TRUE);

-- ========================================
-- TAGS
-- ========================================
INSERT INTO tags (id, name, slug, color) VALUES
(1, 'Smartphone', 'smartphone', '#ff0000'),
(2, 'Apple', 'apple', '#00ff00'),
(3, 'Flagship', 'flagship', '#0000ff');

-- ========================================
-- PRODUCTS
-- ========================================
INSERT INTO products (
    id, name, description, sku, slug, price, stock, brand, weight, dimensions,
    category_id, discount_id, average_rating, total_ratings, is_active,
    created_by, last_modified_by, version
) VALUES (
    1, 'iPhone 14 Pro', 'Latest Apple flagship smartphone', 'IPH14PRO', 'iphone-14-pro',
    1299.99, 50, 'Apple', 0.45, '146.7x71.5x7.85mm',
    2, 1, 4.5, 10, TRUE,
    'admin', 'admin', 1
);

-- ========================================
-- PRODUCT IMAGES
-- ========================================
INSERT INTO product_images (id, product_id, image_url, alt_text, is_primary, sort_order) VALUES
(1, 1, 'https://example.com/images/iphone14-front.jpg', 'Front view', TRUE, 1),
(2, 1, 'https://example.com/images/iphone14-back.jpg', 'Back view', FALSE, 2);

-- ========================================
-- PRODUCT TAG MAPPING
-- ========================================
INSERT INTO product_tags (product_id, tag_id) VALUES
(1, 1),
(1, 2),
(1, 3);

-- ========================================
-- PRODUCT RATINGS
-- ========================================
INSERT INTO product_ratings (product_id, user_id, rating, comment, is_verified) VALUES
(1, 'user1', 5, 'Amazing product. Worth the price.', TRUE),
(1, 'user2', 4, 'Very good, but could be cheaper.', TRUE);
