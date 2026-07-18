--- Como estruturar auditoria ---

Create database bd_Auditoria

use bd_Auditoria

-- 1. Tabela Principal

CREATE TABLE Produtos (
ProdutoID INT PRIMARY KEY IDENTITY(1,1),
Nome VARCHAR(100),
Preco DECIMAL(10,2)
);

-- 2. Tabela de Auditoria

CREATE TABLE Auditoria_Produtos (
AuditoriaID INT PRIMARY KEY IDENTITY(1,1),
ProdutoID INT,
Acao VARCHAR(10), -- INSERT, UPDATE ou DELETE
NomeAntigo VARCHAR(100),
NomeNovo VARCHAR(100),
PrecoAntigo DECIMAL(10,2),
PrecoNovo DECIMAL(10,2),
Usuario VARCHAR(100), -- Quem alterou
DataHora DATETIME -- Quando alterou
);

-- 2. Criar a Trigger de Auditoria

CREATE TRIGGER TRG_Auditoria_Produtos
ON Produtos
AFTER INSERT, UPDATE, DELETE
AS

BEGIN
SET NOCOUNT ON;

-- Caso 1: Foi um INSERT
IF EXISTS(SELECT * FROM inserted) AND NOT EXISTS(SELECT * FROM
deleted)
BEGIN
INSERT INTO Auditoria_Produtos (ProdutoID, Acao, NomeNovo,
PrecoNovo, Usuario, DataHora)
SELECT ProdutoID, 'INSERT', Nome, Preco, SUSER_SNAME(),
GETDATE()
FROM inserted;
END

-- Caso 2: Foi um UPDATE
IF EXISTS(SELECT * FROM inserted) AND EXISTS(SELECT * FROM
deleted)
BEGIN
INSERT INTO Auditoria_Produtos (ProdutoID, Acao, NomeAntigo,
NomeNovo, PrecoAntigo, PrecoNovo, Usuario, DataHora)
SELECT
i.ProdutoID, 'UPDATE',
d.Nome, i.Nome,
d.Preco, i.Preco,
SUSER_SNAME(), GETDATE()
FROM inserted i
INNER JOIN deleted d ON i.ProdutoID = d.ProdutoID;
END

-- Caso 3: Foi um DELETE

IF NOT EXISTS(SELECT * FROM inserted) AND EXISTS(SELECT * FROM
deleted)
BEGIN
INSERT INTO Auditoria_Produtos (ProdutoID, Acao, NomeAntigo,
PrecoAntigo, Usuario, DataHora)
SELECT ProdutoID, 'DELETE', Nome, Preco, SUSER_SNAME(),
GETDATE()
	FROM deleted;
  END
END;

-- 3. Testando a Rotina

-- Testando o INSERT
INSERT INTO Produtos (Nome, Preco) VALUES ('Notebook', 4500.00);

-- Testando o UPDATE
UPDATE Produtos SET Preco = 4200.00 WHERE Nome = 'Notebook';

-- Testando o DELETE
DELETE FROM Produtos WHERE Nome = 'Notebook';

-- Veja o resultado na tabela de log
SELECT * FROM Auditoria_Produtos;

select * from Produtos