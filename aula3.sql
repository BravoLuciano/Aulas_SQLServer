create database db_pai_filho;

use db_pai_filho;

CREATE TABLE Pai
(

Cod_Pai int not null Primary key,
Nome_Pai char(30) not null,
Idade_Pai tinyint not null)


CREATE TABLE Filho
(
    Cod_Filho INT NOT NULL PRIMARY KEY,
    Cod_Pai INT NOT NULL REFERENCES Pai(Cod_Pai),
    Nome_Filho CHAR(30) NOT NULL,
    Sexo_Filho CHAR(1) NOT NULL CHECK (Sexo_Filho IN ('F','M'))
);

INSERT INTO pai (cod_pai, nome_pai, idade_pai) VALUES
(1, 'Daniel de Souza Sobrinho', 60),
(2, 'Paulo Roberto da Silva', 50),
(3, 'Luiz Ribeiro', 39);

INSERT INTO filho (cod_filho, cod_pai, nome_filho, sexo_filho) VALUES (1, 1, 'Luiza de Souza Sobrinho', 'F');

INSERT INTO filho (cod_filho, cod_pai, nome_filho, sexo_filho) VALUES
(2, 1, 'Rafael de Souza Sobrinho', 'F'),
(3, 1, 'Pedro de Souza Sobrinho', 'M'),
(4, 2, 'Juliana da Silva', 'F'),(5, 2, 'Tiago da Silva', 'M'),
(6, 3, 'Marina da Silva', 'F'),(7, 3, 'Daniel da Silva', 'F')


SELECT *
FROM Pai INNER JOIN Filho
ON Pai.Cod_Pai = Filho.Cod_Pai

SELECT Pai.Nome_Pai as Nome_Pai,   -- select banco1.coluna, banco2.coluna from banco1 inner join banco2 on (banco1.coluna = banco2.coluna)
Filho.Nome_Filho as Nome_Filho,
Filho.Sexo_Filho as Sexo
FROM Pai
INNER JOIN Filho
ON (Pai.Cod_Pai = Filho.Cod_Pai);

select * from tb_pai;
select * from tb_filho;

EXEC sp_rename 'pai', 'tb_pai';

EXEC sp_rename 'filho', 'tb_filho';

delete from tb_pai where cod_pai = 1;

alter table tabela_filha ADD cosntraint fk_pai foreign key (pai_id) references tabela_pai(id) on delete restrict;

ALTER TABLE tb_filho
ADD CONSTRAINT cod_pai
FOREIGN KEY (cod_pai)
REFERENCES tb_pai(cod_pai)
ON DELETE CASCADE;

create table tb_notas(id_nota int primary key,
cod_filho Int,
nota int,
foreign key (cod_filho) references tb_filho(cod_filho) on delete cascade);

insert into tb_notas (id_nota, cod_filho, nota) values (1,1,5),(2,1,9),(3,1,5),(4,2,7);

insert into tb_notas (id_nota, cod_filho, nota) values (5,3,5),(6,4,9),(7,3,5),(8,4,7);

select * from tb_notas


SELECT tb_pai.nome_pai AS 'Nome do Pai',
       tb_filho.nome_filho AS 'Nome do Filho',
       tb_notas.nota AS 'Nota do Filho'
FROM tb_pai
INNER JOIN tb_filho
       ON tb_pai.cod_pai = tb_filho.cod_pai
INNER JOIN tb_notas
       ON tb_filho.cod_filho = tb_notas.cod_filho;


-----------------------------------------------------------------------
linux

sqlcmd -S 10.109.72.16 -U sa -P Senai@123 -C

use db_clinica

select * from tb_cliente

select * from tb_endereco


insert into tb_cliente(cod_cliente, Nome_Cliente) values (1, 'Luciano'),(2,'Larissa'),(3,'Juliana'),(4,'Paulo'),(5,'Jessica'),(6,'Pedro'),(7,'Ana Paula'),(8,'Sandro'),
(9,'Lucas'),(10,'Samuel'),(11,'Leticia'),(12,'Carol'),(13,'Henrique'),(14,'Idalina'),(15,'Eduardo'),(16,'Vitor'),(17,'Gustavo'),(18,'Melissa'),(19,'Tamires'),(20,'Rogerio');


INSERT INTO tb_endereco(cod_endereco, cidade_cliente, cod_cliente, UF_cliente, cep_cliente, tipo_logradouro, logradouro)
VALUES
(1, 'São Paulo', 1, 'SP', '01001000', 'Rua', 'Augusta'),
(2, 'Campinas', 2, 'SP', '20010000', 'Avenida', 'Atlântica'),
(3, 'Belo Horizonte', 3, 'MG', '30130000', 'Rua', 'Paraíba'),
(4, 'Curitiba', 4, 'PR', '80010000', 'Avenida', 'Batista'),
(5, 'Americana', 5, 'SP', '90010000', 'Rua', 'José Bonifácio'),
(6, 'Salvador', 6, 'BA', '40010000', 'Avenida', 'Sete de Setembro'),
(7, 'Fortaleza', 7, 'CE', '60010000', 'Rua', 'José Avelino'),
(8, 'Recife', 8, 'PE', '50010000', 'Avenida', 'Dantas Barreto'),
(9, 'Rio de Janeiro', 9, 'RJ', '69010000', 'Rua', 'Rui Barbosa'),
(10, 'Brasília', 10, 'DF', '70010000', 'Avenida', 'Nacional'),
(11, 'Goiânia', 11, 'GO', '74010000', 'Rua', 'Anhanguera'),
(12, 'Florianópolis', 12, 'SC', '88010000', 'Avenida', 'Beira Mar Norte'),
(13, 'Vitória', 13, 'ES', '29010000', 'Rua', 'Sete de Setembro'),
(14, 'Belém', 14, 'PA', '66010000', 'Avenida', 'Presidente Vargas'),
(15, 'São Luís', 15, 'MA', '65010000', 'Rua', 'Portugal'),
(16, 'Maceió', 16, 'AL', '57010000', 'Avenida', 'Dr. Antônio Gomes'),
(17, 'Natal', 17, 'RN', '59010000', 'Travessa', 'Aurora'),
(18, 'João Pessoa', 18, 'PB', '58010000', 'Avenida', 'Epitácio Pessoa'),
(19, 'Campo Grande', 19, 'MS', '79010000', 'Rua', '14 de Julho'),
(20, 'Cuiabá', 20, 'MT', '78010000', 'Avenida', 'Historiador Rubens de Mendonça');


select * from tb_cliente

select * from tb_endereco


SELECT 
    tb_cliente.Nome_Cliente AS 'Nome do Cliente',
    tb_endereco.cidade_cliente AS 'Cidade do Cliente',
    tb_endereco.UF_cliente AS 'UF',
    tb_endereco.cep_cliente as 'Cep',
    tb_endereco.tipo_logradouro AS 'Tipo Logradouro',   
    tb_endereco.logradouro AS 'Logradouro'
FROM tb_cliente
inner JOIN tb_endereco
ON tb_cliente.cod_cliente = tb_endereco.cod_endereco;