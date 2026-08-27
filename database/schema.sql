-- Illustrative schema placeholder for Hello World scope
CREATE TABLE IF NOT EXISTS hello_messages (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    message VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
