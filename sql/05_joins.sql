-- 05_joins.sql
-- Exemplos de INNER JOIN e LEFT JOIN.

USE loja_online;

-- 1) INNER JOIN: somente itens que possuem pedido, cliente e produto válidos.
SELECT
    p.id_pedido,
    p.data_pedido,
    c.nome AS cliente,
    pr.nome AS produto,
    ip.quantidade,
    ip.preco_unitario,
    ROUND(ip.quantidade * ip.preco_unitario, 2) AS subtotal
FROM pedidos AS p
INNER JOIN clientes AS c ON c.id_cliente = p.id_cliente
INNER JOIN itens_pedido AS ip ON ip.id_pedido = p.id_pedido
INNER JOIN produtos AS pr ON pr.id_produto = ip.id_produto
ORDER BY p.id_pedido, pr.nome;

-- 2) LEFT JOIN: inclui clientes sem pedidos, como Gabriela.
SELECT
    c.id_cliente,
    c.nome AS cliente,
    p.id_pedido,
    p.status,
    p.data_pedido
FROM clientes AS c
LEFT JOIN pedidos AS p ON p.id_cliente = c.id_cliente
ORDER BY c.nome, p.data_pedido;

-- 3) LEFT JOIN: inclui produtos nunca vendidos.
SELECT
    pr.id_produto,
    pr.nome AS produto,
    cat.nome AS categoria,
    ip.id_pedido,
    ip.quantidade
FROM produtos AS pr
INNER JOIN categorias AS cat ON cat.id_categoria = pr.id_categoria
LEFT JOIN itens_pedido AS ip ON ip.id_produto = pr.id_produto
ORDER BY pr.nome, ip.id_pedido;

-- 4) Pedidos ainda sem itens. O teste IS NULL é feito na tabela opcional.
SELECT
    p.id_pedido,
    c.nome AS cliente,
    p.data_pedido,
    p.status
FROM pedidos AS p
INNER JOIN clientes AS c ON c.id_cliente = p.id_cliente
LEFT JOIN itens_pedido AS ip ON ip.id_pedido = p.id_pedido
WHERE ip.id_pedido IS NULL
ORDER BY p.id_pedido;

-- 5) Produtos sem qualquer venda.
SELECT
    pr.id_produto,
    pr.nome AS produto,
    cat.nome AS categoria
FROM produtos AS pr
INNER JOIN categorias AS cat ON cat.id_categoria = pr.id_categoria
LEFT JOIN itens_pedido AS ip ON ip.id_produto = pr.id_produto
WHERE ip.id_produto IS NULL
ORDER BY cat.nome, pr.nome;
