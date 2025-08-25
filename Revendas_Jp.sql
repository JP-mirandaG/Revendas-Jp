create database db_revenda_joao_pedro;

create table clientes (
    id_cliente serial primary key,
    nome varchar(100) not null,
    email varchar(100) not null unique,
    telefone varchar(15),
    data_cadastro date
);

create table produtos (
    id_produto serial primary key,
    nome varchar(100) not null,
    categoria varchar(50),
    preco numeric(10,2),
    estoque int
);

create table fornecedores (
    id_fornecedor serial primary key,
    nome_empresa varchar(100) not null,
    contato varchar(100),
    cnpj varchar(20) unique not null,
    estado varchar(2)
);

create table pedidos (
    id_pedido serial primary key,
    id_cliente int not null,
    data_pedido date,
    status varchar(20,
    valor_total numeric(10,2),
    foreign key (id_cliente) references clientes(id_cliente)
);

create table pedido_produto (
    id_pedido int not null,
    id_produto int not null,
    quantidade int not null,
    preco_unitario numeric(10,2) not null,
    primary key (id_pedido, id_produto),
    foreign key (id_pedido) references pedidos(id_pedido),
    foreign key (id_produto) references produtos(id_produto)
);

create table entregas (
    id_entrega serial primary key,
    id_pedido int not null,
    data_envio date,
    data_entrega date,
    status_entrega varchar(20),
    foreign key (id_pedido) references pedidos(id_pedido)
);

create view resumo_pedidos as
select 
    p.id_pedido,
    c.nome as cliente,
    p.data_pedido,
    p.status,
    p.valor_total
from pedidos p
join clientes c on p.id_cliente = c.id_cliente;

create view detalhes_pedido_produto as
select 
    pp.id_pedido,
    c.nome as cliente,
    pr.nome as produto,
    pp.quantidade,
    pp.preco_unitario,
    (pp.quantidade * pp.preco_unitario) as subtotal
from pedido_produto pp
join pedidos p on pp.id_pedido = p.id_pedido
join clientes c on p.id_cliente = c.id_cliente
join produtos pr on pp.id_produto = pr.id_produto;

INSERT INTO clientes (nome, email, telefone) VALUES
('João Silva', 'joao@gmail.com', '11988887777'),
('Maria Souza', 'maria@gmail.com', '11977776666'),
('Carlos Oliveira', 'carlos@gmail.com', '11999998888'),
('Ana Paula', 'ana@gmail.com', '11911112222'),
('Rafael Costa', 'rafael@gmail.com', '11933334444'),
('Juliana Lima', 'juliana@gmail.com', '11955556666'),
('Lucas Pereira', 'lucas@gmail.com', '11966667777'),
('Fernanda Rocha', 'fernanda@gmail.com', '11944445555'),
('Pedro Henrique', 'pedro@gmail.com', '11922221111'),
('Aline Matos', 'aline@gmail.com', '11910101010');

INSERT INTO fornecedores (nome_empresa, contato, cnpj, estado) VALUES
('EletroBike SP', 'contato@eletrobike.com', '12345678000199', 'SP'),
('BikeTech RJ', 'suporte@biketech.com', '22345678000188', 'RJ'),
('Energia Plus', 'vendas@energiaplus.com', '32345678000177', 'MG'),
('PowerBike Ltda', 'info@powerbike.com', '42345678000166', 'PR'),
('Pedal Forte', 'pedalforte@bike.com', '52345678000155', 'SC'),
('BiciMax', 'contato@bicimax.com', '62345678000144', 'RS'),
('GreenBike', 'vendas@greenbike.com', '72345678000133', 'SP'),
('VelociTech', 'atendimento@velocitech.com', '82345678000122', 'RJ'),
('Bike Eletrica BH', 'suporte@bikebh.com', '92345678000111', 'MG'),
('SuperBike', 'contato@superbike.com', '10345678000100', 'SP');

INSERT INTO pedidos (id_cliente, status, valor_total) VALUES
(1, 'Concluído', 1800.00),
(2, 'Pendente', 900.00),
(3, 'Cancelado', 0),
(4, 'Concluído', 2300.00),
(5, 'Pendente', 350.00),
(6, 'Concluído', 400.00),
(7, 'Pendente', 100.00),
(8, 'Pendente', 1200.00),
(9, 'Concluído', 600.00),
(10, 'Pendente', 180.00);

INSERT INTO pedido_produto (id_pedido, id_produto, quantidade, preco_unitario) VALUES
(1, 1, 1, 1200.00),
(1, 2, 1, 900.00),
(2, 2, 1, 900.00),
(4, 8, 1, 2200.00),
(5, 3, 1, 350.00),
(6, 4, 1, 400.00),
(7, 6, 1, 100.00),
(8, 1, 1, 1200.00),
(9, 5, 2, 150.00),
(10, 10, 1, 180.00);

INSERT INTO entregas (id_pedido, data_envio, data_entrega, status_entrega) VALUES
(1, '2025-08-10', '2025-08-13', 'Entregue'),
(2, NULL, NULL, 'Aguardando'),
(3, NULL, NULL, 'Cancelada'),
(4, '2025-08-12', '2025-08-15', 'Entregue'),
(5, '2025-08-20', NULL, 'Em trânsito'),
(6, '2025-08-18', '2025-08-19', 'Entregue'),
(7, NULL, NULL, 'Aguardando'),
(8, NULL, NULL, 'Aguardando'),
(9, '2025-08-14', '2025-08-16', 'Entregue'),
(10, '2025-08-21', NULL, 'Em trânsito');

select * from vw_estoque_fornecedores vef;
select * from vw_vendas_detalhes vvd;