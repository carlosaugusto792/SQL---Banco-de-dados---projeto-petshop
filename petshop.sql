-- =====================================================================
-- Projeto: Banco de Dados Relacional - Pet Shop "Amigo de Patas"
-- SGBD: MySQL
-- =====================================================================

CREATE DATABASE petshop;
USE petshop;

-- ---------------------------------------------------------------------
-- 1. CRIACAO DAS TABELAS
-- ---------------------------------------------------------------------

CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome       VARCHAR(100) NOT NULL,
    cpf        CHAR(11)     NOT NULL UNIQUE,
    telefone   VARCHAR(15)  NOT NULL,
    email      VARCHAR(100),
    cidade     VARCHAR(60)  NOT NULL
);

CREATE TABLE pet (
    id_pet          INT AUTO_INCREMENT PRIMARY KEY,
    nome            VARCHAR(60) NOT NULL,
    especie         VARCHAR(20) NOT NULL,
    raca            VARCHAR(60),
    data_nascimento DATE,
    peso_kg         DECIMAL(5,2),
    id_cliente      INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente)
);

CREATE TABLE funcionario (
    id_funcionario INT AUTO_INCREMENT PRIMARY KEY,
    nome           VARCHAR(100)  NOT NULL,
    cargo          VARCHAR(30)   NOT NULL,
    salario        DECIMAL(10,2) NOT NULL
);

CREATE TABLE servico (
    id_servico INT AUTO_INCREMENT PRIMARY KEY,
    descricao  VARCHAR(80)  NOT NULL,
    categoria  VARCHAR(20)  NOT NULL,
    preco      DECIMAL(8,2) NOT NULL
);

CREATE TABLE atendimento (
    id_atendimento INT AUTO_INCREMENT PRIMARY KEY,
    data_hora      DATETIME    NOT NULL,
    status         VARCHAR(15) NOT NULL,
    id_pet         INT NOT NULL,
    id_funcionario INT NOT NULL,
    FOREIGN KEY (id_pet)         REFERENCES pet (id_pet),
    FOREIGN KEY (id_funcionario) REFERENCES funcionario (id_funcionario)
);

-- Tabela associativa: um atendimento pode ter varios servicos
CREATE TABLE atendimento_servico (
    id_atendimento INT NOT NULL,
    id_servico     INT NOT NULL,
    valor_cobrado  DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (id_atendimento, id_servico),
    FOREIGN KEY (id_atendimento) REFERENCES atendimento (id_atendimento),
    FOREIGN KEY (id_servico)     REFERENCES servico (id_servico)
);

-- ---------------------------------------------------------------------
-- 2. INSERCAO DE DADOS (51 registros)
-- ---------------------------------------------------------------------

INSERT INTO cliente (nome, cpf, telefone, email, cidade) VALUES
('Ana Souza',      '11122233344', '31988880001', 'ana.souza@email.com',    'Belo Horizonte'),
('Bruno Lima',     '22233344455', '31988880002', 'bruno.lima@email.com',   'Contagem'),
('Carla Mendes',   '33344455566', '31988880003', 'carla.mendes@email.com', 'Belo Horizonte'),
('Diego Ferreira', '44455566677', '31988880004', NULL,                     'Betim'),
('Eduarda Rocha',  '55566677788', '31988880005', 'eduarda.r@email.com',    'Nova Lima'),
('Felipe Andrade', '66677788899', '31988880006', 'felipe.a@email.com',     'Belo Horizonte'),
('Gabriela Costa', '77788899900', '31988880007', 'gabi.costa@email.com',   'Contagem'),
('Henrique Alves', '88899900011', '31988880008', 'henrique.a@email.com',   'Sabara');

INSERT INTO pet (nome, especie, raca, data_nascimento, peso_kg, id_cliente) VALUES
('Thor',   'Cachorro', 'Golden Retriever', '2020-04-12', 32.50, 1),
('Mel',    'Gato',     'Siames',           '2021-08-03',  4.20, 1),
('Bob',    'Cachorro', 'Shih Tzu',         '2019-11-25',  6.80, 2),
('Luna',   'Gato',     'SRD',              '2022-01-15',  3.90, 3),
('Pipoca', 'Roedor',   'Hamster',          '2024-06-01',  0.15, 3),
('Rex',    'Cachorro', 'Pastor Alemao',    '2018-02-20', 38.00, 4),
('Nina',   'Cachorro', 'Poodle',           '2021-12-10',  5.40, 5),
('Kiwi',   'Ave',      'Calopsita',        '2023-03-18',  0.09, 6),
('Simba',  'Gato',     'Maine Coon',       '2020-09-09',  7.60, 7),
('Pacoca', 'Cachorro', 'SRD',              '2023-07-07', 12.30, 7);

INSERT INTO funcionario (nome, cargo, salario) VALUES
('Juliana Prado',  'Veterinaria', 7500.00),
('Marcos Vieira',  'Tosador',     2800.00),
('Patricia Gomes', 'Banhista',    2200.00),
('Rafael Nunes',   'Veterinario', 7200.00);

INSERT INTO servico (descricao, categoria, preco) VALUES
('Banho',              'Estetica',    60.00),
('Tosa',               'Estetica',    80.00),
('Consulta',           'Saude',      150.00),
('Vacina V10',         'Saude',       90.00),
('Vacina antirrabica', 'Saude',       70.00),
('Hospedagem (diaria)','Hospedagem', 110.00);

INSERT INTO atendimento (data_hora, status, id_pet, id_funcionario) VALUES
('2026-10-01 09:00:00', 'Concluido',  1, 3),
('2026-10-01 10:00:00', 'Concluido',  3, 2),
('2026-10-03 14:00:00', 'Concluido',  2, 1),
('2026-10-05 11:00:00', 'Concluido',  6, 4),
('2026-10-08 09:30:00', 'Concluido',  7, 1),
('2026-10-10 15:00:00', 'Cancelado',  4, 1),
('2026-10-15 08:00:00', 'Concluido',  9, 3),
('2026-10-20 13:00:00', 'Concluido', 10, 2),
('2026-11-05 10:00:00', 'Concluido',  1, 4),
('2026-12-02 09:00:00', 'Agendado',   3, 3);

INSERT INTO atendimento_servico (id_atendimento, id_servico, valor_cobrado) VALUES
(1, 1,  60.00),
(1, 2,  80.00),
(2, 1,  60.00),
(2, 2,  80.00),
(3, 3, 150.00),
(3, 4,  90.00),
(4, 3, 150.00),
(4, 5,  70.00),
(5, 4,  90.00),
(5, 5,  70.00),
(7, 6, 330.00),   -- 3 diarias de hospedagem
(8, 1,  54.00),   -- 10% de desconto
(9, 3,   0.00);   -- retorno de consulta gratuito

-- ---------------------------------------------------------------------
-- 3. CONSULTAS
-- ---------------------------------------------------------------------

-- Consulta 1 - SELECT com WHERE: cachorros com mais de 10 kg
SELECT nome, raca, peso_kg
FROM pet
WHERE especie = 'Cachorro' AND peso_kg > 10;

-- Consulta 2 - INNER JOIN: atendimentos com o nome do pet e do funcionario
SELECT a.id_atendimento, a.data_hora, a.status,
       p.nome AS pet,
       f.nome AS funcionario
FROM atendimento a
INNER JOIN pet p         ON a.id_pet = p.id_pet
INNER JOIN funcionario f ON a.id_funcionario = f.id_funcionario
ORDER BY a.id_atendimento;

-- Consulta 3 - LEFT JOIN: todos os pets e seus atendimentos
-- (pets sem atendimento aparecem com NULL)
SELECT p.nome AS pet, p.especie, a.id_atendimento, a.data_hora
FROM pet p
LEFT JOIN atendimento a ON p.id_pet = a.id_pet;

-- Consulta 4 - GROUP BY com COUNT, SUM e AVG: faturamento por categoria
SELECT s.categoria,
       COUNT(*)             AS qtd_servicos,
       SUM(asv.valor_cobrado) AS total_faturado,
       AVG(asv.valor_cobrado) AS valor_medio
FROM atendimento_servico asv
INNER JOIN servico s ON asv.id_servico = s.id_servico
GROUP BY s.categoria;

-- Consulta 5 - GROUP BY com COUNT, MIN e MAX: pets por especie
SELECT especie,
       COUNT(*)     AS qtd_pets,
       MIN(peso_kg) AS menor_peso,
       MAX(peso_kg) AS maior_peso
FROM pet
GROUP BY especie;
