 -- Junções entre Tabelas
 
 -- Relação de Nomes dos Fornecedores e Nomes dos Produtos
 -- Visualizar de forma clara quais fornecedores são responsáveis por quais produtos.
 
 SELECT
    f.Razao_Social AS Fornecedor,
    p.Descricao AS Produto,
    p.Categoria
FROM
    fornecedor f
JOIN
    produto_fornecedor pf ON f.idFornecedor = pf.Fornecedor_idFornecedor
JOIN
    produto p ON pf.Produto_idProduto = p.idProduto
ORDER BY
    f.Razao_Social, p.Descricao;
    
 -- Relação de Produtos, Fornecedores e Estoques (Visão de Logística)
 -- Entender onde cada produto está armazenado, quem o fornece e qual o nível de estoque em cada local.
 
 
 SELECT
    p.Descricao AS Produto,
    f.Razao_Social AS Fornecedor_Principal,
    e.Local AS Local_Estoque,
    pe.Quantidade AS Qtd_Estoque_Atual
FROM
    produto p
-- Junção com Fornecedor (via produto_fornecedor, assumindo um principal para simplificação)
JOIN
    produto_fornecedor pf ON p.idProduto = pf.Produto_idProduto
JOIN
    fornecedor f ON pf.Fornecedor_idFornecedor = f.idFornecedor
-- Junção com Estoque (via produto_estoque)
JOIN
    produto_estoque pe ON p.idProduto = pe.Produto_idProduto
JOIN
    estoque e ON pe.Estoque_idEstoque = e.idEstoque
ORDER BY
    p.Descricao, e.Local;
    
    


 