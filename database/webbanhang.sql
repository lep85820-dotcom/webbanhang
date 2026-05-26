-- =============================================
-- CƠ SỞ DỮ LIỆU CHO WEBSITE BÁN HÀNG
-- Bài 2 + Bài 3: Bao gồm bảng sản phẩm, danh mục, đơn hàng, chi tiết đơn hàng
-- =============================================

-- Tạo cơ sở dữ liệu
CREATE DATABASE IF NOT EXISTS banhang CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE banhang;

-- =============================================
-- BẢNG DANH MỤC (category)
-- =============================================
CREATE TABLE IF NOT EXISTS category (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =============================================
-- BẢNG SẢN PHẨM (product)
-- =============================================
CREATE TABLE IF NOT EXISTS product (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(15, 2) NOT NULL,
    image VARCHAR(255),
    category_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES category(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =============================================
-- BẢNG ĐƠN HÀNG (orders) - BÀI 3
-- =============================================
CREATE TABLE IF NOT EXISTS orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL COMMENT 'Họ tên khách hàng',
    phone VARCHAR(20) NOT NULL COMMENT 'Số điện thoại',
    address TEXT NOT NULL COMMENT 'Địa chỉ giao hàng',
    total_amount DECIMAL(15, 2) NOT NULL COMMENT 'Tổng tiền đơn hàng',
    status ENUM('pending', 'processing', 'shipped', 'delivered', 'cancelled') DEFAULT 'pending' COMMENT 'Trạng thái đơn hàng',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =============================================
-- BẢNG CHI TIẾT ĐƠN HÀNG (order_details) - BÀI 3
-- =============================================
CREATE TABLE IF NOT EXISTS order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL COMMENT 'ID đơn hàng',
    product_id INT NOT NULL COMMENT 'ID sản phẩm',
    quantity INT NOT NULL COMMENT 'Số lượng',
    price DECIMAL(15, 2) NOT NULL COMMENT 'Giá tại thời điểm đặt hàng',
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES product(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =============================================
-- DỮ LIỆU MẪU
-- =============================================

-- Thêm danh mục mẫu
INSERT INTO category (name, description) VALUES
('Điện thoại', 'Các loại điện thoại thông minh'),
('Laptop', 'Máy tính xách tay các loại'),
('Phụ kiện', 'Phụ kiện công nghệ');

-- Thêm sản phẩm mẫu
INSERT INTO product (name, description, price, image, category_id) VALUES
('iPhone 15 Pro Max 256GB', 'Điện thoại Apple iPhone 15 Pro Max với chip A17 Pro, camera 48MP, màn hình Super Retina XDR', 34990000, NULL, 1),
('Samsung Galaxy S24 Ultra', 'Samsung Galaxy S24 Ultra với bút S-Pen tích hợp, camera 200MP, chip Snapdragon 8 Gen 3', 31990000, NULL, 1),
('MacBook Air M3 13 inch', 'Apple MacBook Air với chip M3, RAM 8GB, SSD 256GB, màn hình Liquid Retina', 27990000, NULL, 2),
('Laptop Dell XPS 15 2024', 'Dell XPS 15 với Intel Core Ultra 7, RAM 16GB, SSD 512GB, màn hình OLED 3.5K', 42990000, NULL, 2),
('Tai nghe AirPods Pro 2', 'Apple AirPods Pro thế hệ 2 với chip H2, chống ồn chủ động, âm thanh không gian', 6490000, NULL, 3),
('Sạc nhanh Anker 65W GaN', 'Bộ sạc nhanh Anker 65W công nghệ GaN III, 3 cổng sạc USB-C và USB-A', 890000, NULL, 3);
