/*
cometário varias linhas
*/

-- unica linha 

CREATE DATABASE BD_ESCOLA; -- cria o banco

use bd_escola;   -- seleciona qual banco vai usar

create table tb_aluno 
(
	id int primary key IDENTITY,
	nome varchar(100) not null,
	matricula varchar(20) unique not null,
	email varchar(100)
); -- cria a tabela

insert into tb_aluno
	(nome, matricula, email)
	values
	('Paulo de Paula', 10, 'paulo@yahoo.com'),
	('Paulo de Paula', 11, 'pp@yahoo.com'),
	('Ana Oliveira', 12, 'ana@bol.com.br');

select * from tb_aluno;

select nome, matricula, email from tb_aluno;

select nome from tb_aluno;

select matricula from tb_aluno;

create database bd_consulta;

use bd_consulta;

create table tb_paciente
	(
		id int primary key identity,
		cpf int not null,
		nome varchar(50) not null,
		convenio varchar(30) not null,
		telefone int not null,
		idade int not null,
		especialidade varchar(30) not null,
		medico int not null);

insert into tb_paciente (cpf, nome, convenio, telefone, idade, especialidade, medico)
values
	(15255755875, 'Luciano Bravo', 'Unimed', 19992028368, 46, 'cardiologista', 10),
	(12352536552, 'Juliana Bravo', 'Irman', 19992322105, 43, 'ginecologista', 5),
	(12521253254, 'Lucas Silva', 'Sao Lucas', 19991992542, 8, 'pediatra', 7),
	(12542452452, 'Larissa de Freitas', 'Unimed', 1999212452, 16, 'endocrinologista', 3);

insert into tb_paciente (cpf, nome, convenio, telefone, idade, especialidade, medico)
values
	(12425442573, 'Aline Santos', 'Samaritano', 1988024243, 32, 'oftalmologista', 4);

select * from tb_paciente;