CREATE DATABASE Ex07
GO
USE Ex07

CREATE TABLE Clientes (
    RG VARCHAR(20) NOT NULL,
    CPF VARCHAR(14) NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Logradouro VARCHAR(100),
    Numero INT,

    PRIMARY KEY (CPF)
)

CREATE TABLE Fornecedor (
    Codigo INT NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Logradouro VARCHAR(100),
    Numero INT NULL,
    Pais VARCHAR(50),
    Area INT,
    Telefone VARCHAR(30),
    CNPJ VARCHAR(20) NULL,
    Cidade VARCHAR(100) NULL,
    Transporte VARCHAR(50),
    Moeda VARCHAR(10),

    PRIMARY KEY (Codigo)
)

CREATE TABLE Mercadoria (
    Codigo INT NOT NULL,
    Descricao VARCHAR(100) NOT NULL,
    Preco DECIMAL(10,2) NOT NULL,
    Qtd INT NOT NULL,
    Cod_Fornecedor INT NOT NULL,

    PRIMARY KEY (Codigo),
    FOREIGN KEY (Cod_Fornecedor) REFERENCES Fornecedor(Codigo)
)

CREATE TABLE Pedido (
    NotaFiscal INT NOT NULL,
    Valor DECIMAL(10,2) NOT NULL,
    Data DATE NOT NULL,
    CPF_Cliente VARCHAR(14) NOT NULL,

    PRIMARY KEY (NotaFiscal),
    FOREIGN KEY (CPF_Cliente) REFERENCES Clientes(CPF)
)

INSERT INTO Clientes (RG, CPF, Nome, Logradouro, Numero) VALUES
('29531844', '34519878040', 'Luiz André', 'R. Astorga', 500),
('13514996x', '84984285630', 'Maria Luiza', 'R. Piauí', 174),
('121985541', '23354997310', 'Ana Barbara', 'Av. Jaqueira', 1141),
('23987746x', '43587669920', 'Marcos Alberto', 'R. Quinze', 22)

INSERT INTO Fornecedor
(Codigo, Nome, Logradouro, Numero, Pais, Area, Telefone, CNPJ, Cidade, Transporte, Moeda)
VALUES
(1, 'Clone', 'Av. Nações Unidas', 12000, 'BR', 55, '1141487000', NULL, 'São Paulo', NULL, 'R$'),
(2, 'Logitech', '28th Street', 100, 'USA', 1, '2127695100', NULL, NULL, 'Avião', 'US$'),
(3, 'LG', 'Rod. Castelo Branco', NULL, 'BR', 55, '800664400', '4159978100001', 'Sorocaba', NULL, 'R$'),
(4, 'PcChips', 'Ponte da Amizade', NULL, 'PY', 595, NULL, NULL, NULL, 'Navio', 'US$')

INSERT INTO Mercadoria (Codigo, Descricao, Preco, Qtd, Cod_Fornecedor) VALUES
(10, 'Mouse', 24.00, 30, 1),
(11, 'Teclado', 50.00, 20, 1),
(12, 'Cx. De Som', 30.00, 8, 2),
(13, 'Monitor 17', 350.00, 4, 3),
(14, 'Notebook', 1500.00, 7, 4)

INSERT INTO Pedido (NotaFiscal, Valor, Data, CPF_Cliente) VALUES
(1001, 754.00, '2004-04-04', '34519878040'),
(1002, 350.00, '2004-04-02', '84984285630'),
(1003, 30.00,  '2004-04-02', '23354997310'),
(1004, 1500.00,'2004-04-03', '43587669920')

-------------------------------------------------------------------------------------

-- Pede-se: (Quando o endereço concatenado não tiver número, colocar só o logradouro e o país, quando tiver colocar, também o número)
-- Nota: (CPF deve vir sempre mascarado no formato XXX.XXX.XXX-XX e RG Sempre com um traçao antes do último dígito (Algo como XXXXXXXX-X), mas alguns tem 8 e outros 9 dígitos)
-- FK: Cliente em Pedido - Fornecedor em Mercadoria

-- Consultar 10% de desconto no pedido 1003
select NotaFiscal, Valor,
    Valor * 0.10 AS Desconto,
    Valor * 0.90 AS ValorComDesconto
from Pedido
where NotaFiscal = 1003

-- Consultar 5% de desconto em pedidos com valor maior de R$700,00
select NotaFiscal, Valor,
    Valor * 0.05 AS Desconto,
    Valor * 0.95 AS ValorComDesconto
from Pedido
where Valor > 700

-- Consultar e atualizar aumento de 20% no valor de marcadorias com estoque menor de 10
select Codigo, Descricao, Preco as Preco_Atual, Preco * 1.20 as Novo_Preco
from Mercadoria
where Qtd < 10

update Mercadoria
Set Preco = Preco * 1.20
where Qtd < 10

-- Data e valor dos pedidos do Luiz
select Data, Valor
from Pedido
where CPF_Cliente in (
    select CPF
    from Clientes
    where nome like 'Luiz%'
)

-- CPF, Nome e endereço concatenado do cliente de nota 1004
select substring(CPF,1,3) + '.' +
    substring(CPF,4,3) + '.' +
    substring(CPF,7,3) + '-' +
    substring(CPF,10,2) as CPF,
Nome, Logradouro + ', ' + cast(Numero as varchar(5)) as Numero
from Clientes
where CPF in (
    select CPF_Cliente
    from Pedido
    where NotaFiscal = 1004
)

-- País e meio de transporte da Cx. De som
select Pais, Transporte
from Fornecedor
where Codigo in (
    select Cod_Fornecedor
    from Mercadoria
    where Descricao = 'Cx. De som'
)

-- Nome e Quantidade em estoque dos produtos fornecidos pela Clone
select Descricao as Nome, Qtd 
from Mercadoria
where Cod_Fornecedor in (
    select Codigo
    from Fornecedor
    where Nome = 'Clone'
)

-- Endereço concatenado e telefone dos fornecedores do monitor. (Telefone brasileiro (XX)XXXX-XXXX ou XXXX-XXXXXX (Se for 0800), Telefone Americano (XXX)XXX-XXXX)
select 
case
    when Numero is null
        then Logradouro + ' - ' + Pais
    else Logradouro + ', ' + cast(Numero as varchar(10)) + ' - ' + Pais
end as Endereco,

case 
    when Pais = 'BR' and left(Telefone,4) = '0800'
        then substring(Telefone,1,4) + '-' + substring(Telefone,5,6)

    when Pais = 'BR' 
        then '(' + substring(Telefone,1,2) + ')' +
            substring(Telefone,3,4) + '-' +
            substring(Telefone,7,4)

    when Pais = 'USA'
        then '(' + substring(Telefone,1,3) + ')' +
            substring(Telefone,4,3) + '-' +
            substring(Telefone,7,4)
    else isnull(Telefone,'-')
end as Telefone

from Fornecedor
where Codigo in (
    select Cod_Fornecedor
    from Mercadoria
    where Descricao like 'Monitor%'
)

-- Tipo de moeda que se compra o notebook
select Moeda 
from Fornecedor
where Codigo in (
    select Cod_fornecedor
    from Mercadoria
    where Descricao = 'Notebook'
)

-- Considerando que hoje é 03/02/2019, há quantos dias foram feitos os pedidos e, criar uma coluna que escreva 
-- Pedido antigo para pedidos feitos há mais de 6 meses e pedido recente para os outros
select NotaFiscal, Data, datediff(day, data, '2019-02-03') as Dias,
case    
    when datediff(month, data, '2019-02-03') > 6
        then 'Pedido antigo'
    else 'Pedido recente'
end as Situacao
from Pedido

-- Nome e Quantos pedidos foram feitos por cada cliente
select c.Nome, count(p.NotaFiscal) as Qtd_Pedidos
from Clientes c inner join Pedido p
on c.CPF = p.CPF_Cliente
group by c.Nome

-- RG,CPF,Nome e Endereço dos cliente cadastrados que Não Fizeram pedidos
select left(RG, len(RG)-1) + '-' + right(RG,1) as RG,
    substring(CPF,1,3) + '.' +
    substring(CPF,4,3) + '.' +
    substring(CPF,7,3) + '-' +
    substring(CPF,10,2) as CPF,
    Nome, Logradouro + ', ' + cast(Numero as varchar(10)) as Endereco
from Clientes
where CPF in (
    select CPF_Cliente
    from Pedido
    where CPF_Cliente is null
)