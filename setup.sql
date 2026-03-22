-- ============================================
-- Secure File Sharing System - Database Setup
-- ============================================

-- Create database
CREATE DATABASE IF NOT EXISTS secure_file_sharing;
USE secure_file_sharing;

-- ============================================
-- Users Table
-- ============================================
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(64) NOT NULL,          -- SHA-256 hashed
    email VARCHAR(100) NOT NULL UNIQUE,
    role ENUM('user', 'admin') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- Files Table
-- ============================================
CREATE TABLE IF NOT EXISTS files (
    id INT AUTO_INCREMENT PRIMARY KEY,
    file_name VARCHAR(255) NOT NULL,
    file_type VARCHAR(100),
    file_path VARCHAR(500) NOT NULL,
    file_size BIGINT DEFAULT 0,
    owner_id INT NOT NULL,
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (owner_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ============================================
-- Shared Files Table
-- ============================================
CREATE TABLE IF NOT EXISTS shared_files (
    id INT AUTO_INCREMENT PRIMARY KEY,
    file_id INT NOT NULL,
    shared_with_user_id INT NOT NULL,
    shared_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (file_id) REFERENCES files(id) ON DELETE CASCADE,
    FOREIGN KEY (shared_with_user_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_share (file_id, shared_with_user_id)
);

-- ============================================
-- Activity Log Table
-- ============================================
CREATE TABLE IF NOT EXISTS activity_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    action VARCHAR(100) NOT NULL,
    details VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- ============================================
-- Default Admin Account
-- Password: admin123 (SHA-256 hashed)
-- ============================================
INSERT INTO users (username, password, email, role) VALUES 
('admin', '240be518fabd2724ddb6f04eeb9d56b5b5f150905e3b982aade5b5a78a3390cc', 'admin@system.com', 'admin');

-- ============================================
-- Sample Queries
-- ============================================

-- Insert a new user
-- INSERT INTO users (username, password, email, role) VALUES (?, ?, ?, 'user');

-- Authenticate user
-- SELECT * FROM users WHERE username = ? AND password = ?;

-- Insert file record
-- INSERT INTO files (file_name, file_type, file_path, file_size, owner_id) VALUES (?, ?, ?, ?, ?);

-- Get files by owner
-- SELECT * FROM files WHERE owner_id = ? ORDER BY upload_date DESC;

-- Share a file
-- INSERT INTO shared_files (file_id, shared_with_user_id) VALUES (?, ?);

-- Get shared files for a user
-- SELECT f.*, u.username AS owner_name FROM shared_files sf 
-- JOIN files f ON sf.file_id = f.id 
-- JOIN users u ON f.owner_id = u.id 
-- WHERE sf.shared_with_user_id = ?;

-- Delete a file
-- DELETE FROM files WHERE id = ? AND owner_id = ?;

-- Get all activity logs
-- SELECT al.*, u.username FROM activity_log al LEFT JOIN users u ON al.user_id = u.id ORDER BY al.created_at DESC;
