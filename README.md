# Exercício MySQL 8+ — Loja Online

Projeto educacional completo, em português do Brasil, para praticar banco de dados relacional, configuração e administração básica do MySQL, modelagem, CRUD, `JOIN` e agregações.

## Objetivo

Ao concluir o projeto, você deverá ser capaz de:

- explicar tabelas, linhas, colunas, chaves e integridade referencial;
- configurar e acessar o MySQL por CLI e MySQL Workbench;
- modelar entidades, atributos, relacionamentos e cardinalidades;
- criar banco, tabelas, restrições e índices;
- executar CRUD (`INSERT`, `SELECT`, `UPDATE` e `DELETE`);
- combinar tabelas com `INNER JOIN` e `LEFT JOIN`;
- produzir relatórios com `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY` e `HAVING`.

## Conceitos essenciais

Um **banco relacional** armazena dados em tabelas relacionadas. Cada linha representa uma ocorrência e cada coluna, um atributo. A **chave primária (PK)** identifica uma linha de forma única. A **chave estrangeira (FK)** aponta para uma PK (ou chave candidata) de outra tabela e mantém a integridade referencial.

Neste projeto:

- constraints como `NOT NULL`, `UNIQUE`, `CHECK` e `FOREIGN KEY` protegem a qualidade dos dados;
- índices aceleram filtros e junções, com custo adicional de armazenamento e escrita;
- `DECIMAL` é usado para dinheiro, evitando imprecisões típicas de ponto flutuante;
- `DATE` representa apenas uma data; `DATETIME` representa data e horário;
- o preço é copiado para `itens_pedido.preco_unitario` para preservar o valor histórico da venda.

## Configuração do MySQL 8+

1. Instale **MySQL Server 8 ou superior** pelo método recomendado para seu sistema operacional.
2. Durante a instalação, defina as credenciais administrativas de acordo com sua política local. Este projeto **não presume uma senha**.
3. Confirme que o serviço está ativo e teste a versão:

```bash
mysql --version
mysql -u root -p
```

O parâmetro `-p` solicita a senha de forma interativa; não escreva senhas em comandos, scripts ou repositórios. Se sua instalação usar outro usuário administrativo, substitua `root`.

No cliente MySQL, confira o servidor:

```sql
SELECT VERSION();
SHOW DATABASES;
```

> Em ambientes Linux configurados com autenticação por socket, a administração pode exigir um comando próprio da distribuição, como `sudo mysql`. Consulte a documentação do seu ambiente.

## Administração básica e privilégio mínimo

Execute `sql/01_database.sql` como administrador. Ele recria o banco e contém um bloco **comentado** para criar um usuário de estudo. Escolha nome, host e senha adequados; não reutilize os valores ilustrativos literalmente.

Exemplo de política de privilégio mínimo após criar o banco:

```sql
CREATE USER 'aluno_loja'@'localhost' IDENTIFIED BY 'SUBSTITUA_POR_UMA_SENHA_FORTE';
GRANT SELECT, INSERT, UPDATE, DELETE ON loja_online.* TO 'aluno_loja'@'localhost';
SHOW GRANTS FOR 'aluno_loja'@'localhost';
```

O usuário da aplicação não precisa de privilégios globais nem de `GRANT OPTION`. O administrador continua responsável por DDL, backup e usuários. Comandos úteis:

```sql
SHOW DATABASES;
USE loja_online;
SHOW TABLES;
DESCRIBE produtos;
SHOW INDEX FROM produtos;
SHOW GRANTS;
```

Para remover o usuário de laboratório, se necessário:

```sql
DROP USER 'aluno_loja'@'localhost';
```

## Modelagem MER

### Entidades e atributos principais

- **clientes**: identificação, nome, e-mail, telefone e datas de cadastro/nascimento;
- **categorias**: identificação, nome único e descrição;
- **produtos**: identificação, categoria, nome, preço, estoque e estado ativo;
- **pedidos**: identificação, cliente, data, status e frete;
- **itens_pedido**: pedido, produto, quantidade e preço unitário histórico.

### Cardinalidades

- um cliente realiza zero ou muitos pedidos; cada pedido pertence a exatamente um cliente (`1:N`);
- uma categoria classifica zero ou muitos produtos; cada produto pertence a exatamente uma categoria (`1:N`);
- um pedido contém um ou muitos itens; cada item pertence a exatamente um pedido (`1:N`);
- um produto aparece em zero ou muitos itens; cada item referencia exatamente um produto (`1:N`);
- pedidos e produtos formam uma relação conceitual `N:N`, resolvida por `itens_pedido`.

```mermaid
erDiagram
    CLIENTES ||--o{ PEDIDOS : realiza
    CATEGORIAS ||--o{ PRODUTOS : classifica
    PEDIDOS ||--|{ ITENS_PEDIDO : contem
    PRODUTOS ||--o{ ITENS_PEDIDO : aparece_em

    CLIENTES {
        bigint id_cliente PK
        varchar nome
        varchar email UK
        date data_nascimento
        datetime criado_em
    }
    CATEGORIAS {
        bigint id_categoria PK
        varchar nome UK
        varchar descricao
    }
    PRODUTOS {
        bigint id_produto PK
        bigint id_categoria FK
        varchar nome
        decimal preco
        int estoque
        boolean ativo
        datetime criado_em
    }
    PEDIDOS {
        bigint id_pedido PK
        bigint id_cliente FK
        datetime data_pedido
        varchar status
        decimal valor_frete
    }
    ITENS_PEDIDO {
        bigint id_pedido PK, FK
        bigint id_produto PK, FK
        int quantidade
        decimal preco_unitario
    }
```

A PK composta de `itens_pedido` impede repetir o mesmo produto no mesmo pedido. As FKs usam `RESTRICT` para proteger histórico e `CASCADE` apenas para apagar itens quando um pedido é apagado.

## Estrutura do projeto

```text
/mysql-exercicio-loja/
├── README.md
└── sql/
    ├── 01_database.sql
    ├── 02_schema.sql
    ├── 03_seed.sql
    ├── 04_crud.sql
    ├── 05_joins.sql
    ├── 06_agregacoes.sql
    ├── 07_desafios.sql
    └── 08_respostas.sql
```

## Ordem de execução

Os scripts foram numerados para execução sequencial. Os arquivos `04`, `05`, `06` e `08` selecionam o banco por conta própria.

1. `01_database.sql`: recria o banco (ação destrutiva);
2. `02_schema.sql`: cria tabelas, constraints e índices;
3. `03_seed.sql`: insere dados consistentes;
4. `04_crud.sql`: demonstra CRUD dentro de transação com `ROLLBACK`;
5. `05_joins.sql`: consultas de relacionamento;
6. `06_agregacoes.sql`: relatórios agregados;
7. `07_desafios.sql`: enunciados sem respostas;
8. `08_respostas.sql`: soluções comentadas.

### Pela CLI

A partir da raiz do projeto, informe o usuário apropriado e digite a senha quando solicitado:

```bash
mysql -u root -p < sql/01_database.sql
mysql -u root -p loja_online < sql/02_schema.sql
mysql -u root -p loja_online < sql/03_seed.sql
mysql -u root -p loja_online < sql/04_crud.sql
mysql -u root -p loja_online < sql/05_joins.sql
mysql -u root -p loja_online < sql/06_agregacoes.sql
mysql -u root -p loja_online < sql/08_respostas.sql
```

Também é possível entrar no cliente e usar `SOURCE` com caminhos absolutos ou relativos:

```sql
SOURCE sql/01_database.sql;
SOURCE sql/02_schema.sql;
SOURCE sql/03_seed.sql;
```

### Pelo MySQL Workbench

1. Crie/teste uma conexão sem salvar senha se a política local não permitir.
2. Abra cada arquivo em **File > Open SQL Script**.
3. Execute na ordem numérica pelo ícone de raio.
4. Atualize o painel **Schemas** e selecione `loja_online` como schema padrão.
5. Observe a grade de resultados e as mensagens de execução.

## Exercício proposto

Primeiro execute `01` a `03`. Depois leia os enunciados de `07_desafios.sql` e tente resolvê-los em um arquivo próprio. Só então compare com `08_respostas.sql`. Os arquivos `04` a `06` funcionam como exemplos graduais.

### Funções e comandos sugeridos

- DDL/administração: `CREATE DATABASE`, `CREATE TABLE`, `SHOW`, `DESCRIBE`, `CREATE INDEX`;
- CRUD: `INSERT`, `SELECT`, `UPDATE`, `DELETE`, `WHERE`, `ORDER BY`, `LIMIT`;
- relacionamentos: `INNER JOIN`, `LEFT JOIN`, aliases;
- agregação: `COUNT`, `COUNT(DISTINCT ...)`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING`, `COALESCE`, `ROUND`;
- apoio: subconsultas, `CASE`, `START TRANSACTION`, `ROLLBACK`.

## Regras

1. Use MySQL 8+ e execute os scripts na ordem indicada.
2. Não altere IDs ou nomes antes de terminar a primeira execução completa.
3. Não use `FLOAT`/`DOUBLE` para valores monetários.
4. Em consultas agrupadas, respeite `ONLY_FULL_GROUP_BY`: toda coluna não agregada deve estar no `GROUP BY`.
5. Diferencie filtros: `WHERE` filtra linhas antes do agrupamento; `HAVING` filtra grupos depois dele.
6. Preserve pedidos históricos: não apague clientes/produtos referenciados sem entender as FKs.
7. Não armazene senha real em arquivos. Use entrada interativa ou um gerenciador seguro.
8. Faça os desafios antes de consultar as respostas.

## Critérios de conclusão

Considere o exercício concluído quando você conseguir:

- criar o schema sem erros no MySQL 8+;
- explicar as cinco entidades e todas as cardinalidades;
- demonstrar as quatro operações CRUD e o efeito do `ROLLBACK`;
- escrever `INNER JOIN` e `LEFT JOIN` sem produto cartesiano acidental;
- gerar relatórios com todas as agregações solicitadas;
- explicar por que pedidos sem itens e produtos sem venda aparecem em alguns `LEFT JOIN`;
- resolver os oito desafios e comparar resultados com as respostas;
- identificar PKs, FKs, constraints e índices com `SHOW`/`DESCRIBE`.

## Reinicialização e segurança

`01_database.sql` contém `DROP DATABASE IF EXISTS loja_online`; portanto, apaga qualquer banco anterior com esse nome. Use somente em ambiente de estudos. Para recomeçar, execute novamente `01`, `02` e `03`.
