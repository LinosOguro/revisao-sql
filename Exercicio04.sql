CREATE DATABASE Loja;
GO

USE Loja;
GO

CREATE TABLE Cliente (
    cpf BIGINT NOT NULL,
    nome VARCHAR(50) NOT NULL,
    telefone VARCHAR(15) NOT NULL,

    PRIMARY KEY (cpf)
);
GO

CREATE TABLE Fornecedor (
    id INT NOT NULL,
    nome VARCHAR(50) NOT NULL,
    logradouro VARCHAR(50) NOT NULL,
    numero INT NOT NULL,
    complemento VARCHAR(30) NULL,
    cidade VARCHAR(30) NOT NULL,

    PRIMARY KEY (id)
);
GO

CREATE TABLE Produto (
    codigo INT NOT NULL,
    descricao VARCHAR(100) NOT NULL,
    fornecedor INT NOT NULL,
    preco DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (codigo),

    FOREIGN KEY (fornecedor)
        REFERENCES Fornecedor(id)
);
GO

CREATE TABLE Venda (
    codigo INT NOT NULL,
    produto INT NOT NULL,
    cliente BIGINT NOT NULL,
    quantidade INT NOT NULL,
    data DATE NOT NULL,

    PRIMARY KEY (codigo, produto, cliente),

    FOREIGN KEY (produto)
        REFERENCES Produto(codigo),

    FOREIGN KEY (cliente)
        REFERENCES Cliente(cpf)
);
GO

INSERT INTO Cliente VALUES
(34578909290,'Julio Cesar','82736541'),
(25186533710,'Maria Antonia','87652314'),
(87627315416,'Luiz Carlos','61289012'),
(79182639800,'Paulo Cesar','90765273');
GO
INSERT INTO Fornecedor VALUES
(1,'LG','Rod. Bandeirantes',70000,'Km 70','Itapeva'),
(2,'Asus','Av. Nações Unidas',10206,'Sala 225','São Paulo'),
(3,'AMD','Av. Nações Unidas',10206,'Sala 1095','São Paulo'),
(4,'Leadership','Av. Nações Unidas',10206,'Sala 87','São Paulo'),
(5,'Inno','Av. Nações Unidas',10206,'Sala 34','São Paulo');
GO
INSERT INTO Produto VALUES
(1,'Monitor 19 pol.',1,449.99),
(2,'Netbook 1GB Ram 4 Gb HD',2,699.99),
(3,'Gravador de DVD - Sata',1,99.99),
(4,'Leitor de CD',1,49.99),
(5,'Processador - Phenom X3 - 2.1GHz',3,349.99),
(6,'Mouse',4,19.99),
(7,'Teclado',4,25.99),
(8,'Placa de Video - Nvidia 9800 GTX - 256MB/256 bit',5,599.99);
GO
INSERT INTO Venda VALUES
(1,1,25186533710,1,'2020-09-03'),
(1,4,25186533710,1,'2020-09-03'),
(1,5,25186533710,1,'2020-09-03'),
(2,6,79182639800,4,'2020-09-06'),
(2,8,87627315416,1,'2020-09-06'),
(3,3,87627315416,1,'2020-09-06'),
(3,7,87627315416,1,'2020-09-06'),
(4,2,34578909290,2,'2020-09-08');

----------------------------------------------------------------------------------

-- Consultar no formato dd/mm/aaaa:
-- Data da Venda 4
select convert(varchar(10), data, 103) as data_venda
from Venda
where codigo = 4

-- Inserir na tabela Fornecedor, a coluna Telefone
-- e os seguintes dados:
-- 1 7216-5371
-- 2 8715-3738
-- 4 3654-6289

alter table Fornecedor
add telefone varchar(10) null

UPDATE Fornecedor
SET telefone = '7216-5371'
WHERE id = 1

UPDATE Fornecedor
SET telefone = '8715-3738'
WHERE id = 2

UPDATE Fornecedor
SET telefone = '3654-6289'
WHERE id = 4

-- Consultar por ordem alfabética de nome, o nome, o enderço concatenado e o telefone de todos os fornecedores
select nome, 
    logradouro + ', ' + cast(numero as varchar(10)) + ' - ' + complemento + ' - ' + cidade as endereco,
    case
        when telefone is null
            then '-'
        else telefone
    end as telefone
from Fornecedor
order by nome

-- Consultar:
-- Produto, quantidade e valor total do comprado por Julio Cesar
select p.descricao as produto, v.quantidade, (v.quantidade * p.preco) as valor_total
from Venda v inner join Produto p
    on v.produto = p.codigo
inner join Cliente c
    on v.cliente = c.cpf
where c.nome = 'Julio Cesar'

-- Data, no formato dd/mm/aaaa e valor total do produto comprado por Paulo Cesar
select convert(varchar(10), v.data, 103) as data, (v.quantidade * p.preco) as valor_total
from Venda v inner join Produto p
    on v.produto = p.codigo
inner join Cliente c
    on v.cliente = c.cpf
where c.nome = 'Paulo Cesar'

-- Consultar, em ordem decrescente, o nome e o preço de todos os produtos. O preço dos produtos já deve sair com R$ antes do valor 
select descricao as nome, 'R$ ' + cast(preco as varchar(20)) as preco
from Produto
order by preco desc