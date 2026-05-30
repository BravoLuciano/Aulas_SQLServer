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