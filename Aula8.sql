use db_pai_filho


CREATE DATABASE EmpresaDB;

USE EmpresaDB;

CREATE TABLE Usuarios (
    Id INT PRIMARY KEY IDENTITY,
    Usuario VARCHAR(50),
    Senha VARCHAR(50),
    Tipo VARCHAR(20)
);

CREATE TABLE Estagiarios (
    Id INT PRIMARY KEY IDENTITY,
    Nome VARCHAR(100),
    Email VARCHAR(100)
);

INSERT INTO Usuarios (Usuario, Senha, Tipo)
VALUES
('diretoria', '123', 'Diretoria'),
('estagiario', '123', 'Estagiario');


-------- Backup de todos os Bancos --------


DECLARE @nomeBanco NVARCHAR(200)
DECLARE @comando NVARCHAR(MAX)
DECLARE @data VARCHAR(20)

SET @data = REPLACE(CONVERT(VARCHAR, GETDATE(), 120), ':', '-')
SET @data = REPLACE(@data, ' ', '_')

DECLARE bancos CURSOR FOR
SELECT name
FROM sys.databases
WHERE database_id > 4
  AND state = 0

OPEN bancos

FETCH NEXT FROM bancos INTO @nomeBanco

WHILE @@FETCH_STATUS = 0
BEGIN
    SET @comando = '
    BACKUP DATABASE [' + @nomeBanco + ']
    TO DISK = ''D:\Backup\' + @nomeBanco + '_' + @data + '.bak''
    WITH COMPRESSION, STATS = 10
    '

    PRINT @comando
    EXEC(@comando)

    FETCH NEXT FROM bancos INTO @nomeBanco
END

CLOSE bancos
DEALLOCATE bancos


---------------------------------------------------

-------- Criação de Usuarios e Permissões ---------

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

revert

SELECT USER_NAME() AS UsuarioBanco;
SELECT SYSTEM_USER AS LoginServidor;

SELECT name, is_disabled
FROM sys.sql_logins
WHERE name = 'Luciano';

ALTER LOGIN Luciano ENABLE;