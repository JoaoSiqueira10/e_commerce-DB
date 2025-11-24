-- seed.sql
INSERT INTO party(name,email,phone) VALUES
('João Silva','joao@example.com','+55 11 99999-0001'),
('Empresa ABC Ltda','contato@abc.com','+55 11 3333-4444'),
('Maria Oliveira','maria@example.com','+55 11 99999-0002'),
('Fornecedor X','vendas@fornex.com','+55 21 2222-3333');

INSERT INTO accounts(party_id, username, password_hash, cpf) VALUES
(1, 'joaos', 'hash_joao', '111.111.111-11'),
(3, 'mariao', 'hash_maria', '222.222.222-22');

INSERT INTO accounts(party_id, username, password_hash, cnpj) VALUES
(2, 'empresa_abc', 'hash_abc', '12.345.678/0001-99');

INSERT INTO payment_methods(account_id, method_type, details) VALUES
(1,'credit_card', '{"brand":"visa","last4":"4242"}'),
(1,'pix', '{}'),
(2,'boleto', '{}');

INSERT INTO products(sku,name,description,price) VALUES
('SKU-001','Camiseta Polo','Camiseta polo 100% algodão',59.90),
('SKU-002','Tênis Esportivo','Tênis para corrida',299.90),
('SKU-003','Caneca','Caneca cerâmica 300ml',29.90);

INSERT INTO suppliers(party_id, supplier_code) VALUES
(4,'FORNEX-1');

INSERT INTO sellers(party_id, seller_code) VALUES
(2,'SELL-ABC');

INSERT INTO product_suppliers(product_id, supplier_id, supplier_sku, lead_time_days, price) VALUES
(1,1,'PX-TS-001',7,30.00),
(3,1,'PX-CAN-003',10,8.00);

INSERT INTO inventory(product_id, quantity, warehouse) VALUES
(1,100,'main'),
(2,25,'main'),
(3,200,'main');

INSERT INTO orders(account_id, order_date, status, billing_address, shipping_address) VALUES
(1, now()- interval '3 days','completed','Rua A, 10','Rua A, 10'),
(1, now()- interval '1 days','created','Rua A, 10','Rua B, 20');

INSERT INTO order_items(order_id, product_id, quantity, unit_price) VALUES
(1,1,2,59.90),
(1,3,1,29.90),
(2,2,1,299.90);

INSERT INTO payments(order_id, payment_method_id, paid_amount, paid_at) VALUES
(1,1,149.70, now()- interval '2 days'),
(2,1,299.90, now()- interval '1 day');

INSERT INTO shipments(order_id, shipped_at, delivered_at, status, tracking_code) VALUES
(1, now()- interval '2 days', now()- interval '1 day', 'delivered', 'TRACK123456'),
(2, NULL, NULL, 'pending', NULL);
