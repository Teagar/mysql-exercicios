USE loja_online;

SELECT MIN(preco) AS menor_preco, MAX(preco) AS maior_preco
FROM produtos
WHERE ativo = TRUE;
