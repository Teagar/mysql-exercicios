USE loja_online;

SELECT p.id_pedido, p.data_pedido, p.status, c.nome AS cliente
FROM pedidos AS p
INNER JOIN clientes AS c ON c.id_cliente = p.id_cliente
ORDER BY p.data_pedido;
