struct FloorCount: Equatable {
    private let value: Int

    enum ValidationError: Error {
        case notPositive(Int)
    }

    init(_ value: Int) throws {
        guard value > 0 else { 
            throw ValidationError.notPositive(value)
        }
        self.value = value
    }

    var Value: Int {
        return value
    }
}