USE loja_online;

SELECT
    cat.id_categoria,
    cat.nome AS categoria,
    COUNT(pr.id_produto) AS quantidade_produtos,
    ROUND(AVG(pr.preco), 2) AS preco_medio,
    MIN(pr.preco) AS menor_preco,
    MAX(pr.preco) AS maior_preco
FROM categorias AS cat
LEFT JOIN produtos AS pr ON pr.id_categoria = cat.id_categoria
GROUP BY cat.id_categoria, cat.nome
ORDER BY cat.nome;
