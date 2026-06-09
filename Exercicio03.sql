CREATE DATABASE Ex03;
GO

USE Ex03;
GO

CREATE TABLE Pacientes (
    cpf BIGINT NOT NULL,
    nome VARCHAR(50) NOT NULL,
    rua VARCHAR(50) NOT NULL,
    numero INT NOT NULL,
    bairro VARCHAR(30) NOT NULL,
    telefone VARCHAR(15) NULL,
    data_nasc DATE NOT NULL,

    PRIMARY KEY (cpf)
);
GO

CREATE TABLE Medico (
    codigo INT NOT NULL,
    nome VARCHAR(50) NOT NULL,
    especialidade VARCHAR(30) NOT NULL,

    PRIMARY KEY (codigo)
);
GO

CREATE TABLE Prontuario (
    data DATE NOT NULL,
    cpf_paciente BIGINT NOT NULL,
    codigo_medico INT NOT NULL,
    diagnostico VARCHAR(100) NOT NULL,
    medicamento VARCHAR(100) NOT NULL,

    PRIMARY KEY (data, cpf_paciente, codigo_medico),
    FOREIGN KEY (cpf_paciente) REFERENCES Pacientes(cpf),
    FOREIGN KEY (codigo_medico) REFERENCES Medico(codigo)
);
GO

INSERT INTO Pacientes
VALUES
(35454562890,'José Rubens','Campos Salles',2750,'Centro','21450998','1954-10-18'),
(29865439810,'Ana Claudia','Sete de Setembro',178,'Centro','97382764','1960-05-29'),
(82176534800,'Marcos Aurélio','Timóteo Penteado',236,'Vila Galvão','68172651','1980-09-24'),
(12386758770,'Maria Rita','Castello Branco',7765,'Vila Rosália',NULL,'1975-03-30'),
(92173458910,'Joana de Souza','XV de Novembro',298,'Centro','21276578','1944-04-24');
GO

INSERT INTO Medico
VALUES
(1,'Wilson Cesar','Pediatra'),
(2,'Marcia Matos','Geriatra'),
(3,'Carolina Oliveira','Ortopedista'),
(4,'Vinicius Araujo','Clínico Geral');
GO

INSERT INTO Prontuario
VALUES
('2020-09-10',35454562890,2,'Reumatismo','Celebra'),
('2020-09-10',92173458910,2,'Rinite Alérgica','Allegra'),
('2020-09-12',29865439810,1,'Inflamação de garganta','Nimesulida'),
('2020-09-13',35454562890,2,'H1N1','Tamiflu'),
('2020-09-15',82176534800,4,'Gripe','Resprin'),
('2020-09-15',12386758770,3,'Braço Quebrado','Dorflex + Gesso');

-- Consultar:
-- Nome e Endereço (concatenado) dos pacientes com mais de 50 anos
select nome, rua + ', ' + cast(numero as varchar(5)) + ' - ' + bairro as endereco
from Pacientes
where DATEDIFF(year, data_nasc, GETDATE()) > 50

-- Qual a especialidade de Carolina Oliveira
select especialidade
from Medico
where nome = 'Carolina Oliveira'

-- Qual medicamento receitado para reumatismo
select medicamento
from Prontuario
where diagnostico = 'Reumatismo'

-- Consultar em subqueries:
-- Diagnóstico e Medicamento do paciente José Rubens em suas consultas
select diagnostico, medicamento
from Prontuario
where cpf_paciente in (
    select cpf
    from Pacientes
    where nome = 'José Rubens'
)

-- Nome e especialidade do(s) Médico(s) que atenderam José Rubens. 
-- Caso a especialidade tenha mais de 3 letras, mostrar apenas as 
-- 3 primeiras letras concatenada com um ponto final (.)
select nome, 
    case 
        when len(especialidade) > 3
            then left(especialidade, 3) + '.'
        else especialidade
    end as especialidade
from Medico
where codigo in (
    select codigo_medico
    from Prontuario
    where cpf_paciente in (
        select cpf 
        from Pacientes
        where nome = 'José Rubens'
    )
)

-- CPF (Com a máscara XXX.XXX.XXX-XX), Nome, Endereço completo (Rua, nº - Bairro), Telefone (Caso nulo, mostrar um traço (-)) dos pacientes do médico Vinicius
select 
    SUBSTRING(CAST(cpf as varchar(11)), 1, 3) + '.' +
    SUBSTRING(CAST(cpf as varchar(11)), 4, 3) + '.' +
    SUBSTRING(CAST(cpf as varchar(11)), 7, 3) + '-' +
    SUBSTRING(CAST(cpf as varchar(11)), 10, 2) as cpf,
    nome,
    rua + ', ' + CAST(numero as varchar(5)) + ' - ' + bairro as endereco,
    case 
        when telefone is null
            then '-'
        else telefone 
    end as telefone
from Pacientes
where cpf in (
    select cpf_paciente
    from Prontuario
    where codigo_medico in (
        select codigo
        from Medico
        where nome like 'Vinicius%'
    )
)

-- Quantos dias fazem da consulta de Maria Rita até hoje
select 
    DATEDIFF(day, data, GETDATE()) as ultima_consulta
from Prontuario
where cpf_paciente in (
    select cpf
    from Pacientes
    where nome = 'Maria Rita'
)

-- Alterar o telefone da paciente Maria Rita, para 98345621
update Pacientes
set telefone = '98345621'
where nome = 'Maria Rita'

select telefone from Pacientes where nome = 'Maria Rita'

-- Alterar o Endereço de Joana de Souza para Voluntários da Pátria, 1980, Jd. Aeroporto
update Pacientes
set rua = 'Voluntários da Pátria', numero = 1980, bairro = 'Jd. Aeroporto'
where nome = 'Joana de Souza'

select rua + ', ' + cast(numero as varchar(5)) + ' - ' + bairro as endereco 
from Pacientes where nome = 'Joana de Souza'