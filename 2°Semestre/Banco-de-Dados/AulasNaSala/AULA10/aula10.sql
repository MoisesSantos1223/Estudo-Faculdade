-- Database: Aula10_bliblioteca

-- DROP DATABASE IF EXISTS "Aula10_bliblioteca";
/*
CREATE DATABASE "Aula10_bliblioteca"
    WITH
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'Portuguese_Brazil.1252'
    LC_CTYPE = 'Portuguese_Brazil.1252'
    LOCALE_PROVIDER = 'libc'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1
    IS_TEMPLATE = False;
	*/

	CREATE TABLE usario(
	id_usuario INT,
	nome VARCHAR(50),
	telefone NUMERIC(11),
	email varchar(50)
	);

	CREATE TABLE autor(
	id_autor INT,
	nome TEXT
	);

	create table livro(
	id_livro int,
	titulo text,
	ano_publicacao numeric(4)
	);

	CREATE table emprestimo (
	id_emprestimo INT,
	data_emprestimo DATE,
	data_emprestimo DATE,
	status text
	);

	-- Criar as primary keys e foreings keys

	ALTER TABLE usuario add constraint pk_usario primary key (id_usuario);
	ALTER TABLE autor add constraint pk_autor primary key (id_autor);
	ALTER TABLE livro add constraint pk_livro primary key (id_livro);
	ALTER TABLE emprestimo add constraint pk_emprestimo primary key (id_emprestimo);

	CREATE TABLE escreve(
	id_esc int,
	id_autor int,
	id_livro int
	);

	ALTER TABLE escreve ADD CONSTRAINT pk_escreve (id_esc);
	ALTER TABLE escreve add constraint fk_autor foreign key (id_autor) 	references autor (id_autor);
	ALTER TABLE escreve add constraint fk_livro foreign key (id_livro) 	references autor (id_livro);

	-- criação de fk table emprestimo
	ALTER TABLE ADD COLUMN id_livro 

	--Codigo incompleto e uma boa parte errado 16/11 

	-- AS DIVISÕES DA LINGUAGEM SQL SÃO:
	-- DDL - DATA DEFINITION LANGUAGE (CREATE, ALTER, DROP)
	-- DML - DATA MANIPULATION LANGUAGEN (INSERT, UPDATE, DELETE)
	-- DQL DATA QUERY LANGUAGE (SELECT)

 	--SELECT TOTAL (TODOS)
	-- SELECIONE TODOS OS AUTORES QUE ESTAO 

	-- SELECT ESPECÍFICOS
	--SELECIONES O NOME DOS AUTORES QUE COMEÇAS COM A LETRA P
	-- SELECT NOME
	--FROM AUTOR
	--WHERE NOME- 'P'

	-- SELECT ORDENAÇÃO 
	
	