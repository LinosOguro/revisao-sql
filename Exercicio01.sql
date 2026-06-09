create database escola
go
use escola

drop table if exists aluno
create table aluno (
	ra int not null,
	nome varchar(100) not null,
	sobreNome varchar(100) not null,
	rua varchar(100) not null,
	numero int not null,
	bairro varchar(100) not null,
	cep char(7) not null,
	telefone char(8) null

	primary key (ra)
)

drop table if exists cursos
create table cursos (
	codigo int not null,
	nome varchar(50) not null,
	cargaHoraria int not null,
	turno varchar(10) not null

	primary key (codigo)
)

drop table if exists disciplina
create table disciplina (
	codigo int not null,
	nome varchar(50) not null,
	cargaHoraria char(1) not null,
	turno varchar(10) not null,
	semestre char(1) not null

	primary key (codigo)
)

INSERT INTO aluno VALUES
(12345,'José','Silva','Almirante Noronha',236,'Jardim São Paulo','1589000','69875287'),
(12346,'Ana','Maria Bastos','Anhaia',1568,'Barra Funda','3569000','25698526'),
(12347,'Mario','Santos','XV de Novembro',1841,'Centro','1020030',NULL),
(12348,'Marcia','Neves','Voluntários da Pátria',225,'Santana','2785090','78964152')

INSERT INTO cursos VALUES
(1, 'Informática', 2800, 'Tarde'),
(2, 'Informática', 2800, 'Noite'),
(3, 'Logística', 2650, 'Tarde'),
(4, 'Logística', 2650, 'Noite'),
(5, 'Plásticos', 2500, 'Tarde'),
(6, 'Plásticos', 2500, 'Noite')

INSERT INTO disciplina VALUES
(1, 'Informática', 4, 'Tarde', 1),
(2, 'Informática', 4, 'Noite', 1),
(3, 'Química', 4, 'Tarde', 1),
(4, 'Química', 4, 'Noite', 1),
(5, 'Banco de Dados I', 2, 'Tarde', 3),
(6, 'Banco de Dados I', 2, 'Noite', 3),
(7, 'Estrutura de Dados', 4, 'Tarde', 4),
(8, 'Estrutura de Dados', 4, 'Noite', 4)

-- Nome e sobrenome, como nome completo dos Alunos Matriculados
select nome + ' ' + sobreNome as nomeCompleto 
from aluno

-- Rua, nº , Bairro e CEP como Endereço do aluno que não tem telefone
select rua + ', ' + cast(numero as varchar(10)) + ', ' + bairro + ' - ' + cep as endereco 
from aluno 
where telefone is null

-- Telefone do aluno com RA 12348
select telefone
from aluno
where ra = '12348'

-- Nome e Turno dos cursos com 2800 horas
select nome, turno
from cursos
where cargaHoraria = 2800

-- O semestre do curso de Banco de Dados I noite
select semestre
from disciplina
where nome = 'Banco de Dados I' and turno = 'noite'