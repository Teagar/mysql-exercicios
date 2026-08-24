USE loja_online;

SELECT
    pr.id_produto,
    pr.nome AS produto,
    COALESCE(SUM(CASE WHEN p.id_pedido IS NOT NULL THEN ip.quantidade ELSE 0 END), 0) AS unidades_vendidas
FROM produtos AS pr
LEFT JOIN itens_pedido AS ip ON ip.id_produto = pr.id_produto
LEFT JOIN pedidos AS p
    ON p.id_pedido = ip.id_pedido
   AND p.status <> 'CANCELADO'
GROUP BY pr.id_produto, pr.nome
ORDER BY unidades_vendidas DESC, pr.nome
LIMIT 5;
