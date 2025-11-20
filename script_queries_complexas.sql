-- Recuperações Simples e Filtros com WHERE
-- Listar todos os produtos da categoria 'Eletrônico' com preço superior a R$ 300,00

SELECT
    idProduto,
    Descricao,
    Categoria,
    Valor
FROM
    produto
WHERE
    Categoria = 'Eletrônico' AND Valor > 300.00;
    
    
-- Expressões para Atributos Derivados e Ordenação (ORDER BY)
-- Mostrar o preço final de cada produto com um imposto de 18% e ordenar do mais caro para o mais barato

SELECT
    Descricao,
    Valor AS Preco_Original,
    -- Expressão para atributo derivado: Valor * 1.18
    (Valor * 1.18) AS Preco_Final_Com_Imposto,
    (Valor * 0.18) AS Imposto_Adicional
FROM
    produto
ORDER BY
    Preco_Final_Com_Imposto DESC; -- Ordenação do maior para o menor
    
    
-- Agrupamento (GROUP BY) e Condições em Grupos (HAVING)
-- Contar os pedidos por cliente e mostrar apenas os clientes que fizeram mais de um pedido.

SELECT
    c.Nome AS Cliente,
    COUNT(p.idPedido) AS Total_Pedidos
FROM
    cliente c
JOIN
    pedido p ON c.idCliente = p.Cliente_idCliente
GROUP BY
    c.Nome -- Agrupamento pelo nome do cliente
HAVING
    Total_Pedidos = 1     -- Condição de filtro: apenas clientes com 1 pedido
ORDER BY
    Total_Pedidos DESC;
    
