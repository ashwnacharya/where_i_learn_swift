import XCTest
@testable import DomainModel

final class DomainModelTests: XCTestCase {

    func testInitParkingLot() {

        let floors = try! PositiveNumber(2)
        let parkingLot = try! ParkingLot(
            floors: floors,
            spotsPerFloor:[try! PositiveNumber(100), try! PositiveNumber(120)])
        
        XCTAssertEqual(floors, parkingLot.floors)
    }

    func testInitCar() {
        let colour = "White"
        let licensePlate = try! LicensePlate("KA02MG3635")

        let car = Car(colour: colour, licencePlate: licensePlate)

        XCTAssertEqual(car.colour, colour)
        XCTAssertEqual(car.licencePlate, licensePlate)
    }

    func testCarsAreEquatable() {
        let car1 = Car(colour: "blue", licencePlate: try! LicensePlate("KA02MM1234"))
        let car2 = Car(colour: "blue", licencePlate: try! LicensePlate("KA02MM1234"))

        XCTAssertEqual(car1, car2)
    }
}