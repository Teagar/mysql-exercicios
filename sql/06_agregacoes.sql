-- 06_agregacoes.sql
-- COUNT, SUM, AVG, MIN, MAX, GROUP BY e HAVING.

USE loja_online;

-- 1) Quantidades gerais e clientes distintos com pedido.
SELECT
    COUNT(*) AS total_pedidos,
    COUNT(DISTINCT id_cliente) AS clientes_com_pedido
FROM pedidos;

-- 2) Estatísticas de preço dos produtos por categoria.
SELECT
    cat.id_categoria,
    cat.nome AS categoria,
    COUNT(pr.id_produto) AS quantidade_produtos,
    ROUND(AVG(pr.preco), 2) AS preco_medio,
    MIN(pr.preco) AS menor_preco,
    MAX(pr.preco) AS maior_preco
FROM categorias AS cat
LEFT JOIN produtos AS pr ON pr.id_categoria = cat.id_categoria
GROUP BY cat.id_categoria, cat.nome
ORDER BY cat.nome;

-- 3) Subtotal, frete e total de cada pedido, inclusive pedido sem item.
SELECT
    p.id_pedido,
    c.nome AS cliente,
    p.status,
    COALESCE(SUM(ip.quantidade * ip.preco_unitario), 0.00) AS subtotal_itens,
    p.valor_frete,
    COALESCE(SUM(ip.quantidade * ip.preco_unitario), 0.00) + p.valor_frete
        AS total_com_frete
FROM pedidos AS p
INNER JOIN clientes AS c ON c.id_cliente = p.id_cliente
LEFT JOIN itens_pedido AS ip ON ip.id_pedido = p.id_pedido
GROUP BY
    p.id_pedido, c.nome, p.status, p.valor_frete
ORDER BY p.id_pedido;

-- 4) Faturamento por categoria, excluindo pedidos cancelados.
SELECT
    cat.id_categoria,
    cat.nome AS categoria,
    SUM(ip.quantidade) AS unidades_vendidas,
    ROUND(SUM(ip.quantidade * ip.preco_unitario), 2) AS faturamento_itens
FROM categorias AS cat
INNER JOIN produtos AS pr ON pr.id_categoria = cat.id_categoria
INNER JOIN itens_pedido AS ip ON ip.id_produto = pr.id_produto
INNER JOIN pedidos AS p ON p.id_pedido = ip.id_pedido
WHERE p.status <> 'CANCELADO'
GROUP BY cat.id_categoria, cat.nome
ORDER BY faturamento_itens DESC;

-- 5) HAVING filtra grupos: clientes com dois ou mais pedidos.
SELECT
    c.id_cliente,
    c.nome AS cliente,
    COUNT(p.id_pedido) AS quantidade_pedidos
FROM clientes AS c
INNER JOIN pedidos AS p ON p.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
HAVING COUNT(p.id_pedido) >= 2
ORDER BY quantidade_pedidos DESC, cliente;

-- 6) Produtos com pelo menos três unidades vendidas em pedidos não cancelados.
SELECT
    pr.id_produto,
    pr.nome AS produto,
    SUM(ip.quantidade) AS unidades_vendidas,
    ROUND(SUM(ip.quantidade * ip.preco_unitario), 2) AS receita
FROM produtos AS pr
INNER JOIN itens_pedido AS ip ON ip.id_produto = pr.id_produto
INNER JOIN pedidos AS p ON p.id_pedido = ip.id_pedido
WHERE p.status <> 'CANCELADO'
GROUP BY pr.id_produto, pr.nome
HAVING SUM(ip.quantidade) >= 3
ORDER BY unidades_vendidas DESC, produto;
