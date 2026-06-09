CREATE DATABASE Ex02;
GO

USE Ex02;
GO

CREATE TABLE Carro (
    placa CHAR(7) NOT NULL,
    marca VARCHAR(20) NOT NULL,
    modelo VARCHAR(30) NOT NULL,
    cor VARCHAR(20) NOT NULL,
    ano INT NOT NULL,

    PRIMARY KEY (placa)
);
GO

CREATE TABLE Cliente (
    nome VARCHAR(50) NOT NULL,
    logradouro VARCHAR(50) NOT NULL,
    numero INT NOT NULL,
    bairro VARCHAR(30) NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    carro CHAR(7) NOT NULL,

    PRIMARY KEY (carro),
    FOREIGN KEY (carro) REFERENCES Carro(placa)
);
GO

CREATE TABLE Peca (
    codigo INT NOT NULL,
    nome VARCHAR(50) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (codigo)
);
GO

drop table Servico
CREATE TABLE Servico (
    carro CHAR(7) NOT NULL,
    peca INT NOT NULL,
    quantidade INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    data DATE NOT NULL,

    PRIMARY KEY (data, carro, peca),
    FOREIGN KEY (carro) REFERENCES Carro(placa),
    FOREIGN KEY (peca) REFERENCES Peca(codigo)
);
GO

INSERT INTO Carro VALUES
('AFT9087','VW','Gol','Preto',2007),
('DXO9876','Ford','Ka','Azul',2000),
('EGT4631','Renault','Clio','Verde',2004),
('LKM7380','Fiat','Palio','Prata',1997),
('BCD7521','Ford','Fiesta','Preto',1999);
GO

INSERT INTO Cliente VALUES
('João Alves','R. Pereira Barreto',1258,'Jd. Oliveiras','2154-9658','DXO9876'),
('Ana Maria','R. 7 de Setembro',259,'Centro','9658-8541','LKM7380'),
('Clara Oliveira','Av. Nações Unidas',10254,'Pinheiros','2458-9658','EGT4631'),
('José Simões','R. XV de Novembro',36,'Água Branca','7895-2459','BCD7521'),
('Paula Rocha','R. Anhaia',548,'Barra Funda','6958-2548','AFT9087');
GO

INSERT INTO Peca VALUES
(1,'Vela',70),
(2,'Correia Dentada',125),
(3,'Trambulador',90),
(4,'Filtro de Ar',30);
GO

INSERT INTO Servico VALUES
('DXO9876',1,4,280,'2020-08-01'),
('DXO9876',4,1,30,'2020-08-01'),
('EGT4631',3,1,90,'2020-08-02'),
('DXO9876',2,1,125,'2020-08-07');
GO

-- Consultar em Subqueries
-- Telefone do dono do carro Ka, Azul
select telefone
from Cliente
where carro in ( 
    select placa
    from Carro
    where modelo = 'Ka' and cor = 'Azul'
)

-- Endereço concatenado do cliente que fez o serviço do dia 2020-08-02
select logradouro + ', ' + cast(numero as varchar(5)) + ' - ' + bairro as endereco
from Cliente
where carro in (
    select carro
    from Servico
    where data = '2020-08-02'
)

-- Consultar:
-- Placas dos carros de anos anteriores a 2001
select placa
from carro
where ano < 2001

-- Marca, modelo e cor, concatenado dos carros posteriores a 2005
select marca + ' ' + modelo + ' ' + cor as carro
from Carro
where ano > 2005

-- Código e nome das peças que custam menos de R$80,00
select codigo, nome
from Peca
where valor < 80