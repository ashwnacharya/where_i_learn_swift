public class ParkingLot {
    let floors: FloorCount

    init(floors: FloorCount) {
        self.floors = floors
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