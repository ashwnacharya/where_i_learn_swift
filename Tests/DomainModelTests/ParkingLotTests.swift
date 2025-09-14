import XCTest
@testable import DomainModel

final class DomainModelTests: XCTestCase {

    func testInit() {

        let floors = try! FloorCount(2)
        let parkingLot = ParkingLot(floors: floors)
        
        XCTAssertEqual(floors, parkingLot.floors)
    }
}