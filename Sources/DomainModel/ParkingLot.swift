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
                    startTime: Date()
                )
            }
        }

        return nil
    }

    enum ParkingLotError: Error {
        case spotsPerFloorMismatch(expected: Int, actual: Int)
    }
}

public struct ParkingReceipt {
    private let _floor: PositiveNumber
    private let _spot: PositiveNumber
    private let _startTime: Date

    init(floor: PositiveNumber, spot: PositiveNumber, startTime: Date) {
        _floor = floor
        _spot = spot
        _startTime = startTime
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

}

