USE loja_online;

SELECT c.id_cliente, c.nome AS cliente, p.id_pedido, p.status
FROM clientes AS c
LEFT JOIN pedidos AS p ON p.id_cliente = c.id_cliente
ORDER BY c.nome, p.id_pedido;
