USE loja_online;

SELECT
    cat.id_categoria,
    cat.nome AS categoria,
    COUNT(DISTINCT p.id_pedido) AS quantidade_pedidos,
    ROUND(COALESCE(SUM(
        CASE WHEN p.id_pedido IS NOT NULL THEN ip.quantidade * ip.preco_unitario ELSE 0.00 END
    ), 0.00), 2) AS receita
FROM categorias AS cat
LEFT JOIN produtos AS pr ON pr.id_categoria = cat.id_categoria
LEFT JOIN itens_pedido AS ip ON ip.id_produto = pr.id_produto
LEFT JOIN pedidos AS p
    ON p.id_pedido = ip.id_pedido
   AND p.status <> 'CANCELADO'
GROUP BY cat.id_categoria, cat.nome
ORDER BY receita DESC, cat.nome;
