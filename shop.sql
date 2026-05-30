PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS order_product;
DROP TABLE IF EXISTS "order";
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS shop;

CREATE TABLE shop (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    address TEXT NOT NULL
);

CREATE TABLE client (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    phone TEXT NOT NULL
);

CREATE TABLE product (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    shop_id INTEGER NOT NULL,
    name TEXT NOT NULL,
    price REAL NOT NULL,
    count INTEGER NOT NULL,
    FOREIGN KEY (shop_id) REFERENCES shop(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE "order" (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    shop_id INTEGER NOT NULL,
    client_id INTEGER NOT NULL,
    created_at TEXT NOT NULL,
    FOREIGN KEY (shop_id) REFERENCES shop(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (client_id) REFERENCES client(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE order_product (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    price REAL NOT NULL,
    count INTEGER NOT NULL,
    FOREIGN KEY (order_id) REFERENCES "order"(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES product(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

INSERT INTO shop (name, address) VALUES
('Магазин у дома', 'ул. Ленина, 10'),
('Техника+', 'пр. Мира, 25'),
('Книжный мир', 'ул. Гагарина, 7'),
('Овощи и фрукты', 'ул. Советская, 3'),
('Спорттовары', 'ул. Курортная, 14');

INSERT INTO client (name, phone) VALUES
('Иван Иванов', '+79990000001'),
('Пётр Петров', '+79990000002'),
('Анна Смирнова', '+79990000003'),
('Ольга Кузнецова', '+79990000004'),
('Сергей Орлов', '+79990000005');

INSERT INTO product (shop_id, name, price, count) VALUES
(1, 'Хлеб', 50.00, 100),
(1, 'Молоко', 80.00, 60),
(2, 'Телефон', 25000.00, 15),
(3, 'Учебник по математике', 700.00, 30),
(4, 'Яблоки', 120.00, 40),
(5, 'Мяч футбольный', 1500.00, 20),
(2, 'Наушники', 3000.00, 25),
(3, 'Тетрадь', 60.00, 200);

INSERT INTO "order" (shop_id, client_id, created_at) VALUES
(1, 1, '2026-05-30 09:15:00'),
(2, 2, '2026-05-30 10:20:00'),
(3, 3, '2026-05-30 11:05:00'),
(4, 4, '2026-05-30 12:30:00'),
(5, 5, '2026-05-30 13:45:00');

INSERT INTO order_product (order_id, product_id, price, count) VALUES
(1, 1, 50.00, 2),
(1, 2, 80.00, 1),
(2, 3, 25000.00, 1),
(2, 7, 3000.00, 1),
(3, 4, 700.00, 2),
(3, 8, 60.00, 5),
(4, 5, 120.00, 3),
(5, 6, 1500.00, 1);