USE loja_online;

SELECT
    c.id_cliente,
    c.nome AS cliente,
    COUNT(tp.id_pedido) AS quantidade_pedidos,
    COALESCE(SUM(tp.unidades), 0) AS unidades_compradas,
    ROUND(COALESCE(SUM(tp.subtotal), 0.00), 2) AS subtotal_itens,
    ROUND(COALESCE(SUM(tp.valor_frete), 0.00), 2) AS frete_total,
    ROUND(COALESCE(AVG(tp.subtotal), 0.00), 2) AS ticket_medio,
    MAX(tp.data_pedido) AS ultima_compra
FROM clientes AS c
LEFT JOIN (
    SELECT
        p.id_pedido,
        p.id_cliente,
        p.data_pedido,
        p.valor_frete,
        COALESCE(SUM(ip.quantidade), 0) AS unidades,
        COALESCE(SUM(ip.quantidade * ip.preco_unitario), 0.00) AS subtotal
    FROM pedidos AS p
    LEFT JOIN itens_pedido AS ip ON ip.id_pedido = p.id_pedido
    WHERE p.status <> 'CANCELADO'
    GROUP BY p.id_pedido, p.id_cliente, p.data_pedido, p.valor_frete
) AS tp ON tp.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
HAVING COALESCE(SUM(tp.subtotal), 0.00) > 200.00
    OR COUNT(tp.id_pedido) = 0
ORDER BY subtotal_itens DESC, c.nome;
