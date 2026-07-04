-- Trigger

Create database TB_TRG;

use TB_TRG

CREATE TABLE Produtos (
ProdutoID INT IDENTITY(1,1) PRIMARY KEY,
Nome VARCHAR(100) NOT NULL,
Preco DECIMAL(10,2) NOT NULL,
Estoque INT NOT NULL
);

CREATE TABLE Pedidos (
PedidoID INT IDENTITY(1,1) PRIMARY KEY,
ProdutoID INT FOREIGN KEY REFERENCES Produtos(ProdutoID),
Quantidade INT NOT NULL,
DataPedido DATETIME DEFAULT GETDATE()
);

CREATE TABLE LogPrecos (
LogID INT IDENTITY(1,1) PRIMARY KEY,
ProdutoID INT,
PrecoAntigo DECIMAL(10,2),
PrecoNovo DECIMAL(10,2),
DataAlteracao DATETIME DEFAULT GETDATE()
);

INSERT INTO Produtos (Nome, Preco, Estoque) VALUES
('Notebook Dell', 4500.00, 10),
('Mouse Sem Fio', 150.00, 50),
('Teclado Mecânico', 350.00, 25);

-- Trigger AFTER INSERT

CREATE TRIGGER trg_AtualizaEstoque
ON Pedidos
AFTER INSERT
AS
BEGIN
UPDATE P
SET P.Estoque = P.Estoque - I.Quantidade
FROM Produtos P
INNER JOIN inserted I ON P.ProdutoID = I.ProdutoID;
END;

-- Trigger AFTER UPDATE (Auditoria/Log)

CREATE TRIGGER trg_LogAlteracaoPreco
ON Produtos
AFTER UPDATE
AS
BEGIN
-- Verifica se a coluna Preco foi de fato alterada
IF UPDATE(Preco)
BEGIN
INSERT INTO LogPrecos (ProdutoID, PrecoAntigo, PrecoNovo)
SELECT D.ProdutoID, D.Preco, I.Preco
FROM deleted D
INNER JOIN inserted I ON D.ProdutoID = I.ProdutoID;
END;
END;

-- Trigger INSTEAD OF DELETE (Regra de Negócio/Segurança)

CREATE TRIGGER trg_BloqueiaExclusaoProduto
ON Produtos
INSTEAD OF DELETE
AS
BEGIN
RAISERROR ('Não é permitido excluir produtos do sistema. Desative-o ou
verifique com o administrador.', 16, 1);
END;

INSERT INTO Pedidos (ProdutoID, Quantidade) VALUES (1, 2);
SELECT * FROM Produtos WHERE ProdutoID = 1;

UPDATE Produtos SET Preco = 130.00 WHERE ProdutoID = 2;
SELECT * FROM LogPrecos;

DELETE FROM Produtos WHERE ProdutoID = 3;


----------------------------------- xx ------------------------------------------------


---- CTE -----------


Create database Tb_CTE

use Tb_CTE

CREATE TABLE clientes (id INT, nome VARCHAR(50));
CREATE TABLE produtos (id INT, nome VARCHAR(50), preco
DECIMAL(10,2));
CREATE TABLE pedidos (id INT, cliente_id INT, data_pedido DATE);
CREATE TABLE itens_pedido (pedido_id INT, produto_id INT, quantidade
INT);
CREATE TABLE avaliacoes (cliente_id INT, nota INT);



INSERT INTO clientes VALUES (1, 'Alice&'), (2, 'Bruno'), (3, 'Carlos');
INSERT INTO produtos VALUES (101, 'Notebook', 4000.00), (102, 'Mouse',
100.00), (103, 'Teclado', 200.00);
INSERT INTO pedidos VALUES (1, 1, '2026-01-10'), (2, 2, '2026-01-11'), (3, 3,
'2026-01-12');
INSERT INTO itens_pedido VALUES (1, 101, 1), (2, 102, 2), (3, 101, 1), (3,
103, 1);
INSERT INTO avaliacoes VALUES (1, 5), (2, 3), (3, 5);


-- A Query Principal com 6 CTEs Encadeadas

WITH CtePrecoMedioCatalogo AS (
    SELECT AVG(preco) AS media_preco_geral
    FROM produtos
),
CteProdutosCaros AS (
    SELECT id, nome, preco
    FROM produtos
    WHERE preco > (
        SELECT media_preco_geral
        FROM CtePrecoMedioCatalogo
    )
),
CteFaturamentoPorCliente AS (
    SELECT
        p.cliente_id,
        SUM(ip.quantidade * prod.preco) AS total_gasto
    FROM pedidos p
    JOIN itens_pedido ip ON p.id = ip.pedido_id
    JOIN produtos prod ON ip.produto_id = prod.id
    GROUP BY p.cliente_id
),
CteClientesComProdutosCaros AS (
    SELECT DISTINCT
        p.cliente_id
    FROM pedidos p
    JOIN itens_pedido ip ON p.id = ip.pedido_id
    JOIN CteProdutosCaros cpc ON ip.produto_id = cpc.id
),
CteClientesSatisfeitos AS (
    SELECT DISTINCT
        cliente_id
    FROM avaliacoes
    WHERE nota = 5
),
CteClientesVipPreFiltrados AS (
    SELECT
        fc.cliente_id,
        fc.total_gasto
    FROM CteFaturamentoPorCliente fc
    JOIN CteClientesComProdutosCaros cpc
        ON fc.cliente_id = cpc.cliente_id
    JOIN CteClientesSatisfeitos cs
        ON fc.cliente_id = cs.cliente_id
)
SELECT
    c.nome AS cliente_vip,
    vip.total_gasto
FROM CteClientesVipPreFiltrados vip
JOIN clientes c
    ON vip.cliente_id = c.id
ORDER BY vip.total_gasto DESC;

--------------------------------------------------------------


create database bd_teste

use bd_teste

CREATE TABLE Estados (
    IdEstado INT PRIMARY KEY,
    Sigla VARCHAR(2),
    Nome VARCHAR(100)
);

select * from Estados

SELECT DB_NAME();

SELECT * FROM dbo.Estados;

CREATE TABLE Usuarios (
    id INT IDENTITY(1,1) PRIMARY KEY,
    usuario VARCHAR(50) UNIQUE NOT NULL,
    senha_hash VARCHAR(255) NOT NULL
);

select * from Usuarios