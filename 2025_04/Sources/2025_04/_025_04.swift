// The Swift Programming Language
// https://docs.swift.org/swift-book

@main
struct _025_04 {
    static let data = realData
    
    static func test(_ item:String.Element) -> Character {
        return item as Character
    }
    
    static func findMovable(in occupiedPoints:Set<GridPoint>, maxSurrounding:Int) -> Set<GridPoint> {
        var movableCount = 0
        var movable:Set<GridPoint> = []
            for point in occupiedPoints {
                let neighbors = point.allNeighbors()
                let occupiedNeighbors = occupiedPoints.intersection(neighbors)
                if occupiedNeighbors.count < maxSurrounding {
                    movableCount += 1
                    movable.insert(point)
                }
            }
        return movable
        
    }
    //speed up: considered only rolls adjacent to a roll that was removed
    //floodfill to remove all in one pass?
    static func main() {
        let testMap = GridMap(input: data, initializer: test)
        let startingRolls = testMap.points(withElement: "@")!
        let startingRollCount = startingRolls.count
        //var currentRolls
        var movable:Set<GridPoint> = findMovable(in: startingRolls, maxSurrounding: 4)
        print("part 1: ", movable.count)
        //movable.pp()
        var currentRolls = startingRolls.subtracting(movable)
        
        while !movable.isEmpty {
            movable = findMovable(in: currentRolls, maxSurrounding: 4)
            currentRolls = currentRolls.subtracting(movable)
        }
        
        let moved = startingRollCount - currentRolls.count
        print("part 2: \(moved)")
        
        
    }
}
