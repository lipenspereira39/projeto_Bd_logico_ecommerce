create database ecommerce;
use ecommerce;

-- CRIAÇÃO DAS TABELAS (DDL)

-- 1. CLIENTE
CREATE TABLE cliente (
    idCliente INT PRIMARY KEY,
    Nome VARCHAR(45) NOT NULL,
    Endereco VARCHAR(100),
    Tipo_Cliente ENUM('PF','PJ') NOT NULL -- Refinamento: Garante o tipo
);

-- 2. CLIENTE PF (PESSOA FÍSICA)
CREATE TABLE cliente_pf (
    CPF VARCHAR(11) PRIMARY KEY,
    Data_Nascimento DATE,
    Cliente_idCliente INT,
    CONSTRAINT fk_cliente_pf FOREIGN KEY (Cliente_idCliente) REFERENCES cliente (idCliente)
);

-- 3. CLIENTE PJ (PESSOA JURÍDICA)
CREATE TABLE cliente_pj (
    CNPJ VARCHAR(14) PRIMARY KEY,
    Inscricao_Estadual VARCHAR(45),
    Razao_Social VARCHAR(45),
    Cliente_idCliente INT,
    CONSTRAINT fk_cliente_pj FOREIGN KEY (Cliente_idCliente) REFERENCES cliente (idCliente)
);

-- 4. PRODUTO
CREATE TABLE produto (
    idProduto INT PRIMARY KEY,
    Categoria VARCHAR(45),
    Descricao VARCHAR(45),
    Valor DECIMAL(10,2)
);

-- 5. FORMA DE PAGAMENTO
CREATE TABLE forma_pagamento (
    idForma_pagamento INT PRIMARY KEY,
    Tipo VARCHAR(45) NOT NULL,
    Descricao VARCHAR(100)
);

-- 6. CLIENTE FORMA DE PAGAMENTO (Relacionamento N:N)
CREATE TABLE cliente_forma_pagamento (
    Cliente_idCliente INT NOT NULL,
    Forma_pagamento_idForma_pagamento INT NOT NULL,
    Detalhes_cartao VARCHAR(45), -- Usado se o tipo for Cartão
    Chave_PIX VARCHAR(45),       -- Usado se o tipo for PIX
    PRIMARY KEY (Cliente_idCliente, Forma_pagamento_idForma_pagamento),
    CONSTRAINT fk_c_fp_cliente FOREIGN KEY (Cliente_idCliente) REFERENCES cliente (idCliente),
    CONSTRAINT fk_c_fp_forma FOREIGN KEY (Forma_pagamento_idForma_pagamento) REFERENCES forma_pagamento (idForma_pagamento)
);

-- 7. PEDIDO
CREATE TABLE pedido (
    idPedido INT PRIMARY KEY,
    status_pedido ENUM('Concluído','Em processamento','Enviado','Cancelado') DEFAULT 'Em processamento',
    descricao VARCHAR(45),
    Frete FLOAT,
    Cliente_idCliente INT NOT NULL,
    CONSTRAINT fk_pedido_cliente FOREIGN KEY (Cliente_idCliente) REFERENCES cliente (idCliente)
);

-- 8. PAGAMENTO PEDIDO (Relaciona o pagamento a um pedido)
CREATE TABLE pagamento_pedido (
    idPagamento_Pedido INT PRIMARY KEY,
    Valor_pago DECIMAL(10,2),
    Data_pagamento DATE,
    Status_pagamento ENUM('PENDENTE','PAGO','CANCELADO') DEFAULT 'PENDENTE',
    Forma_pagamento_idForma_pagamento INT,
    Pedido_idPedido INT,
    CONSTRAINT fk_pp_forma FOREIGN KEY (Forma_pagamento_idForma_pagamento) REFERENCES forma_pagamento (idForma_pagamento),
    CONSTRAINT fk_pp_pedido FOREIGN KEY (Pedido_idPedido) REFERENCES pedido (idPedido)
);

-- 9. ENTREGA
CREATE TABLE entrega (
    idEntrega INT PRIMARY KEY,
    Status_entrega ENUM('PENDENTE','ENVIADO','ENTREGUE','CANCELADO'),
    Codigo_rastreio VARCHAR(45),
    Data_Entrega DATETIME,
    Endereco_Entrega VARCHAR(100),
    Pedido_idPedido INT UNIQUE, -- A entrega é única para cada pedido
    CONSTRAINT fk_entrega_pedido FOREIGN KEY (Pedido_idPedido) REFERENCES pedido (idPedido)
);

-- 10. RELACAO PRODUTO PEDIDO (Itens do Pedido)
CREATE TABLE relacao_produto_pedido (
    Produto_idProduto INT NOT NULL,
    Pedido_idPedido INT NOT NULL,
    Quantidade INT DEFAULT 1,
    PRIMARY KEY (Produto_idProduto, Pedido_idPedido),
    CONSTRAINT fk_rpp_produto FOREIGN KEY (Produto_idProduto) REFERENCES produto (idProduto),
    CONSTRAINT fk_rpp_pedido FOREIGN KEY (Pedido_idPedido) REFERENCES pedido (idPedido)
);

-- 11. ESTOQUE
CREATE TABLE estoque (
    idEstoque INT PRIMARY KEY,
    Local VARCHAR(45)
);

-- 12. PRODUTO ESTOQUE (Relaciona produto ao estoque e quantidade)
CREATE TABLE produto_estoque (
    Produto_idProduto INT NOT NULL,
    Estoque_idEstoque INT NOT NULL,
    Quantidade INT DEFAULT 0,
    PRIMARY KEY (Produto_idProduto, Estoque_idEstoque),
    CONSTRAINT fk_pe_produto FOREIGN KEY (Produto_idProduto) REFERENCES produto (idProduto),
    CONSTRAINT fk_pe_estoque FOREIGN KEY (Estoque_idEstoque) REFERENCES estoque (idEstoque)
);

-- 13. FORNECEDOR
CREATE TABLE fornecedor (
    idFornecedor INT PRIMARY KEY,
    Razao_Social VARCHAR(45),
    CNPJ VARCHAR(14) UNIQUE,
    Contato VARCHAR(11)
);

-- 14. PRODUTO FORNECEDOR (Relacionamento N:N)
CREATE TABLE produto_fornecedor (
    Produto_idProduto INT NOT NULL,
    Fornecedor_idFornecedor INT NOT NULL,
    PRIMARY KEY (Produto_idProduto, Fornecedor_idFornecedor),
    CONSTRAINT fk_pf_produto FOREIGN KEY (Produto_idProduto) REFERENCES produto (idProduto),
    CONSTRAINT fk_pf_fornecedor FOREIGN KEY (Fornecedor_idFornecedor) REFERENCES fornecedor (idFornecedor)
);

-- 15. REVENDEDOR
CREATE TABLE revendedor (
    idRevendedor INT PRIMARY KEY,
    CNPJ VARCHAR(14) UNIQUE,
    razao_social VARCHAR(45),
    Local VARCHAR(45)
);

-- 16. REVENDEDOR PRODUTO
CREATE TABLE revendedor_produto (
    Produto_idProduto INT NOT NULL,
    Revendedor_idRevendedor INT NOT NULL,
    PRIMARY KEY (Produto_idProduto, Revendedor_idRevendedor),
    CONSTRAINT fk_rp_produto FOREIGN KEY (Produto_idProduto) REFERENCES produto (idProduto),
    CONSTRAINT fk_rp_revendedor FOREIGN KEY (Revendedor_idRevendedor) REFERENCES revendedor (idRevendedor)
);