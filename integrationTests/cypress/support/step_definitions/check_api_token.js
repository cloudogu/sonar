const {
    Given
} = require("@badeball/cypress-cucumber-preprocessor");
const env = require("@cloudogu/dogu-integration-test-library/lib/environment_variables");

/**
 * Make sure that the API Token is set
 */
Given(/^check if API token is set$/, function () {
    cy.task("getAPIToken").then((token) => {
        if (token === "") {
            generateToken()
        }
    })
});

/**
 * always set new API-Token
 */
Given(/^reset API token$/, function () {
    generateToken()
});

function generateToken() {
    cy.visit("/" + env.GetDoguName() + "/account/security")
    cy.closeDialogs();
    cy.get('#token-name').type(Math.random().toString(),{force: true})
    // Do not rely on the generated react-select number (e.g. "react-select-2-listbox"): it shifts
    // when other selects (e.g. in SonarQube promo dialogs) were rendered before.
    cy.get("#token-select-type").click({force: true})
    cy.get('[id^="react-select-"][id$="-listbox"]').contains("User Token").click({force: true})
    cy.get("button").contains("Generate").click({force: true})
    cy.get("code").then((val) => {
        cy.task("setAPIToken", val.text())
    })
}