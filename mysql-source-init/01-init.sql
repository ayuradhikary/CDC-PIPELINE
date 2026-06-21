GRANT REPLICATION SLAVE, REPLICATION CLIENT, RELOAD ON *.* TO 'debezium'@'%';
FLUSH PRIVILEGES;

CREATE TABLE IF NOT EXISTS customers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(255) NOT NULL,
  last_name VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE
);

INSERT INTO customers (first_name, last_name, email) VALUES
('Sandy', 'Kane', 'sandy.kane@example.com'),
('George', 'Bailey', 'george.bailey@example.com');