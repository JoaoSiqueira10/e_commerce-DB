-- ecommerce_schema.sql
-- Conteúdo retirado do documento (DDL completo)

CREATE SCHEMA IF NOT EXISTS ecommerce;
SET search_path = ecommerce;

CREATE TABLE party (
    party_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    email VARCHAR(200),
    phone VARCHAR(30),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
    UNIQUE(email)
);

CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    party_id INTEGER REFERENCES party(party_id) ON DELETE SET NULL,
    username VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(200) NOT NULL,
    cpf VARCHAR(14),
    cnpj VARCHAR(18),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
    CHECK (
        ((cpf IS NOT NULL AND cnpj IS NULL) OR (cpf IS NULL AND cnpj IS NOT NULL))
    )
);

CREATE TABLE payment_methods (
    payment_method_id SERIAL PRIMARY KEY,
    account_id INTEGER NOT NULL REFERENCES accounts(account_id) ON DELETE CASCADE,
    method_type VARCHAR(50) NOT NULL,
    details JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12,2) NOT NULL CHECK (price >= 0),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    party_id INTEGER NOT NULL REFERENCES party(party_id) ON DELETE CASCADE,
    supplier_code VARCHAR(50) UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE sellers (
    seller_id SERIAL PRIMARY KEY,
    party_id INTEGER NOT NULL REFERENCES party(party_id) ON DELETE CASCADE,
    seller_code VARCHAR(50) UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL CHECK (quantity >= 0),
    warehouse VARCHAR(100) DEFAULT 'default',
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
    UNIQUE(product_id, warehouse)
);

CREATE TABLE product_suppliers (
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    supplier_id INTEGER NOT NULL REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    supplier_sku VARCHAR(100),
    lead_time_days INTEGER CHECK (lead_time_days >= 0),
    price NUMERIC(12,2) CHECK (price >= 0),
    PRIMARY KEY (product_id, supplier_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    account_id INTEGER NOT NULL REFERENCES accounts(account_id) ON DELETE RESTRICT,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT now(),
    status VARCHAR(50) NOT NULL DEFAULT 'created',
    billing_address TEXT,
    shipping_address TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0)
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    payment_method_id INTEGER REFERENCES payment_methods(payment_method_id) ON DELETE SET NULL,
    paid_amount NUMERIC(12,2) NOT NULL CHECK (paid_amount >= 0),
    paid_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE,
    status VARCHAR(30) NOT NULL DEFAULT 'pending',
    tracking_code VARCHAR(100),
    CONSTRAINT shipment_status_check CHECK (status IN ('pending','shipped','in_transit','delivered','returned'))
);

CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_account ON orders(account_id);

CREATE VIEW vw_order_totals AS
SELECT o.order_id,
       o.account_id,
        o.order_date,
       SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.account_id, o.order_date;
