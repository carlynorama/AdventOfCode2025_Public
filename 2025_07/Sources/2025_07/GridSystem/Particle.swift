
// struct ParticleSystem {
//     let width:Int
//     let height:Int
// }


public struct Particle {
    var location:GridPoint
    var velocity:GridPoint

    func pp() {
        print("------")
        location.pp()
    }

    //world
    let minX:Int = 0
    let maxX:Int 
    let minY:Int = 0
    let maxY:Int

    //TODO: store w & h instead. 
    var width:Int {
        (maxX-minX) + 1
    }

    var height:Int {
        (maxY-minY) + 1
    }

    mutating func move() {
        move(by: velocity)
    }

    mutating func move(steps:Int) {
        var newX = (location.x + (velocity.x*steps)).quotientAndRemainder(dividingBy: width).remainder
        var newY = (location.y + (velocity.y*steps)).quotientAndRemainder(dividingBy: height).remainder
        //only works for mins at 0 would have to do width + (newX-minX)
        if newY < 0 { newY = height + newY}
        if newX < 0 { newX = width + newX}
        move(toX: newX, toY: newY)
    }

    mutating func wallHit(inDirection d:Direction) {
        switch d {            
            case .up: move(toX: location.x, toY: maxY)
            case .down: move(toX: location.x, toY: minY)
            case .left: move(toX: maxX, toY: location.y)
            case .right: move(toX: minX, toY: location.y)
        }
    }

    mutating func move(to gp: GridPoint) {
        location = gp
    }

    mutating func move(toX x:Int, toY y:Int) {
        location = GridPoint(x, y)
    }

    mutating func move(by gp: GridPoint) {
        location = GridPoint(start: location, dx: gp.x, dy: gp.y)
    }

    mutating func move(byX x:Int, byY y:Int) {
        location = GridPoint(start: location, dx: x, dy: y)
    }
}

public extension Particle {
    init(width:Int, height:Int) {
        self.location =  GridPoint(0, 0)
        self.velocity = GridPoint(1, 1)
        self.maxX = width-1
        self.maxY = height-1
    }
}

public extension Particle {
    init(values:[Int], width:Int, height:Int) {
        self.location =  GridPoint(values[0], values[1])
        self.velocity = GridPoint(values[2], values[3])
        self.maxX = width-1
        self.maxY = height-1
    }
}