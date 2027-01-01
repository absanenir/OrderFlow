import XCTest

class BaseXCTestClass: XCTestCase {
    var app: XCUIApplication!
    
    enum Environment: String {
            case qa
            case staging
        }
    
    var environment: Environment = .qa
    
    override func setUpWithError() throws {
        
        try super.setUpWithError()
        
        continueAfterFailure = false
        
        app = XCUIApplication()
    }

    func launchApp(
        environment: Environment? = nil,
        timeout: TimeInterval = 30
    ) {
       let selectedEnvironment = environment ?? self.environment

        app.launchArguments = ["-environment", selectedEnvironment.rawValue]
        
        app.launch()
        
        XCTAssertTrue(app.waitForForeground(timeout: 30), "Application failed to launch")
    }
    
    override func tearDownWithError() throws {
        app.terminate()
        app = nil
        try super.tearDownWithError()   
    }
}
