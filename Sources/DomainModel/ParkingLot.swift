import Foundation
public class ParkingLot {
    let floors: PositiveNumber
    private var parkingSpots: [[Car?]]


    init(floors: PositiveNumber, spotsPerFloor: [PositiveNumber]) throws {

        guard floors.value == spotsPerFloor.count else {
            throw ParkingLotError.spotsPerFloorMismatch(
                expected: floors.value, actual: spotsPerFloor.count)
        }
        self.floors = floors

        self.parkingSpots = spotsPerFloor.map { spotCount in
            Array(repeating: nil, count: spotCount.value)
        }
    }

    public func parkACar (car: Car) -> ParkingReceipt? {
        for (floor_number, floor) in parkingSpots.enumerated() {
            if let spot_number = floor.firstIndex(of: nil) {
                parkingSpots[floor_number][spot_number] = car
                return ParkingReceipt (
                    floor: try! PositiveNumber(floor_number + 1),
                    spot: try! PositiveNumber(spot_number + 1),
                    startTime: Date(),
                    car: car
                )
            }
        }

        return nil
    }

    public func vacateASpot(receipt: ParkingReceipt) -> Bool {

        let floorIndex = receipt.floor - 1
        let spotIndex = receipt.spot - 1 

        if floorIndex >= parkingSpots.count || spotIndex >= parkingSpots[floorIndex].count {
            return false
        } 

        if parkingSpots[floorIndex][spotIndex] == receipt.car {
            parkingSpots[floorIndex][spotIndex] = nil
            return true
        }
        else {
            return false
        }
    }

    enum ParkingLotError: Error {
        case spotsPerFloorMismatch(expected: Int, actual: Int)
    }
}

public struct ParkingReceipt {
    private let _floor: PositiveNumber
    private let _spot: PositiveNumber
    private let _startTime: Date
    private let _car: Car

    init(floor: PositiveNumber, spot: PositiveNumber, startTime: Date, car: Car) {
        _floor = floor
        _spot = spot
        _startTime = startTime
        _car = car
    }

    var floor: Int {
        get { return _floor.value}
    }

    var spot: Int {
        get { return _spot.value}
    }

    var startTime: Date {
        get { return _startTime}
    }

    var car: Car {
        get { return _car}
    }

}

