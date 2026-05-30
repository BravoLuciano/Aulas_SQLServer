use db_perfumaria

select * from tb_funcionario
select * from tb_item_pedido
select * from tb_pedido
select * from tb_perfume
select * from tb_volumetria

use db_clinica

select * from tb_cliente
select * from tb_endereco
select * from tb_itens_pedido
select * from tb_pedidos
select * from dbo.tb_produto


select count(*) UF_cliente, cidade_cliente from tb_endereco where UF_cliente IN('PR','SP','RJ') group by cidade_cliente order by cidade_cliente desc;

ALTER TABLE tb_pedidos
DROP CONSTRAINT FK__tb_pedido__cod_c__5DCAEF64;

ALTER TABLE tb_pedidos DROP COLUMN cod_cliente;
ALTER TABLE tb_pedidos DROP COLUMN total;

ALTER TABLE tb_itens_pedido
DROP CONSTRAINT FK__tb_itens_pedido__cod_c__5DCAEF64;


ALTER TABLE tb_itens_pedidos DROP COLUMN quantidade;
ALTER TABLE tb_itens_pedidos DROP COLUMN descricao;

ALTER TABLE dbo.tb_itens_pedidos DROP COLUMN quantidade;
ALTER TABLE dbo.tb_itens_pedidos DROP COLUMN descricao;

SELECT name
FROM sys.tables
WHERE name LIKE '%itens%';

ALTER TABLE tb_itens_pedido
DROP COLUMN quantidade, descricao;

cod_produto, cod_cliente e cod_end

ALTER TABLE dbo.tb_itens_pedido
ADD cod_produto INT,
    cod_cliente INT,
    cod_end INT;

ALTER TABLE dbo.tb_itens_pedido
ADD CONSTRAINT FK_tb_itens_pedido_produto FOREIGN KEY (cod_produto) REFERENCES dbo.tb_produto(cod_produto);

ALTER TABLE dbo.tb_itens_pedido
ADD CONSTRAINT FK_tb_itens_pedido_cliente FOREIGN KEY (cod_cliente) REFERENCES dbo.tb_cliente(cod_cliente);

ALTER TABLE dbo.tb_itens_pedido
ADD CONSTRAINT FK_tb_itens_pedido_endereco FOREIGN KEY (cod_end) REFERENCES dbo.tb_endereco(cod_end);

WITH CTE AS (
    SELECT TOP 23 cod_item, ROW_NUMBER() OVER (ORDER BY cod_item) AS rn
    FROM dbo.tb_itens_pedido
)
UPDATE t
SET cod_pedido = cte.rn
FROM dbo.tb_itens_pedido t
JOIN CTE cte ON t.cod_item = cte.cod_item;

CREATE TABLE dbo.tb_produto (
    cod_produto INT IDENTITY(1,1) PRIMARY KEY, -- código do produto, auto-incremento
    descricao VARCHAR(255) NOT NULL,           -- descrição do produto
    valor_item DECIMAL(10,2) NOT NULL,        -- valor unitário do produto
    quantidade INT NOT NULL                    -- quantidade disponível em estoque
);

INSERT INTO dbo.tb_produto (descricao, valor_item, quantidade)
VALUES
('Laptop', 10.50, 100),
('Celular', 15.75, 50),
('TV', 7.30, 200),
('Mouse', 12.00, 80),
('Notebook', 5.25, 150),
('Laptop', 20.00, 60),
('Celular', 3.99, 300),
('Mouse', 18.50, 40),
('Celular', 9.90, 120),
('TV', 14.75, 70),
('Notebook', 11.00, 90),
('Geladeira', 6.50, 250),
('Fogao', 8.80, 180),
('Mouse', 22.00, 30),
('TV', 4.99, 220),
('Carregador', 16.50, 65),
('LCD', 13.25, 95),
('Laptop', 7.75, 200),
('Mouse', 19.90, 55),
('Fone de ouvido', 21.00, 45);

EXEC sp_rename 'dbo.tb_produto', 'tb_produto';

select * from tb_cliente
select * from tb_endereco
select * from tb_itens_pedido
select * from tb_pedidos
select * from tb_produto