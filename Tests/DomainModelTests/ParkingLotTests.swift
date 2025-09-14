import XCTest
@testable import DomainModel

final class DomainModelTests: XCTestCase {

    func testInit() {
        let parking_lot = ParkingLot()
        XCTAssertNotNil(parking_lot)
    }
}