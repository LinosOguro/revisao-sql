CREATE DATABASE Ex08;
GO

USE Ex08;
GO

CREATE TABLE Cliente (
    Codigo INT NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Endereco VARCHAR(150) NOT NULL,
    Telefone VARCHAR(15),
    TelefoneComercial VARCHAR(15),

    PRIMARY KEY (Codigo)
);
GO

CREATE TABLE Categoria (
    Codigo INT NOT NULL,
    Nome VARCHAR(50) NOT NULL,

    PRIMARY KEY (Codigo)
);
GO

CREATE TABLE Tipo (
    Codigo INT NOT NULL,
    Tipo INT NOT NULL,
    Nome VARCHAR(50) NOT NULL,

    PRIMARY KEY (Codigo),

    FOREIGN KEY (Tipo)
        REFERENCES Categoria(Codigo)
);
GO

CREATE TABLE Produto (
    Codigo INT NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Corredor INT NOT NULL,
    Tipo INT NOT NULL,
    Valor DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (Codigo),

    FOREIGN KEY (Corredor)
        REFERENCES Tipo(Codigo),

    FOREIGN KEY (Tipo)
        REFERENCES Categoria(Codigo)
);
GO

CREATE TABLE Venda (
    NotaFiscal INT NOT NULL,
    CodigoCliente INT NOT NULL,
    Valor DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (NotaFiscal),

    FOREIGN KEY (CodigoCliente)
        REFERENCES Cliente(Codigo)
);
GO

INSERT INTO Cliente VALUES
(1,'Luis Paulo','R. XV de Novembro, 100','45657878',NULL),
(2,'Maria Fernanda','R. Anhaia, 1098','27289098','40040090'),
(3,'Ana Claudia','Av. Voluntários da Pátria, 876','21346548',NULL),
(4,'Marcos Henrique','R. Pantojo, 76','51425890','30394540'),
(5,'Emerson Souza','R. Pedro Álvares Cabral, 97','44236545','39389900'),
(6,'Ricardo Santos','Trav. Hum, 10','98789878',NULL);

INSERT INTO Categoria VALUES
(10001,'Pães'),
(10002,'Frios'),
(10003,'Bolacha'),
(10004,'Clorados'),
(10005,'Frutas'),
(10006,'Esponjas'),
(10007,'Massas'),
(10008,'Molhos');

INSERT INTO Tipo VALUES
(101,10001,'Padaria'),
(102,10002,'Calçados'),
(103,10003,'Biscoitos'),
(104,10004,'Limpeza'),
(105,10005,'Frutas'),
(106,10006,'Esponjas'),
(107,10007,'Congelados');

INSERT INTO Produto VALUES
(1001,'Pão de Forma',101,10001,3.50),
(1002,'Presunto',101,10002,2.00),
(1003,'Cream Cracker',103,10003,4.50),
(1004,'Água Sanitária',104,10004,6.50),
(1005,'Maçã',105,10005,0.90),
(1006,'Palha de Aço',106,10006,1.30),
(1007,'Lasanha',107,10007,9.70);

INSERT INTO Venda VALUES
(1234,2,200.00),
(2345,4,156.00),
(3456,6,354.00),
(4567,3,19.00);

--------------------------------------------------------------------

-- Pede-se:
-- Valor da Compra de Luis Paulo
select c.Nome, v.Valor
from Cliente c left join Venda v
on c.Codigo = v.CodigoCliente
where c.Nome = 'Luis Paulo'

-- Valor da Compra de Marcos Henrique
select c.Nome, v.Valor
from Cliente c inner join Venda v
on c.Codigo = v.CodigoCliente
where c.Nome = 'Marcos Henrique'

-- Endereço e telefone do comprador de Nota Fiscal = 4567
select c.Endereco, c.Telefone
from Venda v inner join Cliente c
on c.Codigo = v.CodigoCliente
where v.NotaFiscal = '4567'

-- Valor da mercadoria cadastrada do tipo " Pães"
select p.Valor
from Categoria c inner join Produto p
on c.Codigo = p.Tipo
where c.Nome like '%Pães%'

-- Nome do corredor onde está a Lasanha
select t.Nome
from Tipo t inner join Produto p
on t.Tipo = p.Tipo
where p.Nome like '%Lasanha%'

-- Nome do corredor onde estão os clorados
select t.Nome
from Tipo t inner join Categoria c
on t.Tipo = c.Codigo
where c.Nome like '%Clorados%'
