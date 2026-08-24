USE loja_online;

SELECT
    p.id_pedido,
    ROUND(COALESCE(SUM(ip.quantidade * ip.preco_unitario), 0.00), 2) AS subtotal,
    p.valor_frete,
    ROUND(COALESCE(SUM(ip.quantidade * ip.preco_unitario), 0.00) + p.valor_frete, 2) AS total
FROM pedidos AS p
LEFT JOIN itens_pedido AS ip ON ip.id_pedido = p.id_pedido
GROUP BY p.id_pedido, p.valor_frete
ORDER BY p.id_pedido;
