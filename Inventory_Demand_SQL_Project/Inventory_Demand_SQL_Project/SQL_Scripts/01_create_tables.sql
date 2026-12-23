PRAGMA foreign_keys = ON;

CREATE TABLE outlets (
 outlet_id INTEGER PRIMARY KEY, outlet_name TEXT NOT NULL, city TEXT
);
CREATE TABLE categories (
 category_id INTEGER PRIMARY KEY, category_name TEXT NOT NULL
);
CREATE TABLE products (
 product_id INTEGER PRIMARY KEY, product_name TEXT NOT NULL,
 category_id INTEGER NOT NULL, unit_price REAL NOT NULL,
 FOREIGN KEY(category_id) REFERENCES categories(category_id)
);
CREATE TABLE customers (
 customer_id INTEGER PRIMARY KEY, customer_name TEXT
);
CREATE TABLE sales_orders (
 order_id INTEGER PRIMARY KEY, customer_id INTEGER NOT NULL,
 outlet_id INTEGER NOT NULL, order_date TEXT NOT NULL,
 FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
 FOREIGN KEY(outlet_id) REFERENCES outlets(outlet_id)
);
CREATE TABLE order_items (
 item_id INTEGER PRIMARY KEY, order_id INTEGER NOT NULL,
 product_id INTEGER NOT NULL, quantity INTEGER NOT NULL CHECK(quantity > 0),
 unit_price REAL NOT NULL,
 FOREIGN KEY(order_id) REFERENCES sales_orders(order_id),
 FOREIGN KEY(product_id) REFERENCES products(product_id)
);
CREATE TABLE inventory_daily (
 inventory_id INTEGER PRIMARY KEY, outlet_id INTEGER NOT NULL,
 product_id INTEGER NOT NULL, inventory_date TEXT NOT NULL,
 opening_stock INTEGER NOT NULL, closing_stock INTEGER NOT NULL,
 reorder_level INTEGER NOT NULL,
 FOREIGN KEY(outlet_id) REFERENCES outlets(outlet_id),
 FOREIGN KEY(product_id) REFERENCES products(product_id),
 UNIQUE(outlet_id, product_id, inventory_date)
);
