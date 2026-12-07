-- ============================================================
-- Projeto Lógico de Banco de Dados — Oficina Mecânica
-- Bootcamp Database Experience (DIO)
-- Script SQL: criação do esquema, inserção de dados para
-- testes e consultas SQL.
-- Compatível com MySQL 8.
-- ============================================================

-- ------------------------------------------------------------
-- 1. Criação do banco de dados
-- ------------------------------------------------------------
CREATE DATABASE IF NOT EXISTS oficina;
USE oficina;

-- ------------------------------------------------------------
-- 2. Criação das tabelas (DDL)
-- ------------------------------------------------------------

-- Cliente: leva o veículo à oficina para conserto ou revisão.
CREATE TABLE cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    endereco VARCHAR(200),
    contato VARCHAR(30)
);

-- Veículo: cada cliente pode ter mais de um veículo.
CREATE TABLE veiculo (
    idVeiculo INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT NOT NULL,
    placa CHAR(7) NOT NULL UNIQUE,
    marca VARCHAR(50),
    modelo VARCHAR(50),
    ano INT,
    CONSTRAINT fk_veiculo_cliente FOREIGN KEY (idCliente)
        REFERENCES cliente (idCliente)
);

-- Mecânico: possui código, nome, endereço e especialidade.
CREATE TABLE mecanico (
    idMecanico INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    endereco VARCHAR(200),
    especialidade VARCHAR(50)
);

-- Equipe: equipe de mecânicos designada para um veículo.
CREATE TABLE equipe (
    idEquipe INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL
);

-- Mecânico_Equipe: um mecânico pode fazer parte de mais de
-- uma equipe (N:M).
CREATE TABLE mecanico_equipe (
    idMecanico INT NOT NULL,
    idEquipe INT NOT NULL,
    PRIMARY KEY (idMecanico, idEquipe),
    CONSTRAINT fk_me_mecanico FOREIGN KEY (idMecanico)
        REFERENCES mecanico (idMecanico),
    CONSTRAINT fk_me_equipe FOREIGN KEY (idEquipe)
        REFERENCES equipe (idEquipe)
);

-- Tabela de referência de mão-de-obra: consultada para
-- calcular o valor de cada serviço.
CREATE TABLE tabela_mao_de_obra (
    idTabela INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(100) NOT NULL,
    valorHora DECIMAL(10,2) NOT NULL
);

-- Serviço: executado pela equipe; valor calculado a partir da
-- tabela de referência de mão-de-obra.
CREATE TABLE servico (
    idServico INT AUTO_INCREMENT PRIMARY KEY,
    idTabela INT,
    descricao VARCHAR(200) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_servico_tabela FOREIGN KEY (idTabela)
        REFERENCES tabela_mao_de_obra (idTabela)
);

-- Peça: o valor de cada peça compõe a OS.
CREATE TABLE peca (
    idPeca INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(200) NOT NULL,
    valor DECIMAL(10,2) NOT NULL
);

-- OS (Ordem de Serviço): possui nº, data de emissão, valor,
-- status e data para conclusão dos trabalhos. A mesma equipe
-- avalia e executa os serviços. O cliente autoriza a execução.
CREATE TABLE os (
    numero INT AUTO_INCREMENT PRIMARY KEY,
    idVeiculo INT NOT NULL,
    idEquipe INT NOT NULL,
    dataEmissao DATE NOT NULL,
    dataConclusao DATE,
    status VARCHAR(30) NOT NULL,
    valor DECIMAL(10,2) NOT NULL DEFAULT 0,
    autorizadoCliente VARCHAR(3) NOT NULL DEFAULT 'Sim',
    CONSTRAINT fk_os_veiculo FOREIGN KEY (idVeiculo)
        REFERENCES veiculo (idVeiculo),
    CONSTRAINT fk_os_equipe FOREIGN KEY (idEquipe)
        REFERENCES equipe (idEquipe)
);

-- OS_Serviço: serviços de uma OS (N:M), com o valor do serviço.
CREATE TABLE os_servico (
    numeroOS INT NOT NULL,
    idServico INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (numeroOS, idServico),
    CONSTRAINT fk_osserv_os FOREIGN KEY (numeroOS)
        REFERENCES os (numero),
    CONSTRAINT fk_osserv_servico FOREIGN KEY (idServico)
        REFERENCES servico (idServico)
);

-- OS_Peça: peças de uma OS (N:M), com quantidade e valor.
CREATE TABLE os_peca (
    numeroOS INT NOT NULL,
    idPeca INT NOT NULL,
    quantidade INT NOT NULL DEFAULT 1,
    valor DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (numeroOS, idPeca),
    CONSTRAINT fk_ospeca_os FOREIGN KEY (numeroOS)
        REFERENCES os (numero),
    CONSTRAINT fk_ospeca_peca FOREIGN KEY (idPeca)
        REFERENCES peca (idPeca)
);

-- ------------------------------------------------------------
-- 3. Inserção de dados para testes (DML)
-- ------------------------------------------------------------

INSERT INTO cliente (nome, endereco, contato) VALUES
    ('José Santos', 'Rua A, 100 - São Paulo/SP', '(11) 99999-1111'),
    ('Maria Oliveira', 'Rua B, 200 - São Paulo/SP', '(11) 98888-2222'),
    ('Pedro Almeida', 'Rua C, 300 - Guarulhos/SP', '(11) 97777-3333');

INSERT INTO veiculo (idCliente, placa, marca, modelo, ano) VALUES
    (1, 'ABC1234', 'Fiat', 'Uno', 2018),
    (1, 'DEF5678', 'Volkswagen', 'Gol', 2020),
    (2, 'GHI9012', 'Chevrolet', 'Onix', 2022),
    (3, 'JKL3456', 'Toyota', 'Corolla', 2019);

INSERT INTO mecanico (nome, endereco, especialidade) VALUES
    ('Carlos Silva', 'Rua M, 10 - São Paulo/SP', 'Motor'),
    ('Fernanda Lima', 'Rua N, 20 - São Paulo/SP', 'Elétrica'),
    ('Ricardo Souza', 'Rua O, 30 - São Paulo/SP', 'Freios'),
    ('Aline Rocha', 'Rua P, 40 - São Paulo/SP', 'Suspensão');

INSERT INTO equipe (nome) VALUES
    ('Equipe A'),
    ('Equipe B');

INSERT INTO mecanico_equipe (idMecanico, idEquipe) VALUES
    (1, 1),
    (2, 1),
    (3, 2),
    (4, 2),
    (1, 2);

INSERT INTO tabela_mao_de_obra (descricao, valorHora) VALUES
    ('Mão-de-obra mecânica geral', 120.00),
    ('Mão-de-obra elétrica', 150.00);

INSERT INTO servico (idTabela, descricao, valor) VALUES
    (1, 'Troca de óleo e filtro', 180.00),
    (1, 'Revisão de freios', 250.00),
    (2, 'Reparo no sistema elétrico', 320.00),
    (1, 'Alinhamento e balanceamento', 160.00);

INSERT INTO peca (descricao, valor) VALUES
    ('Filtro de óleo', 45.00),
    ('Pastilha de freio', 180.00),
    ('Bateria 60Ah', 450.00),
    ('Amortecedor dianteiro', 320.00);

INSERT INTO os (idVeiculo, idEquipe, dataEmissao, dataConclusao, status, valor, autorizadoCliente) VALUES
    (1, 1, '2026-12-01', '2026-12-05', 'Em execução', 405.00, 'Sim'),
    (3, 2, '2026-12-02', '2026-12-06', 'Concluída', 770.00, 'Sim'),
    (2, 1, '2026-12-03', '2026-12-08', 'Aguardando autorização', 160.00, 'Não'),
    (4, 2, '2026-12-04', '2026-12-09', 'Em execução', 570.00, 'Sim');

INSERT INTO os_servico (numeroOS, idServico, valor) VALUES
    (1, 1, 180.00),
    (1, 2, 250.00),
    (2, 3, 320.00),
    (3, 4, 160.00),
    (4, 2, 250.00);

INSERT INTO os_peca (numeroOS, idPeca, quantidade, valor) VALUES
    (1, 1, 1, 45.00),
    (1, 2, 1, 180.00),
    (2, 3, 1, 450.00),
    (4, 4, 1, 320.00);

-- ------------------------------------------------------------
-- 4. Consultas SQL (DQL)
-- ------------------------------------------------------------

-- 1) Quantos veículos cada cliente possui?
-- Recuperação com SELECT, COUNT, GROUP BY e ORDER BY.
SELECT c.nome AS cliente, COUNT(v.idVeiculo) AS total_veiculos
FROM cliente c
LEFT JOIN veiculo v ON v.idCliente = c.idCliente
GROUP BY c.idCliente, c.nome
ORDER BY total_veiculos DESC;

-- 2) Quais ordens de serviço estão em execução?
-- Recuperação simples com SELECT e filtro WHERE.
SELECT numero, dataEmissao, dataConclusao, status, valor
FROM os
WHERE status = 'Em execução'
ORDER BY dataEmissao;

-- 3) Qual o valor total de cada ordem de serviço?
-- Atributos derivados (serviços + peças) com SUM, GROUP BY e ORDER BY.
SELECT o.numero AS os, c.nome AS cliente, v.modelo AS veiculo,
       COALESCE(SUM(osv.valor), 0) AS total_servicos,
       COALESCE(SUM(osp.quantidade * osp.valor), 0) AS total_pecas,
       COALESCE(SUM(osv.valor), 0) + COALESCE(SUM(osp.quantidade * osp.valor), 0) AS valor_total_calculado
FROM os o
INNER JOIN veiculo v ON v.idVeiculo = o.idVeiculo
INNER JOIN cliente c ON c.idCliente = v.idCliente
LEFT JOIN os_servico osv ON osv.numeroOS = o.numero
LEFT JOIN os_peca osp ON osp.numeroOS = o.numero
GROUP BY o.numero, c.nome, v.modelo
ORDER BY valor_total_calculado DESC;

-- 4) Quais mecânicos fazem parte de cada equipe?
-- Junção entre equipe, mecânico e a tabela associativa.
SELECT e.nome AS equipe, m.nome AS mecanico, m.especialidade
FROM equipe e
INNER JOIN mecanico_equipe me ON me.idEquipe = e.idEquipe
INNER JOIN mecanico m ON m.idMecanico = me.idMecanico
ORDER BY e.nome, m.nome;

-- 5) Quais equipes executaram mais de uma ordem de serviço?
-- Condição de filtro aos grupos com HAVING.
SELECT e.nome AS equipe, COUNT(o.numero) AS total_os
FROM equipe e
INNER JOIN os o ON o.idEquipe = e.idEquipe
GROUP BY e.idEquipe, e.nome
HAVING COUNT(o.numero) > 1;

-- 6) Qual a situação das ordens de serviço, com cliente, veículo e equipe?
-- Junções entre OS, veículo, cliente e equipe.
SELECT o.numero AS os, c.nome AS cliente, v.modelo AS veiculo,
       v.placa, e.nome AS equipe, o.status, o.dataConclusao
FROM os o
INNER JOIN veiculo v ON v.idVeiculo = o.idVeiculo
INNER JOIN cliente c ON c.idCliente = v.idCliente
INNER JOIN equipe e ON e.idEquipe = o.idEquipe
ORDER BY o.numero;

-- 7) Quais serviços foram executados em cada ordem de serviço?
-- Junção entre OS, serviço e tabela de referência de mão-de-obra.
SELECT o.numero AS os, s.descricao AS servico,
       t.descricao AS tabela_mao_de_obra, osv.valor
FROM os o
INNER JOIN os_servico osv ON osv.numeroOS = o.numero
INNER JOIN servico s ON s.idServico = osv.idServico
LEFT JOIN tabela_mao_de_obra t ON t.idTabela = s.idTabela
ORDER BY o.numero, s.descricao;

-- 8) Quais peças foram utilizadas em cada ordem de serviço?
-- Junção entre OS e peça, com quantidade.
SELECT o.numero AS os, p.descricao AS peca,
       osp.quantidade, osp.valor,
       osp.quantidade * osp.valor AS valor_total_peca
FROM os o
INNER JOIN os_peca osp ON osp.numeroOS = o.numero
INNER JOIN peca p ON p.idPeca = osp.idPeca
ORDER BY o.numero, p.descricao;
