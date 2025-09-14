public class ParkingLot {
    let floors: FloorCount
    private var parkingSpots: [[Car?]]


    init(floors: FloorCount, spotsPerFloor: [Int]) throws {

        guard floors.value == spotsPerFloor.count else {
            throw ParkingLotError.spotsPerFloorMismatch(
                expected: floors.value, actual: spotsPerFloor.count)
        }
        self.floors = floors

        self.parkingSpots = spotsPerFloor.map { spotCount in
            Array(repeating: nil, count: spotCount)
        }
    }

    enum ParkingLotError: Error {
        case spotsPerFloorMismatch(expected: Int, actual: Int)
    }


}

struct FloorCount: Equatable {
    private let _value: Int

    enum ValidationError: Error {
        case notPositive(Int)
    }

    init(_ value: Int) throws {
        guard value > 0 else { 
            throw ValidationError.notPositive(value)
        }
        self._value = value
    }

    var value: Int {
        return _value
    }
}