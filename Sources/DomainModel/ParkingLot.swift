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

    enum ParkingLotError: Error {
        case spotsPerFloorMismatch(expected: Int, actual: Int)
    }

}

