-- ================================================
-- QUERIES DE VALIDAÇÃO — ShopNow QA
-- Cada query detecta um tipo de problema nos dados
-- ================================================


-- QUERY 1: E-mails duplicados
-- Esperado: retornar ana.lima@email.com com total 2
SELECT email, COUNT(*) AS total_cadastros
FROM usuarios
GROUP BY email
HAVING COUNT(*) > 1;


-- QUERY 2: CPFs duplicados
-- Esperado: retornar 111.111.111-11 com total 2
SELECT cpf, COUNT(*) AS total
FROM usuarios
WHERE cpf IS NOT NULL
GROUP BY cpf
HAVING COUNT(*) > 1;


-- QUERY 3: Usuários sem CPF
-- Esperado: retornar Joao Silva
SELECT id, nome, email
FROM usuarios
WHERE cpf IS NULL;


-- QUERY 4: Produtos com preço zero ou negativo
-- Esperado: retornar Tenis Running Pro (0.00) e Bolsa Couro Marrom (-10.00)
SELECT id, nome, preco
FROM produtos
WHERE preco <= 0;


-- QUERY 5: Pedidos aprovados com quantidade zero
-- Esperado: retornar pedido do usuario_id 3
SELECT id, usuario_id, produto_id, quantidade, status
FROM pedidos
WHERE quantidade <= 0 AND status = 'aprovado';


-- QUERY 6: Pedidos com valor_total negativo
-- Esperado: retornar pedido com valor -10.00
SELECT id, usuario_id, valor_total, status
FROM pedidos
WHERE valor_total < 0;


-- QUERY 7: Pedidos aprovados para produto sem estoque
-- Esperado: retornar pedido do Tenis Running Pro (estoque 0)
SELECT ped.id AS pedido_id, prod.nome AS produto, prod.estoque
FROM pedidos ped
JOIN produtos prod ON ped.produto_id = prod.id
WHERE prod.estoque = 0 AND ped.status = 'aprovado';