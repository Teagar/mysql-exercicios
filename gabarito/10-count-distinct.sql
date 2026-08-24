USE loja_online;

SELECT COUNT(DISTINCT id_cliente) AS clientes_com_pedido
FROM pedidos
WHERE status <> 'CANCELADO';
