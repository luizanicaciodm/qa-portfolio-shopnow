# Checklist de QA — Checkout
**Sistema:** ShopNow E-commerce

**Analista:** Luiza Nicacio da Matta
 
## Carrinho
- [x] Produto adicionado aparece com nome e preço corretos
- [x] Quantidade pode ser alterada e o total é recalculado
- [x] Remover produto atualiza o total corretamente
- [x] Carrinho persiste após atualizar a página (usuário logado)
- [ ] Produto sem estoque não pode ser adicionado — BUG: permite
 
## Formulário de entrega
- [x] Todos os campos obrigatórios são validados
- [x] CEP inválido exibe mensagem de erro
- [x] CEP válido preenche automaticamente o endereço
- [ ] Campo de número aceita apenas números — BUG: aceita letras
 
## Pagamento
- [x] Número de cartão inválido exibe mensagem de erro
- [x] Data de validade expirada é rejeitada
- [x] CVV em formato incorreto é rejeitado
- [x] Dados do cartão não aparecem em texto puro
- [ ] Pix gera QR Code com valor correto
- [ ] Boleto tem data de vencimento correta
 
## Confirmação do pedido
- [x] Página de confirmação exibe número do pedido
- [x] E-mail de confirmação é enviado após aprovação
- [x] Estoque é decrementado corretamente
- [ ] Pedido aparece no histórico do usuário