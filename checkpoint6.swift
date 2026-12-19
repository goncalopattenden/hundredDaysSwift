struct Car {
    static let minGear = 0
    static let maxGear = 10
    
    let model: String
    let numberOfSeats: Int
    private(set) var currentGear: Int = Self.minGear {
        didSet {
            print("Now on gear \(currentGear)")
        }
    }

    init(model: String, numberOfSeats: Int, currentGear: Int = Self.minGear) {
        self.model = model
        self.numberOfSeats = numberOfSeats
        if (Self.minGear...Self.maxGear).contains(currentGear) {
            self.currentGear = currentGear
        } else {
            print("Invalid gear, starting in neutral...")
        }
    }

    mutating func decreaseGear() {
        if currentGear > Self.minGear {
            currentGear -= 1
        } else {
            print("Cannot decrease gear!")
        }
    }

    mutating func increaseGear() {
        if currentGear < Self.maxGear {
            currentGear += 1
        } else {
            print("Cannot increase gear!")
        }
    }
}

var ford = Car(model: "Ford SMAX", numberOfSeats: 7, currentGear: 1)

ford.increaseGear()
ford.decreaseGear()
ford.decreaseGear()
ford.decreaseGear()