-- ===================================
-- INSERÇÃO DE DADOS (DML)
-- ===================================

-- CLIENTE
INSERT INTO cliente (idCliente, Nome, Endereco, Tipo_Cliente) VALUES
(1, 'Maria Silva', 'Rua silva de prata 29, caranga - cidade das flores', 'PF'),
(2, 'Matheus Pimentael', 'Rua geraldo santos 12, sobral - cidade das flores', 'PF'),
(3, 'Ricardo santos', 'AV. Almeida Cruz 45, centro - cidade das flores', 'PJ'),
(4, 'Eduardo Cosmos', 'Rua Bernado Colto 120, augusta - cidade das flores', 'PJ'),
(5, 'Roberta Alencar', 'AV. João Luz 229, centro - cidade das flores', 'PF'),
(6, 'Hevellin Whab', 'AV. Principal leste 10, centro - cidade das flores', 'PF');

-- CLIENTE PF
INSERT INTO cliente_pf (CPF, Data_Nascimento, Cliente_idCliente) VALUES
('12345678919', '1984-05-20', 1),
('12345698715', '1990-03-15', 2),
('85274196322', '1999-12-22', 5),
('99856412316', '1985-08-16', 6);

-- CLIENTE PJ
INSERT INTO cliente_pj (CNPJ, Inscricao_Estadual, Razao_Social, Cliente_idCliente) VALUES
('12345678000190', '147258', 'Ricardo Eletro Ltda', 3),
('96385214000202', '987321', 'Eduardo Barbearia', 4);

-- PRODUTO
INSERT INTO produto (idProduto, Categoria, Descricao, Valor) VALUES
(1, 'Brinquedo', 'Boneca Barbie', 150.00),
(2, 'Eletrônico', 'Fone de ouvido', 200.00),
(3, 'Eletrônico', 'caixa de som portátil', 350.00),
(4, 'Brinquedo', 'Capitão Ámerica', 200.00),
(5, 'Eletrônico', 'Tablet infantil', 550.00),
(6, 'Móveis', 'poltrona decorativa', 1500.00),
(7, 'Móveis', 'Sofá retrátil', 2800.00),
(8, 'Eletrônico', 'notebook', 2500.00);

-- FORMA DE PAGAMENTO
INSERT INTO forma_pagamento (idForma_pagamento, Tipo, Descricao) VALUES
(1, 'Cartão de Crédito', 'Pagamento em até 12x sem juros'),
(2, 'Cartão de Débito', 'Pagamento à vista no débito'),
(3, 'PIX', 'Chave aleatória, CPF ou CNPJ'),
(4, 'Boleto Bancário', 'Prazo de 3 dias para compensação');

-- ESTOQUE
INSERT INTO estoque (idEstoque, Local) VALUES
(1, 'Sudeste - São Paulo, SP'),
(2, 'Sul - Curitiba, PR'),
(3, 'Nordeste - Salvador, BA');

-- FORNECEDOR
INSERT INTO fornecedor (idFornecedor, Razao_Social, CNPJ, Contato) VALUES
(1, 'Tech Suprimentos Ltda', '11111111000190', '11987654321'),
(2, 'Distribuidora Casa Certa S.A.', '22222222000121', '21999887766'),
(3, 'Moda Rápida Eireli', '33333333000100', '31912345678'); -- CNPJ ajustado para não conflitar com cliente_pj

-- REVENDEDOR
INSERT INTO revendedor (idRevendedor, CNPJ, razao_social, Local) VALUES
(1, '55544433000111', 'Eletro Mega Revendas', 'Rio de Janeiro - RJ'),
(2, '22211100000155', 'Revenda Total', 'Belo Horizonte - MG');

-- PEDIDO
INSERT INTO pedido (idPedido, status_pedido, descricao, Frete, Cliente_idCliente) VALUES
(101, 'Concluído', 'Compra de eletrônicos', 15.50, 1),
(102, 'Em processamento', 'Produtos de moda e decoração', 8.90, 2),
(103, 'Enviado', 'Material para escritório', 22.00, 3),
(104, 'Cancelado', 'Item indisponível', 0.00, 4),
(105, 'Concluído', 'Compra de brinquedos', 12.00, 5),
(106, 'Em processamento', 'Eletrônicos de alto valor', 35.80, 6);

-- CLIENTE FORMA DE PAGAMENTO
INSERT INTO cliente_forma_pagamento (Cliente_idCliente, Forma_pagamento_idForma_pagamento, Detalhes_cartao, Chave_PIX) VALUES
(1, 1, '4567********1234', NULL),
(2, 3, NULL, 'matheus.p@email.com'),
(3, 1, '1234********5678', NULL),
(4, 4, NULL, NULL),
(5, 3, NULL, '852741963'),
(6, 2, NULL, NULL);

-- RELACAO PRODUTO PEDIDO
INSERT INTO relacao_produto_pedido (Produto_idProduto, Pedido_idPedido, Quantidade) VALUES
(2, 101, 1),
(5, 101, 1),
(6, 102, 1),
(7, 103, 1),
(8, 103, 2),
(1, 105, 3),
(4, 105, 2),
(3, 106, 1),
(8, 106, 1);

-- PAGAMENTO PEDIDO
INSERT INTO pagamento_pedido (idPagamento_Pedido, Valor_pago, Data_pagamento, Status_pagamento, Forma_pagamento_idForma_pagamento, Pedido_idPedido) VALUES
(1, 765.50, '2025-11-01', 'PAGO', 1, 101),
(2, 8000.00, '2025-11-03', 'PAGO', 4, 103),
(3, 762.00, '2025-11-05', 'PAGO', 3, 105),
(4, 1500.00, '2025-11-01', 'PENDENTE', 1, 102),
(5, 2885.80, '2025-11-06', 'PENDENTE', 2, 106);

-- ENTREGA
INSERT INTO entrega (idEntrega, Status_entrega, Codigo_rastreio, Data_Entrega, Endereco_Entrega, Pedido_idPedido) VALUES
(1, 'ENTREGUE', 'BR123456789BR', '2025-11-05 14:30:00', 'Rua silva de prata 29, caranga - cidade das flores', 101),
(2, 'ENVIADO', 'BR987654321BR', NULL, 'AV. Almeida Cruz 45, centro - cidade das flores', 103),
(3, 'ENTREGUE', 'BR555666777BR', '2025-11-10 09:00:00', 'AV. João Luz 229, centro - cidade das flores', 105);

-- PRODUTO ESTOQUE
INSERT INTO produto_estoque (Produto_idProduto, Estoque_idEstoque, Quantidade) VALUES
(1, 1, 150), (2, 1, 80), (3, 2, 200), (4, 1, 120),
(5, 3, 30), (6, 2, 10), (7, 3, 5), (8, 1, 60);

-- PRODUTO FORNECEDOR
INSERT INTO produto_fornecedor (Produto_idProduto, Fornecedor_idFornecedor) VALUES
(1, 1), (2, 1), (3, 2), (4, 1), (5, 1), (6, 3), (7, 3), (8, 2);

-- REVENDEDOR PRODUTO
INSERT INTO revendedor_produto (Produto_idProduto, Revendedor_idRevendedor) VALUES
(1, 1), (4, 1), (2, 2), (3, 2);