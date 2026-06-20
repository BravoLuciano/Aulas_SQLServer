----------------------------1.2 - Monitorar Espaço:


SELECT DISTINCT
volume_mount_point AS [Drive],
CAST(total_bytes / 1024.0 / 1024.0 / 1024.0 AS DECIMAL(10,2)) AS
[Espaco_Total_GB],
CAST(available_bytes / 1024.0 / 1024.0 / 1024.0 AS DECIMAL(10,2)) AS
[Espaco_Livre_GB],
CAST((available_bytes * 100.0) / total_bytes AS DECIMAL(5,2)) AS
[Percentual_Livre_%]
FROM sys.master_files AS f
CROSS APPLY sys.dm_os_volume_stats(f.database_id, f.file_id);

---------------------------------2ª Forma: Verificar o Uso do Log de Transação

DBCC SQLPERF(LOGSPACE);

--------------------------------Descobrir por que o Log está Crescendo

SELECT
name AS [Banco_de_Dados],
recovery_model_desc AS [Modelo_Recuperacao],
log_reuse_wait_desc AS [Motivo_Retencao_Log]
FROM sys.databases;

BACKUP LOG bd_escola
TO DISK = 'D:\Backup\bd_escola_Log.trn';

--------------------------------3ª Forma: Monitorar o Tamanho dos Arquivos Individualmente

DECLARE @sql NVARCHAR(MAX) = '';

SELECT @sql += '
USE [' + name + '];

INSERT INTO #FileSpace
SELECT
    DB_NAME(),
    name,
    type_desc,
    size * 8.0 / 1024 AS SizeMB,
    FILEPROPERTY(name, ''SpaceUsed'') * 8.0 / 1024 AS UsedMB
FROM sys.database_files;
'
FROM sys.databases
WHERE state_desc = 'ONLINE';

----------------------------------------Quem está consumindo a memória agora?

SELECT TOP 10
type AS [Componente_Interno],
pages_kb / 1024 AS [Consumo_MB]
FROM sys.dm_os_memory_clerks
ORDER BY pages_kb DESC;


--------------------------------------1.1 - Verificar Backups:

SELECT
    bs.database_name AS [Banco de Dados],
    CASE bs.type
        WHEN 'D' THEN 'Full'
        WHEN 'I' THEN 'Diferencial'
        WHEN 'L' THEN 'Log de Transação'
    END AS [Tipo de Backup],
    CAST(bs.backup_size / 1024.0 / 1024.0 AS DECIMAL(10, 2)) AS [Tamanho (MB)],
    bs.backup_start_date AS [Início],
    bs.backup_finish_date AS [Fim],
    bmf.physical_device_name AS [Caminho do Arquivo]
FROM msdb.dbo.backupset bs
INNER JOIN msdb.dbo.backupmediafamily bmf
    ON bs.media_set_id = bmf.media_set_id
WHERE bs.backup_start_date >= DATEADD(day, -1, GETDATE())
ORDER BY bs.backup_start_date DESC;


----------------------------------------1.3.2 - Verificar o Status Atual dos Jobs (Via T-SQL)

SELECT
    j.name AS [Nome_do_Job],
    CASE 
        WHEN j.enabled = 1 THEN 'Ativado'
        ELSE 'Desativado'
    END AS [Status_Job],
    
    j.description AS [Descricao],
    
    CASE
        WHEN ja.start_execution_date IS NOT NULL
             AND ja.stop_execution_date IS NULL
        THEN 'Executando Agora'
        ELSE 'Inativo / Aguardando'
    END AS [Estado_Atual],
    
    ja.start_execution_date AS [Inicio_Ultima_Execucao],
    ja.next_scheduled_run_date AS [Proxima_Execucao]

FROM msdb.dbo.sysjobs j
LEFT JOIN msdb.dbo.sysjobactivity ja
    ON j.job_id = ja.job_id
    AND ja.session_id = (
        SELECT MAX(session_id)
        FROM msdb.dbo.sysjobactivity
    )

ORDER BY j.name;

-----------------------------1.3.3 - Verificar Histórico de Falhas dos jobs (Via T-SQL)

SELECT
    j.name AS [Nome_do_Job],
    h.step_id AS [ID_Etapa],
    h.step_name AS [Nome_da_Etapa],
    msdb.dbo.agent_datetime(h.run_date, h.run_time) AS [Data_Hora_Execucao],
    h.run_duration AS [Duracao_Formato_HHMMSS],
    h.message AS [Mensagem_de_Erro]
FROM msdb.dbo.sysjobhistory h
INNER JOIN msdb.dbo.sysjobs j
    ON h.job_id = j.job_id
WHERE h.run_status = 0 -- 0 = Falha (1 = Sucesso, 2 = Retry, 3 = Cancelado)
ORDER BY [Data_Hora_Execucao] DESC;


---------------------------


create database bd_Ecommerce;

use bd_Ecommerce

-- 1. Criação das Tabelas (Modelo)
-- 1. Tabela de Clientes

CREATE TABLE Clientes (
ClienteID INT IDENTITY(1,1) PRIMARY KEY,
Nome VARCHAR(100) NOT NULL,
Email VARCHAR(100) UNIQUE NOT NULL
);

-- 2. Tabela de Produtos

CREATE TABLE Produtos (
ProdutoID INT IDENTITY(1,1) PRIMARY KEY,
NomeProduto VARCHAR(100) NOT NULL,
Preco DECIMAL(10,2) NOT NULL,
Estoque INT NOT NULL
);

-- 3. Tabela de Pedidos

CREATE TABLE Pedidos (
PedidoID INT IDENTITY(1,1) PRIMARY KEY,
ClienteID INT FOREIGN KEY REFERENCES Clientes(ClienteID),
ProdutoID INT FOREIGN KEY REFERENCES Produtos(ProdutoID),
Quantidade INT NOT NULL,
DataPedido DATETIME DEFAULT GETDATE()
);

-- 2. Criação da Stored Procedure

O objetivo desta procedure é automatizar a criação de um pedido. Ela fará
três coisas em uma única chamada:
1. Inserir o registro na tabela Pedidos.
2. Atualizar (reduzir) o estoque do produto na tabela Produtos.
3. Retornar uma mensagem de sucesso.

CREATE PROCEDURE sp_RegistrarPedido
    @ClienteID INT,
    @ProdutoID INT,
    @Quantidade INT
AS
BEGIN
    SET NOCOUNT ON;

    -- 1. Insere o pedido
    INSERT INTO dbo.Pedidos
    (
        ClienteID,
        ProdutoID,
        Quantidade
    )
    VALUES
    (
        @ClienteID,
        @ProdutoID,
        @Quantidade
    );

    -- 2. Atualiza o estoque do produto comprado
    UPDATE dbo.Produtos
    SET Estoque = Estoque - @Quantidade
    WHERE ProdutoID = @ProdutoID;
END;
GO

-- 3. Retorna uma confirmação
SELECT 'Pedido registrado com sucesso e estoque atualizado!' AS StatusResultado;


3. Como Testar o Cenário
Para ver a procedure funcionando, insira alguns dados de teste e execute o
comando de chamada (EXEC).

-- Inserindo dados iniciais para o teste
INSERT INTO Clientes (Nome, Email)
VALUES ('Ana Silva', 'ana@email.com');

INSERT INTO Produtos (NomeProduto, Preco, Estoque)
VALUES ('Notebook', 3500.00, 10);

-- Verificando o estoque antes (Notebook possui 10 unidades)
SELECT * FROM Produtos;

-- EXECUTANDO A PROCEDURE (Ana comprou 2 Notebooks)
EXEC sp_RegistrarPedido @ClienteID = 1, @ProdutoID = 1, @Quantidade = 2;

-- Verificando o resultado após a procedure
SELECT * FROM Pedidos; -- O pedido foi gravado
SELECT * FROM Produtos; -- O estoque do Notebook agora é 8