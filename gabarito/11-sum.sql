USE loja_online;

SELECT COALESCE(SUM(ip.quantidade), 0) AS unidades_vendidas
FROM itens_pedido AS ip
INNER JOIN pedidos AS p ON p.id_pedido = ip.id_pedido
WHERE p.status <> 'CANCELADO';
