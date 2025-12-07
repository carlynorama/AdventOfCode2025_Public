// The Swift Programming Language
// https://docs.swift.org/swift-book

@main
struct _025_07 {
    static let data = realData
    
    static func test(_ item:String.Element) -> Character {
        return item as Character
    }
    
    static func main() {
        partTwo()
    }
    
    static func partOne() {
        let testMap = GridMap(input: data, initializer: test)
        let startingPoint = testMap.points(withElement: "S")!
        let allPoints = testMap.allPoints
        
        print(startingPoint.pp())
        
        let splitters = testMap.points(withElement: "^")!
        
        
        var splitCount = 0
        var currentBeams:Set<GridPoint> = [startingPoint.first!]
        var level = 0
        while level < testMap.height {
            var nextLineToCheck:Set<GridPoint> = []
            for beam in currentBeams {
                nextLineToCheck.insert(beam.bm)
            }
            
            let beamsToSplit = nextLineToCheck.intersection(splitters)
            splitCount += beamsToSplit.count
            let beamsToNotSplit = nextLineToCheck.subtracting(splitters)
            
            var splits:Set<GridPoint> = []
            for splitter in beamsToSplit {
                splits.insert(splitter.ml)
                splits.insert(splitter.mr)
            }
            
            currentBeams = (beamsToNotSplit.union(splits)).intersection(allPoints)
            level += 1
        }

        
        print(splitCount)

    }

    static func sumAndPrint(_ dictionary:Dictionary<GridPoint, Int>, level:Int? = nil) -> Int {
        let total = dictionary.values.reduce(0, +)
        if let level {
            print("total at \(level)")
        }
//        for item in dictionary {
//            print("\(item.key.pretty): \(item.value)")
//        }
        //else {
            //print("totaling")
            //dictionary.keys.pp()
            print("total for nodes: \(total)")
        //}
        
        return total
    }
    
    static func partTwo() {
        let testMap = GridMap(input: data, initializer: test)
        let startingPoint = testMap.points(withElement: "S")!
        let allPoints = testMap.allPoints
        
        print(startingPoint.pp())
        
        let splitters = testMap.points(withElement: "^")!
        
        var currentBeamNodes:Dictionary<GridPoint, Int> = [startingPoint.first!:1]
        var level = 0
        while level < testMap.height-1 {
            var nextLineToCheck:Dictionary<GridPoint, Int> = [:]
            for beam in currentBeamNodes.keys {
                let below = beam.bm

                var nodesToAdd:[GridPoint] = []
                if !splitters.contains(below) {
                    nodesToAdd.append(below)
                } else {
                    nodesToAdd.append(below.ml)
                    nodesToAdd.append(below.mr)
                }
                
                for node in nodesToAdd {
                    if nextLineToCheck.keys.contains(node)  {
                        nextLineToCheck[node] = nextLineToCheck[node]! + currentBeamNodes[beam]!
                    } else {
                        nextLineToCheck[node] = currentBeamNodes[beam]!
                    }
                }
                
            }
            currentBeamNodes = nextLineToCheck.filter( { allPoints.contains($0.key)})

            level += 1
            print("--------------------------------------------")
            print("beams count = \(currentBeamNodes.count)")
            let _ = sumAndPrint(currentBeamNodes, level: level)
        }

        
        //let _ = sumAndPrint(currentBeamNodes)

    }
}
