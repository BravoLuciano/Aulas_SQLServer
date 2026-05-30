	use db_clinica

ALTER TABLE tb_cliente
ADD cpf VARCHAR(11);

UPDATE tb_cliente SET cpf = '12345678901' WHERE cod_cliente = 1;
UPDATE tb_cliente SET cpf = '98765432100' WHERE cod_cliente = 2;
UPDATE tb_cliente SET cpf = '45678912300' WHERE cod_cliente = 3;
UPDATE tb_cliente SET cpf = '74185296300' WHERE cod_cliente = 4;
UPDATE tb_cliente SET cpf = '15935748600' WHERE cod_cliente = 5;
UPDATE tb_cliente SET cpf = '25836914700' WHERE cod_cliente = 6;
UPDATE tb_cliente SET cpf = '32165498700' WHERE cod_cliente = 7;
UPDATE tb_cliente SET cpf = '65498732100' WHERE cod_cliente = 8;
UPDATE tb_cliente SET cpf = '11122233344' WHERE cod_cliente = 9;
UPDATE tb_cliente SET cpf = '99988877766' WHERE cod_cliente = 10;
UPDATE tb_cliente SET cpf = '14725836900' WHERE cod_cliente = 11;
UPDATE tb_cliente SET cpf = '36925814700' WHERE cod_cliente = 12;
UPDATE tb_cliente SET cpf = '75315948600' WHERE cod_cliente = 13;
UPDATE tb_cliente SET cpf = '85245678900' WHERE cod_cliente = 14;
UPDATE tb_cliente SET cpf = '95135725800' WHERE cod_cliente = 15;
UPDATE tb_cliente SET cpf = '35715985200' WHERE cod_cliente = 16;
UPDATE tb_cliente SET cpf = '65412398700' WHERE cod_cliente = 17;
UPDATE tb_cliente SET cpf = '78945612300' WHERE cod_cliente = 18;
UPDATE tb_cliente SET cpf = '21354687900' WHERE cod_cliente = 19;
UPDATE tb_cliente SET cpf = '54687921300' WHERE cod_cliente = 20;

ALTER TABLE tb_endereco
ADD bairro VARCHAR(30);

UPDATE tb_endereco SET bairro = 'Centro' WHERE cod_endereco = 1;
UPDATE tb_endereco SET bairro = 'Jardim Paulista' WHERE cod_endereco = 2;
UPDATE tb_endereco SET bairro = 'Vila Mariana' WHERE cod_endereco = 3;
UPDATE tb_endereco SET bairro = 'Bela Vista' WHERE cod_endereco = 4;
UPDATE tb_endereco SET bairro = 'Moema' WHERE cod_endereco = 5;
UPDATE tb_endereco SET bairro = 'Pinheiros' WHERE cod_endereco = 6;
UPDATE tb_endereco SET bairro = 'Itaim Bibi' WHERE cod_endereco = 7;
UPDATE tb_endereco SET bairro = 'Brooklin' WHERE cod_endereco = 8;
UPDATE tb_endereco SET bairro = 'Santana' WHERE cod_endereco = 9;
UPDATE tb_endereco SET bairro = 'Barra Funda' WHERE cod_endereco = 10;
UPDATE tb_endereco SET bairro = 'Tatuapé' WHERE cod_endereco = 11;
UPDATE tb_endereco SET bairro = 'Vila Madalena' WHERE cod_endereco = 12;
UPDATE tb_endereco SET bairro = 'Cambuci' WHERE cod_endereco = 13;
UPDATE tb_endereco SET bairro = 'Lapa' WHERE cod_endereco = 14;
UPDATE tb_endereco SET bairro = 'Campo Belo' WHERE cod_endereco = 15;
UPDATE tb_endereco SET bairro = 'Aclimação' WHERE cod_endereco = 16;
UPDATE tb_endereco SET bairro = 'Saúde' WHERE cod_endereco = 17;
UPDATE tb_endereco SET bairro = 'Perdizes' WHERE cod_endereco = 18;
UPDATE tb_endereco SET bairro = 'Ipiranga' WHERE cod_endereco = 19;
UPDATE tb_endereco SET bairro = 'Jabaquara' WHERE cod_endereco = 20;



--------------------EXERCICIOS ---------------------------------------------------------------------

select * from tb_cliente c1 inner join tb_endereco c2 on c1.cod_cliente = c2.cod_endereco ----exercicio 1

select Nome_Cliente, cpf , cidade_cliente from tb_cliente c1 inner join tb_endereco c2 on c1.cod_cliente = c2.cod_endereco -- exercicio 2

select Nome_Cliente as Nome, cpf as CPF , cidade_cliente as Cidade from tb_cliente c1 inner join tb_endereco c2 on c1.cod_cliente = c2.cod_endereco -- exercicio 3

select Nome_Cliente, cpf , cidade_cliente, UF_cliente, cep_cliente, tipo_logradouro, logradouro from tb_cliente c1 inner join tb_endereco c2 on c1.cod_cliente = c2.cod_endereco -- exercicio 4

select Nome_Cliente, cpf , cidade_cliente, UF_cliente from tb_cliente c1 inner join tb_endereco c2 on c1.cod_cliente = c2.cod_endereco -- exercicio 5

select Nome_Cliente, cpf , cidade_cliente, bairro from tb_cliente c1 inner join tb_endereco c2 on c1.cod_cliente = c2.cod_endereco where bairro = 'centro' -- exercicio 6

select Nome_Cliente, cpf , cidade_cliente, UF_cliente from tb_cliente c1 inner join tb_endereco c2 on c1.cod_cliente = c2.cod_endereco where bairro in ('centro','São Paulo') -- exercicio 7

select count(*) as Total_Clientes from tb_cliente c1 INNER JOIN tb_endereco c2 on c1.cod_cliente = c2.cod_endereco where c2.bairro = 'Centro' AND c2.cidade_cliente = 'São Paulo'; -- exercicio 8

--------------------------------------------------------------

CREATE TABLE tb_pedidos (
    cod_pedido INT PRIMARY KEY,
    data_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
    cod_cliente INT,
    total DECIMAL(10,2),
    FOREIGN KEY (cod_cliente) REFERENCES tb_cliente(cod_cliente)
);

INSERT INTO tb_pedidos (cod_pedido, cod_cliente, data_pedido, total) VALUES
(1, 1, '2026-03-01 00:00:00', 150.00),
(2, 2, '2026-03-01 11:00:00', 200.00),
(3, 3, '2026-03-01 12:00:00', 50.00),
(4, 4, '2026-03-02 09:00:00', 300.00),
(5, 5, '2026-03-02 10:00:00', 120.00),
(6, 6, '2026-03-02 13:00:00', 90.00),
(7, 7, '2026-03-03 10:00:00', 500.00),
(8, 8, '2026-03-03 14:00:00', 15.00),
(9, 9, '2026-03-03 16:00:00', 220.00),
(10, 10, '2026-03-04 10:00:00', 110.00),
(11, 1, '2026-03-04 11:00:00', 150.50),
(12, 2, '2026-03-04 12:00:00', 200.00),
(13, 3, '2026-03-05 09:00:00', 50.00),
(14, 4, '2026-03-05 10:00:00', 300.00),
(15, 5, '2026-03-05 11:00:00', 120.00),
(16, 6, '2026-03-06 10:00:00', 90.00),
(17, 7, '2026-03-06 11:00:00', 500.00),
(18, 8, '2026-03-06 12:00:00', 15.00),
(19, 9, '2026-03-07 10:00:00', 220.00),
(20, 10, '2026-03-07 11:00:00', 110.00);

create table tb_itens_pedido (
    cod_item int primary key,
    cod_pedido int,
    quantidade int not null,
    descricao varchar(30) not null,
    foreign key (cod_pedido) references tb_pedidos(cod_pedido)
);

INSERT INTO tb_itens_pedido (cod_item, cod_pedido, quantidade, descricao) VALUES
(1, 1, 2, 'Fogão'),
(2, 1, 1, 'Geladeira'),
(3, 2, 3, 'Microondas'),
(4, 3, 1, 'Laptop'),
(5, 4, 2, 'Celular'),
(6, 4, 1, 'Tv'),
(7, 5, 5, 'Laptop'),
(8, 6, 2, 'Mesa'),
(9, 7, 1, 'Relógio'),
(10, 7, 2, 'Tv'),
(11, 8, 4, 'Fogão'),
(12, 9, 1, 'Geladeira'),
(13, 10, 2, 'Microondas'),
(14, 11, 3, 'Cafeteira'),
(15, 12, 1, 'Calça Jeans'),
(16, 13, 2, 'Tênis'),
(17, 14, 1, 'Boné'),
(18, 15, 2, 'Jaqueta'),
(19, 16, 1, 'Sapato Social'),
(20, 17, 1, 'Relógio'),
(21, 18, 3, 'Meias'),
(22, 19, 2, 'Mochila'),
(23, 20, 1, 'Camisa Polo');

select * from tb_cliente
select * from tb_endereco
select * from tb_pedidos
select * from tb_itens_pedido;


------------------------ Consultar Banco e suas Tabelas----------------------------
SELECT name as Banco
FROM sys.databases;

SELECT name AS Tabela, object_id
FROM sys.tables
ORDER BY name;


------------------------------------------------------------------------------------

select nome_cliente, cpf, cidade_cliente, data_pedido, c4.descricao 
    from tb_cliente c1 
    inner join tb_endereco c2 on c1.cod_cliente = c2.cod_cliente 
    inner join tb_pedidos c3 on c1.cod_cliente = c3.cod_cliente
    inner join tb_itens_pedido c4 on c3.cod_pedido = c4.cod_pedido;


--------------------------------------------

--1 - Modelo conceitual
--2 - Mod. Lógico
--3 - criação das tabelas
--4 - criação de 10 ordens

--- ordem de produção

--Fragancia - Volumetria - Qtd

---------------------------------------------


CREATE DATABASE db_perfumaria;

use db_perfumaria;

CREATE TABLE FUNCIONARIO (
    id_funcionario INT IDENTITY(1,1) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    funcao VARCHAR(50) NOT NULL
);

CREATE TABLE PERFUME (
    id_perfume INT IDENTITY(1,1) PRIMARY KEY,
    nome_perfume VARCHAR(100) NOT NULL
);

CREATE TABLE VOLUMETRIA (
    id_volumetria INT IDENTITY(1,1) PRIMARY KEY,
    ml INT NOT NULL
);

CREATE TABLE PEDIDO (
    id_pedido INT IDENTITY(1,1) PRIMARY KEY,
    data_pedido DATETIME NOT NULL,
    id_funcionario INT NOT NULL,

    CONSTRAINT FK_PEDIDO_FUNCIONARIO
    FOREIGN KEY (id_funcionario)
    REFERENCES FUNCIONARIO(id_funcionario)
);

CREATE TABLE ITEM_PEDIDO (
    id_item INT IDENTITY(1,1) PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_perfume INT NOT NULL,
    id_volumetria INT NOT NULL,
    quantidade INT NOT NULL,
    data_envase DATETIME,
    id_funcionario_envase INT,

    CONSTRAINT FK_ITEM_PEDIDO_PEDIDO
    FOREIGN KEY (id_pedido)
    REFERENCES PEDIDO(id_pedido),

    CONSTRAINT FK_ITEM_PEDIDO_PERFUME
    FOREIGN KEY (id_perfume)
    REFERENCES PERFUME(id_perfume),

    CONSTRAINT FK_ITEM_PEDIDO_VOLUMETRIA
    FOREIGN KEY (id_volumetria)
    REFERENCES VOLUMETRIA(id_volumetria),

    CONSTRAINT FK_ITEM_PEDIDO_FUNCIONARIO
    FOREIGN KEY (id_funcionario_envase)
    REFERENCES FUNCIONARIO(id_funcionario)
);

SELECT name AS Tabela, object_id
FROM sys.tables
ORDER BY name;

INSERT INTO tb_volumetria (ml)
VALUES
(15),
(60),
(100);

INSERT INTO tb_perfume (nome_perfume)
VALUES
('Lavanda'),
('Rosa'),
('Baunilha');

INSERT INTO tb_funcionario (nome, funcao)
VALUES
('Luciano','Extracao'),
('Pedro','Envase');


INSERT INTO tb_item_pedido 
(id_pedido, id_perfume, id_volumetria, quantidade)
VALUES
(1,1,1,10),
(1,2,2,5),
(1,3,3,8);

select * from tb_item_pedido

INSERT INTO tb_pedido (data_pedido, id_funcionario)
VALUES (GETDATE(), 1);

INSERT INTO tb_item_pedido
(id_pedido, id_perfume, id_volumetria, quantidade)
VALUES
(1, 1, 1, 10),   -- Lavanda 30ml
(1, 2, 2, 5),    -- Rosa 50ml
(1, 3, 3, 8);    -- Baunilha 100ml

UPDATE tb_item_pedido
SET 
data_envase = GETDATE(),
id_funcionario_envase = 2
WHERE id_item = 10;

SELECT *
FROM tb_item_pedido
WHERE data_envase IS not NULL;

SELECT * 
FROM tb_item_pedido
WHERE id_item = 1;

INSERT INTO tb_item_pedido
(id_pedido, id_perfume, id_volumetria, quantidade)
VALUES
(1, 1, 1, 10),   -- Lavanda 30ml
(1, 2, 2, 5),    -- Rosa 50ml
(1, 3, 3, 8);    -- Baunilha 100ml

INSERT INTO tb_pedido (data_pedido, id_funcionario)
VALUES 
(GETDATE(), 2),
(GETDATE(), 1),
(GETDATE(), 2); 


SELECT * FROM tb_item_pedido;
SELECT * FROM tb_funcionario;
SELECT * FROM tb_pedido;
SELECT * FROM tb_perfume;
SELECT * FROM tb_volumetria;