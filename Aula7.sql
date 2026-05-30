CREATE DATABASE estoque;

USE estoque;

CREATE TABLE categoria (
    id_categoria INT IDENTITY(1,1) PRIMARY KEY,
    categoria VARCHAR(50) NOT NULL
);

CREATE TABLE produto (
    id_produto INT IDENTITY(1,1) PRIMARY KEY,
    id_categoria INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),
    valor_custo DECIMAL(10,2) NOT NULL,
    valor_venda DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);

CREATE TABLE itens (
    id_itens INT IDENTITY(1,1) PRIMARY KEY,
    id_produto INT NOT NULL,
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

CREATE TABLE movimentacao (
    id_movimentacao INT IDENTITY(1,1) PRIMARY KEY,
    id_itens INT NOT NULL,
    tipo VARCHAR(1) NOT NULL,
    data_movimentacao DATE NOT NULL,
    motivo VARCHAR(100),
    quantidade INT NOT NULL,
    FOREIGN KEY (id_itens) REFERENCES itens(id_itens)
);

CREATE TABLE estoque (
    id_estoque INT IDENTITY(1,1) PRIMARY KEY,
    id_produto INT NOT NULL,
    saldo INT NOT NULL DEFAULT 0,
    data_movimentacao DATE,
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

select * from itens

INSERT INTO categoria (categoria) VALUES ('Processadores');
INSERT INTO categoria (categoria) VALUES ('Placas de Vídeo');
INSERT INTO categoria (categoria) VALUES ('Memórias RAM');
INSERT INTO categoria (categoria) VALUES ('Armazenamento SSD');
INSERT INTO categoria (categoria) VALUES ('Armazenamento HDD');
INSERT INTO categoria (categoria) VALUES ('Placas-Mãe');
INSERT INTO categoria (categoria) VALUES ('Fontes');
INSERT INTO categoria (categoria) VALUES ('Gabinetes');
INSERT INTO categoria (categoria) VALUES ('Coolers');
INSERT INTO categoria (categoria) VALUES ('Monitores');
INSERT INTO categoria (categoria) VALUES ('Teclados');
INSERT INTO categoria (categoria) VALUES ('Mouses');
INSERT INTO categoria (categoria) VALUES ('Notebooks');
INSERT INTO categoria (categoria) VALUES ('Redes');
INSERT INTO categoria (categoria) VALUES ('Acessórios');

INSERT INTO produto (id_categoria, nome, descricao, valor_custo, valor_venda)
VALUES (1, 'Intel i5 12400F', 'Processador 6 cores', 800.00, 1100.00);

INSERT INTO produto VALUES (2, 'RTX 3060', 'Placa de vídeo 12GB', 1800.00, 2400.00);

INSERT INTO produto VALUES (3, 'RAM 16GB DDR4', 'Memória 3200MHz', 250.00, 400.00);

INSERT INTO produto VALUES (4, 'SSD 480GB', 'SSD SATA', 180.00, 300.00);

INSERT INTO produto VALUES (5, 'HD 1TB', 'Disco rígido', 200.00, 320.00);

INSERT INTO produto VALUES (6, 'Placa-mãe B660', 'Chipset Intel', 600.00, 850.00);

INSERT INTO produto VALUES (7, 'Fonte 600W', '80 Plus Bronze', 220.00, 350.00);

INSERT INTO produto VALUES (8, 'Gabinete RGB', 'Vidro temperado', 150.00, 280.00);

INSERT INTO produto VALUES (9, 'Cooler CPU', 'Refrigeração a ar', 80.00, 150.00);

INSERT INTO produto VALUES (10, 'Monitor 24"', 'Full HD', 600.00, 900.00);

INSERT INTO produto VALUES (11, 'Teclado Mecânico', 'Switch Blue', 120.00, 250.00);

INSERT INTO produto VALUES (12, 'Mouse Gamer', 'RGB 7200 DPI', 60.00, 120.00);

INSERT INTO produto VALUES (13, 'Notebook i7', '16GB RAM SSD', 2500.00, 3500.00);

INSERT INTO produto VALUES (14, 'Roteador WiFi', 'Dual Band', 150.00, 280.00);

INSERT INTO produto VALUES (15, 'Headset Gamer', 'Som 7.1', 100.00, 200.00);


INSERT INTO produto (id_categoria, nome, descricao, valor_custo, valor_venda)
VALUES (1, 'Intel i7 12700K', 'Processador 12 núcleos', 1400.00, 1900.00);

INSERT INTO produto (id_categoria, nome, descricao, valor_custo, valor_venda)
VALUES (2, 'RTX 4070', 'Placa de vídeo 12GB GDDR6X', 3200.00, 4200.00);

INSERT INTO produto (id_categoria, nome, descricao, valor_custo, valor_venda)
VALUES (3, 'RAM 8GB DDR4', 'Memória 2666MHz', 120.00, 220.00);

INSERT INTO produto (id_categoria, nome, descricao, valor_custo, valor_venda)
VALUES (4, 'SSD NVMe 1TB', 'Alta velocidade PCIe 3.0', 350.00, 550.00);

INSERT INTO produto (id_categoria, nome, descricao, valor_custo, valor_venda)
VALUES (5, 'HD 2TB', 'Disco rígido armazenamento', 300.00, 450.00);

INSERT INTO produto (id_categoria, nome, descricao, valor_custo, valor_venda)
VALUES (6, 'Placa-mãe B760', 'Chipset Intel moderno', 750.00, 1050.00);

INSERT INTO produto (id_categoria, nome, descricao, valor_custo, valor_venda)
VALUES (7, 'Fonte 750W', '80 Plus Gold', 350.00, 550.00);

INSERT INTO produto (id_categoria, nome, descricao, valor_custo, valor_venda)
VALUES (8, 'Gabinete ATX', 'RGB com vidro lateral', 200.00, 350.00);

INSERT INTO produto (id_categoria, nome, descricao, valor_custo, valor_venda)
VALUES (9, 'Water Cooler 240mm', 'Refrigeração líquida', 300.00, 500.00);

INSERT INTO produto (id_categoria, nome, descricao, valor_custo, valor_venda)
VALUES (10, 'Monitor 27"', '2K 144Hz', 1200.00, 1800.00);

INSERT INTO produto (id_categoria, nome, descricao, valor_custo, valor_venda)
VALUES (11, 'Teclado Semi-mecânico', 'RGB silencioso', 100.00, 180.00);

INSERT INTO produto (id_categoria, nome, descricao, valor_custo, valor_venda)
VALUES (12, 'Mouse Wireless', 'Bluetooth 1600 DPI', 50.00, 120.00);

INSERT INTO produto (id_categoria, nome, descricao, valor_custo, valor_venda)
VALUES (13, 'Notebook Ryzen 5', 'SSD 512GB 8GB RAM', 2200.00, 3000.00);

INSERT INTO produto (id_categoria, nome, descricao, valor_custo, valor_venda)
VALUES (14, 'Adaptador WiFi USB', 'Dual Band AC1200', 40.00, 90.00);

INSERT INTO produto (id_categoria, nome, descricao, valor_custo, valor_venda)
VALUES (15, 'Webcam Full HD', '1080p 30fps', 80.00, 150.00);


INSERT INTO itens (id_produto) VALUES (1);
INSERT INTO itens (id_produto) VALUES (2);
INSERT INTO itens (id_produto) VALUES (3);
INSERT INTO itens (id_produto) VALUES (4);
INSERT INTO itens (id_produto) VALUES (5);
INSERT INTO itens (id_produto) VALUES (6);
INSERT INTO itens (id_produto) VALUES (7);
INSERT INTO itens (id_produto) VALUES (8);
INSERT INTO itens (id_produto) VALUES (9);
INSERT INTO itens (id_produto) VALUES (10);

INSERT INTO itens (id_produto) VALUES (11);
INSERT INTO itens (id_produto) VALUES (12);
INSERT INTO itens (id_produto) VALUES (13);
INSERT INTO itens (id_produto) VALUES (14);
INSERT INTO itens (id_produto) VALUES (15);
INSERT INTO itens (id_produto) VALUES (16);
INSERT INTO itens (id_produto) VALUES (17);
INSERT INTO itens (id_produto) VALUES (18);
INSERT INTO itens (id_produto) VALUES (19);
INSERT INTO itens (id_produto) VALUES (20);

INSERT INTO itens (id_produto) VALUES (21);
INSERT INTO itens (id_produto) VALUES (22);
INSERT INTO itens (id_produto) VALUES (23);
INSERT INTO itens (id_produto) VALUES (24);
INSERT INTO itens (id_produto) VALUES (25);
INSERT INTO itens (id_produto) VALUES (26);
INSERT INTO itens (id_produto) VALUES (27);
INSERT INTO itens (id_produto) VALUES (28);
INSERT INTO itens (id_produto) VALUES (29);
INSERT INTO itens (id_produto) VALUES (30);


use db_pai_filho


CREATE TABLE Produtos (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Nome VARCHAR(100),
    Preco DECIMAL(10,2)
);


INSERT INTO Produtos (Nome, Preco) VALUES
('Teclado Mecânico', 250.00),
('Mouse Gamer', -120.50),
('Monitor 24 polegadas', 899.90),
('Headset Bluetooth', -199.99),
('Cadeira Gamer', 1299.00),
('Notebook i5', -3200.00),
('SSD 1TB', 450.00),
('Memória RAM 16GB', -300.00),
('Placa de Vídeo RTX 3060', 2200.00),
('Fonte 650W', -350.00),
('Gabinete RGB', 280.00),
('Webcam Full HD', -150.00),
('Impressora Multifuncional', 600.00),
('Roteador Wi-Fi', -180.00),
('Tablet 10 polegadas', 1100.00);


CREATE PROCEDURE sp_InserirProduto
    @Nome VARCHAR(100),
    @Preco DECIMAL(10,2)
AS
BEGIN
    -- Validação simples
    IF @Preco < 0
    BEGIN
        PRINT 'Erro: Preço não pode ser negativo.';
        RETURN;
    END

    INSERT INTO Produtos (Nome, Preco)
    VALUES (@Nome, @Preco);
    
    PRINT 'Produto inserido com sucesso!';
END;

EXEC sp_InserirProduto @Nome = 'Notebook', @Preco = -3500.00;


SELECT name, create_date, modify_date
FROM sys.procedures
ORDER BY create_date desc;

SELECT OBJECT_DEFINITION(OBJECT_ID('sp_InserirProduto'));

select * from produtos


CREATE TABLE LogProdutos (
    LogId INT IDENTITY(1,1) PRIMARY KEY,
    ProdutoId INT,
    Acao VARCHAR(10),
    DataLog DATETIME DEFAULT GETDATE()
);


CREATE TRIGGER trg_AuditoriaProduto
ON Produtos
AFTER INSERT
AS
BEGIN
    -- A tabela especial 'inserted' contém os dados que acabaram de ser inseridos
    INSERT INTO LogProdutos (ProdutoId, Acao)
    SELECT Id, 'INSERT' FROM inserted;
END;


INSERT INTO Produtos (Nome, Preco) VALUES ('Mouse', 50.00);
SELECT * FROM LogProdutos; -- Verifica o log


SELECT name, parent_class_desc, create_date
FROM sys.triggers;

EXEC sp_helptext 'trg_AuditoriaProduto';

 -- sqlcmd -S localhost -C - conectar pelo powershell