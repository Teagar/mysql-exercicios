USE loja_online;

SELECT cat.id_categoria, cat.nome AS categoria, pr.id_produto, pr.nome AS produto
FROM produtos AS pr
RIGHT JOIN categorias AS cat ON cat.id_categoria = pr.id_categoria
ORDER BY cat.nome, pr.nome;
