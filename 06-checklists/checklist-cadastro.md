# Checklist de QA — Cadastro

**Sistema:** ShopNow E-commerce  
**Analista:** Luiza Nicacio da Matta  
**Legenda:** [x] Aprovado  |  [ ] Reprovado ou não verificado

---

## Funcional
- [x] Cadastro com todos os dados válidos cria a conta com sucesso
- [x] E-mail já cadastrado exibe mensagem de erro
- [x] Senha fraca é rejeitada com mensagem explicativa
- [x] Campos obrigatórios vazios são destacados em vermelho
- [ ] CPF inválido é rejeitado — BUG: aceita CPF 000.000.000-00
- [ ] Campo Nome rejeita caracteres especiais maliciosos — BUG: não sanitiza

## Segurança
- [x] Senha não aparece em texto puro durante o preenchimento
- [x] Confirmação de senha verifica se os valores são iguais
- [ ] E-mail de confirmação é enviado após o cadastro
- [ ] Link de confirmação expira após 24 horas

## Usabilidade
- [x] Mensagens de erro são claras e orientam o usuário
- [x] Após cadastro bem-sucedido redireciona para a página inicial
- [x] Botão Criar conta fica desabilitado durante o carregamento
- [x] Link Já tenho uma conta está visível na tela de cadastro

## Mobile
- [x] Layout não quebra em telas de 375px
- [x] Teclado numérico aparece ao focar no campo CPF
- [x] Teclado de e-mail aparece ao focar no campo e-mail

## Acessibilidade
- [x] Campos possuem labels descritivos para leitores de tela
- [x] Mensagens de erro são acessíveis via teclado
- [ ] Preenchimento automático funciona nos campos Nome e E-mail