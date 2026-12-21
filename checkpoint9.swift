func getRandom(from numbers: [Int]?) -> Int { numbers?.randomElement() ?? Int.random(in: 1...100) }

var numbers: [Int]? = [110, 120, 130, 140]
print(getRandom(from: numbers))
numbers = []
print(getRandom(from: numbers))
numbers = nil
print(getRandom(from: numbers))
