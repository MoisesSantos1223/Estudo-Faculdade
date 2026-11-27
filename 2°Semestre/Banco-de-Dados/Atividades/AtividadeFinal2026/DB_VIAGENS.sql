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

	CREATE DATABASE "DB_VIAGENS";

CREATE TABLE cliente (
cod_cli INTEGER,
nome VARCHAR(40),
cpf VARCHAR(11) UNIQUE,
rua VARCHAR(30),
num VARCHAR(10),
bairro VARCHAR(30),
cidade VARCHAR(35),
uf VARCHAR(2),
cep VARCHAR(8),
CONSTRAINT pk_cliente PRIMARY KEY (cod_cli)
);

CREATE TABLE passagem (
num INTEGER,
valor NUMERIC(5,2) NOT NULL,
poltrona INTEGER NOT NULL,
data_compra DATE,
tipo_cartao INTEGER,
num_cartao VARCHAR(30) NOT NULL,
cod_cli INTEGER,
CONSTRAINT pk_passagem PRIMARY KEY (num),
CONSTRAINT fk_passagem_cli FOREIGN KEY (cod_cli) REFERENCES cliente(cod_cli)
);

CREATE TABLE rota (
num_voo VARCHAR(30),
rota VARCHAR(30) NOT NULL,
num_passagem INTEGER,
CONSTRAINT pk_rota PRIMARY KEY (num_voo),
CONSTRAINT fk_rota_pass FOREIGN KEY (num_passagem) REFERENCES passagem(num)
);

INSERT INTO cliente (cod_cli, nome, cpf, rua, num, bairro, cidade, uf, cep) VALUES
(1, 'Eduardo Silva', '11111111111', 'Rua Cecilia', '100', 'Centro', 'São Paulo', 'SP', '08000001'),
(2, 'Ana Eduardo Souza', '22222222222', 'Rua das Flores', '200', 'Centro', 'Belo Horizonte', 'MG', '30000002'),
(3, 'Gabriel Santos', '33333333333', 'Rua Brasil', '300', 'Jardins', 'Curitiba', 'PR', '80000003'),
(4, 'Beatriz Lima', '44444444444', 'Rua Paulista', '400', 'Centro', 'São Paulo', 'SP', '01000004'),
(5, 'Felipe Mendes', '55555555555', 'Rua Central', '500', 'Centro', 'São Luís', 'MA', '65000005'),
(6, 'Elaine Costa', '66666666666', 'Rua Augusta', '600', 'Consolação', 'São Paulo', 'SP', '01300006'),
(7, 'Marcos Almeida', '77777777777', 'Rua Bahia', '700', 'Savassi', 'Belo Horizonte', 'MG', '30100007'),
(8, 'Renata Gomes', '88888888888', 'Rua Paraná', '800', 'Centro', 'Curitiba', 'PR', '80010008');

INSERT INTO passagem (num, valor, poltrona, data_compra, tipo_cartao, num_cartao, cod_cli) VALUES
(1, 450.00, 10, '2026-11-01', 1, '1111222233334444', 1),
(2, 520.50, 15, '2026-11-02', 2, '2222333344445555', 2),
(3, 300.00, 20, '2026-11-03', 1, '3333444455556666', 3),
(4, 750.90, 25, '2026-11-04', 2, '4444555566667777', 4),
(5, 620.00, 30, '2026-11-05', 1, '5555666677778888', 5),
(6, 480.00, 12, '2026-11-06', 2, '6666777788889999', 6),
(7, 690.50, 18, '2026-11-07', 1, '7777888899990000', 7),
(8, 540.00, 22, '2026-11-08', 2, '8888999900001111', 8);

INSERT INTO rota (num_voo, rota, num_passagem) VALUES
('V001', 'São Paulo - Rio', 1),
('V002', 'São Paulo - Salvador', 2),
('V003', 'Curitiba - São Paulo', 3),
('V004', 'Brasília - Recife', 4),
('V005', 'São Luís - Fortaleza', 5),
('V006', 'São Paulo - Belo Horizonte', 6),
('V007', 'Belo Horizonte - Curitiba', 7),
('V008', 'Curitiba - Florianópolis', 8);

SELECT cod_cli
FROM cliente
WHERE nome ILIKE '%EDUARDO%';

SELECT *
FROM cliente
WHERE cod_cli >= 2;

SELECT num_voo
FROM rota
WHERE rota ILIKE '%São Paulo%';

SELECT *
FROM cliente
WHERE uf = 'SP'
OR rua = 'Rua Cecilia';

SELECT cod_cli, nome
FROM cliente
ORDER BY nome ASC;

SELECT cod_cli, nome
FROM cliente
ORDER BY cod_cli DESC;

SELECT *
FROM cliente
WHERE uf <> 'SP'
ORDER BY uf ASC, nome DESC;

SELECT nome
FROM cliente
WHERE cod_cli BETWEEN 2 AND 5;

SELECT nome
FROM cliente
WHERE nome ILIKE '%E%';

SELECT nome
FROM cliente
WHERE nome NOT ILIKE 'G%';

SELECT uf
FROM cliente
WHERE uf LIKE 'M_';