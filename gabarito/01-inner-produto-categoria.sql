USE loja_online;

SELECT pr.id_produto, pr.nome AS produto, cat.nome AS categoria
FROM produtos AS pr
INNER JOIN categorias AS cat ON cat.id_categoria = pr.id_categoria
ORDER BY pr.nome;
