DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS cart;
DROP TABLE IF EXISTS product_features;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS stock;
DROP TABLE IF EXISTS product_colors;
DROP TABLE IF EXISTS product_sizes;
DROP TABLE IF EXISTS beds;
DROP TABLE IF EXISTS dining;
DROP TABLE IF EXISTS chairs;
DROP TABLE IF EXISTS couches;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;


-- DINING BEDS CHAIRS COUCHES 

CREATE TABLE categories(
    id SERIAL PRIMARY KEY NOT NULL,
    name VARCHAR(50) NOT NULL,
    description TEXT NULL
);


CREATE TABLE products(
    id SERIAL PRIMARY KEY NOT NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    image TEXT NOT NULL, 
    category_id INT NOT NULL, 
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE
);

CREATE TABLE product_sizes(
    id SERIAL PRIMARY KEY NOT NULL,
    description VARCHAR(50) NOT NULL
);

CREATE TABLE beds(
    id SERIAL PRIMARY KEY NOT NULL,
    product_id INT NOT NULL, 
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE couches(
id SERIAL PRIMARY KEY NOT NULL,
product_id INT NOT NULL,
set_units INT NULL,
FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE chairs(
    id SERIAL PRIMARY KEY NOT NULL,
    product_id INT NOT NULL, 
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE dining(
    id SERIAL PRIMARY KEY NOT NULL,
    product_id INT NOT NULL,
    set_units INT NULL,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE product_features(
    id SERIAL PRIMARY KEY NOT NULL,
    product_id INT NOT NULL, 
    description TEXT NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE product_colors(
    id SERIAL PRIMARY KEY NOT NULL,
    description TEXT NOT NULL
);

CREATE TABLE stock(
    id SERIAL PRIMARY KEY NOT NULL,
    product_id INT NOT NULL,
    price DECIMAL NOT NULL,
    qty INT NOT NULL,
    size_id INT NULL,
    color_id INT NULL, 
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    FOREIGN KEY (size_id) REFERENCES product_sizes(id) ON DELETE CASCADE,
    FOREIGN KEY (color_id) REFERENCES product_colors(id) ON DELETE CASCADE
);

-- CART TABLE
CREATE TABLE cart (
    id SERIAL PRIMARY KEY,
    user_id TEXT NOT NULL,
    stock_id INT NOT NULL,
    qty INT NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (stock_id) REFERENCES stock(id) ON DELETE CASCADE
);

-- ORDERS TABLE
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id TEXT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status TEXT DEFAULT 'pending',
    total_amount DECIMAL(10, 2) NOT NULL
);

-- ORDER ITEMS TABLE
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    stock_id INT NOT NULL,
    qty INT NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (stock_id) REFERENCES stock(id) ON DELETE CASCADE
);


--Sizes (for now we only have bed sizes) 



INSERT INTO product_sizes(description) VALUES
('Double'),
('Queen'),
('King');

--categories

INSERT INTO categories(name, description) VALUES
('Dining','Dining sets including tables and chairs'),
('Beds','Bedroom beds including matresses and bases'),
('Chairs', 'Outdoor and Indoor chairs'),
('Couches','Outdoor and Indoor couches and sofas');

-----products

INSERT INTO products(name,description,image,category_id) VALUES
('Avollo full relax Bed','Stylish Black bed for relaxation','https://images.pexels.com/photos/775219/pexels-photo-775219.jpeg',(SELECT id FROM categories WHERE name='Beds')),
('Avollo full set Bed','Sleep comfort','https://images.pexels.com/photos/6301172/pexels-photo-6301172.jpeg',(SELECT id FROM categories WHERE name='Beds')),
('Couchella full set Bed','A comfortable sleep','https://images.pexels.com/photos/6970025/pexels-photo-6970025.jpeg',(SELECT id FROM categories WHERE name='Beds')),
('Vista full set Bed','A comfortable sleep','https://images.pexels.com/photos/7018391/pexels-photo-7018391.jpeg',(SELECT id FROM categories WHERE name='Beds')),
('Vista full set Bed','A comfortable sleep','https://images.pexels.com/photos/1454806/pexels-photo-1454806.jpeg',(SELECT id FROM categories WHERE name='Beds')),
('Couchella 3 Piece couches','Relaxing couches for your sweet living room','https://images.pexels.com/photos/12700470/pexels-photo-12700470.jpeg',(SELECT id FROM categories WHERE name='Couches')),
('Everest 2 Piece Leather couche','Relaxing couches for your sweet living room','https://images.pexels.com/photos/4170055/pexels-photo-4170055.jpeg',(SELECT id FROM categories WHERE name='Couches')),
('Avollo Leather couche','Relaxing couches for your sweet living room','https://images.pexels.com/photos/276583/pexels-photo-276583.jpeg',(SELECT id FROM categories WHERE name='Couches')),
('Everest Leather couche','Relaxing couches for your sweet living room','https://images.pexels.com/photos/276534/pexels-photo-276534.jpeg',(SELECT id FROM categories WHERE name='Couches')),
('Forest 3 Piece chairs set','Relaxing chairs for your sweet living room','https://images.pexels.com/photos/1571463/pexels-photo-1571463.jpeg',(SELECT id FROM categories WHERE name='Chairs')),
('Forest 2 Piece chairs set','Relaxing chairs for your sweet living room','https://images.pexels.com/photos/2079293/pexels-photo-2079293.jpeg',(SELECT id FROM categories WHERE name='Chairs')),
('Everest 2 Piece chairs set','Relaxing chairs for your sweet living room','https://images.pexels.com/photos/1885562/pexels-photo-1885562.jpeg',(SELECT id FROM categories WHERE name='Chairs')),
('Everest 3 Piece chairs set','Relaxing chairs for your sweet living room','https://images.pexels.com/photos/3581751/pexels-photo-3581751.jpeg',(SELECT id FROM categories WHERE name='Chairs')),
('Karoo Dining Set','Dine with pride','https://images.pexels.com/photos/7546220/pexels-photo-7546220.jpeg',(SELECT id FROM categories WHERE name='Dining')),
('Couchell Dining Set','Dine with pride','https://images.pexels.com/photos/7546220/pexels-photo-7546220.jpeg',(SELECT id FROM categories WHERE name='Dining'));





INSERT INTO beds(product_id) VALUES
(1),
(2),
(3),
(4),
(5);


INSERT INTO couches(product_id) VALUES
(6),
(7),
(8),
(9);


INSERT INTO chairs(product_id) VALUES
(10),
(11),
(12),
(13);

INSERT INTO dining(product_id) VALUES
(14),
(15);

INSERT INTO product_features(product_id, description) VALUES
(1, 'Join program green.'),
(1, 'Employee style move middle.'),
(2, 'Nation rather theory great list serious alone.'),
(2, 'Free throughout born interest.'),
(3, 'That wonder girl writer either while.'),
(3, 'Simply woman positive.'),
(4, 'Edge full range capital memory.'),
(4, 'Eight contain production interview cup she organization use.'),
(5, 'Cut part receive wear central fire travel.'),
(5, 'Report right action role ahead newspaper.'),
(6, 'Rather season art three stay yourself.'),
(6, 'My century six pull evidence determine doctor style.'),
(7, 'Scientist me if against phone evidence quality project.'),
(7, 'Car create push over.'),
(8, 'Outside although here author medical off age.'),
(8, 'Choice hear newspaper allow.'),
(9, 'Shake vote nothing else clear take.'),
(9, 'Fear sing recognize.'),
(10, 'Down manage focus south.'),
(10, 'Radio yeah relationship character everyone list.'),
(11, 'More unit vote knowledge miss respond home.'),
(11, 'Talk when degree point.'),
(12, 'Production series security you though family wind.'),
(12, 'Room up increase maintain I well themselves.'),
(13, 'Pattern his heart summer.'),
(13, 'Such TV chance.'),
(14, 'Their this throughout attorney.'),
(14, 'Would peace blood.'),
(15, 'Seven statement however production plan message food.'),
(15, 'Exist us forget girl apply.');



INSERT INTO stock(product_id, price, qty, size_id, color_id) VALUES
(1, 7453.34, 14, 1, NULL),
(1, 7102.8, 21, 3, NULL),
(2, 7012.35, 17, 1, NULL),
(2, 7620.24, 21, 1, NULL),
(3, 6568.03, 20, 3, NULL),
(3, 7879.26, 9, 2, NULL),
(4, 7277.99, 10, 2, NULL),
(4, 4045.72, 25, 1, NULL),
(5, 5589.24, 10, 3, NULL),
(5, 4154.58, 24, 2, NULL),
(6, 4677.84, 25, NULL, NULL),
(7, 3806.3, 18, NULL, NULL),
(8, 5819.38, 25, NULL, NULL),
(9, 8100.6, 12, NULL, NULL),
(10, 2284.99, 17, NULL, NULL),
(11, 1632.54, 17, NULL, NULL),
(12, 2488.97, 25, NULL, NULL),
(13, 1683.1, 20, NULL, NULL),
(14, 7573.09, 14, NULL, NULL),
(15, 5053.87, 20, NULL, NULL);

-- INSERT INTO brands(name, description) VALUES
-- ('Avollo', 'Specialists in bedroom decor including bedding sets and beds'),
-- ('Couchella','Specialists in outdoor and indoor sofas and couches'),
-- ('Koomla', 'Specialists in office chairs and home indoor chairs'),
-- ('Phumula', 'Specialists in tables, couches, and chairs')