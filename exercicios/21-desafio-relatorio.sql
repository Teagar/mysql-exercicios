USE loja_online;

-- Exercício 21: produza um relatório gerencial por cliente, incluindo clientes sem
-- compras. Considere apenas pedidos não cancelados e mostre id, nome, quantidade
-- distinta de pedidos, unidades compradas, subtotal dos itens, frete total (sem
-- multiplicá-lo pela quantidade de itens), ticket médio por pedido e data da última
-- compra. Mostre somente clientes cujo subtotal seja maior que 200,00 ou que ainda
-- não tenham pedidos válidos. Ordene por subtotal decrescente e nome. A consulta deve
-- ser compatível com ONLY_FULL_GROUP_BY. Pré-agregue os itens por pedido em uma tabela
-- derivada para não multiplicar o frete; não use CTE.
