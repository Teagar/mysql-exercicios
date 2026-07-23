-- 01_database.sql
-- ATENÇÃO: este script apaga o banco loja_online, caso exista.
-- Execute como um usuário autorizado a criar bancos.

DROP DATABASE IF EXISTS loja_online;

CREATE DATABASE loja_online
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;

USE loja_online;

-- Administração opcional: adapte usuário, host e senha à sua política.
-- Não mantenha credenciais reais em arquivos versionados.
-- CREATE USER 'aluno_loja'@'localhost'
--     IDENTIFIED BY 'SUBSTITUA_POR_UMA_SENHA_FORTE';
-- GRANT SELECT, INSERT, UPDATE, DELETE ON loja_online.*
--     TO 'aluno_loja'@'localhost';
-- SHOW GRANTS FOR 'aluno_loja'@'localhost';

SELECT DATABASE() AS banco_em_uso, VERSION() AS versao_mysql;
