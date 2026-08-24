USE loja_online;

SELECT
    c.id_cliente,
    c.nome AS cliente,
    COUNT(DISTINCT p.id_pedido) AS quantidade_pedidos,
    ROUND(COALESCE(SUM(ip.quantidade * ip.preco_unitario), 0.00), 2) AS total_gasto
FROM clientes AS c
LEFT JOIN pedidos AS p
    ON p.id_cliente = c.id_cliente
   AND p.status <> 'CANCELADO'
LEFT JOIN itens_pedido AS ip ON ip.id_pedido = p.id_pedido
GROUP BY c.id_cliente, c.nome
ORDER BY total_gasto DESC, c.nome;
