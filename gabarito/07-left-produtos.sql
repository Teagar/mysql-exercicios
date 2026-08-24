USE loja_online;

SELECT pr.id_produto, pr.nome AS produto, ip.id_pedido
FROM produtos AS pr
LEFT JOIN itens_pedido AS ip ON ip.id_produto = pr.id_produto
ORDER BY pr.nome, ip.id_pedido;
