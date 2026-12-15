# Projeto Lógico de Banco de Dados — E-commerce (`ecommerce`)

Modelagem relacional, implementação SQL em **MySQL** e construção de consultas analíticas progressivas para um cenário de **E-commerce**, contemplando clientes Pessoa Física (PF) e Pessoa Jurídica (PJ), múltiplas formas de pagamento, controle de estoque, fornecedores, vendedores terceiros, pedidos e rastreamento de entregas.

---

## Estrutura do Repositório

Os scripts SQL foram organizados na ordem sequencial de execução:

1. **`01_schema.sql`** — Criação do banco de dados (`ecommerce`), tabelas, chaves primárias (`PK`), chaves estrangeiras (`FK`) e restrições de integridade.
2. **`02_alteracoes.sql`** — Ajustes estruturais aplicados sobre o esquema inicial (`ALTER TABLE`, constraints e refinamentos de colunas).
3. **`03_insert.sql`** — Carga de dados de teste (`INSERT INTO`) populando todas as entidades e tabelas associativas do modelo.
4. **`04_queries.sql`** — Conjunto de consultas SQL progressivas respondendo às perguntas de negócio do desafio.

---

## Visão Geral do Modelo Relacional

O banco `ecommerce` é composto por **16 tabelas** organizadas nos seguintes domínios:

* **Clientes e Endereços:** `clientesuperclasse`, `clientepf`, `clientepj`, `endereco` (especialização PF/PJ vinculada à superclasse de clientes).
* **Catálogo, Estoque e Parceiros:** `produto`, `estoque`, `produtoestoque`, `fornecedor`, `produtofornecedor`, `terceirovendedor`, `terceirovendedorproduto`.
* **Pedidos, Pagamentos e Logística:** `pedido`, `produtopedido`, `pagamento`, `pedidopagamento`, `entrega`.

---

## Consultas SQL Implementadas (`04_queries.sql`)

As consultas cobrem recuperações simples, filtros com `WHERE`, expressões e atributos derivados, ordenação com `ORDER BY`, agrupamentos com `GROUP BY`, filtros de grupo com `HAVING`, junções (`INNER JOIN` e `LEFT JOIN`) e expressões condicionais (`CASE`):

1. **Recuperações e filtros iniciais (Queries 1 a 3):** listagem, filtragem e ordenação de registros cadastrais e comerciais.
2. **Pedidos com subtotal de itens disponíveis acima de R$ 100,00 (Query 4):** junção entre `produtopedido` e `produto`, cálculo de subtotal agregado (`SUM(quantidade * precoUnitario)`), agrupamento por pedido e filtro de grupo com `HAVING`.
3. **Quantidade de pedidos e total de frete por cliente (Query 5):** `LEFT JOIN` entre `clientesuperclasse` e `pedido`, concatenação de nome completo (`CONCAT`), contagem de pedidos (`COUNT`) e soma de fretes (`SUM` com `COALESCE`).
4. **Relação de fornecedores e produtos (Query 6):** junção N:N entre `fornecedor`, `produtofornecedor` e `produto`, ordenada por razão social e descrição do produto.
5. **Relação de produtos, fornecedores e estoques (Query 7):** cruzamento entre `produto`, `produtofornecedor`, `fornecedor`, `produtoestoque` e `estoque`, exibindo quantidades fornecidas, quantidades em estoque e capacidade de cada local.
6. **Verificação de interseção entre vendedores terceiros e fornecedores (Query 8):** `INNER JOIN` entre `terceirovendedor` e `fornecedor` comparando a razão social (`TRIM(LOWER(...))`). *(Nos dados populados, retorna 0 registros, indicando que nenhum vendedor terceiro cadastrado atua também como fornecedor.)*
7. **Acompanhamento logístico e tempo decorrido por pedido (Query 9):** junção entre `pedido`, `clientesuperclasse` e `entrega`, calculando os dias decorridos entre compra, envio e entrega com `DATEDIFF` e `CASE`.
8. **Total pago por pedido e tipo de pagamento (Query 10):** junção entre `pedidopagamento` e `pagamento` com agrupamento por pedido e forma de pagamento (`SUM` e `COUNT`).

---

## Como Executar

1. Abra o **MySQL Workbench** (ou outro cliente MySQL 8.0+).
2. Execute os scripts rigorosamente na ordem numerada:
   * `01_schema.sql`
   * `02_alteracoes.sql`
   * `03_insert.sql`
   * `04_queries.sql`
3. Confira se o banco ativo está definido com `USE ecommerce;` antes de executar consultas isoladas.

---

## Tecnologias Utilizadas

* **SGBD:** MySQL 8.0
* **Ferramentas:** MySQL Workbench / SQL