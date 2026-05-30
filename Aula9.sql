use usuarios_teste


select * from UsuariosTeste


USE msdb;
GO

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
GO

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
VALUES ('João', 25, '12395678900');



USE msdb;
GO

SELECT TOP 20
    j.name AS Job,
    h.run_date,
    h.run_time,
    h.run_status,
    h.message
FROM sysjobhistory h
INNER JOIN sysjobs j
    ON j.job_id = h.job_id
WHERE j.name = N'Job_Backup_Diferencial_Usuarios'
ORDER BY h.instance_id DESC;


USE msdb;
GO

SELECT 
    name,
    enabled,
    date_created,
    date_modified
FROM dbo.sysjobs
WHERE name LIKE '%Backup_Diferencial%';