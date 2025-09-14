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

    func testParkACarInALot() {
        let parkingLot = try! ParkingLot(floors: try! PositiveNumber(2), spotsPerFloor: [
                try! PositiveNumber(2),
                try! PositiveNumber(1)
            ]
        )


        let car1 = Car(colour: "blue", licencePlate: try! LicensePlate("KA02MM1234"))
        let receipt1 = parkingLot.parkACar(car: car1)
        XCTAssertEqual(receipt1?.floor, 1)
        XCTAssertEqual(receipt1?.spot, 1)
        XCTAssertEqual(receipt1?.car, car1)


        let car2 = Car(colour: "red", licencePlate: try! LicensePlate("KA02MM5678"))
        let receipt2 = parkingLot.parkACar(car: car2)
        XCTAssertEqual(receipt2?.floor, 1)
        XCTAssertEqual(receipt2?.spot, 2)
        XCTAssertEqual(receipt2?.car, car2)

        let car3 = Car(colour: "white", licencePlate: try! LicensePlate("KA02MM7777"))
        let receipt3 = parkingLot.parkACar(car: car3)
        XCTAssertEqual(receipt3?.floor, 2)
        XCTAssertEqual(receipt3?.spot, 1)
        XCTAssertEqual(receipt3?.car, car3)

        let car4 = Car(colour: "yellow", licencePlate: try! LicensePlate("KA02MM7864"))
        let receipt4 = parkingLot.parkACar(car: car4)
        XCTAssertNil(receipt4)
        
    }

    func testVacateASpot() {
        let parkingLot = try! ParkingLot(floors: try! PositiveNumber(2), spotsPerFloor: [
                try! PositiveNumber(2),
                try! PositiveNumber(1)
            ]
        )


        let car1 = Car(colour: "blue", licencePlate: try! LicensePlate("KA02MM1234"))
        let receipt1 = parkingLot.parkACar(car: car1)
        
        let car2 = Car(colour: "red", licencePlate: try! LicensePlate("KA02MM5678"))
        let receipt2 = parkingLot.parkACar(car: car2)
   

        let car3 = Car(colour: "white", licencePlate: try! LicensePlate("KA02MM7777"))
        let receipt3 = parkingLot.parkACar(car: car3)
        

        let car4 = Car(colour: "yellow", licencePlate: try! LicensePlate("KA02MM7864"))
        let receipt4 = parkingLot.parkACar(car: car4)
        
        XCTAssertNil(receipt4)

        let vacate1 = parkingLot.vacateASpot(receipt: receipt1!)
        XCTAssertEqual(vacate1, true)

        let vacate3 = parkingLot.vacateASpot(receipt: receipt3!)
        XCTAssertEqual(vacate3, true)

        let vacate2 = parkingLot.vacateASpot(receipt: receipt2!)
        XCTAssertEqual(vacate2, true)

        let car5 = Car(colour: "green", licencePlate: try! LicensePlate("KA02MM9876"))
        let fakeReceipt1 = ParkingReceipt(
            floor: try! PositiveNumber(4), 
            spot: try! PositiveNumber(5), 
            startTime: Date(),
            car: car5,
        ) 

        let doNotVacate1 = parkingLot.vacateASpot(receipt: fakeReceipt1)
        XCTAssertEqual(doNotVacate1, false)

        let car6 = Car(colour: "orange", licencePlate: try! LicensePlate("KA02MM3210"))
        let fakeReceipt2 = ParkingReceipt(
            floor: try! PositiveNumber(1), 
            spot: try! PositiveNumber(1), 
            startTime: Date(),
            car: car6,
        ) 

        let doNotVacate2 = parkingLot.vacateASpot(receipt: fakeReceipt2)
        XCTAssertEqual(doNotVacate2, false)
    }

}