USE loja_online;

SELECT ip.id_pedido, pr.nome AS produto, ip.quantidade, ip.preco_unitario
FROM itens_pedido AS ip
INNER JOIN produtos AS pr ON pr.id_produto = ip.id_produto
ORDER BY ip.id_pedido, pr.nome;
