USE loja_online;

SELECT DISTINCT p.id_pedido, c.nome AS cliente, p.status
FROM pedidos AS p
INNER JOIN clientes AS c ON c.id_cliente = p.id_cliente
INNER JOIN itens_pedido AS ip ON ip.id_pedido = p.id_pedido
ORDER BY p.id_pedido;
