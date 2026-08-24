-- reset.sql
-- ATENÇÃO: este script apaga o banco loja_online, caso exista.
-- Execute como um usuário autorizado a criar bancos.

DROP DATABASE IF EXISTS loja_online;

CREATE DATABASE loja_online
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;
