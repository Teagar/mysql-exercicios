USE loja_online;

SELECT c.id_cliente, c.nome AS cliente, COUNT(p.id_pedido) AS quantidade_pedidos
FROM clientes AS c
INNER JOIN pedidos AS p
    ON p.id_cliente = c.id_cliente
   AND p.status <> 'CANCELADO'
GROUP BY c.id_cliente, c.nome
HAVING COUNT(p.id_pedido) >= 2
ORDER BY quantidade_pedidos DESC, c.nome;
