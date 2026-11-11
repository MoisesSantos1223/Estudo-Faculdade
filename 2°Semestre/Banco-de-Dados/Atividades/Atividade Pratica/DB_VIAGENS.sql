-- Database: DB_VIAGENS

-- DROP DATABASE IF EXISTS "DB_VIAGENS";
/*
CREATE DATABASE "DB_VIAGENS"
    WITH
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'en_US.UTF-8'
    LC_CTYPE = 'en_US.UTF-8'
    LOCALE_PROVIDER = 'libc'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1
    IS_TEMPLATE = False;
	*/

-- Aqui vai ser as criações de tabelas

CREATE TABLE cliente (
id_cliente INT,
nome_cliente VARCHAR(100) NOT NULL,
cpf_cliente CHAR(11) NOT NULL,
email_cliente VARCHAR(100) NOT NULL,
telefone_cliente VARCHAR(15) NOT NULL,

CONSTRAINT pk_id_cliente PRIMARY KEY (id_cliente)
);


CREATE TABLE rota_voo (
id_rota INT,
numero_voo INT NOT NULL,
origem_voo VARCHAR(100) NOT NULL,
destino_voo VARCHAR(100) NOT NULL,
data_partida DATE NOT NULL,
data_chegada DATE NOT NULL,

CONSTRAINT pk_id_rota PRIMARY KEY (id_rota)
);


CREATE TABLE passagem (
id_passagem INT,
data_compra DATE NOT NULL,
assento INT NOT NULL,
valor NUMERIC(10,2) NOT NULL,
id_cliente INT NOT NULL,
id_rota INT NOT NULL,

CONSTRAINT pk_id_passagem PRIMARY KEY (id_passagem),
CONSTRAINT fk_id_cliente FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente),
CONSTRAINT fk_id_rota FOREIGN KEY (id_rota) REFERENCES rota_voo (id_rota)
);


-- Inserção de dados na tabela cliente

INSERT INTO cliente (id_cliente, nome_cliente, cpf_cliente, email_cliente, telefone_cliente)
VALUES
(1, 'Bruno Oliveira', '12345678901', 'bruno@gmail.com', '11987654321'),
(2, 'Ana Souza', '23456789012', 'ana@gmail.com', '11976543210'),
(3, 'Carlos Santos', '34567890123', 'carlos@gmail.com', '11965432109'),
(4, 'Mariana Lima', '45678901234', 'mariana@gmail.com', '11954321098'),
(5, 'Lucas Pereira', '56789012345', 'lucas@gmail.com', '11943210987');


-- Inserção de dados na tabela rota_voo

INSERT INTO rota_voo (id_rota, numero_voo, origem_voo, destino_voo, data_partida, data_chegada)
VALUES
(1, 1001, 'São Paulo', 'Rio de Janeiro', '2026-11-20', '2026-11-20'),
(2, 1002, 'São Paulo', 'Salvador', '2026-11-21', '2026-11-21'),
(3, 1003, 'Rio de Janeiro', 'Recife', '2026-11-22', '2026-11-22'),
(4, 1004, 'Brasília', 'São Paulo', '2026-11-23', '2026-11-23'),
(5, 1005, 'São Paulo', 'Fortaleza', '2026-11-24', '2026-11-24');


-- Inserção de dados na tabela passagem

INSERT INTO passagem (id_passagem, data_compra, assento, valor, id_cliente, id_rota)
VALUES
(1, '2026-11-10', 12, 450.00, 1, 1),
(2, '2026-11-10', 15, 780.50, 2, 2),
(3, '2026-11-11', 8, 620.00, 3, 3),
(4, '2026-11-11', 21, 390.90, 4, 4),
(5, '2026-11-12', 5, 850.00, 5, 5);


-- Mostrar os dados das tabelas

SELECT * FROM cliente;

SELECT * FROM rota_voo;

SELECT * FROM passagem;