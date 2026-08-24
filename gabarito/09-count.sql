USE loja_online;

SELECT
    COUNT(DISTINCT p.id_pedido) AS total_pedidos,
    COUNT(DISTINCT ip.id_pedido) AS pedidos_com_itens
FROM pedidos AS p
LEFT JOIN itens_pedido AS ip ON ip.id_pedido = p.id_pedido;
