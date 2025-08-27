SELECT * FROM clientes WHERE nome LIKE 'João%';

EXPLAIN SELECT * FROM clientes WHERE nome LIKE 'João%';

CREATE INDEX idx_clientes_nome ON clientes(nome);

EXPLAIN SELECT * FROM clientes WHERE nome LIKE 'João%';

ALTER TABLE clientes ALTER COLUMN nome TYPE int USING nome::int;

ALTER TABLE produtos ALTER COLUMN estoque TYPE varchar;

CREATE USER joaopedro WITH PASSWORD 'senha123';
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO joaopedro;

CREATE USER franio WITH PASSWORD 'senha456';
GRANT SELECT ON clientes TO franio;

SELECT * FROM clientes;

INSERT INTO clientes (nome, email) VALUES ('Teste', 'teste@email.com');

SELECT * FROM pedidos;

SELECT c.nome, p.status FROM clientes c
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente;

SELECT c.nome, p.status FROM clientes c
LEFT JOIN pedidos p ON c.id_cliente = p.id_cliente;

SELECT c.nome, p.status FROM clientes c
RIGHT JOIN pedidos p ON c.id_cliente = p.id_cliente;

SELECT p.id_pedido, e.status_entrega FROM pedidos p
INNER JOIN entregas e ON p.id_pedido = e.id_pedido;

SELECT p.id_pedido, e.status_entrega FROM pedidos p
LEFT JOIN entregas e ON p.id_pedido = e.id_pedido;

SELECT p.id_pedido, e.status_entrega FROM pedidos p
RIGHT JOIN entregas e ON p.id_pedido = e.id_pedido;

SELECT pr.nome, pp.quantidade FROM produtos pr
INNER JOIN pedido_produto pp ON pr.id_produto = pp.id_produto;

SELECT pr.nome, pp.quantidade FROM produtos pr
LEFT JOIN pedido_produto pp ON pr.id_produto = pp.id_produto;

SELECT pr.nome, pp.quantidade FROM produtos pr
RIGHT JOIN pedido_produto pp ON pr.id_produto = pp.id_produto;

SELECT f.nome_empresa, p.nome FROM fornecedores f
INNER JOIN produtos p ON f.estado = 'SP';

SELECT f.nome_empresa, p.nome FROM fornecedores f
LEFT JOIN produtos p ON f.estado = 'SP';

SELECT f.nome_empresa, p.nome FROM fornecedores f
RIGHT JOIN produtos p ON f.estado = 'SP';

UPDATE clientes SET telefone = NULL WHERE id_cliente IN (1, 3, 5);
UPDATE entregas SET data_entrega = NULL WHERE id_pedido IN (1, 4);
