CREATE DATABASE Ex10;
GO

USE Ex10;
GO

CREATE TABLE Medicamentos (
    Codigo INT NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Apresentacao VARCHAR(50) NOT NULL,
    UnidadeCadastro VARCHAR(30) NOT NULL,
    PrecoProposto DECIMAL(10,3) NOT NULL,

    PRIMARY KEY (Codigo)
);
GO

CREATE TABLE Cliente (
    CPF BIGINT NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Rua VARCHAR(100) NOT NULL,
    Numero INT NOT NULL,
    Bairro VARCHAR(50) NOT NULL,
    Telefone VARCHAR(15) NOT NULL,

    PRIMARY KEY (CPF)
);
GO

CREATE TABLE Venda (
    NotaFiscal INT NOT NULL,
    CPF_Cliente BIGINT NOT NULL,
    Codigo_Medicamento INT NOT NULL,
    Quantidade INT NOT NULL,
    ValorTotal DECIMAL(10,2) NOT NULL,
    Data DATE NOT NULL,

    PRIMARY KEY (NotaFiscal, Codigo_Medicamento),

    FOREIGN KEY (CPF_Cliente)
        REFERENCES Cliente(CPF),

    FOREIGN KEY (Codigo_Medicamento)
        REFERENCES Medicamentos(Codigo)
);
GO

INSERT INTO Medicamentos VALUES
(1,'Acetato de medroxiprogesterona','150 mg/ml','Ampola',6.700),
(2,'Aciclovir','200mg/comp.','Comprimido',0.280),
(3,'Ácido Acetilsalicílico','500mg/comp.','Comprimido',0.035),
(4,'Ácido Acetilsalicílico','100mg/comp.','Comprimido',0.030),
(5,'Ácido Fólico','5mg/comp.','Comprimido',0.054),
(6,'Albendazol','400mg/comp. mastigável','Comprimido',0.560),
(7,'Alopurinol','100mg/comp.','Comprimido',0.080),
(8,'Amiodarona','200mg/comp.','Comprimido',0.200),
(9,'Amitriptilina(Cloridrato)','25mg/comp.','Comprimido',0.220),
(10,'Amoxicilina','500mg/cáps.','Cápsula',0.190);

INSERT INTO Cliente VALUES
(34390898700,'Maria Zélia','Anhaia',65,'Barra Funda','92103762'),
(21345986290,'Roseli Silva','XV. De Novembro',987,'Centro','82198763'),
(86927981825,'Carlos Campos','Voluntários da Pátria',1276,'Santana','98172361'),
(31098120900,'João Perdizes','Carlos de Campos',90,'Pari','61982371');

INSERT INTO Venda VALUES
(31501,86927981825,10,3,0.57,'2020-11-01'),
(31501,86927981825,2,10,2.80,'2020-11-01'),
(31501,86927981825,5,30,1.05,'2020-11-01'),
(31501,86927981825,8,30,6.60,'2020-11-01'),
(31502,34390898700,8,15,3.00,'2020-11-01'),
(31502,34390898700,2,10,2.80,'2020-11-01'),
(31502,34390898700,9,10,2.20,'2020-11-01'),
(31503,31098120900,1,20,134.00,'2020-11-02');

---------------------------------------------------------------------------------------

-- Consultar
-- Nome, apresentação, unidade e valor unitário dos remédios que ainda não foram vendidos. Caso a unidade de cadastro seja comprimido, mostrar Comp.
select m.Nome, m.Apresentacao,
case
    when m.UnidadeCadastro = 'Comprimido'
        then 'Comp.'
    else m.UnidadeCadastro
end as UnidadeCadastro,
    m.PrecoProposto
from Medicamentos m left join Venda v
on m.Codigo = v.Codigo_Medicamento
where v.Codigo_Medicamento is null

-- Nome dos clientes que compraram Amiodarona
select c.Nome, m.Nome
from Cliente c inner join Venda v
on c.CPF = v.CPF_Cliente 
    inner join Medicamentos m
on v.Codigo_Medicamento = m.Codigo
where m.Nome = 'Amiodarona'

-- CPF do cliente, endereço concatenado, nome do medicamento (como nome de remédio),  apresentação do remédio, unidade, preço proposto, 
-- quantidade vendida e valor total dos remédios vendidos a Maria Zélia
select c.CPF, c.Rua + ', ' + cast(c.Numero as varchar(10)) + ' - ' + c.Bairro as Endereco, 
    m.nome as Nome_Remedio, m.Apresentacao, m.UnidadeCadastro, m.PrecoProposto, v.Quantidade, v.ValorTotal
from Cliente c inner join Venda v
on c.CPF = v.CPF_Cliente 
    inner join Medicamentos m
on v.Codigo_Medicamento = m.Codigo
where c.Nome = 'Maria Zélia'

-- Data de compra, convertida, de Carlos Campos
select convert(varchar(10), v.Data, 103) as Data
from Venda v inner join Cliente c
on v.CPF_Cliente = c.CPF
where c.Nome like 'Carlos Campos'

-- Alterar o nome da Amitriptilina(Cloridrato) para Cloridrato de Amitriptilina
update Medicamentos
set Nome = 'Cloridrato de Amitriptilina'
where Nome = 'Amitriptilina(Cloridrato)'