use usuarios_teste

select * from UsuariosTeste


USE msdb;


EXEC dbo.sp_add_job
    @job_name = N'Job_Backup_Diferencial_Usuarios';
GO

EXEC dbo.sp_add_jobstep
    @job_name = N'Job_Backup_Diferencial_Usuarios',
    @step_name = N'Executar_Backup_Diferencial',
    @subsystem = N'TSQL',
    @command = N'
        BACKUP DATABASE [usuarios_teste]
        TO DISK = N''D:\Backup\usuarios_teste_DIFF.bak''
        WITH DIFFERENTIAL, INIT, COMPRESSION;
    ',
    @database_name = N'master';
GO

EXEC dbo.sp_add_jobserver
    @job_name = N'Job_Backup_Diferencial_Usuarios';
GO


USE usuarios_teste;


CREATE TRIGGER TRG_Backup_Automatico
ON UsuariosTeste
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    EXEC msdb.dbo.sp_start_job
        @job_name = N'Job_Backup_Diferencial_Usuarios';

END;
GO

INSERT INTO UsuariosTeste(Nome, Idade, CPF)
VALUES ('João', 28, '12395640900');


---- Consulta se o Job executou corretamente

USE msdb;
GO

SELECT 
    name,
    enabled,
    date_created,
    date_modified
FROM dbo.sysjobs
WHERE name LIKE '%Backup_Diferencial%';


--- consulta onde o Trigger esta 

SELECT 
    t.name AS trigger_name,
    o.name AS table_name,
    s.name AS schema_name
FROM sys.triggers t
INNER JOIN sys.objects o 
    ON t.parent_id = o.object_id
INNER JOIN sys.schemas s 
    ON o.schema_id = s.schema_id
WHERE t.type = 'TR';


-- Consultar Log de erros

SELECT 
    j.name AS JobName,
    h.run_date,
    h.run_time,
    h.run_status,
    h.message
FROM msdb.dbo.sysjobhistory h
JOIN msdb.dbo.sysjobs j ON j.job_id = h.job_id
WHERE h.step_id = 0
ORDER BY h.instance_id DESC;


DELETE FROM UsuariosTeste
WHERE ID = 106;

use master


------------------------------------------------------------------

use db_alunos

create login Luciano with password = 'teste123';
create login Juliana with password = 'teste123';

create user Luciano for login Luciano
create user Juliana for login Juliana

ALTER ROLE db_datareader ADD MEMBER Luciano;

EXEC sp_helpuser;

SELECT USER_NAME(); 

EXECUTE AS USER = 'Luciano';
EXECUTE AS USER = 'Juliana';

select * from tb_alunos

SELECT
    name,
    type_desc,
    is_disabled,
    create_date,
    modify_date
FROM sys.server_principals
WHERE name = 'Luciano';


SELECT name, is_disabled, create_date
FROM sys.sql_logins
ORDER BY name;


ALTER LOGIN Luciano
WITH PASSWORD = 'teste123';


----------------------------------------------------------------------------------

-- 1. Criação do Banco de Dados (opcional, mude para o seu)
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'DB_Jobs')
BEGIN
    CREATE DATABASE DB_Jobs;
END
GO

USE DB_Jobs;
GO

-- 2. Criação da Tabela
IF OBJECT_ID('Pessoas', 'U') IS NOT NULL
    DROP TABLE Pessoas;
GO

CREATE TABLE Pessoas (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    AlturaCM INT NOT NULL -- Altura armazenada em centímetros (ex: 175)
);
GO

-- 3. Inserção de Registros Iniciais
INSERT INTO Pessoas (Nome, AlturaCM) VALUES 
('Ana Silva', 165),
('Bruno Costa', 182),
('Carlos Souza', 170);
GO

-- Validar inserção
SELECT * FROM Pessoas;
GO

-- Garantir que o banco está no modo RECOVERY FULL
ALTER DATABASE DB_Jobs SET RECOVERY FULL;
GO

-- Executar o Backup Full
BACKUP DATABASE DB_Jobs
TO DISK = 'D:\Backup\DB_Jobs_Full.bak'
WITH FORMAT, 
     MEDIANAME = 'SQLServerBackups', 
     NAME = 'Full Backup de DB_Jobs',
     STATS = 10;
GO

INSERT INTO Pessoas (Nome, AlturaCM) VALUES ('Lucas Bravo', 135);


USE msdb;
GO

-- 1. Se o Job já existir, remove para não dar erro
IF EXISTS (SELECT job_id FROM sysjobs WHERE name = 'Job_Backup_Incremental_DB_Jobs')
    EXEC sp_delete_job @job_name = 'Job_Backup_Incremental_DB_Jobs';
GO

-- 2. Criar o Job
EXEC sp_add_job 
    @job_name = 'Job_Backup_Incremental_DB_Jobs', 
    @enabled = 1, 
    @description = 'Executa o backup diferencial/incremental do banco DB_Jobs.';
GO

-- 3. Adicionar o Passo (Step) do Job - Executa o comando de Backup Diferencial
EXEC sp_add_jobstep 
    @job_name = 'Job_Backup_Incremental_DB_Jobs', 
    @step_name = 'Executar Backup Diferencial', 
    @subsystem = 'TSQL', 
    @command = 'BACKUP DATABASE DB_Jobs TO DISK = ''D:\Backup\DB_Jobs_Diff.bak'' WITH DIFFERENTIAL, FORMAT, NAME = ''Backup Diferencial DB_Jobs'', STATS = 10;',
    @retry_attempts = 2, 
    @retry_interval = 5;
GO

-- 4. Alvo do Job (Servidor Local)
EXEC sp_add_jobserver 
    @job_name = 'Job_Backup_Incremental_DB_Jobs', 
    @server_name = '(local)';
GO

USE DB_Jobs;
GO

CREATE OR ALTER TRIGGER TRG_Agendar_Backup_Incremental
ON Pessoas
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- Define o horário fixo desejado para o Job rodar (Formato: HHMMSS)
    -- Exemplo: 233000 = 23:30:00
    DECLARE @HorarioExecucao INT = 233000; 

    -- Obtém a data atual no formato AAAAMMDD
    DECLARE @DataAtual INT = CONVERT(VARCHAR(8), GETDATE(), 112);

    -- Nome padrão para o agendamento
    DECLARE @ScheduleName VARCHAR(100) = 'Agendamento_Automatico_Trigger';

    -- Executa o bloco no contexto do msdb (banco do SQL Agent)
    EXEC msdb.dbo.sp_add_jobschedule 
        @job_name = 'Job_Backup_Incremental_DB_Jobs', 
        @name = @ScheduleName,
        @enabled = 1,
        @freq_type = 1, -- Executa uma única vez
        @active_start_date = @DataAtual,
        @active_start_time = @HorarioExecucao;
        
    PRINT 'Trigger disparada: Backup incremental agendado com sucesso para as ' + CAST(@HorarioExecucao AS VARCHAR) + '.';
END;
GO

-----------------------------------------------------------------------------------------


CREATE DATABASE ExercicioEcommerce;

USE ExercicioEcommerce;

-- 2. Criar Tabela Categorias
CREATE TABLE Categorias (
    IdCategoria INT IDENTITY(1,1) PRIMARY KEY,
    NomeCategoria VARCHAR(100) NOT NULL
);
GO

-- 3. Criar Tabela Produtos
CREATE TABLE Produtos (
    IdProduto INT IDENTITY(1,1) PRIMARY KEY,
    NomeProduto VARCHAR(150) NOT NULL,
    Preco DECIMAL(10,2) NOT NULL,
    IdCategoria INT NOT NULL,
    
    CONSTRAINT FK_Produtos_Categorias
        FOREIGN KEY (IdCategoria)
        REFERENCES Categorias(IdCategoria)
);
GO

-- 4. Criar Tabela Clientes
CREATE TABLE Clientes (
    IdCliente INT IDENTITY(1,1) PRIMARY KEY,
    NomeCliente VARCHAR(150) NOT NULL,
    Cidade VARCHAR(100) NOT NULL
);
GO

-- 5. Criar Tabela Funcionarios
CREATE TABLE Funcionarios (
    IdFuncionario INT IDENTITY(1,1) PRIMARY KEY,
    NomeFuncionario VARCHAR(150) NOT NULL,
    Cargo VARCHAR(100) NOT NULL
);
GO

-- 6. Criar Tabela Pedidos
CREATE TABLE Pedidos (
    IdPedido INT IDENTITY(1,1) PRIMARY KEY,
    DataPedido DATE NOT NULL,
    IdCliente INT NOT NULL,
    IdFuncionario INT NOT NULL,

    CONSTRAINT FK_Pedidos_Clientes
        FOREIGN KEY (IdCliente)
        REFERENCES Clientes(IdCliente),

    CONSTRAINT FK_Pedidos_Funcionarios
        FOREIGN KEY (IdFuncionario)
        REFERENCES Funcionarios(IdFuncionario)
);
GO

-- 7. Criar Tabela ItensPedido (Tabela de Junção N:N)
CREATE TABLE ItensPedido (
    IdPedido INT NOT NULL,
    IdProduto INT NOT NULL,
    Quantidade INT NOT NULL,
    PrecoUnitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_ItensPedido
        PRIMARY KEY (IdPedido, IdProduto),

    CONSTRAINT FK_ItensPedido_Pedidos
        FOREIGN KEY (IdPedido)
        REFERENCES Pedidos(IdPedido),

    CONSTRAINT FK_ItensPedido_Produtos
        FOREIGN KEY (IdProduto)
        REFERENCES Produtos(IdProduto)
);
GO

-- --- INSERÇÃO DE DADOS PARA TESTE ---

INSERT INTO Categorias (NomeCategoria)
VALUES
('Eletrônicos'),
('Livros'),
('Vestuário');

INSERT INTO Produtos (NomeProduto, Preco, IdCategoria)
VALUES
('Smartphone', 1500.00, 1),
('Notebook', 3500.00, 1),
('SQL Server Básico', 90.00, 2),
('Camiseta Polo', 80.00, 3);

INSERT INTO Clientes (NomeCliente, Cidade)
VALUES
('Carlos Silva', 'São Paulo'),
('Ana Souza', 'Rio de Janeiro'),
('Bruno Lima', 'Belo Horizonte');

INSERT INTO Funcionarios (NomeFuncionario, Cargo)
VALUES
('Alice Moreira', 'Vendedor Sênior'),
('David Jones', 'Vendedor Júnior');

INSERT INTO Pedidos (DataPedido, IdCliente, IdFuncionario)
VALUES
('2026-05-10', 1, 1),
('2026-05-12', 2, 1),
('2026-05-15', 3, 2),
('2026-05-20', 1, 2);

INSERT INTO ItensPedido (IdPedido, IdProduto, Quantidade, PrecoUnitario)
VALUES
(1, 1, 1, 1500.00),
(1, 3, 2, 90.00),
(2, 2, 1, 3500.00),
(3, 4, 3, 80.00),
(4, 3, 1, 90.00);
GO

1. Listar todos os produtos e suas respectivas categorias (JOIN Simples)

SELECT
    P.IdProduto,
    P.NomeProduto,
    P.Preco,
    C.NomeCategoria
FROM Produtos P
INNER JOIN Categorias C
    ON P.IdCategoria = C.IdCategoria;

2. Listar os pedidos mostrando o nome do cliente e o nome do funcionário que atendeu

SELECT
    P.IdPedido,
    P.DataPedido,
    C.NomeCliente,
    F.NomeFuncionario
FROM Pedidos P
INNER JOIN Clientes C
    ON P.IdCliente = C.IdCliente
INNER JOIN Funcionarios F
    ON P.IdFuncionario = F.IdFuncionario;

3. Detalhar os itens de um pedido específico (Ex: Pedido 1) com o nome do produto

SELECT
    IP.IdPedido,
    PR.NomeProduto,
    IP.Quantidade,
    IP.PrecoUnitario,
    (IP.Quantidade * IP.PrecoUnitario) AS Subtotal
FROM ItensPedido IP
INNER JOIN Produtos PR
    ON IP.IdProduto = PR.IdProduto
WHERE IP.IdPedido = 1;

4. Calcular o valor total de cada pedido (Agregação e Matemática)

SELECT
    IP.IdPedido,
    SUM(IP.Quantidade * IP.PrecoUnitario) AS ValorTotal
FROM ItensPedido IP
GROUP BY IP.IdPedido;

5. Consulta Completa: Unir as 5 tabelas do banco de dados

SELECT
    PE.IdPedido,
    PE.DataPedido,
    C.NomeCliente,
    F.NomeFuncionario,
    PR.NomeProduto,
    CAT.NomeCategoria,
    IP.Quantidade,
    IP.PrecoUnitario,
    (IP.Quantidade * IP.PrecoUnitario) AS Subtotal
FROM Pedidos PE
INNER JOIN Clientes C
    ON PE.IdCliente = C.IdCliente
INNER JOIN Funcionarios F
    ON PE.IdFuncionario = F.IdFuncionario
INNER JOIN ItensPedido IP
    ON PE.IdPedido = IP.IdPedido
INNER JOIN Produtos PR
    ON IP.IdProduto = PR.IdProduto
INNER JOIN Categorias CAT
    ON PR.IdCategoria = CAT.IdCategoria
ORDER BY PE.IdPedido;

6. Contar quantos produtos existem em cada categoria

SELECT
    C.NomeCategoria,
    COUNT(P.IdProduto) AS QuantidadeProdutos
FROM Categorias C
INNER JOIN Produtos P
    ON C.IdCategoria = P.IdCategoria
GROUP BY C.NomeCategoria;

7. Encontrar o cliente que mais gastou no sistema (TOP 1)

SELECT TOP 1
    C.NomeCliente,
    SUM(IP.Quantidade * IP.PrecoUnitario) AS TotalGasto
FROM Clientes C
INNER JOIN Pedidos P
    ON C.IdCliente = P.IdCliente
INNER JOIN ItensPedido IP
    ON P.IdPedido = IP.IdPedido
GROUP BY C.NomeCliente
ORDER BY TotalGasto DESC;

8. Listar os funcionários e o total de vendas (em dinheiro) que cada um realizou

SELECT
    F.NomeFuncionario,
    SUM(IP.Quantidade * IP.PrecoUnitario) AS TotalVendas
FROM Funcionarios F
INNER JOIN Pedidos P
    ON F.IdFuncionario = P.IdFuncionario
INNER JOIN ItensPedido IP
    ON P.IdPedido = IP.IdPedido
GROUP BY F.NomeFuncionario;

9. Filtrar pedidos que possuem produtos com preço unitário acima de R$ 1.000,00

SELECT
    P.IdPedido,
    PR.NomeProduto,
    IP.PrecoUnitario
FROM Pedidos P
INNER JOIN ItensPedido IP
    ON P.IdPedido = IP.IdPedido
INNER JOIN Produtos PR
    ON IP.IdProduto = PR.IdProduto
WHERE IP.PrecoUnitario > 1000;

10. Mostrar a quantidade total vendida de cada produto

SELECT
    PR.NomeProduto,
    SUM(IP.Quantidade) AS QuantidadeVendida
FROM Produtos PR
INNER JOIN ItensPedido IP
    ON PR.IdProduto = IP.IdProduto
GROUP BY PR.NomeProduto;


11. Mostrar ranking de clientes por valor gasto

SELECT
    C.NomeCliente,
    SUM(IP.Quantidade * IP.PrecoUnitario) AS TotalGasto
FROM Clientes C
INNER JOIN Pedidos P
    ON C.IdCliente = P.IdCliente
INNER JOIN ItensPedido IP
    ON P.IdPedido = IP.IdPedido
GROUP BY C.NomeCliente
ORDER BY TotalGasto DESC;