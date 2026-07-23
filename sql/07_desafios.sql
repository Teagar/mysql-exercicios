-- 07_desafios.sql
-- ENUNCIADOS: resolva antes de abrir 08_respostas.sql.
-- Este arquivo contém somente comentários e pode ser aberto sem alterar dados.

-- Desafio 1 — CRUD / INSERT
-- Cadastre uma cliente chamada Helena Martins, com e-mail único
-- helena.martins@example.com, telefone 85999990000 e nascimento em 1994-06-15.
-- Depois consulte o registro sem depender do id gerado.

-- Desafio 2 — CRUD / UPDATE
-- Aumente em 10% o estoque de produtos ativos da categoria Papelaria.
-- Como estoque é inteiro, arredonde o novo valor para cima com CEIL().
-- Faça a alteração em uma transação e reverta-a ao final.

-- Desafio 3 — CRUD / DELETE
-- Em uma transação, insira uma categoria temporária chamada Temporária,
-- consulte-a, apague-a e confirme que não existe mais. Reverta ao final.

-- Desafio 4 — JOIN
-- Liste id do pedido, data, cliente, produto, quantidade e subtotal de cada item.
-- Não inclua pedidos sem itens. Ordene por pedido e produto.

-- Desafio 5 — LEFT JOIN
-- Liste todos os produtos com sua categoria e a quantidade total vendida.
-- Produtos sem venda devem aparecer com zero. Pedidos cancelados não contam.

-- Desafio 6 — Agregações por cliente
-- Para cada cliente, mostre quantidade de pedidos não cancelados e total gasto
-- em itens desses pedidos. Clientes sem pedidos devem aparecer com zeros.
-- Não some frete e evite contar um pedido várias vezes por causa dos itens.

-- Desafio 7 — GROUP BY e HAVING
-- Mostre categorias cuja média de preço dos produtos ativos seja maior que
-- 100,00. Exiba categoria, quantidade de produtos ativos, menor, maior e média.

-- Desafio 8 — Relatório por pedido
-- Mostre somente pedidos não cancelados cujo total (itens + frete) seja maior
-- que 300,00. Exiba id, cliente, status, subtotal, frete e total, inclusive de
-- forma compatível com ONLY_FULL_GROUP_BY. Ordene do maior total para o menor.
