// =========================================================
// Testes de Carrinho — ShopNow QA Automation
// Analista: Luiza Nicacio da Matta
// Site: saucedemo.com
// =========================================================

describe('Carrinho', () => {

  it('CT-004 — Usuario valido visualiza lista de produtos apos login', () => {
    cy.visit('https://www.saucedemo.com')
    cy.wait(1000)
    cy.get('#user-name').type('standard_user')
    cy.wait(1000)
    cy.get('#password').type('secret_sauce')
    cy.wait(1000)
    cy.get('#login-button').click()
    cy.wait(1500)
    cy.url().should('include', '/inventory')
    cy.wait(1000)
    cy.get('.inventory_list').should('be.visible')
    cy.wait(1000)
    cy.get('.inventory_item').should('have.length', 6)
    cy.wait(1000)
  })

})