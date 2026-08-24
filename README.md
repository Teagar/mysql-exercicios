# 011 - JOINs e agregações no MySQL

Trilha prática de MySQL 8+ para combinar dados de uma loja com `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, agregações e relatórios. O branch `main` contém somente infraestrutura e enunciados; as respostas existem apenas em `gabarito/` no branch `gabarito`.

## Banco de estudo

O modelo possui clientes, categorias, produtos, pedidos e itens. O seed inclui cliente sem pedido, produto e categoria sem venda, pedido sem item, preços históricos e pedido cancelado para tornar diferenças entre junções observáveis.

Execute na ordem:

```bash
mysql -u root -p < sql/reset.sql
mysql -u root -p loja_online < sql/schema.sql
mysql -u root -p loja_online < sql/seed.sql
```

`reset.sql` apaga somente `loja_online`; use em laboratório. Depois execute cada solução separadamente. As consultas devem funcionar com `ONLY_FULL_GROUP_BY`, usar colunas explícitas e aliases claros.

## Exercícios

1. `exercicios/01-inner-produto-categoria.sql`: primeiro `INNER JOIN`.
2. `exercicios/02-inner-pedido-cliente.sql`: pedidos e clientes.
3. `exercicios/03-inner-itens-produtos.sql`: itens e produtos.
4. `exercicios/04-join-tres-tabelas.sql`: cruzamento de três tabelas.
5. `exercicios/05-join-quatro-tabelas.sql`: detalhes de venda.
6. `exercicios/06-left-clientes.sql`: clientes sem pedidos.
7. `exercicios/07-left-produtos.sql`: produtos sem venda.
8. `exercicios/08-right-join.sql`: uso didático de `RIGHT JOIN`.
9. `exercicios/09-count.sql`: contagens gerais.
10. `exercicios/10-count-distinct.sql`: clientes compradores.
11. `exercicios/11-sum.sql`: unidades vendidas.
12. `exercicios/12-avg.sql`: preço médio.
13. `exercicios/13-min-max.sql`: faixa de preço.
14. `exercicios/14-group-status.sql`: agrupamento por status.
15. `exercicios/15-group-categoria.sql`: estatísticas por categoria.
16. `exercicios/16-having.sql`: filtro de grupos.
17. `exercicios/17-total-pedido.sql`: total por pedido.
18. `exercicios/18-relatorio-clientes.sql`: relatório por cliente.
19. `exercicios/19-ranking-produtos.sql`: ranking de produtos.
20. `exercicios/20-ranking-categorias.sql`: ranking de categorias.
21. `exercicios/21-desafio-relatorio.sql`: relatório gerencial completo.

Pedidos cancelados só devem ser excluídos quando o enunciado disser. Ao usar `LEFT JOIN`, posicione filtros da tabela opcional no `ON` quando precisar preservar linhas sem correspondência. `RIGHT JOIN` é praticado uma vez; em código real, prefira reordenar as tabelas e usar `LEFT JOIN` quando isso melhorar a leitura.
