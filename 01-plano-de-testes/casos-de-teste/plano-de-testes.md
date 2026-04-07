# Plano de Testes — ShopNow
**Versão:** 1.0   |   **Analista:** Luiza Nicacio da Matta
 
## 1. Objetivo
Garantir que as funcionalidades críticas do ShopNow funcionem
corretamente, cobrindo fluxos positivos e negativos.
 
## 2. Escopo
**Incluso:** Login, Cadastro, Carrinho, Checkout
**Excluso:** Painel administrativo, relatórios, integrações externas
 
## 3. Critérios de aceitação
- 100% dos casos críticos (Prioridade Alta) passando
- Zero bugs de severidade Crítica ou Alta abertos
- Tempo de carregamento abaixo de 3 segundos
 
## 4. Riscos identificados
- Integração com gateway de pagamento pode ter instabilidades
- Fluxo de cadastro depende de envio de e-mail (serviço externo)
 
## 5. Ambiente de teste
- Navegadores: Chrome 120+, Firefox 121+
- Resolução: Desktop 1920x1080 e Mobile 375x812