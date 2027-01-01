import Foundation
import XCTest

protocol BasePageProtocol {
    var app: XCUIApplication { get }
    var pageName: String { get }
    var pageIdentifier: XCUIElement { get }
    init(app: XCUIApplication)
}

extension BasePageProtocol {
    var pageName: String {
        String(describing: Self.self)
    }
    
    public func waitForPage() {
        let isDisplayed =  pageIdentifier.waitForExistence(timeout: 30)
        XCTAssertTrue(
            isDisplayed,
            "\(pageName) page not found \(pageIdentifier)"
        )
    }
}

