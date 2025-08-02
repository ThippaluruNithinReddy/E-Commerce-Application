-- Sample data for testing (Run this AFTER creating the schema manually)

-- Admin user with all required fields
INSERT INTO users (id, name, email, password, phone, profile_image_url, enabled, email_verified, failed_login_attempts, password_changed_at, created_at, updated_at)
VALUES (
  1, 
  'Admin User', 
  'admin@ecommerce.com', 
  '$2a$12$78f9o.ofbGtxuzgOg.hOrefSbEbkOFUHGk.9NwJCRjxP.yhB.lsRe', -- bcrypt(admin123)
  '9999999999', 
  NULL, 
  true,
  true,
  0,
  CURRENT_TIMESTAMP,
  CURRENT_TIMESTAMP, 
  CURRENT_TIMESTAMP
);

-- Sample regular user
INSERT INTO users (id, name, email, password, phone, profile_image_url, enabled, email_verified, failed_login_attempts, password_changed_at, created_at, updated_at)
VALUES (
  2, 
  'John Doe', 
  'user@example.com', 
  '$2a$10$xEh1IjWRgxydj4A3F/LHoOBU.kD9UFjG7XMT2n/OA0W4n04GMGM0S', -- bcrypt(admin123)
  '1234567890', 
  NULL, 
  true,
  true,
  0,
  CURRENT_TIMESTAMP,
  CURRENT_TIMESTAMP, 
  CURRENT_TIMESTAMP
);

-- Sample seller user
INSERT INTO users (id, name, email, password, phone, profile_image_url, enabled, email_verified, failed_login_attempts, password_changed_at, created_at, updated_at)
VALUES (
  3, 
  'Jane Seller', 
  'seller@example.com', 
  '$2a$10$xEh1IjWRgxydj4A3F/LHoOBU.kD9UFjG7XMT2n/OA0W4n04GMGM0S', -- bcrypt(admin123)
  '9876543210', 
  NULL, 
  true,
  true,
  0,
  CURRENT_TIMESTAMP,
  CURRENT_TIMESTAMP, 
  CURRENT_TIMESTAMP
);

-- Assign roles using ENUM values from schema
INSERT INTO roles (name, user_id, assigned_at, created_at, updated_at) VALUES 
('ROLE_ADMIN', 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),     -- Admin user gets ADMIN role
('ROLE_USER', 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),      -- Admin user also gets USER role
('ROLE_USER', 2, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),      -- Regular user gets USER role
('ROLE_SELLER', 3, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),    -- Seller user gets SELLER role
('ROLE_USER', 3, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);      -- Seller user also gets USER role

-- Sample addresses with ENUM types
INSERT INTO addresses (user_id, type, line1, line2, city, state, zip_code, country, is_default, created_at, updated_at) VALUES
(1, 'HOME', '123 Admin Street', 'Apt 1A', 'Admin City', 'Admin State', '12345', 'USA', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(1, 'BILLING', '456 Billing Ave', NULL, 'Billing City', 'Billing State', '67890', 'USA', false, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 'HOME', '789 User Road', NULL, 'User City', 'User State', '54321', 'USA', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(3, 'WORK', '321 Business Plaza', 'Suite 100', 'Business City', 'Business State', '98765', 'USA', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(3, 'SHIPPING', '654 Warehouse St', NULL, 'Warehouse City', 'Warehouse State', '13579', 'USA', false, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Insert RSA key for JWT signing (sample - you should generate your own keys)
INSERT INTO rsa_keys (key_id, public_key, private_key, algorithm, key_size, is_active, created_at, updated_at, created_by) VALUES
('default', 
 '-----BEGIN PUBLIC KEY-----\nMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA3I4Q8dJ5J3J5J3J5J3J5\n-----END PUBLIC KEY-----',
 '-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDcjhDx0nkncnkn\n-----END PRIVATE KEY-----',
 'RSA', 
 2048, 
 true, 
 CURRENT_TIMESTAMP, 
 CURRENT_TIMESTAMP,
 'system');
