# Bug Report — saucedemo.com
**Analista:** Luiza Nicacio da Matta
**Ambiente:** Chrome | Windows | saucedemo.com
**Data:** 2026
 
---
 
## BUG-001 — Mensagem de erro confusa para usuário bloqueado
**Severidade:** Alto

**Usuário:** locked_out_user

**Passos:** 1. Acessar saucedemo.com | 2. Inserir locked_out_user | 3. Inserir secret_sauce | 4. Clicar em Login

**Resultado esperado:** Mensagem clara orientando o usuário sobre próximos passos.

**Resultado obtido:** Mensagem técnica que não orienta o usuário.

**Evidência:** 

![BUG-001](evidencias/BUG-001.jpg)
 
---
 
## BUG-002 — Imagens incorretas nos produtos (problem_user)
**Severidade:** Alto

**Usuário:** problem_user

**Passos:** 1. Login com problem_user | 2. Observar lista de produtos.

**Resultado esperado:** Cada produto exibe sua própria imagem.

**Resultado obtido:** Todos os produtos exibem a mesma imagem (cachorro).

**Evidência:** ![BUG-002](evidencias/BUG-002.jpg)
 
---
 
## BUG-003 — Botão Add to Cart não funciona para Fleece Jacket
**Severidade:** Crítico

**Usuário:** problem_user

**Passos:** 1. Login com problem_user | 2. Clicar em Add to cart no Fleece Jacket

**Resultado esperado:** Produto adicionado. Contador do carrinho atualizado.

**Resultado obtido:** Nenhuma reação. Produto não adicionado. Contador permanece 0.

**Evidência:** ![BUG-003](evidencias/BUG-003.jpg)
 
---
 
## BUG-004 — Filtro Name (Z to A) não altera ordem dos produtos
**Severidade:** Médio

**Usuário:** problem_user

**Passos:** 1. Login com problem_user | 2. Selecionar filtro Name (Z to A)

**Resultado esperado:** O sistema filtrar os produtos de acordo com o filtro aplicado

**Resultado obtido:** O sistema não aceita a seleção do filtro, permanecendo como "A to Z"

**Evidência:** ![BUG-005](evidencias/BUG-004.png)
 