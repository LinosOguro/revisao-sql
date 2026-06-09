create database Ex06
go
use Ex06

CREATE TABLE Motorista (
    Codigo INT NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Idade INT,
    Naturalidade VARCHAR(100),

    PRIMARY KEY (Codigo)
)

CREATE TABLE Onibus (
    Placa VARCHAR(10) NOT NULL,
    Marca VARCHAR(50) NOT NULL,
    Ano INT,
    Descricao VARCHAR(100),

    PRIMARY KEY (Placa)
)

CREATE TABLE Viagem (
    Codigo INT NOT NULL,
    Onibus VARCHAR(10) NOT NULL,
    Motorista INT NOT NULL,
    HoraSaida TIME NOT NULL,
    HoraChegada TIME NOT NULL,
    Destino VARCHAR(100) NOT NULL,

    PRIMARY KEY (Codigo),

    FOREIGN KEY (Onibus) REFERENCES Onibus(Placa),
    FOREIGN KEY (Motorista) REFERENCES Motorista(Codigo)
)

INSERT INTO Motorista VALUES
(12341, 'Julio Cesar', 48, 'São Paulo'),
(12342, 'Mario Carmo', 27, 'Americana'),
(12343, 'Lucio Castro', 53, 'Campinas'),
(12344, 'André Figueiredo', 33, 'São Paulo'),
(12345, 'Luiz Carlos', 23, 'São Paulo');

INSERT INTO Onibus VALUES
('adf0965', 'Mercedes', 1999, 'Leito'),
('bhg7654', 'Mercedes', 2002, 'Sem Banheiro'),
('dtr2093', 'Mercedes', 2001, 'Ar Condicionado'),
('gui7625', 'Volvo', 2001, 'Ar Condicionado');

INSERT INTO Viagem VALUES
(101, 'adf0965', 12343, '10:00', '12:00', 'Campinas'),
(102, 'gui7625', 12341, '07:00', '12:00', 'Araraquara'),
(103, 'bhg7654', 12345, '14:00', '22:00', 'Rio de Janeiro'),
(104, 'dtr2093', 12344, '18:00', '21:00', 'Sorocaba');

-----------------------------------------------------------------------------

-- Consultar, da tabela viagem, todas as horas de chegada e saída, convertidas em formato HH:mm (108) e seus destino
select 
    LEFT(CONVERT(VARCHAR(8), HoraSaida, 108), 5) AS HoraSaida,
    LEFT(CONVERT(VARCHAR(8), HoraChegada, 108), 5) AS HoraChegada,
    Destino
from Viagem

-- Consultar, com subquery, o nome do motorista que viaja para Sorocaba
select nome
from Motorista
where Codigo in (
    select Motorista
    from Viagem
    where Destino = 'Sorocaba'
)

-- Consultar, com subquery, a descrição do ônibus que vai para o Rio de Janeiro
select Descricao
from Onibus
where Placa in (
    select Onibus
    from Viagem
    where Destino = 'Rio de Janeiro'
)

-- Consultar, com Subquery, a descrição, a marca e o ano do ônibus dirigido por Luiz Carlos
select Descricao, Ano, Marca
from Onibus
where Placa in (
    select Onibus
    from Viagem
    where Motorista in (
        select Codigo
        from Motorista
        where nome = 'Luiz Carlos'
    )
)

-- Consultar o nome, a idade e a naturalidade dos motoristas com mais de 30 anos
select Nome, Idade, Naturalidade
from Motorista
where Idade > 30