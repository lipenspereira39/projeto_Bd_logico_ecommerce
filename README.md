# Projeto Lógico: Schema E-commerce
Este documento descreve o modelo lógico de um banco de dados relacional projetado para um sistema de e-commerce. O objetivo é simular as transações básicas de compra e venda, gerenciamento de estoque, fornecedores e revendedores, com um foco especial na separação de tipos de clientes e rastreamento de pedidos.

🎯 1. Contexto e Objetivos do Projeto
O projeto visa criar um esquema de banco de dados robusto e normalizado que represente as operações essenciais de uma plataforma de vendas online.

Modelagem de Entidades: Criar entidades para Clientes, Produtos, Pedidos, Pagamentos e Logística.

Restrições de Negócio: Implementar regras como a exclusividade de cadastro (PF ou PJ) para Clientes e a possibilidade de múltiplos métodos de pagamento por cliente.

Testabilidade: Fornecer dados de teste para validação de integridade referencial e execução de consultas complexas.

🏗️ 2. Modelo Lógico (Entidades e Relacionamentos)
O esquema é composto por 16 tabelas principais, organizadas em áreas funcionais:

## 🗺️ Modelo de Entidades Principais (Cadastro)

| Tabela | Chave Primária (PK) | Chaves Estrangeiras (FK) | Descrição |
| :--- | :--- | :--- | :--- |
| **`cliente`** | `idCliente` | - | Informações básicas de cadastro do cliente. |
| **`cliente_pf`** | `CPF` | FK: `cliente (idCliente)` | Detalhes específicos de Pessoa Física. |
| **`cliente_pj`** | `CNPJ` | FK: `cliente (idCliente)` | Detalhes específicos de Pessoa Jurídica. |
| **`produto`** | `idProduto` | - | Detalhes e valor do produto. |
| **`forma_pagamento`** | `idForma_pagamento` | - | Tipos de pagamento aceitos (PIX, Cartão, Boleto, etc.). |
| **`estoque`** | `idEstoque` | - | Locais de armazenamento. |
| **`fornecedor`** | `idFornecedor` | - | Empresas que fornecem os produtos. |
| **`revendedor`** | `idRevendedor` | - | Entidades que revendem os produtos. |

## 📦 Modelo de Entidades Secundárias (Transações e Logística)

| Tabela | Chave Primária (PK) | Chaves Estrangeiras (FK) | Descrição |
| :--- | :--- | :--- | :--- |
| **`pedido`** | `idPedido` | FK: `cliente (idCliente)` | Informações centrais do pedido: frete, valor total e status geral. |
| **`pagamento_pedido`** | `idPagamento_Pedido` | FKs: `forma_pagamento (idForma_pagamento)`, `pedido (idPedido)` | Registro de pagamentos efetuados para um pedido. |
| **`entrega`** | `idEntrega` | FK: `pedido (idPedido)` | Detalhes da entrega, status logístico e código de rastreio. |

## 🤝 Tabelas de Relacionamento (Associações N:N)

| Tabela | Chave Primária Composta (PK) | Chaves Estrangeiras (FK) | Descrição |
| :--- | :--- | :--- | :--- |
| **`relacao_produto_pedido`** | `(idProduto, idPedido)` | FKs: `produto`, `pedido` | Mapeia os **itens e suas quantidades** incluídas em cada pedido. |
| **`cliente_forma_pagamento`** | `(idCliente, idForma_pagamento)` | FKs: `cliente`, `forma_pagamento` | Indica quais **formas de pagamento** estão disponíveis/associadas a um cliente. |
| **`produto_estoque`** | `(idProduto, idEstoque)` | FKs: `produto`, `estoque` | Registra a **quantidade de um produto** disponível em um local de estoque específico. |
| **`produto_fornecedor`** | `(idProduto, idFornecedor)` | FKs: `produto`, `fornecedor` | Mapeia qual **fornecedor** fornece qual produto (relação muitos-para-muitos). |
| **`revendedor_produto`** | `(idProduto, idRevendedor)` | FKs: `produto`, `revendedor` | Mapeia os **produtos** que estão disponíveis para serem vendidos por um revendedor. |


3. 💾 Persistência de Dados para Teste
O script SQL de persistência de dados (DML) está disponível para popular todas as 16 tabelas com informações fictícias, garantindo a integridade referencial e cenários de teste (pedidos pagos, pedidos pendentes, estoque baixo, etc.).

4. 📈 Desenvolvimento de Queries de Análise
As queries complexas encontram-se nos scripts anexados ao projeto.
