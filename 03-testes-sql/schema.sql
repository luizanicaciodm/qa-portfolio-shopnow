-- ================================================
-- ShopNow Database — QA Test Environment
-- Analista: Luiza Nicacio da Matta
-- ================================================
-- Dados de teste contêm erros PROPOSITAIS para
-- que as queries de validação consigam detectá-los.
-- ================================================


-- =========================
-- TABELA: USUARIOS
-- =========================
CREATE TABLE usuarios (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL,
  cpf VARCHAR(14),
  data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
  status ENUM('ativo','inativo','bloqueado') DEFAULT 'ativo'
);


-- =========================
-- TABELA: PRODUTOS
-- =========================
CREATE TABLE produtos (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(200) NOT NULL,
  preco DECIMAL(10,2) NOT NULL,
  estoque INT DEFAULT 0,
  categoria VARCHAR(100)
);


-- =========================
-- TABELA: PEDIDOS
-- =========================
CREATE TABLE pedidos (
  id INT PRIMARY KEY AUTO_INCREMENT,
  usuario_id INT NOT NULL,
  produto_id INT NOT NULL,
  quantidade INT NOT NULL,
  valor_total DECIMAL(10,2),
  status ENUM('pendente','aprovado','cancelado'),
  data_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
  FOREIGN KEY (produto_id) REFERENCES produtos(id)
);


-- =========================
-- INSERINDO USUÁRIOS
-- ERROS PROPOSITAIS:
-- Maria Costa usa o mesmo e-mail que Ana Lima  → detectado pela Query 1
-- Joao Silva está sem CPF                      → detectado pela Query 3
-- Fernanda Rocha tem o mesmo CPF que Ana Lima  → detectado pela Query 2
-- =========================
INSERT INTO usuarios (nome, email, cpf, status) VALUES
  ('Ana Lima',       'ana.lima@email.com',  '111.111.111-11', 'ativo'),
  ('Carlos Souza',   'carlos@email.com',    '222.222.222-22', 'ativo'),
  ('Maria Costa',    'ana.lima@email.com',  '333.333.333-33', 'ativo'),
  ('Joao Silva',     'joao@email.com',      NULL,             'ativo'),
  ('Fernanda Rocha', 'fernanda@email.com',  '111.111.111-11', 'bloqueado');


-- =========================
-- INSERINDO PRODUTOS
-- ERROS PROPOSITAIS:
-- Tenis Running Pro com preço zero e estoque zero → detectado pelas Queries 4 e 7
-- Bolsa Couro Marrom com preço negativo           → detectado pela Query 4
-- Calca Jeans Slim sem categoria                  → visível na consulta geral
-- =========================
INSERT INTO produtos (nome, preco, estoque, categoria) VALUES
  ('Camiseta Basica Branca',  59.90, 100, 'Roupas'),
  ('Tenis Running Pro',        0.00,   0, 'Calcados'),
  ('Bolsa Couro Marrom',     -10.00,   5, 'Acessorios'),
  ('Calca Jeans Slim',       189.90,  30, NULL);


-- =========================
-- INSERINDO PEDIDOS
-- ERROS PROPOSITAIS:
-- Pedido 3: quantidade zero aprovada   → detectado pela Query 5
-- Pedido 4: valor_total negativo       → detectado pela Query 6
-- =========================
INSERT INTO pedidos (usuario_id, produto_id, quantidade, valor_total, status) VALUES
  (1, 1, 2,  119.80, 'aprovado'),
  (2, 2, 1,  299.00, 'pendente'),
  (3, 1, 0,    0.00, 'aprovado'),
  (1, 3, 1,  -10.00, 'aprovado');