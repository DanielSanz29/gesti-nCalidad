-- Modelo propuesto para una futura fase PHP + MySQL de QualityTrack
CREATE DATABASE IF NOT EXISTS qualitytrack CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE qualitytrack;
CREATE TABLE users (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(150) NOT NULL UNIQUE,
 role ENUM('admin','employee') NOT NULL DEFAULT 'employee',
 password_hash VARCHAR(255) NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE incidents (
 id INT AUTO_INCREMENT PRIMARY KEY,
 title VARCHAR(180) NOT NULL,
 description TEXT,
 area VARCHAR(80) NOT NULL,
 priority ENUM('Alta','Media','Baja') NOT NULL DEFAULT 'Media',
 status ENUM('Pendiente','En revisión','Resuelta') NOT NULL DEFAULT 'Pendiente',
 owner_id INT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 CONSTRAINT fk_incident_owner FOREIGN KEY (owner_id) REFERENCES users(id)
);
