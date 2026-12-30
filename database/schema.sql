-- ConnectOps database schema
-- Run: mysql -u root connectops < database/schema.sql

DROP TABLE IF EXISTS integration_logs;
DROP TABLE IF EXISTS processed_records;

CREATE TABLE integration_logs (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    connector_name VARCHAR(50) NOT NULL,
    entity_type VARCHAR(50) NOT NULL,
    status ENUM('success','failed','partial') NOT NULL DEFAULT 'success',
    records_processed INT UNSIGNED NOT NULL DEFAULT 0,
    records_succeeded INT UNSIGNED NOT NULL DEFAULT 0,
    records_failed INT UNSIGNED NOT NULL DEFAULT 0,
    request_payload JSON,
    response_payload JSON,
    error_message TEXT,
    duration_ms INT UNSIGNED DEFAULT 0,
    retry_count INT UNSIGNED DEFAULT 0,
    executed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_connector (connector_name),
    INDEX idx_status (status),
    INDEX idx_executed_at (executed_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tracks already-processed records to prevent duplicate processing
CREATE TABLE processed_records (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    connector_name VARCHAR(50) NOT NULL,
    entity_type VARCHAR(50) NOT NULL,
    external_id VARCHAR(100) NOT NULL,
    processed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_connector_entity_external (connector_name, entity_type, external_id),
    INDEX idx_connector (connector_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
