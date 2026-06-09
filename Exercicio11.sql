CREATE DATABASE Ex11;
GO

USE Ex11;
GO

CREATE TABLE PlanoSaude (
    Codigo INT PRIMARY KEY,
    Nome VARCHAR(50) NOT NULL,
    Telefone VARCHAR(20)
);

CREATE TABLE Paciente (
    CPF VARCHAR(11) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Rua VARCHAR(100),
    Numero INT,
    Bairro VARCHAR(50),
    Telefone VARCHAR(20),
    CodigoPlano INT NOT NULL,

    FOREIGN KEY (CodigoPlano)
        REFERENCES PlanoSaude(Codigo)
);

CREATE TABLE Medico (
    Codigo INT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Especialidade VARCHAR(50),
    CodigoPlano INT NOT NULL,

    FOREIGN KEY (CodigoPlano)
        REFERENCES PlanoSaude(Codigo)
);

CREATE TABLE Consulta (
    CodigoMedico INT NOT NULL,
    CPFPaciente VARCHAR(11) NOT NULL,
    DataHora DATETIME NOT NULL,
    Diagnostico VARCHAR(100),

    PRIMARY KEY (CodigoMedico, CPFPaciente, DataHora),

    FOREIGN KEY (CodigoMedico)
        REFERENCES Medico(Codigo),

    FOREIGN KEY (CPFPaciente)
        REFERENCES Paciente(CPF)
);

INSERT INTO PlanoSaude VALUES
(1234, 'Amil', '41599856'),
(2345, 'Sul América', '45698745'),
(3456, 'Unimed', '48759836'),
(4567, 'Bradesco Saúde', '47265897'),
(5678, 'Intermédica', '41415269');

INSERT INTO Paciente VALUES
('85987458920', 'Maria Paula', 'R. Voluntários da Pátria', 589, 'Santana', '98458741', 2345),
('87452136900', 'Ana Julia', 'R. XV de Novembro', 657, 'Centro', '69857412', 5678),
('23659874100', 'João Carlos', 'R. Sete de Setembro', 12, 'República', '74859632', 1234),
('63259874100', 'José Lima', 'R. Anhaia', 768, 'Barra Funda', '96524156', 2345);

INSERT INTO Medico VALUES
(1, 'Claudio', 'Clínico Geral', 1234),
(2, 'Larissa', 'Ortopedista', 2345),
(3, 'Juliana', 'Otorrinolaringologista', 4567),
(4, 'Sérgio', 'Pediatra', 1234),
(5, 'Julio', 'Clínico Geral', 4567),
(6, 'Samara', 'Cirurgião', 1234);

INSERT INTO Consulta VALUES
(1, '85987458920', '2021-02-10 10:30:00', 'Gripe'),
(2, '23659874100', '2021-02-10 11:00:00', 'Pé Fraturado'),
(4, '85987458920', '2021-02-11 14:00:00', 'Pneumonia'),
(1, '23659874100', '2021-02-11 15:00:00', 'Asma'),
(3, '87452136900', '2021-02-11 16:00:00', 'Sinusite'),
(5, '63259874100', '2021-02-11 17:00:00', 'Rinite'),
(4, '23659874100', '2021-02-11 18:00:00', 'Asma'),
(5, '63259874100', '2021-02-12 10:00:00', 'Rinoplastia');

-------------------------------------------------------------------------------------------------

-- Consultar Nome e especialidade dos médicos da Amil
select m.Nome, m.Especialidade
from Medico m inner join PlanoSaude p
on m.CodigoPlano = p.Codigo
where p.Nome = 'Amil'

-- Consultar Nome, Endereço concatenado, Telefone e Nome do Plano de Saúde de todos os pacientes
select pa.Nome, pa.Rua + ', ' + cast(pa.Numero as varchar(10)) + ' - ' + pa.Bairro as Endereco, pa.Telefone, pl.Nome
from Paciente pa inner join PlanoSaude pl
on pa.CodigoPlano = pl.Codigo

-- Consultar Telefone do Plano de  Saúde de Ana Júlia
select pl.Telefone
from Paciente pa inner join PlanoSaude pl
on pa.CodigoPlano = pl.Codigo
where pa.Nome = 'Ana Julia'

-- Consultar Plano de Saúde que não tem pacientes cadastrados
select pl.Nome as Plano, pa.Nome as Paciente
from PlanoSaude pl left join Paciente pa
on pl.Codigo = pa.CodigoPlano
where pa.CodigoPlano is null

-- Consultar Planos de Saúde que não tem médicos cadastrados
select p.Nome as Plano, m.Nome as Medico
from PlanoSaude p left join Medico m
on p.Codigo = m.CodigoPlano
where m.CodigoPlano is null

-- Consultar Data da consulta, Hora da consulta, nome do médico, nome do paciente e diagnóstico de todas as consultas
select c.DataHora, m.Nome as Medico, p.Nome as Paciente, c.Diagnostico
from Consulta c inner join Medico m
on c.CodigoMedico = m.Codigo
inner join Paciente p
on c.CPFPaciente = p.CPF

-- Consultar Nome do médico, data e hora de consulta e diagnóstico de José Lima
select m.Nome as Medico, c.DataHora, c.Diagnostico
from Consulta c inner join Medico m
on c.CodigoMedico = m.Codigo
inner join Paciente p
on c.CPFPaciente = p.CPF
where p.Nome = 'José Lima'

-- Consultar Diagnóstico e Quantidade de consultas que aquele diagnóstico foi dado (Coluna deve chamar qtd)
select Diagnostico, count(Diagnostico) as qtd
from Consulta
group by Diagnostico

-- Consultar Quantos Planos de Saúde que não tem médicos cadastrados
select count(*) as Planos_Sem_Medico
from PlanoSaude p left join Medico m
on p.Codigo = m.CodigoPlano
where m.Codigo is null

--------------------------------------------------------------------------------------------------------------------

-- Alterar o nome de João Carlos para João Carlos da Silva
update Paciente
set Nome = 'João Carlos da Silva'
where nome = 'João Carlos'

select *
from Paciente
where nome like 'João Carlos%'

-- Deletar o plano de Saúde Unimed
delete from PlanoSaude
where nome = 'Unimed'

select *
from PlanoSaude

-- Renomear a coluna Rua da tabela Paciente para Logradouro
exec sp_rename 'Paciente.Rua', 'Logradouro', 'column'

select * from Paciente

-- Inserir uma coluna, na tabela Paciente, de nome data_nasc e inserir os valores (1990-04-18,1981-03-25,2004-09-04 e 1986-06-18) respectivamente
alter table Paciente
add data_nasc date

UPDATE Paciente
SET data_nasc = '1990-04-18'
WHERE CPF = '85987458920';

UPDATE Paciente
SET data_nasc = '1981-03-25'
WHERE CPF = '87452136900';

UPDATE Paciente
SET data_nasc = '2004-09-04'
WHERE CPF = '23659874100';

UPDATE Paciente
SET data_nasc = '1986-06-18'
WHERE CPF = '63259874100';

select * from Paciente
