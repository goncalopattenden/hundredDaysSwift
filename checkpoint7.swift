class Animal {
    let legs: Int

    init(legs: Int) {
        self.legs = legs
    }

    func speak() {
        print("I'm an animal!")
    }
}

class Dog: Animal {
    init() {
        super.init(legs: 4)
    }

    override func speak() {
        print("BARK!")
    }
}

final class Corgi: Dog {
    override func speak() {
        print("BARK! I'm a corgi!")
    }
}

final class Poodle: Dog {
    override func speak() {
        print("BARK! I'm a poodle!")
    } 
}

class Cat: Animal {
    var isTame: Bool

    init(isTame: Bool) {
        self.isTame = isTame
        super.init(legs: 4)
    }

    override func speak() {
        print("MEOW!")
    }
}

final class Persian: Cat {
    override func speak() {
        print("MEOW! I'm a persian!")
    }
}

final class Lion: Cat {
    override func speak() {
        print("MEOW! I'm a lion!")
    } 
}

let dog = Dog()
let corgi = Corgi()
let poodle = Poodle()
let cat = Cat(isTame: false)
let persian = Persian(isTame: true)
let lion = Lion(isTame: false)

let animals: [Animal] = [dog, corgi, poodle, cat, persian, lion]

for animal in animals {
    animal.speak()
}

print(persian.isTame)
