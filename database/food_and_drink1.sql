CREATE DATABASE IF NOT EXISTS food_and_drink;
USE food_and_drink;

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  phone VARCHAR(30),
  address TEXT,
  avatar VARCHAR(255),
  role ENUM('user', 'admin') NOT NULL DEFAULT 'user',
  status ENUM('active', 'inactive', 'blocked') NOT NULL DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  description TEXT,
  image VARCHAR(255),
  status ENUM('active', 'inactive') NOT NULL DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS products (
  id INT AUTO_INCREMENT PRIMARY KEY,
  category_id INT,
  name VARCHAR(150) NOT NULL,
  description TEXT,
  price DECIMAL(10, 2) NOT NULL,
  imageUrl VARCHAR(255),
  stock INT NOT NULL DEFAULT 0,
  status ENUM('active', 'inactive', 'out_of_stock') NOT NULL DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS carts (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS favorites (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  product_id INT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY unique_favorite (user_id, product_id),
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS orders (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  total DECIMAL(10, 2) NOT NULL,
  status ENUM('pending', 'preparing', 'delivering', 'completed', 'cancelled') NOT NULL DEFAULT 'pending',
  delivery_address TEXT,
  phone VARCHAR(30),
  payment_method ENUM('cash', 'card', 'online') NOT NULL DEFAULT 'cash',
  payment_status ENUM('unpaid', 'paid', 'refunded') NOT NULL DEFAULT 'unpaid',
  note TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS order_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  price DECIMAL(10, 2) NOT NULL,
  subtotal DECIMAL(10, 2) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS reviews (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  product_id INT NOT NULL,
  rating INT NOT NULL,
  comment TEXT,
  status ENUM('visible', 'hidden') NOT NULL DEFAULT 'visible',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS banner_promos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(150) NOT NULL,
  imageUrl VARCHAR(255),
  url VARCHAR(255),
  displayOrder INT NOT NULL DEFAULT 0,
  isActive TINYINT(1) NOT NULL DEFAULT 1,
  createdAt DATETIME DEFAULT CURRENT_TIMESTAMP,
  updatedAt DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO users (id, name, email, password, phone, address, role, status) VALUES
  (1, 'Admin User', 'admin@example.com', 'admin123', '012345678', 'Phnom Penh', 'admin', 'active'),
  (2, 'Customer User', 'customer@example.com', 'user123', '098765432', 'Phnom Penh', 'user', 'active')
ON DUPLICATE KEY UPDATE
  name = VALUES(name),
  phone = VALUES(phone),
  address = VALUES(address),
  role = VALUES(role),
  status = VALUES(status);

INSERT INTO categories (id, name, description, image, status) VALUES
  (1, 'Food', 'Fresh meals and main dishes.', 'food.png', 'active'),
  (2, 'Drinks', 'Cold and hot drinks.', 'drinks.png', 'active'),
  (3, 'Desserts', 'Sweet desserts and snacks.', 'desserts.png', 'active')
ON DUPLICATE KEY UPDATE
  name = VALUES(name),
  description = VALUES(description),
  image = VALUES(image),
  status = VALUES(status);

INSERT INTO products (id, category_id, name, description, price, imageUrl, stock, status) VALUES
  (1, 1, 'Chicken Burger', 'Grilled chicken burger with fresh vegetables.', 4.99, 'chicken-burger.png', 25, 'active'),
  (2, 1, 'Beef Pizza', 'Cheesy pizza topped with beef and vegetables.', 8.50, 'beef-pizza.png', 15, 'active'),
  (3, 2, 'Iced Coffee', 'Cold coffee with milk and ice.', 2.50, 'iced-coffee.png', 40, 'active'),
  (4, 2, 'Lemon Tea', 'Fresh lemon tea served cold.', 1.75, 'lemon-tea.png', 35, 'active'),
  (5, 3, 'Chocolate Cake', 'Soft chocolate cake slice.', 3.25, 'chocolate-cake.png', 20, 'active')
ON DUPLICATE KEY UPDATE
  category_id = VALUES(category_id),
  name = VALUES(name),
  description = VALUES(description),
  price = VALUES(price),
  imageUrl = VALUES(imageUrl),
  stock = VALUES(stock),
  status = VALUES(status);

INSERT INTO banner_promos (id, title, imageUrl, url, displayOrder, isActive) VALUES
  (1, 'Summer Sale 50%', 'https://images.unsplash.com/photo-1542838132-92c53300491e', 'https://www.amazon.com', 1, 1),
  (2, 'Fresh Fruits', 'https://images.unsplash.com/photo-1619566636858-adf3ef4640b2', 'https://www.walmart.com', 2, 1),
  (3, 'Free Delivery', 'https://images.unsplash.com/photo-1526367790999-0150786686a2', 'https://www.foodpanda.com', 3, 1)
ON DUPLICATE KEY UPDATE
  title = VALUES(title),
  imageUrl = VALUES(imageUrl),
  url = VALUES(url),
  displayOrder = VALUES(displayOrder),
  isActive = VALUES(isActive);
