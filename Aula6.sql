
SELECT * FROM sys.views;
    SELECT * FROM sys.indexes where name = 'Cliente_Email_IDX'

CREATE LOGIN MeuLogin
WITH PASSWORD = 'Lu@1234!';

CREATE USER Luciano
FOR LOGIN MeuLogin;

GRANT SELECT, INSERT, UPDATE, DELETE
ON aluno
TO Luciano;

EXECUTE AS USER = 'Luciano';
SELECT USER_NAME();

REVERT;
DROP USER Luciano;


SELECT 
    t.name AS Tabela,
    s.name AS NSchema
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
WHERE t.name = 'aluno';


Create database escola_view;

use escola_view

CREATE TABLE aluno (
    matricula INT PRIMARY KEY,
    aluno VARCHAR(100),
    sexo CHAR(1)
);

CREATE TABLE disciplina (
    codigo INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    creditos INT CHECK (creditos > 0)
);


CREATE TABLE cursa (
    matricula INT,
    codigo INT,
    semestreAno VARCHAR(7),
    nota DECIMAL(4,2),
    falta INT,
    PRIMARY KEY (matricula, codigo, semestreAno),
    FOREIGN KEY (matricula) REFERENCES aluno(matricula),
    FOREIGN KEY (codigo) REFERENCES disciplina(codigo),
    CONSTRAINT chk_nota CHECK (nota >= 0 AND nota <= 10),
    CONSTRAINT chk_falta CHECK (falta >= 0)
);

select * from aluno
select * from disciplina
select * from cursa

    INSERT INTO aluno (matricula, aluno, sexo) VALUES
    (1, 'João Silva', 'M'),
    (2, 'Maria Souza', 'F'),
    (3, 'Carlos Pereira', 'M'),
    (4, 'Ana Oliveira', 'F'),
    (5, 'Pedro Santos', 'M'),
    (6, 'Juliana Costa', 'F'),
    (7, 'Lucas Almeida', 'M'),
    (8, 'Fernanda Rocha', 'F'),
    (9, 'Rafael Martins', 'M'),
    (10, 'Camila Ferreira', 'F');


 
INSERT INTO cursa (matricula, codigo, semestreAno, nota, falta) VALUES
(1, 1, '1/2025', 8.5, 0),
(2, 1, '1/2025', 4.0, 3),
(3, 2, '1/2025', 9.0, 1),
(4, 2, '2/2025', 7.8, 2),
(5, 3, '2/2025', 3.5, 4),
(6, 3, '2/2025', 8.2, 1),
(7, 1, '1/2026', 7.0, 0),
(8, 2, '1/2026', 4.2, 2),
(9, 4, '2/2026', 9.5, 0),
(10, 5, '2/2026', 8.8, 1);

DELETE FROM disciplina;

INSERT INTO disciplina (codigo, nome, creditos) VALUES
(1, 'Extrutura de Dados', 4),
(2, 'Projeto Integrador', 6),
(3, 'Orientação a Objeto', 4),
(4, 'Requisitos de Software', 2),
(5, 'Sistema de Banco de Dados', 4);


CREATE VIEW relatorio_disciplina
WITH SCHEMABINDING
AS
SELECT
    D.codigo,
    D.nome,
    AVG(CAST(C.nota AS FLOAT)) AS media_notas,
    COUNT_BIG(C.matricula) AS num_alunos,
    AVG(CAST(C.falta AS FLOAT)) AS media_faltas
FROM dbo.disciplina D
JOIN dbo.cursa C ON D.codigo = C.codigo
GROUP BY
    D.codigo,
    D.nome;

select * from relatorio_disciplina order by media_notas desc

select * from relatorio_disciplina order by num_alunos desc

select * from relatorio_disciplina where codigo = 1;


CREATE TABLE CLIENTES (
    id INT IDENTITY(1,1) PRIMARY KEY,
    nome VARCHAR(255),
    email VARCHAR(255) NOT NULL,
    telefone VARCHAR(15)
);


INSERT INTO CLIENTES (nome, email, telefone) VALUES
('Ana Silva', 'ana.silva@email.com', '1234-5678'),
('João Pereira', 'joao.pereira@email.com', '2345-6789'),
('Maria Oliveira', 'maria.oliveira@email.com', '3456-7890');

CREATE INDEX Cliente_Email_IDX ON CLIENTES(email);

SELECT * FROM CLIENTES WHERE email = 'ana.silva@email.com'; 

