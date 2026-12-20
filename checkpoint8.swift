protocol Building {
    var numberOfRooms: Int { get }
    var cost: Int { get set }
    var estateAgentName: String { get set }
    func salesSummary()
}

struct House: Building {
    let numberOfRooms: Int
    var cost: Int
    var estateAgentName: String

    func salesSummary() {
        print("This house has \(numberOfRooms) rooms, costs \(cost)€ and is sold by \(estateAgentName)")
    }
}

struct Office: Building {
    let numberOfRooms: Int
    var cost: Int
    var estateAgentName: String

    func salesSummary() {
        print("This office has \(numberOfRooms) rooms, costs \(cost)€ and is sold by \(estateAgentName)")
    }
}

let house = House(numberOfRooms: 4, cost: 450_000, estateAgentName: "John Travolta")
let office = Office(numberOfRooms: 10, cost: 10_000_000, estateAgentName: "Samuel L. Jackson")
house.salesSummary()
office.salesSummary()
