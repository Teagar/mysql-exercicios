-- 03_seed.sql
-- Dados variados: cliente sem pedido, categoria/produto sem venda,
-- pedido sem item e pedido cancelado, úteis para JOINs e agregações.

USE loja_online;

INSERT INTO clientes
    (id_cliente, nome, email, telefone, data_nascimento, criado_em)
VALUES
    (1, 'Ana Souza', 'ana.souza@example.com', '11987654321', '1991-04-12', '2025-01-05 09:00:00'),
    (2, 'Bruno Lima', 'bruno.lima@example.com', '21976543210', '1987-09-23', '2025-01-07 10:30:00'),
    (3, 'Carla Mendes', 'carla.mendes@example.com', '31965432109', '1995-02-18', '2025-01-09 14:15:00'),
    (4, 'Diego Alves', 'diego.alves@example.com', NULL, '1983-12-02', '2025-01-10 16:45:00'),
    (5, 'Elisa Rocha', 'elisa.rocha@example.com', '41954321098', '2000-07-30', '2025-01-15 11:20:00'),
    (6, 'Fábio Costa', 'fabio.costa@example.com', '51943210987', NULL, '2025-01-20 08:10:00'),
    (7, 'Gabriela Nunes', 'gabriela.nunes@example.com', '71932109876', '1992-11-11', '2025-02-01 13:00:00');

INSERT INTO categorias (id_categoria, nome, descricao)
VALUES
    (1, 'Eletrônicos', 'Dispositivos e acessórios eletrônicos.'),
    (2, 'Livros', 'Livros técnicos e de negócios.'),
    (3, 'Casa e Cozinha', 'Itens para organização e uso doméstico.'),
    (4, 'Esporte', 'Produtos para atividade física e lazer.'),
    (5, 'Papelaria', 'Materiais de escrita e escritório.'),
    (6, 'Jardinagem', 'Ferramentas e acessórios para jardim.');

INSERT INTO produtos
    (id_produto, id_categoria, nome, descricao, preco, estoque, ativo, criado_em)
VALUES
    (1, 1, 'Mouse sem fio', 'Mouse óptico com receptor USB.', 89.90, 40, TRUE, '2025-01-02 09:00:00'),
    (2, 1, 'Teclado mecânico', 'Teclado ABNT2 com iluminação.', 299.90, 15, TRUE, '2025-01-02 09:10:00'),
    (3, 1, 'Monitor 24 polegadas', 'Monitor IPS Full HD.', 899.00, 8, TRUE, '2025-01-02 09:20:00'),
    (4, 2, 'SQL para Iniciantes', 'Introdução prática a bancos relacionais.', 79.90, 30, TRUE, '2025-01-03 10:00:00'),
    (5, 2, 'Modelagem de Dados', 'MER, normalização e projeto lógico.', 119.50, 20, TRUE, '2025-01-03 10:10:00'),
    (6, 3, 'Cafeteira Elétrica', 'Cafeteira com jarra de 1,2 litro.', 189.90, 12, TRUE, '2025-01-04 11:00:00'),
    (7, 3, 'Jogo de Potes', 'Conjunto com dez potes herméticos.', 99.00, 25, TRUE, '2025-01-04 11:10:00'),
    (8, 4, 'Tapete de Yoga', 'Tapete antiderrapante de 6 mm.', 129.90, 18, TRUE, '2025-01-05 12:00:00'),
    (9, 4, 'Garrafa Térmica', 'Garrafa esportiva de 750 ml.', 69.90, 50, TRUE, '2025-01-05 12:10:00'),
    (10, 5, 'Caderno Pontilhado', 'Caderno capa dura com 96 folhas.', 39.90, 60, TRUE, '2025-01-06 13:00:00'),
    (11, 5, 'Kit Canetas', 'Kit com doze canetas coloridas.', 29.90, 45, TRUE, '2025-01-06 13:10:00'),
    (12, 1, 'Webcam HD', 'Webcam 1080p com microfone.', 249.90, 0, FALSE, '2025-01-07 14:00:00'),
    (13, 6, 'Pá de Jardim', 'Pá compacta com cabo emborrachado.', 45.00, 14, TRUE, '2025-01-08 15:00:00');

INSERT INTO pedidos
    (id_pedido, id_cliente, data_pedido, status, valor_frete, observacao)
VALUES
    (1, 1, '2025-02-01 10:15:00', 'ENTREGUE', 15.00, NULL),
    (2, 2, '2025-02-03 14:40:00', 'ENTREGUE', 20.00, 'Entregar na portaria.'),
    (3, 1, '2025-02-10 09:05:00', 'CANCELADO', 12.00, 'Cancelado antes do envio.'),
    (4, 3, '2025-02-12 18:20:00', 'ENVIADO', 18.50, NULL),
    (5, 4, '2025-03-01 11:30:00', 'PAGO', 0.00, 'Retirada no local.'),
    (6, 5, '2025-03-03 16:10:00', 'PENDENTE', 22.00, NULL),
    (7, 2, '2025-03-05 08:45:00', 'ENTREGUE', 16.00, NULL),
    (8, 6, '2025-03-07 13:25:00', 'PAGO', 25.00, NULL),
    (9, 3, '2025-03-10 17:00:00', 'ENTREGUE', 14.00, NULL),
    (10, 1, '2025-03-15 12:00:00', 'PENDENTE', 10.00, 'Aguardando confirmação de pagamento.'),
    (11, 4, '2025-03-18 09:30:00', 'PENDENTE', 9.50, 'Carrinho convertido, ainda sem itens.');

INSERT INTO itens_pedido (id_pedido, id_produto, quantidade, preco_unitario)
VALUES
    (1, 1, 2, 89.90),
    (1, 4, 1, 79.90),
    (2, 3, 1, 899.00),
    (2, 10, 2, 39.90),
    (3, 2, 1, 299.90),
    (4, 5, 1, 119.50),
    (4, 8, 2, 129.90),
    (5, 6, 1, 189.90),
    (5, 7, 3, 99.00),
    (6, 9, 2, 69.90),
    (6, 11, 1, 29.90),
    (7, 2, 1, 289.90),
    (7, 4, 2, 79.90),
    (7, 11, 3, 29.90),
    (8, 3, 1, 879.00),
    (8, 9, 1, 69.90),
    (9, 1, 1, 89.90),
    (9, 5, 1, 119.50),
    (9, 10, 4, 39.90),
    (10, 8, 1, 129.90);

-- Ajusta AUTO_INCREMENT após IDs explícitos e fornece verificação rápida.
SELECT 'clientes' AS tabela, COUNT(*) AS quantidade FROM clientes
UNION ALL SELECT 'categorias', COUNT(*) FROM categorias
UNION ALL SELECT 'produtos', COUNT(*) FROM produtos
UNION ALL SELECT 'pedidos', COUNT(*) FROM pedidos
UNION ALL SELECT 'itens_pedido', COUNT(*) FROM itens_pedido;
