-- 02_schema.sql
-- Cria o modelo relacional da loja online no MySQL 8+.

USE loja_online;

CREATE TABLE clientes (
    id_cliente BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    nome VARCHAR(120) NOT NULL,
    email VARCHAR(180) NOT NULL,
    telefone VARCHAR(20) NULL,
    data_nascimento DATE NULL,
    criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_clientes PRIMARY KEY (id_cliente),
    CONSTRAINT uq_clientes_email UNIQUE (email)
) ENGINE = InnoDB;

CREATE TABLE categorias (
    id_categoria BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    nome VARCHAR(80) NOT NULL,
    descricao VARCHAR(255) NULL,
    CONSTRAINT pk_categorias PRIMARY KEY (id_categoria),
    CONSTRAINT uq_categorias_nome UNIQUE (nome)
) ENGINE = InnoDB;

CREATE TABLE produtos (
    id_produto BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    id_categoria BIGINT UNSIGNED NOT NULL,
    nome VARCHAR(150) NOT NULL,
    descricao VARCHAR(500) NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT UNSIGNED NOT NULL DEFAULT 0,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_produtos PRIMARY KEY (id_produto),
    CONSTRAINT uq_produtos_categoria_nome UNIQUE (id_categoria, nome),
    CONSTRAINT ck_produtos_preco CHECK (preco >= 0.00),
    CONSTRAINT fk_produtos_categorias FOREIGN KEY (id_categoria)
        REFERENCES categorias (id_categoria)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
) ENGINE = InnoDB;

CREATE TABLE pedidos (
    id_pedido BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    id_cliente BIGINT UNSIGNED NOT NULL,
    data_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'PENDENTE',
    valor_frete DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    observacao VARCHAR(500) NULL,
    CONSTRAINT pk_pedidos PRIMARY KEY (id_pedido),
    CONSTRAINT ck_pedidos_status CHECK (
        status IN ('PENDENTE', 'PAGO', 'ENVIADO', 'ENTREGUE', 'CANCELADO')
    ),
    CONSTRAINT ck_pedidos_frete CHECK (valor_frete >= 0.00),
    CONSTRAINT fk_pedidos_clientes FOREIGN KEY (id_cliente)
        REFERENCES clientes (id_cliente)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
) ENGINE = InnoDB;

CREATE TABLE itens_pedido (
    id_pedido BIGINT UNSIGNED NOT NULL,
    id_produto BIGINT UNSIGNED NOT NULL,
    quantidade INT UNSIGNED NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_itens_pedido PRIMARY KEY (id_pedido, id_produto),
    CONSTRAINT ck_itens_quantidade CHECK (quantidade > 0),
    CONSTRAINT ck_itens_preco CHECK (preco_unitario >= 0.00),
    CONSTRAINT fk_itens_pedidos FOREIGN KEY (id_pedido)
        REFERENCES pedidos (id_pedido)
        ON UPDATE RESTRICT
        ON DELETE CASCADE,
    CONSTRAINT fk_itens_produtos FOREIGN KEY (id_produto)
        REFERENCES produtos (id_produto)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
) ENGINE = InnoDB;

-- As colunas FK de produtos e itens_pedido já iniciam índices por causa
-- das chaves UNIQUE/PRIMARY. Estes índices atendem filtros e relatórios frequentes.
CREATE INDEX idx_produtos_nome ON produtos (nome);
CREATE INDEX idx_produtos_ativo_preco ON produtos (ativo, preco);
CREATE INDEX idx_pedidos_cliente_data ON pedidos (id_cliente, data_pedido);
CREATE INDEX idx_pedidos_status_data ON pedidos (status, data_pedido);
CREATE INDEX idx_itens_produto ON itens_pedido (id_produto);

SHOW TABLES;
