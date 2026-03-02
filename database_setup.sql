-- RentalMatch Database Setup Script
-- Run this script if you want to manually create the database and tables

-- Create database
CREATE DATABASE IF NOT EXISTS rental_match;

-- Use the database
USE rental_match;

-- Create properties table
CREATE TABLE IF NOT EXISTS properties (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    rent DECIMAL(10, 2) NOT NULL,
    description TEXT,
    bedrooms INT NOT NULL,
    bathrooms INT NOT NULL,
    area INT NOT NULL,
    tenant_type ENUM('family', 'bachelor') NOT NULL,
    pets_allowed BOOLEAN DEFAULT FALSE,
    address TEXT NOT NULL,
    locality VARCHAR(255) NOT NULL,
    latitude DECIMAL(10, 8) NOT NULL,
    longitude DECIMAL(11, 8) NOT NULL,
    owner_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_tenant_type (tenant_type),
    INDEX idx_rent (rent),
    INDEX idx_pets_allowed (pets_allowed),
    INDEX idx_location (latitude, longitude)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create property_photos table
CREATE TABLE IF NOT EXISTS property_photos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    property_id INT NOT NULL,
    photo_type ENUM('exterior', 'bedroom', 'kitchen', 'hall', 'additional1', 'additional2') NOT NULL,
    photo_path VARCHAR(500) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (property_id) REFERENCES properties(id) ON DELETE CASCADE,
    INDEX idx_property_id (property_id),
    INDEX idx_photo_type (photo_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert sample data (optional - for testing)
INSERT INTO properties (title, rent, description, bedrooms, bathrooms, area, tenant_type, pets_allowed, address, locality, latitude, longitude, owner_name, phone, email) VALUES
('Modern 2BHK Apartment', 15000.00, 'Beautiful modern apartment with all amenities', 2, 2, 1100, 'family', FALSE, '123 Main Street, Erode City Center', 'Erode City Center', 11.34100000, 77.71720000, 'John Doe', '9876543210', 'john@example.com'),
('Cozy Studio for Singles', 8000.00, 'Perfect for working professionals', 1, 1, 600, 'bachelor', TRUE, '456 College Road, Near Colleges', 'College Road', 11.34500000, 77.72720000, 'Jane Smith', '9876543211', 'jane@example.com'),
('Spacious Family Home', 20000.00, 'Large home in gated community', 3, 2, 1500, 'family', TRUE, '789 Gandhi Nagar, Gated Society', 'Gandhi Nagar', 11.33100000, 77.70720000, 'Robert Kumar', '9876543212', 'robert@example.com');

-- Show tables
SHOW TABLES;

-- Show table structure
DESCRIBE properties;
DESCRIBE property_photos;

-- Success message
SELECT 'Database setup completed successfully!' AS message;
