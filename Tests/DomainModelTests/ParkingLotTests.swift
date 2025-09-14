import XCTest
@testable import DomainModel

final class DomainModelTests: XCTestCase {

    func testInit() {

        let floors = try! FloorCount(2)
        let parking_lot = ParkingLot(floors: floors)
        
        XCTAssertEqual(floors, parking_lot.floors)
    }
}