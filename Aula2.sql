create database db_alunos;

use db_alunos;

create table tb_alunos(
ra int primary key,
	nome varchar(100) not null,
	nota1 decimal(4,2) not null,
	nota2 decimal(4,2) not null,
	faltas int default 0,
	idade int
);



insert into tb_alunos(ra, nome, nota1, nota2, faltas, idade) values (5, 'Luciano',9.50, 10.00, 1, 46),(6,'Eduardo',7.99, 9.55, 2, 36);

update tb_alunos set idade = 22 where ra = 2;


Select * from tb_alunos;

select * from tb_alunos where nota1 >6 and faltas <3;

select * from tb_alunos where nota2<= 7.99 or idade > 90;

select * from tb_alunos where idade not in (5);

select ra, avg(nota1) as media_notas from tb_alunos group by ra;

select count(*) from tb_alunos;

select sum(nota1 + nota2) as Soma_total from tb_alunos;

select * from tb_alunos where ((nota1 > 6) and (faltas <  3));


select * from tb_alunos where nota2 like '%99' order by nome asc;

select * from tb_alunos where nota2 between 8.00 and 9.99 order by nome asc;

select * from tb_alunos where nota2 not between 8.00 and 9.99 order by nome asc;


create table tb_Pai (
cod_pai int not null primary key,
Nome_Pai varchar(50) not null,
Idade_Pai varchar(3) not null);