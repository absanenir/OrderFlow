import Foundation
import XCTest


class LoginPage: BasePage {
    
    private var userName: XCUIElement {
        app.textFields["userNameField"].firstMatch
    }
    
    private var password: XCUIElement {
        app.secureTextFields["passwordField"]
    }
    
    private var buttons: XCUIElement {
        app.buttons["submitButton"]
    }
    
    var welcomeMessage: XCUIElement {
        app.staticTexts.matching(identifier: "welcome_message").firstMatch
    }
    
    var errorMessage: XCUIElement {
        app.staticTexts.matching(identifier: "error_message").firstMatch
    }
    
    func submitLoginDetails(_ name: String, _ pass: String) {
        XCTAssertTrue(userName.waitForExistence(timeout: 5), "userName not found")
        userName.typeText(name)
        userName.typeText(pass)
        buttons.tap()
    }
}
