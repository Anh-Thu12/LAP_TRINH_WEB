DROP DATABASE IF EXISTS logincrud;
CREATE DATABASE logincrud CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE logincrud;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(64) NOT NULL,
    full_name VARCHAR(100),
    role VARCHAR(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE product (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    material VARCHAR(100),
    gia_nhap DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    gia_ban DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    quantity INT NOT NULL DEFAULT 0,
    description TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Khong co ALTER TABLE rieng vi schema da duoc tao day du trong CREATE TABLE.

INSERT INTO users (username, password_hash, full_name, role) VALUES
('admin', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 'Quan tri vien', 'admin');

INSERT INTO product (name, category, material, gia_nhap, gia_ban, quantity, description) VALUES
('Moc khoa gau truc', 'Moc khoa', 'Nhua PVC', 12000.00, 25000.00, 50, 'Moc khoa luu niem hinh gau truc de thuong.'),
('Tui tote canvas', 'Tui vai', 'Canvas', 45000.00, 89000.00, 30, 'Tui tote canvas mau hong, phu hop di hoc va di choi.'),
('Ly su hoa tiet', 'Ly su', 'Su trang', 35000.00, 69000.00, 25, 'Ly su in hoa tiet xinh xan, dung lam qua tang.'),
('So tay mini', 'Van phong pham', 'Giay', 15000.00, 32000.00, 40, 'So tay mini bia cung, thiet ke nho gon.');
