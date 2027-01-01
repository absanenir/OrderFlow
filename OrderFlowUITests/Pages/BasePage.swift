import Foundation
import XCTest

class BasePage: BasePageProtocol {
    let app: XCUIApplication
    
    required init(app: XCUIApplication) {
        self.app = app
    }
    
    var pageIdentifier: XCUIElement {
        fatalError("Subclassess must override pageIdentifier")
    }
}
