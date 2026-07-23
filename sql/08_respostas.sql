-- 08_respostas.sql
-- Respostas de referência para os enunciados de 07_desafios.sql.

USE loja_online;

-- Resposta 1 — INSERT e SELECT.
START TRANSACTION;
INSERT INTO clientes (nome, email, telefone, data_nascimento)
VALUES ('Helena Martins', 'helena.martins@example.com', '85999990000', '1994-06-15');

SELECT id_cliente, nome, email, telefone, data_nascimento, criado_em
FROM clientes
WHERE email = 'helena.martins@example.com';
ROLLBACK;

-- Resposta 2 — UPDATE protegido por transação.
START TRANSACTION;
UPDATE produtos AS pr
INNER JOIN categorias AS cat ON cat.id_categoria = pr.id_categoria
SET pr.estoque = CEIL(pr.estoque * 1.10)
WHERE pr.ativo = TRUE
  AND cat.nome = 'Papelaria';

SELECT pr.id_produto, pr.nome, pr.estoque
FROM produtos AS pr
INNER JOIN categorias AS cat ON cat.id_categoria = pr.id_categoria
WHERE cat.nome = 'Papelaria'
ORDER BY pr.nome;
ROLLBACK;

-- Resposta 3 — INSERT, SELECT e DELETE.
START TRANSACTION;
INSERT INTO categorias (nome, descricao)
VALUES ('Temporária', 'Categoria usada para praticar exclusão.');

SELECT id_categoria, nome, descricao
FROM categorias
WHERE nome = 'Temporária';

DELETE FROM categorias
WHERE nome = 'Temporária';

SELECT id_categoria, nome
FROM categorias
WHERE nome = 'Temporária';
ROLLBACK;

-- Resposta 4 — INNER JOIN entre quatro tabelas.
SELECT
    p.id_pedido,
    p.data_pedido,
    c.nome AS cliente,
    pr.nome AS produto,
    ip.quantidade,
    ROUND(ip.quantidade * ip.preco_unitario, 2) AS subtotal
FROM pedidos AS p
INNER JOIN clientes AS c ON c.id_cliente = p.id_cliente
INNER JOIN itens_pedido AS ip ON ip.id_pedido = p.id_pedido
INNER JOIN produtos AS pr ON pr.id_produto = ip.id_produto
ORDER BY p.id_pedido, pr.nome;

-- Resposta 5 — condição de status no JOIN preserva produtos sem venda.
SELECT
    pr.id_produto,
    pr.nome AS produto,
    cat.nome AS categoria,
    COALESCE(SUM(
        CASE WHEN p.id_pedido IS NOT NULL THEN ip.quantidade ELSE 0 END
    ), 0) AS quantidade_vendida
FROM produtos AS pr
INNER JOIN categorias AS cat ON cat.id_categoria = pr.id_categoria
LEFT JOIN itens_pedido AS ip ON ip.id_produto = pr.id_produto
LEFT JOIN pedidos AS p
    ON p.id_pedido = ip.id_pedido
   AND p.status <> 'CANCELADO'
GROUP BY pr.id_produto, pr.nome, cat.nome
ORDER BY categoria, produto;

-- Resposta 6 — COUNT(DISTINCT) evita duplicar pedidos com vários itens.
SELECT
    c.id_cliente,
    c.nome AS cliente,
    COUNT(DISTINCT p.id_pedido) AS quantidade_pedidos,
    COALESCE(SUM(ip.quantidade * ip.preco_unitario), 0.00) AS total_gasto_itens
FROM clientes AS c
LEFT JOIN pedidos AS p
    ON p.id_cliente = c.id_cliente
   AND p.status <> 'CANCELADO'
LEFT JOIN itens_pedido AS ip ON ip.id_pedido = p.id_pedido
GROUP BY c.id_cliente, c.nome
ORDER BY total_gasto_itens DESC, cliente;

-- Resposta 7 — WHERE filtra produtos; HAVING filtra médias agrupadas.
SELECT
    cat.id_categoria,
    cat.nome AS categoria,
    COUNT(pr.id_produto) AS quantidade_produtos,
    MIN(pr.preco) AS menor_preco,
    MAX(pr.preco) AS maior_preco,
    ROUND(AVG(pr.preco), 2) AS preco_medio
FROM categorias AS cat
INNER JOIN produtos AS pr ON pr.id_categoria = cat.id_categoria
WHERE pr.ativo = TRUE
GROUP BY cat.id_categoria, cat.nome
HAVING AVG(pr.preco) > 100.00
ORDER BY preco_medio DESC;

-- Resposta 8 — HAVING usa a soma do grupo e inclui o frete.
SELECT
    p.id_pedido,
    c.nome AS cliente,
    p.status,
    ROUND(COALESCE(SUM(ip.quantidade * ip.preco_unitario), 0.00), 2)
        AS subtotal_itens,
    p.valor_frete,
    ROUND(
        COALESCE(SUM(ip.quantidade * ip.preco_unitario), 0.00)
        + p.valor_frete,
        2
    ) AS total_pedido
FROM pedidos AS p
INNER JOIN clientes AS c ON c.id_cliente = p.id_cliente
LEFT JOIN itens_pedido AS ip ON ip.id_pedido = p.id_pedido
WHERE p.status <> 'CANCELADO'
GROUP BY p.id_pedido, c.nome, p.status, p.valor_frete
HAVING COALESCE(SUM(ip.quantidade * ip.preco_unitario), 0.00)
       + p.valor_frete > 300.00
ORDER BY total_pedido DESC;
