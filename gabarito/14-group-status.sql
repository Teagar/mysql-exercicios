USE loja_online;

SELECT status, COUNT(*) AS quantidade_pedidos
FROM pedidos
GROUP BY status
ORDER BY quantidade_pedidos DESC, status;
