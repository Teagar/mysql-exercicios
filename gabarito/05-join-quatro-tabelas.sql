USE loja_online;

SELECT
    p.id_pedido,
    p.data_pedido,
    c.nome AS cliente,
    pr.nome AS produto,
    ip.quantidade,
    ROUND(ip.quantidade * ip.preco_unitario, 2) AS subtotal
FROM pedidos AS p
INNER JOIN clientes AS c ON c.id_cliente = p.id_cliente
INNER JOIN itens_pedido AS ip ON ip.id_pedido = p.id_pedido
INNER JOIN produtos AS pr ON pr.id_produto = ip.id_produto
ORDER BY p.id_pedido, pr.nome;
