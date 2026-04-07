// =========================================================
// Testes de Login — ShopNow QA Automation
// Analista: Luiza Nicacio da Matta
// Site: saucedemo.com
// =========================================================

describe('Login', () => {

  beforeEach(() => {
    cy.visit('https://www.saucedemo.com')
    cy.wait(1000)
  })

  it('CT-001 — Login valido redireciona para a lista de produtos', () => {
    cy.get('#user-name').type('standard_user')
    cy.wait(1000)
    cy.get('#password').type('secret_sauce')
    cy.wait(1000)
    cy.get('#login-button').click()
    cy.wait(1500)
    cy.url().should('include', '/inventory')
  })

  it('CT-002 — Senha incorreta exibe mensagem de erro', () => {
    cy.get('#user-name').type('standard_user')
    cy.wait(1000)
    cy.get('#password').type('senha_errada')
    cy.wait(1000)
    cy.get('#login-button').click()
    cy.wait(1000)
    cy.get('[data-test=error]').should('be.visible')
  })

  it('CT-003 — Campos vazios exibem mensagem de obrigatoriedade', () => {
    cy.get('#login-button').click()
    cy.wait(1000)
    cy.get('[data-test=error]').should('contain', 'Username is required')
  })

})