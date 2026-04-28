-- 1. Criação das Tabelas
CREATE TABLE Categorias_Locadora (
    categoria_veiculo_id INT PRIMARY KEY AUTO_INCREMENT,
    nome_categoria_veiculo VARCHAR(150) NOT NULL,
    valor_diaria DECIMAL(10,2) NOT NULL
);

CREATE TABLE Clientes_Locadora (
    cliente_id INT PRIMARY KEY AUTO_INCREMENT,
    nome_cliente VARCHAR(50),
    cpf_cliente VARCHAR(11) UNIQUE, -- Alterado para VARCHAR para não perder zeros à esquerda
    telefone_cliente VARCHAR(50),
    email_cliente VARCHAR(100),
    endereco_cliente VARCHAR(100)
);

CREATE TABLE Funcionarios_Locadora (
    funcionario_id INT PRIMARY KEY AUTO_INCREMENT,
    nome_funcionario VARCHAR(50),
    cargo_funcionario VARCHAR(50),
    telefone_funcionario VARCHAR(50),
    email_funcionario VARCHAR(50)
);

CREATE TABLE Veiculos_Locadora (
    veiculo_id INT PRIMARY KEY AUTO_INCREMENT,
    placa_veiculo CHAR(20) NOT NULL UNIQUE,
    marca_veiculo VARCHAR(50),
    modelo_veiculo VARCHAR(50),
    ano_veiculo INT,
    categoria_id INT,
    status ENUM('Disponível', 'Alugado', 'Manutenção') DEFAULT 'Disponível',
    FOREIGN KEY (categoria_id) REFERENCES Categorias_Locadora(categoria_veiculo_id)
);

CREATE TABLE Locacoes_Locadora (
    locacao_id INT PRIMARY KEY AUTO_INCREMENT,
    cliente_id INT,
    veiculo_id INT,
    funcionario_id INT,
    data_locacao DATE NOT NULL,
    data_devolucaoprevista DATE NOT NULL,
    data_devolucaoreal DATE,
    valor_total DECIMAL(10,2),
    
    FOREIGN KEY (cliente_id) REFERENCES Clientes_Locadora(cliente_id),
    FOREIGN KEY (veiculo_id) REFERENCES Veiculos_Locadora(veiculo_id),
    FOREIGN KEY (funcionario_id) REFERENCES Funcionarios_Locadora(funcionario_id)
);

CREATE TABLE Pagamentos_Locadora (
    pagamento_id INT PRIMARY KEY AUTO_INCREMENT,
    locacao_id INT NOT NULL,
    data_pagamento DATE NOT NULL,
    valor_pago DECIMAL(10,2),
    metodo_pagamento VARCHAR(20) CHECK (metodo_pagamento IN ('Cartão','Dinheiro','Pix', 'Boleto')),
    FOREIGN KEY (locacao_id) REFERENCES Locacoes_Locadora(locacao_id)
);

-- Esse erro aconteceu porque o campo cpf_cliente no seu código original estava definido como INT
-- Como foi resolvido:

ALTER TABLE Clientes_Locadora 
MODIFY COLUMN cpf_cliente VARCHAR(11);

-- 2. Inserção de Dados (Nomes de tabelas e colunas corrigidos)

INSERT INTO Clientes_Locadora (nome_cliente, cpf_cliente, telefone_cliente, email_cliente, endereco_cliente) VALUES
('João Silva', '12345678901', '11987654321', 'joao.silva@email.com', 'Rua A, 100 - São Paulo'),
('Maria Souza', '23456789012', '11965432109', 'maria.souza@email.com', 'Av. B, 200 - Rio de Janeiro'),
('Carlos Pereira', '34567890123', '21988887777', 'carlos.pereira@email.com', 'Rua C, 300 - Belo Horizonte'),
('Ana Oliveira', '45678901234', '31977776666', 'ana.oliveira@email.com', 'Rua D, 400 - Curitiba'),
('Fernanda Lima', '56789012345', '41999998888', 'fernanda.lima@email.com', 'Av. E, 500 - Porto Alegre');

INSERT INTO Categorias_Locadora (nome_categoria_veiculo, valor_diaria) VALUES
('Econômico', 120.00),
('SUV', 220.00),
('Luxo', 400.00),
('Utilitário', 180.00);

INSERT INTO Veiculos_Locadora (placa_veiculo, marca_veiculo, modelo_veiculo, ano_veiculo, categoria_id, status) VALUES
('ABC1234', 'Fiat', 'Argo', 2020, 1, 'Disponível'),
('DEF5678', 'Chevrolet', 'Onix', 2021, 1, 'Disponível'),
('GHI9012', 'Toyota', 'Hilux', 2022, 4, 'Disponível'),
('JKL3456', 'Honda', 'HR-V', 2021, 2, 'Alugado'),
('MNO7890', 'BMW', '320i', 2022, 3, 'Disponível'),
('PQR2345', 'Jeep', 'Compass', 2021, 2, 'Disponível');

INSERT INTO Funcionarios_Locadora (nome_funcionario, cargo_funcionario, telefone_funcionario, email_funcionario) VALUES
('Paulo Mendes', 'Atendente', '11955554444', 'paulo.mendes@locadora.com'),
('Juliana Rocha', 'Gerente', '21944443333', 'juliana.rocha@locadora.com'),
('Roberto Alves', 'Mecânico', '31933332222', 'roberto.alves@locadora.com');

INSERT INTO Locacoes_Locadora (cliente_id, veiculo_id, funcionario_id, data_locacao, data_devolucaoprevista, data_devolucaoreal, valor_total) VALUES
(1, 1, 1, '2025-08-01', '2025-08-05', '2025-08-05', 480.00),
(2, 4, 1, '2025-08-02', '2025-08-06', NULL, 880.00),
(3, 3, 2, '2025-08-03', '2025-08-07', '2025-08-08', 900.00),
(4, 5, 2, '2025-08-04', '2025-08-06', '2025-08-06', 800.00);

INSERT INTO Pagamentos_Locadora (locacao_id, data_pagamento, valor_pago, metodo_pagamento) VALUES
(1, '2025-08-05', 480.00, 'Cartão'),
(2, '2025-08-02', 880.00, 'Pix'),
(3, '2025-08-08', 900.00, 'Dinheiro'),
(4, '2025-08-06', 800.00, 'Cartão');

/* Consultas Básicas (SELECT + WHERE)

1 - Liste todos os clientes cadastrados.
2 - Mostre apenas os veículos que estão disponíveis.
3 - Exiba os nomes e telefones dos funcionários que são Gerentes.
4 - Liste os veículos da categoria SUV.
5 - Mostre todos os clientes que moram em São Paulo.
*/

SELECT * FROM Clientes_Locadora;

SELECT * FROM Veiculos_Locadora 
WHERE STATUS LIKE '%Disponivel%';

SELECT * FROM Funcionarios_Locadora  
WHERE cargo_funcionario LIKE '%gerente%';

SELECT 
    V.modelo_veiculo, 
    V.placa_veiculo, 
    C.nome_categoria_veiculo, 
    C.preco_diaria
FROM Veiculos_Locadora V
INNER JOIN Categorias_Locadora C 
    ON V.categoria_id = C.categoria_veiculo_id
WHERE C.nome_categoria_veiculo = 'SUV';

-- consultando status disponível

SELECT 
    V.modelo_veiculo, 
    V.placa_veiculo, 
    V.status,
    C.nome_categoria_veiculo, 
    C.preco_diaria
FROM Veiculos_Locadora V
INNER JOIN Categorias_Locadora C 
    ON V.categoria_id = C.categoria_veiculo_id
WHERE C.nome_categoria_veiculo = 'SUV' 
  AND V.status = 'Disponível';
  
SELECT * FROM Clientes_Locadora
WHERE logradouro LIKE '%São Paulo%';

-- consulta com erro

SELECT * FROM Pagamentos_Locadora
FULL JOIN Locacoes_Locadora
ON Pagamentos_Locadora.locacao_id = Locacoes_Locadora.locacao_id;

-- correção do google

SELECT * 
FROM Pagamentos_Locadora
LEFT JOIN Locacoes_Locadora ON Pagamentos_Locadora.locacao_id = Locacoes_Locadora.locacao_id
UNION
SELECT * 
FROM Pagamentos_Locadora
RIGHT JOIN Locacoes_Locadora ON Pagamentos_Locadora.locacao_id = Locacoes_Locadora.locacao_id
LIMIT 0, 1000;

/*
ALTER TABLE – adicionar colunas
Adicione à tabela Clientes um campo DataNascimento (tipo DATE).
*/

ALTER TABLE Clientes_Locadora 
ADD COLUMN data_nasc DATE;

/*
Na tabela Veiculos, adicione uma coluna Cor (VARCHAR(20)).
*/

ALTER TABLE Veiculos_Locadora 
ADD COLUMN cor VARCHAR (20);

/*
ALTER TABLE – modificar colunas
Altere a coluna Telefone da tabela Clientes para aceitar até 30 caracteres.
*/

ALTER TABLE Clientes_Locadora 
MODIFY COLUMN telefone_cliente VARCHAR(30);

/*
Modifique a coluna Cargo da tabela Funcionarios para aceitar até 100 caracteres.
*/

ALTER TABLE Funcionarios_Locadora 
MODIFY COLUMN cargo_funcionario VARCHAR (100);

/*
ALTER TABLE – renomear colunas
Renomeie a coluna Endereco da tabela Clientes para Logradouro.
*/

ALTER TABLE Clientes_Locadora 
RENAME COLUMN endereco_cliente TO logradouro;

/*
Renomeie a coluna ValorDiaria da tabela Categorias para PrecoDiaria.
*/

ALTER TABLE Categorias_Locadora 
RENAME COLUMN valor_diaria TO preco_diaria;

/* 
ou
*/

ALTER TABLE Categorias_Locadora 
CHANGE COLUMN valor_diaria preco_diaria DECIMAL(10,2);

/* 
ALTER TABLE – constraints
Crie uma chave estrangeira que relacione a coluna cliente_id da tabela Locacoes_Locadora com a tabela Clientes_Locadora (caso ainda não tenha).
*/

ALTER TABLE Locacoes_Locadora 
ADD CONSTRAINT FOREIGN KEY (cliente_id) 
REFERENCES Clientes_Locadora (cliente_id);

/*
Adicione uma coluna CNH (carteira de habilitação) na tabela Clientes que seja única.
*/

ALTER TABLE Clientes_Locadora 
ADD COLUMN CNH VARCHAR (20) UNIQUE;

/*
ALTER TABLE – remover elementos
Remova a coluna Cor da tabela Veiculos.
*/

ALTER TABLE Veiculos_Locadora 
DROP COLUMN cor;

/*
Remova a constraint de unicidade da coluna Placa em Veiculos.
*/

ALTER TABLE Veiculos_Locadora 
DROP INDEX placa_veiculo;

-- ou 

ALTER TABLE Veiculos_Locadora 
DROP CONSTRAINT placa_veiculo;

SHOW INDEX FROM Veiculos_Locadora;

/*
Exclua a coluna Email da tabela Funcionarios.
*/

ALTER TABLE Funcionarios_Locadora
DROP COLUMN email_funcionario;

-- EXEMPLO

SELECT L.LOCACAOID, C.NOME AS CLIENTE, modelo_veiculo AS VEICULO, L.DATALOCACAO
FROM LOCACOES L
JOIN CLIENTES C ON L.CLIENTEID = C.CLIENTEID
JOIN VEICULOS V ON L.VEICULOID = V.VEICULOID;

/*
JOINs (Relacionamentos)
Liste todas as locações com: nome do cliente, veículo alugado e data da locação.
*/

SELECT L.locacao_id, 
C.nome_cliente AS cliente, 
V.modelo_veiculo AS Veiculo, 
L.data_locacao

-- listar as colunas (acima) oque o enunciado pede

FROM Locacoes_Locadora L
JOIN Clientes_Locadora C ON L.cliente_id = C.cliente_id
-- na tabela locaçoes e na clientes o id tem que ser o mesmo
JOIN Veiculos_Locadora V ON L.veiculo_id = V.veiculo_id;

-- na tabela veículos e na tabela locacoes o id tem que ser o mesmo
/*
Mostre todas as locações e o nome do funcionário responsável.
*/

SELECT L.locacao_id,
C.nome_cliente AS CLIENTE,
V.MODELO AS VEICULO,
L.DATALOCACAO,
F.nome_funcionario AS FUNCIONARIO
FROM Locacoes_Locadora L
JOIN Clientes_Locadora C ON C.CLIENTEID = L.CLIENTEID
JOIN Veiculos_Locadora V ON L.VEICULOID = V.VEICULOID
JOIN Funcionarios_Locadora F ON L.funcionario_id = F.funcionario_id;

/*
--corrigir acima
/*

Exiba os pagamentos realizados, mostrando o cliente, o veículo e o método de pagamento.
*/
-- errado 

SELECT P.pagamento_id, 
C.nome_cliente AS cliente, 
V.modelo_veiculo AS Veiculo, 
P.metodo_pagamento
FROM Pagamentos_Locadora P
JOIN Clientes_Locadora C ON P.cliente_id = P.cliente_id
JOIN Veiculos_Locadora V ON P.veiculo_id = P.veiculo_id
JOIN metodo_pagamento M ON P.pagamento_id = P.pagamento_id;

-- corrigido

SELECT 
    P.PagamentoID,
    P.ValorPago,
    P.Metodo,
    P.DataPagamento,
    C.nome_cliente AS cliente, 
    V.modelo_veiculo AS Veiculo
    FROM Pagamentos_Locadora P
	JOIN Locacoes_Locadora L ON P.locacao_id = L.locacao_id
	JOIN Clientes_Locadora C ON L.cliente_id = C.cliente_id
	JOIN Veiculos_Locadora V ON L.veiculo_id = V.veiculo_id;
     
/*
O que foi corrigido:
Caminho dos dados: Para chegar ao cliente e ao veículo, primeiro passamos pela tabela Locacoes_Locadora usando o locacao_id.
Condições de Junção: Ajustado para comparar as chaves estrangeiras com as chaves primárias (ex: L.cliente_id = C.cliente_id).
Remoção do JOIN extra: Removi o JOIN metodo_pagamento, pois, conforme seu CREATE TABLE, o método de pagamento é apenas uma coluna de texto dentro da tabela de Pagamentos, e não uma tabela separada.
*/

/*
Liste os veículos que já foram alugados pelo menos uma vez.
*/

SELECT 
V.Modelo,
COUNT (L.VEICULOID)
FROM Veiculos_Locadora V
JOIN Locacoes_Locadora L ON VEICULOID = L.VEICULOID
GROUP BY MODELO;

/*
Liste os clientes que ainda não devolveram o carro (data_devolucaoreal é NULL).
*/
-- errado

SELECT 
	L.locacao_id,
	C.nome_cliente AS cliente,
    L.data_locacao,
    L.data_devolucaoprevista,
    L.data_devolucaoreal
FROM Locacoes_Locadora L 
JOIN Clientes_Locadora C ON C.cliente_id = L.cliente_id
WHERE data_devolucaoreal IS NULL;

-- corrigido

SELECT 
    V.modelo_veiculo, 
    COUNT(L.veiculo_id) AS total_locacoes
FROM Veiculos_Locadora V
JOIN Locacoes_Locadora L ON V.veiculo_id = L.veiculo_id
GROUP BY V.modelo_veiculo
LIMIT 0, 1000;

-- o que foi corrigido: Nome da Coluna: Na tabela Veiculos_Locadora, a coluna se chama modelo_veiculo (e não apenas Modelo).
-- Ambiguidade/Nomes: O erro 1054 diz que V.Modelo não existe. Além disso, as colunas de ID que você definiu usam underline (veiculo_id).
-- No seu código original, havia um espaço entre COUNT e o parêntese (L.VEICULOID). Em algumas configurações do MySQL, isso também gera erro de sintaxe. Mantenha sempre o COUNT() colado.

-- ======================
-- INSERINDO MAIS CLIENTES
-- ======================
INSERT INTO Clientes_Locadora (nome_cliente, cpf_cliente, telefone_cliente, email_cliente) VALUES
('Carla Mendes', '22233344455', '(11) 98876-5432', 'carla.mendes@email.com'),
('Lucas Pereira', '33344455566', '(21) 97654-3210', 'lucas.pereira@email.com'),
('Fernanda Oliveira', '44455566677', '(41) 98765-9876', 'fernanda.oliveira@email.com'),
('Roberto Silva', '55566677788', '(31) 98989-1234', 'roberto.silva@email.com'),
('Ana Costa', '66677788899', '(19) 98444-2233', 'ana.costa@email.com');

SELECT * FROM Clientes_Locadora;

-- ======================
-- INSERINDO MAIS FUNCIONÁRIOS
-- ======================
INSERT INTO Funcionarios_Locadora (nome_funcionario, cargo_funcionario, telefone_funcionario) VALUES
('Patrícia Gomes', 'Atendente', '(11) 97777-1122'),
('João Batista', 'Gerente', '(21) 98888-3344'),
('Sofia Martins', 'Mecânico', '(31) 96666-5566'),
('Bruno Ferreira', 'Atendente', '(41) 95555-7788');

SELECT * FROM Funcionarios_Locadora;

-- ======================
-- INSERINDO CATEGORIAS DE VEÍCULOS
-- ======================
INSERT INTO Categorias_Locadora (nome_categoria_veiculo, preco_diaria) VALUES
('Sedan', 150.00),
('Hatch', 120.00),
('Pick-up', 220.00),
('Elétrico', 300.00),
('Minivan', 180.00),
('Conversível', 350.00);

SELECT * FROM Categorias_Locadora;

-- ======================
-- INSERINDO MAIS VEÍCULOS (com coluna Status)
-- ======================
INSERT INTO Veiculos_Locadora (placa_veiculo, marca_veiculo, modelo_veiculo, ano_veiculo, categoria_id, status) VALUES
('Chevrolet', 'Onix', 'ABC1D23', 2021, 6, 'Disponivel'),-- Hatch
('Toyota', 'Hilux', 'XYZ9E88', 2020, 7, 'Disponivel'),-- Pick-up
('Tesla', 'Tesla Model 3', 'TESL123', 2022, 8, 'Disponivel'),-- Elétrico
('Toyota', 'Corolla', 'KLM5F67', 2022, 5, 'Disponivel'),-- Sedan
('Jeep', 'Compass', 'JHK8P90', 2021, 2, 'Disponivel'),-- SUV
('Honda', 'Civic', 'GHJ3L45', 2023, 5, 'Disponivel'),-- Sedan
('Fiat', 'Strada', 'AAA9Z99', 2021, 7, 'Disponivel');-- Pick-up

SELECT * FROM Veiculos_Locadora;

-- ======================
-- INSERINDO MAIS LOCAÇÕES
-- ======================
INSERT INTO Locacoes_Locadora (cliente_id, veiculo_id, funcionario_id, data_locacao, data_devolucaoprevista, data_devolucaoreal, valor_total) VALUES
(6, 7, 2, '2025-01-15','2025-01-20', '2025-01-20', 500.00),-- Lucas alugou Onix
(7, 8, 5, '2025-02-01', '2025-02-10', '2025-02-10', 1500.00),-- Fernanda alugou Hilux
(8, 9, 6, '2025-02-05', '2025-02-07', '2025-02-07', 800.00),-- Roberto alugou Tesla
(9, 10, 1, '2025-03-01', '2025-03-05', '2025-03-05', 700.00),-- Ana alugou Corolla
(6, 11, 4, '2025-03-10', '2025-03-15', '2025-03-15', 1200.00);-- Lucas alugou Compass

SELECT * FROM Locacoes_Locadora;

-- ======================
-- INSERINDO MAIS PAGAMENTOS
-- ======================
INSERT INTO Pagamentos_Locadora (locacao_id, data_pagamento, valor_pago, metodo_pagamento) VALUES
(5,'2025-01-15', 500.00, 'Cartão' ),
(6,'2025-02-01', 1500.00,'Boleto'),
(7,'2025-02-05', 800.00,'Pix'),
(8,'2025-03-01', 700.00,'Cartão'),
(9,'2025-03-10', 1200.00,'Pix');

SELECT * FROM Pagamentos_Locadora;

-- Atualizando endereços dos últimos 5 clientes
UPDATE Clientes_Locadora
SET logradouro = 'Rua das Flores, 123 - Centro, São Paulo - SP'
WHERE cliente_id = 6; -- Carla Mendes

UPDATE Clientes_Locadora
SET logradouro = 'Avenida Atlântica, 890 - Copacabana, Rio de Janeiro - RJ'
WHERE cliente_id = 7; -- Lucas Pereira

UPDATE Clientes_Locadora
SET logradouro = 'Rua XV de Novembro, 456 - Centro, Curitiba - PR'
WHERE cliente_id = 8; -- Fernanda Oliveira

UPDATE Clientes_Locadora
SET logradouro = 'Avenida Afonso Pena, 321 - Savassi, Belo Horizonte - MG'
WHERE cliente_id = 9; -- Roberto Silva

UPDATE Clientes_Locadora
SET logradouro = 'Rua das Palmeiras, 210 - Jardim Paulista, Campinas - SP'
WHERE cliente_id = 10; -- Ana Costa

SELECT * FROM  Clientes_Locadora;

-- AGREGAÇÕES

-- mostre a quantidade total de veiculos cadastrados

SELECT
	COUNT(*)
FROM Veiculos_Locadora;    

-- quantos veiculos por marca

SELECT
marca_veiculo,
COUNT(*) AS TOTAL_MARCA
FROM Veiculos_Locadora
GROUP BY marca_veiculo
ORDER BY TOTAL_MARCA DESC;

-- QUANTAS LOCAÇÕES CADA CLIENTE REALIZOU

SELECT
C.nome_cliente as CLIENTE,
	COUNT(L.cliente_id)
FROM Clientes_Locadora
LEFT JOIN Locacoes_Locadora
ON C.cliente_id = L.cliente_id
GROUP BY Clientes_Locadora;

DESCRIBE Clientes_Locadora

-- CALCULE A MEDIA DO VALOR DAS LOCAÇOES

SELECT
AVG (valor_total)
FROM Locacoes_Locadora;

-- CORRIGIDO O BUG    

SELECT AVG(valor_total) 
AS Total_Media_Valor_Locacoes
FROM Locacoes_Locadora;
/*
-- CORRIGIDO COM ARREDONDAMENTO E CABEÇALHO MÉDIA FATURAMENTO
*/
SELECT 
    ROUND(AVG(valor_total), 2) AS Valor_Media_Faturamento_Locacoes_R$
FROM Locacoes_Locadora;

-- faturamento total por categoria de veiculo
-- ERRADO 

SELECT
C.categoria_veiculo_id AS Categoria,
	SUM(L.valor_total) AS FATURAMENTO_TOTAL
FROM Locacoes_Locadora L
JOIN Veiculos_Locadora V
ON L.veiculo_id = V.veiculo_id
JOIN Categorias_Locadora C
ON V.categoria_veiculo_id = C.categoria_veiculo_id
GROUP BY Categorias_Locadora
ORDER BY FATURAMENTO_TOTAL ASC;

-- CORRIGIDO

SELECT 
    C.nome_categoria_veiculo AS Categoria, 
    SUM(L.valor_total) AS FATURAMENTO_TOTAL
FROM Locacoes_Locadora L
JOIN Veiculos_Locadora V ON L.veiculo_id = V.veiculo_id
JOIN Categorias_Locadora C ON V.categoria_id = C.categoria_veiculo_id
GROUP BY C.nome_categoria_veiculo
ORDER BY FATURAMENTO_TOTAL ASC;

--  O erro aconteceu porque, na tabela Veiculos_Locadora, a coluna se chama categoria_id, mas na tabela Categorias_Locadora, ela se chama categoria_veiculo_id.
-- Além disso, no seu GROUP BY, você deve usar o nome da coluna ou o apelido (alias) corretamente.

DESCRIBE Veiculos_Locadora;

-- EXIBA O FUNCIONÁRIO QUE FEZ MAIS LOCAÇÃO

SELECT
F.nome_funcionario AS Funcionarios_Locadora,
COUNT(L.funcionario_id) AS QTD_LOCAÇÕES
FROM Locacoes_Locadora AS L
JOIN Funcionarios_Locadora AS F
ON L.funcionario_id = F.funcionario_id
GROUP BY Funcionarios_Locadora;

-- 10. Mostre todos os clientes que moram em São Paulo.

SELECT * FROM Clientes_Locadora
WHERE logradouro LIKE '%São Paulo%';

-- 11. Liste os veículos que já foram alugados pelo menos uma vez.

SELECT 
V.modelo_veiculo,
COUNT(L.veiculo_id)
FROM Veiculos_Locadora V
JOIN Locacoes_Locadora L ON V.veiculo_id = L.veiculo_id
GROUP BY modelo_veiculo;

-- 12. Calcule a média de valor das locações.

SELECT 
    ROUND(AVG(valor_total), 2) AS Media_Faturamento_Locacoes
FROM Locacoes_Locadora;

-- 13. Mostre o faturamento total por categoria de veículo.

SELECT 
    C.nome_categoria_veiculo AS Categoria, 
    SUM(L.valor_total) AS FATURAMENTO_TOTAL
FROM Locacoes_Locadora L
JOIN Veiculos_Locadora V ON L.veiculo_id = V.veiculo_id
JOIN Categorias_Locadora C ON V.categoria_id = C.categoria_veiculo_id
GROUP BY C.nome_categoria_veiculo
ORDER BY FATURAMENTO_TOTAL ASC;

-- 14. Exiba o funcionário que mais registrou locações.

SELECT
	F.nome_funcionario AS Funcionarios_Locadora,
	COUNT(L.funcionario_id) AS QTD_LOCAÇÕES
FROM Locacoes_Locadora AS L
JOIN Funcionarios_Locadora AS F
ON L.funcionario_id = F.funcionario_id
GROUP BY Funcionarios_Locadora;

-- 15. Crie uma consulta que mostre o ranking de categorias mais alugadas (em ordem decrescente).

SELECT 
    C.nome_categoria_veiculo AS Categoria, 
    COUNT(C.nome_categoria_veiculo) AS Quantidade_Veículos_Alugados
FROM Locacoes_Locadora L
JOIN Veiculos_Locadora V ON L.veiculo_id = V.veiculo_id
JOIN Categorias_Locadora C ON V.categoria_id = C.categoria_veiculo_id
GROUP BY C.nome_categoria_veiculo
ORDER BY Quantidade_Veículos_Alugados DESC;

DESCRIBE Locacoes_Locadora;
DESCRIBE Categorias_Locadora;
DESCRIBE Veiculos_Locadora;


-- VIEWS
	CREATE VIEW vw_FatuarmentoMensal AS
    SELECT
    YEAR (data_locacao) AS Ano,
    MONTH (data_locacao) AS Mes,
    SUM(valor_total) AS FaturamentoTotal
    FROM Locacoes_Locadora
    GROUP BY YEAR(data_locacao), MONTH(data_locacao);
    
-- cria a View e depois executa o SELECT abaixo    
        
    SELECT * FROM vw_FatuarmentoMensal ORDER BY  Ano, Mes;
    
-- PROCEDURES

DELIMITER $$

CREATE PROCEDURE sp_VeículosDispoPorCategoria (IN p_Categoria VARCHAR(50))
BEGIN
	SELECT
		V.VeiculoID,
		V.Marca,
		V.Modelo,
		V.Placa,
		V.ano_veiculo
	FROM Veiculos_Locadora V
	JOIN Categorias_Locadora C
	ON V.CategoriaID = C.CategoriaID
	WHERE V.Status = 'Disponível'
	AND C.NomeCategoria LIKE CONCAT ('%',p_Categoria,'%');
    END $$
    
DELIMITER ;
CALL sp_VeiculoDispPorCategoria ('SUV');

-- errado
DELIMITER $$

CREATE PROCEDURE sp_LocacoesPorCliente (IN p_NomeCliente VARCHAR (20))
BEGIN
	SELECT
    C.nome_cliente AS Cliente,
        V.marca_veiculo,
		V.modelo_veiculo,
        L.data_locacao,
        L.data_devolucaoreal,
        L.valor_total        
    FROM Locacoes_Locadora L
    JOIN Clientes_Locadora C ON C.cliente_id = L.cliente_id
    JOIN Veiculos_Locadora V ON L.veiculo_id = V.veiculo_id
    WHERE C.nome_cliente LIKE CONCAT('%', p_NomeCliente, '%');
    END $$
    CALL 
    
-- corrigido    

DELIMITER $$

CREATE PROCEDURE sp_LocacoesPorCliente (IN p_NomeCliente VARCHAR(20))
BEGIN
    SELECT 
        C.nome_cliente AS Cliente, 
        V.marca_veiculo, 
        V.modelo_veiculo, 
        L.data_locacao, 
        L.data_devolucaoreal, 
        L.valor_total 
    FROM Locacoes_Locadora L 
    JOIN Clientes_Locadora C ON C.cliente_id = L.cliente_id 
    JOIN Veiculos_Locadora V ON L.veiculo_id = V.veiculo_id 
    WHERE C.nome_cliente LIKE CONCAT('%', p_NomeCliente, '%');
END $$

DELIMITER ;

CALL sp_LocacoesPorCliente('');

-- Inserir dados para Atividade

INSERT INTO Locacoes_Locadora
(cliente_id, veiculo_id, funcionario_id, data_locacao, data_devolucaoprevista, data_devolucaoreal, valor_total) VALUES

-- Locações finalizadas
(1, 2, 1, '2025-01-10', '2025-01-15', '2025-01-14', 750.00),
(2, 3, 2, '2025-01-12', '2025-01-18', '2025-01-18', 1200.00),
(3, 1, 1, '2025-02-01', '2025-02-05', '2025-02-06', 600.00), -- atraso
(4, 5, 3, '2025-02-10', '2025-02-12', '2025-02-12', 300.00),
(5, 4, 2, '2025-02-15', '2025-02-20', '2025-02-19', 950.00),

-- Locações recentes
(1, 6, 1, '2025-03-01', '2025-03-05', '2025-03-05', 800.00),
(2, 7, 2, '2025-03-03', '2025-03-08', '2025-03-09', 1100.00), -- atraso
(3, 8, 3, '2025-03-10', '2025-03-15', '2025-03-15', 1300.00),
(4, 2, 1, '2025-03-12', '2025-03-18', '2025-03-17', 900.00),

-- Locações em aberto (sem devolução)
(5, 3, 2, '2025-04-01', '2025-04-05', NULL, 1000.00),
(1, 4, 3, '2025-04-03', '2025-04-07', NULL, 850.00),

-- Mais variedade
(2, 1, 1, '2025-04-05', '2025-04-10', '2025-04-09', 700.00),
(3, 5, 2, '2025-04-06', '2025-04-12', '2025-04-13', 950.00), -- atraso
(4, 6, 3, '2025-04-08', '2025-04-15', NULL, 1200.00),

-- Dados mais recentes
(5, 7, 1, '2025-04-10', '2025-04-14', NULL, 1050.00),
(1, 8, 2, '2025-04-12', '2025-04-18', NULL, 1400.00);

UPDATE Veiculos_Locadora
SET Status = 'Alugado'
WHERE veiculo_id = 3;

UPDATE Veiculos_Locadora
SET Status = 'Alugado'
WHERE veiculo_id = 6;

UPDATE Veiculos_Locadora
SET Status = 'Alugado'
WHERE veiculo_id = 7;

UPDATE Veiculos_Locadora
SET Status = 'Alugado'
WHERE veiculo_id = 8;

-- Dados Inseridos

-- 1) View – Locações detalhadas (relatório completo)

CREATE OR REPLACE VIEW vw_Locacoes_Completa AS
SELECT 
    L.locacao_id AS Codigo,
    C.nome_cliente AS Cliente,
    V.modelo_veiculo AS Veiculo,
    F.nome_funcionario AS Atendente, 
    L.data_locacao AS Data_Inicio,
    L.valor_total AS Valor_Locacao,
    P.valor_pago AS Total_Pago,     
    P.metodo_pagamento AS Forma_Pagamento
FROM Locacoes_Locadora L
JOIN Clientes_Locadora C ON L.cliente_id = C.cliente_id
JOIN Veiculos_Locadora V ON L.veiculo_id = V.veiculo_id
JOIN Funcionarios_Locadora F ON L.funcionario_id = F.funcionario_id
LEFT JOIN Pagamentos_Locadora P ON L.locacao_id = P.locacao_id;

SELECT * FROM vw_Locacoes_Completa ;

-- 2) View – Veículos disponíveis

CREATE OR REPLACE VIEW vw_VeiculosDisponiveis AS
SELECT 
    V.veiculo_id,
    V.marca_veiculo AS Marca,
    V.modelo_veiculo AS Modelo,
    V.placa_veiculo AS Placa,
    C.nome_categoria_veiculo AS Categoria,
    C.preco_diaria AS Preco_Diaria
FROM Veiculos_Locadora V
JOIN Categorias_Locadora C ON V.categoria_id = C.categoria_veiculo_id
WHERE V.status = 'Disponível';

SELECT * FROM vw_VeiculosDisponiveis;

-- 3) View – Faturamento por mês

CREATE OR REPLACE VIEW vw_FaturamentoMensal AS
	SELECT 
		-- MONTH (DataLocacao) AS Mes, pode ser dessa forma também
                DATE_FORMAT(data_locacao, '%y-%m') AS Mes,
        SUM(valor_total) AS Faturamento
		FROM Locacoes_Locadora    
		GROUP BY Mes
		ORDER BY Mes;
    
    SELECT * FROM vw_FaturamentoMensal;

-- 4) View – Ranking de veículos mais alugados e o Ranking

CREATE OR REPLACE VIEW vw_VeiculosAlugados AS
	SELECT
    V.veiculo_id,
    V.marca_veiculo AS Marca,
    V.modelo_veiculo AS Modelo,
    V.placa_veiculo AS Placa,
    C.nome_categoria_veiculo AS Categoria,
    C.preco_diaria AS Preco_Diaria
FROM Veiculos_Locadora V
JOIN Categorias_Locadora C ON V.categoria_id = C.categoria_veiculo_id
WHERE V.status = 'Alugado';

CREATE OR REPLACE VIEW vw_RankingVeiculosMaisAlugados AS
SELECT 
    V.modelo_veiculo AS Modelo,
    V.marca_veiculo AS Marca,
    COUNT(L.locacao_id) AS Total_Locacoes
FROM Veiculos_Locadora V
JOIN Locacoes_Locadora L ON V.veiculo_id = L.veiculo_id
GROUP BY V.veiculo_id, V.modelo_veiculo, V.marca_veiculo
ORDER BY Total_Locacoes DESC;

SELECT * FROM vw_RankingVeiculosMaisAlugados;

-- 5) View – Clientes mais ativos

CREATE OR REPLACE VIEW vw_Clientes_Mais_Ativos AS
SELECT 
    C.nome_cliente AS Cliente,
    COUNT(L.locacao_id) AS Total_Locacoes
FROM Clientes_Locadora C
JOIN Locacoes_Locadora L ON C.cliente_id = L.cliente_id
GROUP BY C.cliente_id, C.nome_cliente
ORDER BY Total_Locacoes DESC;

SELECT * FROM vw_Clientes_Mais_Ativos;

-- 6) View – Locações em atraso

CREATE OR REPLACE VIEW vw_Locacoes_em_Atraso AS
SELECT 
	C.nome_cliente AS Cliente,
    C.telefone_cliente AS Contato,
    V.modelo_veiculo AS Veiculo,
    L.data_devolucaoprevista AS Prazo,
    DATEDIFF(CURDATE(), L.data_devolucaoprevista) AS Dias_de_Atraso
-- Cálculo de Dias: Uso do DATEDIFF para mostrar há quantos dias a locação está atrasada.
-- data_devolucaoprevista < CURDATE(): Significa que o prazo já passou da data de hoje.
FROM Locacoes_Locadora L 
JOIN Clientes_Locadora C ON L.cliente_id = C.cliente_id
JOIN Veiculos_Locadora V ON L.veiculo_id = V.veiculo_id
WHERE L.data_devolucaoreal IS NULL
-- data_devolucaoreal IS NULL: Significa que o carro ainda não foi entregue.
AND L.data_devolucaoprevista < CURDATE();

SELECT * FROM vw_Locacoes_em_Atraso;

SELECT * FROM vw_Locacoes_em_Atraso ORDER BY Dias_de_Atraso


