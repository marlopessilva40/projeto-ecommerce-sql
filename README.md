# E-commerce MySQL Project

Projeto modular em **MySQL** para o schema `ecommerce`, cobrindo modelagem relacional, alterações estruturais e regras de cascata, carga de dados, consultas analíticas, índices, procedure CRUD, views, triggers de auditoria e validação, controle de acesso (DCL) e roteiros de validação por perfil[cite: 11, 12, 13, 14, 15, 16, 17, 18, 19, 20].

## Arquitetura do banco (`ecommerce`)

* **Clientes e endereços:** `Endereco`, `ClienteSuperClasse` (`PF`/`PJ`), `ClientePf`, `ClientePj`
* **Pedidos e pagamentos:** `Pedido`, `Pagamento`, `PedidoPagamento`, `Entrega`
* **Catálogo e estoque:** `Produto`, `ProdutoPedido`, `Estoque`, `ProdutoEstoque`
* **Parceiros:** `Fornecedor`, `ProdutoFornecedor`, `TerceiroVendedor`, `TerceiroVendedorProduto`
* **Auditoria e histórico:** tabelas auxiliares de log para exclusão de clientes e histórico de alteração de preço em `Produto`[cite: 11, 17]

## Estrutura e ordem de execução

| Ordem | Script | Responsabilidade |
| :---: | :--- | :--- |
| 1 | `01_Schema_2.sql` | Criação do banco `ecommerce` (`utf8mb4_0900_ai_ci`) e tabelas base (`InnoDB`) |
| 2 | `02_Alterações_2.sql` | Ajustes de colunas, padronização de chaves (`idTerceiroVendedor`) e regras `ON UPDATE` / `ON DELETE` |
| 3 | `03_Insert_2.sql` | Ajustes pontuais de domínio e carga inicial dos registros |
| 4 | `04_Queries_2.sql` | Consultas de verificação, agregações, joins, logística e totais por pagamento |
| 5 | `05_Indice_2.sql` | Índices secundários, `EXPLAIN` e laboratório `HASH` (incluindo tabela `MEMORY`) |
| 6 | `06_Procedure_2.sql` | Procedure `sp_produto_crud` e chamadas de teste (`INSERT`, `UPDATE`, `DELETE`) |
| 7 | `07_views.sql` | Views analíticas (`vw_clientes_localidades`, `vw_parceiros_responsaveis`, `vw_produtos_mais_vendidos`, `vw_pedido_produtos_estoque`, `vw_clientes_perfil_recorrencia`) |
| 8 | `08_triggers.sql` | Tabelas de auditoria/histórico e triggers (`BEFORE DELETE` em clientes, `BEFORE UPDATE` em preço de produto e validações em `ProdutoPedido`) |
| 9 | `09_privilegios.sql` | Criação dos usuários (`gerente_ecommerce`, `operador_ecommerce`), `GRANT`, `FLUSH PRIVILEGES` e `SHOW GRANTS` |
| 10 | `10_gerente.sql` | Roteiro de consulta para validar o acesso do gerente |
| 11 | `11_operador_ecommerce.sql` | Roteiro de validação de permissões e bloqueios (`SELECT`/`INSERT` negados) do operador[cite: 11, 12, 13, 14, 15, 16, 17, 18, 19, 20]

> **Ordem crítica:** execute `07_views.sql` **antes** de `09_privilegios.sql` para que os `GRANT SELECT` nas views funcionem em uma instalação limpa[cite: 17, 18].

## Perfis de acesso e validação

* **`gerente_ecommerce'@'localhost`:** leitura nas views gerenciais configuradas em `09_privilegios.sql` (incluindo `vw_pedido_produtos_estoque` quando habilitada no grant)[cite: 18, 19].
* **`operador_ecommerce'@'localhost`:** leitura restrita a `vw_produtos_mais_vendidos`, com bloqueio esperado em tabelas base e demais views[cite: 18, 20].

```bash
# Conexão via CLI para testes
mysql -h 127.0.0.1 -P 3306 -u operador_ecommerce -p ecommerce
mysql -h 127.0.0.1 -P 3306 -u gerente_ecommerce -p ecommerce