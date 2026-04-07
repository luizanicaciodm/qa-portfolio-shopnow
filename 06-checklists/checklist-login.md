# Checklist de QA — Login
**Sistema:** ShopNow E-commerce

**Analista:** Luiza Nicacio da Matta

**Legenda:** [x] Aprovado  |  [ ] Reprovado ou não verificado
 
---
 
## Funcional
- [x] Login com e-mail e senha válidos redireciona para a página inicial
- [x] Login com senha incorreta exibe mensagem de erro
- [x] Login com e-mail não cadastrado exibe mensagem genérica
- [x] Campo e-mail em formato inválido exibe mensagem de validação
- [x] Campos obrigatórios vazios exibem mensagem de obrigatoriedade
- [x] Botão Entrar fica desabilitado durante o carregamento
- [ ] Conta é bloqueada após 5 tentativas incorretas — BUG: não bloqueia
- [x] Link Esqueci minha senha está visível e funcional
- [x] Nome do usuário aparece no cabeçalho após login bem-sucedido
 
## Segurança
- [x] Campo senha exibe caracteres mascarados (•••)
- [x] Senha não aparece na URL ou nos logs do navegador
- [ ] Token de sessão é invalidado após logout
- [ ] Sessão expira após 30 minutos de inatividade
- [x] Botão de mostrar/ocultar senha funciona corretamente
- [ ] Proteção contra brute force está ativa — BUG: não está
 
## Usabilidade
- [x] Pressionar Tab move o foco corretamente entre os campos
- [x] Pressionar Enter no campo senha dispara o login
- [x] Mensagens de erro são claras e orientam o usuário
- [x] Link Criar conta está visível na tela de login
 
## Mobile
- [x] Teclado virtual aparece ao focar no campo e-mail
- [x] Layout não quebra em telas de 375px
- [x] Botão Entrar tem tamanho adequado para toque (mínimo 44x44px)
 
## Acessibilidade
- [x] Campos possuem labels descritivos para leitores de tela
- [x] Contraste de cor do botão atende WCAG AA (4.5:1)
- [ ] Mensagens de erro são lidas corretamente por leitores de tela