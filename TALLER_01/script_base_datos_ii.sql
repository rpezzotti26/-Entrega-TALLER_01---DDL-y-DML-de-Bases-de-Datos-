-- DDL: Creación de estructura y tablas
CREATE DATABASE IF NOT EXISTS ERP_DB;
USE ERP_DB;

CREATE TABLE Category (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Product (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Category(id)
);

CREATE TABLE Food (
    product_id INT PRIMARY KEY,
    expiration_date DATE NOT NULL,
    calories INT,
    FOREIGN KEY (product_id) REFERENCES Product(id)
);

CREATE TABLE Furniture (
    product_id INT PRIMARY KEY,
    manufacture_date DATE NOT NULL,
    FOREIGN KEY (product_id) REFERENCES Product(id)
);

CREATE TABLE `Order` (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_date DATE NOT NULL
);

CREATE TABLE Order_line (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES `Order`(id),
    FOREIGN KEY (product_id) REFERENCES Product(id)
);

-- DML: Inserción de datos
INSERT INTO Category (name) VALUES
('Food'),
('Electronics'),
('Furniture');

INSERT INTO Product (name, price, category_id) VALUES
('Apple', 1.50, 1),
('Bread', 3.00, 1),
('Office Chair', 150.00, 3);

INSERT INTO Food (product_id, expiration_date, calories) VALUES
(1, '2025-10-30', 95),
(2, '2025-10-15', 80);

INSERT INTO Furniture (product_id, manufacture_date) VALUES
(3, '2025-05-01');

INSERT INTO `Order` (order_date) VALUES
('2025-10-05'),
('2025-10-06');

INSERT INTO Order_line (order_id, product_id, quantity) VALUES
(1, 1, 5),
(1, 3, 1),
(2, 2, 2);





-- DDL: Creación de estructura y tablas
CREATE DATABASE IF NOT EXISTS VIDEOGAME_DB;
USE VIDEOGAME_DB;

CREATE TABLE Publisher (
    id_publisher INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Game (
    id_game INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    release_date DATE,
    id_publisher INT NOT NULL,
    FOREIGN KEY (id_publisher) REFERENCES Publisher(id_publisher)
);

CREATE TABLE Genre (
    id_genre INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Game_Genre (
    id_game INT,
    id_genre INT,
    PRIMARY KEY (id_game, id_genre),
    FOREIGN KEY (id_game) REFERENCES Game(id_game),
    FOREIGN KEY (id_genre) REFERENCES Genre(id_genre)
);

CREATE TABLE Platform (
    id_platform INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Game_Platform (
    id_game INT,
    id_platform INT,
    PRIMARY KEY (id_game, id_platform),
    FOREIGN KEY (id_game) REFERENCES Game(id_game),
    FOREIGN KEY (id_platform) REFERENCES Platform(id_platform)
);

-- DML: Inserción de datos
INSERT INTO Publisher (name) VALUES
('Nintendo'),
('Sony Interactive Entertainment'),
('Microsoft Studios');

INSERT INTO Game (title, release_date, id_publisher) VALUES
('The Legend of Zelda', '2017-03-03', 1),
('God of War', '2018-04-20', 2);

INSERT INTO Genre (name) VALUES
('Action-Adventure'),
('RPG'),
('Open World');

INSERT INTO Game_Genre (id_game, id_genre) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 1);

INSERT INTO Platform (name) VALUES
('Nintendo Switch'),
('PlayStation 4'),
('PC');

INSERT INTO Game_Platform (id_game, id_platform) VALUES
(1, 1),
(2, 2);