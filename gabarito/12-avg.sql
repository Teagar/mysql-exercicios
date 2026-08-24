USE loja_online;

SELECT ROUND(AVG(preco), 2) AS preco_medio
FROM produtos
WHERE ativo = TRUE;
