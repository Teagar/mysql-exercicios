-- 04_crud.sql
-- CRUD completo. As alterações ficam em transação e são desfeitas ao final,
-- permitindo executar este arquivo repetidamente sobre o seed original.

USE loja_online;

START TRANSACTION;

-- CREATE: cadastra uma nova categoria e um produto relacionado.
INSERT INTO categorias (nome, descricao)
VALUES ('Acessórios de Viagem', 'Itens para organização de viagens.');
SET @id_categoria_viagem := LAST_INSERT_ID();

INSERT INTO produtos
    (id_categoria, nome, descricao, preco, estoque, ativo)
VALUES
    (@id_categoria_viagem, 'Organizador de Mala',
     'Conjunto com seis organizadores.', 149.90, 10, TRUE);
SET @id_produto_novo := LAST_INSERT_ID();

-- READ: filtra, ordena e limita produtos ativos.
SELECT id_produto, nome, preco, estoque
FROM produtos
WHERE ativo = TRUE AND preco BETWEEN 50.00 AND 300.00
ORDER BY preco DESC, nome ASC
LIMIT 5;

-- UPDATE: aplica reajuste e altera estoque no produto recém-criado.
UPDATE produtos
SET preco = ROUND(preco * 0.95, 2),
    estoque = estoque + 5
WHERE id_produto = @id_produto_novo;

SELECT id_produto, nome, preco, estoque
FROM produtos
WHERE id_produto = @id_produto_novo;

-- DELETE: apaga primeiro o filho (produto) e depois o pai (categoria).
-- A ordem respeita a FK com ON DELETE RESTRICT.
DELETE FROM produtos
WHERE id_produto = @id_produto_novo;

DELETE FROM categorias
WHERE id_categoria = @id_categoria_viagem;

-- ROLLBACK evita alterações permanentes nos dados de estudo.
ROLLBACK;

-- Deve retornar zero linhas, pois CREATE/UPDATE/DELETE foram desfeitos.
SELECT id_categoria, nome
FROM categorias
WHERE nome = 'Acessórios de Viagem';
