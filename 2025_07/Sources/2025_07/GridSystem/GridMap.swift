

public final class GridMap<Element:Hashable> {
    public let byElement:Dictionary<Element, [GridPoint]>
    public let byPoint:Dictionary<GridPoint, Element>

    public let width: Int
    public let height:Int

    public init(input:String, initializer:(String.Element)->Element)  {
        let rows = input.split(separator: "\n")//.enumerated()
        var fullMap = Dictionary<GridPoint, Element>()
        var byElementMap = Dictionary<Element, [GridPoint] >()

    for row in rows.enumerated() {
        let y = row.offset

        for item in row.element.enumerated() {
            let point = GridPoint(item.offset, y)
            let element = initializer(item.element)
            fullMap[point] = element
            if var seenThis = byElementMap[element] {
                seenThis.append(point)
                byElementMap[element] = seenThis
            } else {
                byElementMap[element] = [point]
            }
        }
    }
        self.byPoint = fullMap
        self.byElement = byElementMap
        self.height = rows.count
        self.width = rows[0].count
    }

    public var allPoints: Set<GridPoint> {
        Set(byPoint.keys.map { $0 as GridPoint })
    }

    public var orderedPoints:[GridPoint] {
        Array(byPoint.keys.map { $0 as GridPoint }).sorted()
    }

    public var uniqueFeatures:Set<Element> {
        Set(byElement.keys.map { $0 as Element})
    }
    

    //typealias Map = Dictionary<GridPoint, Element>
    // func onMapA(setToCheck:Set<GridPoint>, pointMap:Map) -> Set<GridPoint> {
    //     Set(pointMap.keys.map { $0 as GridPoint }).intersection(setToCheck)
    // }

    //typealias Map = Dictionary<GridPoint, Element>
    public func subsetInBounds(setToCheck:Set<GridPoint>) -> Set<GridPoint> {
        setToCheck.filter { byPoint[$0] != nil  }
    }

    public func points(withElement e:Element) -> Set<GridPoint>? {
        if let points = byElement[e] {
            return Set(points)
        } else {
            return nil
        }
    }

    //Could be redone to be to an arbitrary point rather than a wall.
    //doesn't need to be range if pulling from set. just < or >
    // public func itemsInDirection(from point:GridPoint, going direction:Direction) -> Dictionary<GridPoint,Element> {
    //     let condition:(GridPoint) -> Bool = switch direction {  
    //         case .up: { point.x == $0.x && (0..<point.y).contains($0.y)}
    //         case .down: { point.x == $0.x && (point.y..<self.height).contains($0.y)}
    //         case .left: { point.y == $0.y && (0..<point.x).contains($0.x) }
    //         case .right:{ point.y == $0.y && (point.x..<self.width).contains($0.x) }
    //     }
    //     return byPoint.filter { condition($0.key) }
    // }



}
