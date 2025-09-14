struct Car {
    let colour: String
    let licencePlate: LicensePlate
}

struct LicensePlate: Equatable {

    enum ValidationError: Error {
        case invalidLicensePlate(String)
    }

    let _value: String

    init(_ value: String) throws {
        let regex = /^[A-Z]{2}[0-9]{2}[A-Z]{2}[0-9]{4}$/

        guard value.wholeMatch(of: regex) != nil else {
            throw ValidationError.invalidLicensePlate(value)
        }

        self._value = value
    }

    var Value: String {
        get { return _value }
    }
}