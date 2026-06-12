-- Flyway migration for IAM: create sessions table and add columns to users if missing
CREATE TABLE IF NOT EXISTS sessions (
  SessionID INT AUTO_INCREMENT PRIMARY KEY,
  Token VARCHAR(512) NOT NULL UNIQUE,
  UserID INT NOT NULL,
  CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ExpiresAt DATETIME NOT NULL,
  FOREIGN KEY (UserID) REFERENCES users(UserID)
) ENGINE=InnoDB;

-- Add password and timestamps to users if they do not exist (MySQL 8+)
ALTER TABLE users
  ADD COLUMN IF NOT EXISTS PasswordHash VARCHAR(255),
  ADD COLUMN IF NOT EXISTS CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
  ADD COLUMN IF NOT EXISTS LastLogin DATETIME;

-- Ensure audit_logs table exists (it should per entity, but create if missing)
CREATE TABLE IF NOT EXISTS audit_logs (
  AuditID INT AUTO_INCREMENT PRIMARY KEY,
  UserID INT NOT NULL,
  Action VARCHAR(255) NOT NULL,
  EntityType VARCHAR(255) NOT NULL,
  Timestamp DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (UserID) REFERENCES users(UserID)
) ENGINE=InnoDB;
