import XCTest

extension XCUIApplication {
    
    func waitForForeground(timeout: TimeInterval = 15) -> Bool {
        wait(for: .runningForeground, timeout: timeout)
    }
    
    func waitForBackground(timeout: TimeInterval = 15) -> Bool {
        wait(for: .runningBackground, timeout: timeout)
    }
    
    func backgroundApp() {
        XCUIDevice.shared.press(.home)
    }
}
