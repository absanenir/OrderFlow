import Foundation
import XCTest

final class LoginTests : BaseXCTestClass {
    var loginPage: LoginPage!
    
    func testApp() throws {
        XCTAssertTrue(app.waitForExistence(timeout: 30), "not launched")
        XCTAssertTrue(app.waitForForeground(), "App not in foreground")
        XCUIDevice.shared.press(XCUIDevice.Button.home)
        XCTAssertTrue(app.waitForBackground(timeout: 10), "not in background")
        app.activate()
        app.screenshot()
    }
    
    func testValidLogin() async throws {
        launchApp()
    }
    
    func testInvalidLogin() async throws {
        launchApp(environment: .staging)
    }

    func testScenario() throws {
        launchApp()
        loginPage = LoginPage(app: app)
        loginPage.submitLoginDetails("admin", "Password123")
        XCTAssertTrue(loginPage.welcomeMessage.waitForExistence(timeout: 5), "welcome message not presented")
        XCTAssertTrue(loginPage.welcomeMessage.label.contains("Welcome admin"), "\(loginPage.welcomeMessage) did not have expected label")
        XCTAssertFalse(loginPage.errorMessage.exists)
    }
}
