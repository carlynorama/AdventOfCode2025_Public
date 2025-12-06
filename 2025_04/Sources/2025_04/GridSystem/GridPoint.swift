//
//  Coords.swift
//  GridSystem
//
//  Created by Carlyn Maw on 12/8/22.
//

import Foundation

public struct GridPoint:Hashable,Sendable {
    public let x:Int
    public let y:Int
}

public extension GridPoint {
    init(_ x:Int, _ y:Int) {
        self.x = x
        self.y = y
    }
    
}

public extension GridPoint {
    //X: 0 -> Max , Y: 0 -> Max
    init(index:Int, rowWidth:Int) {
        self.x = index % rowWidth
        self.y = index / rowWidth
    }
}

public extension GridPoint {
    //X: 0 -> Max , Y: 0 -> Max
    init(start:Self, dx:Int, dy:Int) {
        self.x = start.x + dx
        self.y = start.y + dy
    }

    func new(dx:Int, dy:Int) -> GridPoint {
        Self(start: self, dx: dx, dy: dy)
    }
}

extension GridPoint:Comparable {
    public static func < (lhs: GridPoint, rhs: GridPoint) -> Bool {
        if lhs.y == rhs.y { return lhs.x < rhs.x }
        return  lhs.y < rhs.y
    }
}

public extension GridPoint {
    static func mdistance(sx:Int, sy:Int, bx: Int, by:Int) -> UInt {
        (sx-bx).magnitude + (sy-by).magnitude
    }
    
    func mdistance(to other:GridPoint) -> UInt {
        Self.mdistance(sx: self.x, sy: self.y, bx: other.x, by: other.y)
    }
}

public extension GridPoint {
    //Assumes 0,0 top left.
    func move(direction:Direction) -> Self {
        switch direction {
        case .up: return Self(self.x, self.y - 1)
        case .down: return Self(self.x, self.y + 1)
        case .left: return Self(self.x - 1 , self.y)
        case .right: return Self(self.x + 1 , self.y)
        }
    }
    
//    func isNeighbor(to b:Self) -> Bool {
//        let a = self
//        if (a.x-b.x).magnitude > 1 { print("Not Neighbor (\(a.x),\(a.y)), (\(b.x),\(b.y))") ; return false }
//        if (a.y-b.y).magnitude > 1 { print("Not Neighbor (\(a.x),\(a.y)), (\(b.x),\(b.y))") ; return false }
//        print("Neighbor (\(a.x),\(a.y)), (\(b.x),\(b.y))") ;
//        return true
//    }
    
func isNeighbor(to b:Self) -> Bool {
        let a = self
        if (a.x-b.x).magnitude > 1 { return false }
        if (a.y-b.y).magnitude > 1 { return false }
        return true
    }
    
    //WHY NOT?
    var debugDescription:String {
        "(\(self.x),\(self.y))"
    }
}

public extension GridPoint {
    
    @inlinable var tl:Self { Self(self.x-1, self.y-1) }
    @inlinable var tm:Self { Self(self.x, self.y-1) }
    @inlinable var tr:Self { Self(self.x+1, self.y-1) }
    @inlinable var ml:Self { Self(self.x-1, self.y) }
    @inlinable var mr:Self { Self(self.x+1, self.y) }
    @inlinable var bl:Self { Self(self.x-1, self.y+1) }
    @inlinable var bm:Self { Self(self.x, self.y+1) }
    @inlinable var br:Self { Self(self.x+1, self.y+1) }


    func neighborsInBounds(minX:Int = 0, maxX:Int, minY:Int = 0, maxY:Int) -> [Self] {
        var candidates:[Self] = []
        let doLeft = self.x > minX
        let doRight = self.x < maxX
        if self.y > minY {
            if doLeft { candidates.append(tl)}
            candidates.append(tm)
            if doRight { candidates.append(tr)}
        }
        if doLeft { candidates.append(ml) }
        if doRight { candidates.append(mr) }
        if self.y < maxY {
            if doLeft { candidates.append(bl)}
            candidates.append(bm)
            if doRight { candidates.append(br)}
        }
        return candidates
    }

    func compassNeighborsInBounds(minX:Int = 0, maxX:Int, minY:Int = 0, maxY:Int) -> [Self] {
        var candidates:[Self] = []
        let doLeft = self.x > minX
        let doRight = self.x < maxX
        if self.y > minY {
            candidates.append(tm)
        }
        if doLeft { candidates.append(ml) }
        if doRight { candidates.append(mr) }
        if self.y < maxY {
            candidates.append(bm)
        }
        return candidates
    }

    func allNeighbors() -> [Self] {
        [tl, tm, tr, ml, mr, bl, bm, br]
    }

    func compassNeighbors() -> [Self] {
        [tm, mr, bm, ml]
    }

    func convertToIndex(width:Int, rowSeparatorCount:Int) -> Int {
        self.y * (width + rowSeparatorCount) + self.x
    }
    
    func containedIn(minX:Int = 0, maxX:Int, minY:Int = 0, maxY:Int) -> Bool {
        self.x >= minX && self.x <= maxX && self.y >= minY && self.y <= maxY
    }


}

public extension GridPoint {
    static func bounds(from points:[GridPoint]) -> (minX:Int, minY:Int, maxX:Int, maxY:Int) {
        let minX = points.min(by: { $0.x  < $1.x })?.x
        let maxX = points.max(by: { $0.x  < $1.x })?.x

        let minY = points.min(by: { $0.y  < $1.y })?.y
        let maxY = points.max(by: { $0.y  < $1.y })?.y
        
        // print("X range:", minX!, maxX!)
        // print("Y range:", minY!, maxY!)

        return (minX!, minY!, maxX!, maxY!)
    }
}

public extension GridPoint {
    @inlinable
    func deltaX(to other:GridPoint) -> Int {
        other.x - self.x
    }

    @inlinable
    func deltaY(to other:GridPoint) -> Int {
        other.y - self.y
    }

    func deltas(to other:GridPoint) -> (x:Int, y:Int) {
        return (deltaX(to: other), deltaY(to: other))
    }

    func delta(to other:GridPoint, inAxis direction:Direction) -> Int {
        switch direction {
            case .up, .down: deltaY(to: other)
            case .left, .right: deltaX(to: other)
        }
    }

    func magnitudes(to other:GridPoint) -> (x:UInt, y:UInt) {
        return (deltaX(to: other).magnitude, deltaY(to: other).magnitude)
    }

    func distance(to other:GridPoint) -> Double {
        let a  = deltaX(to: other)
        let b = deltaY(to: other)
        return sqrt(pow(Double(a),2) + pow(Double(b),2))
    }

    func vangle(to other:GridPoint) -> VAngle {
        VAngle(dx: Double(deltaX(to: other)), dy: Double(deltaY(to: other)))
    }

    func polarRelationship(to other:GridPoint) -> (distance:Double, angle:VAngle) {
        let a  = deltaX(to: other)
        let b = deltaY(to: other)
        let distance = sqrt(pow(Double(a),2) + pow(Double(b),2))
        let angle = VAngle(dx: Double(deltaX(to: other)), dy: Double(deltaY(to: other)))
        return (distance, angle)
    }

    func closestX(set:Set<GridPoint>) -> GridPoint? {
        var currentXDif:UInt = UInt.max
        var currentXClosest:GridPoint?

        for item in set {
            let diff = (item.x-self.x).magnitude
            if diff < currentXDif {
                currentXDif = diff
                currentXClosest = item
            }
        }
        return currentXClosest
    }

    func closestY(set:Set<GridPoint>) -> GridPoint? {
        var currentYDif:UInt = UInt.max
        var currentYClosest:GridPoint?

        for item in set {
            let diff = (item.y-self.y).magnitude
            if diff < currentYDif {
                currentYDif = diff
                currentYClosest = item
            }
        }
        return currentYClosest
    }
}

public extension GridPoint {
    static func + (lhs:GridPoint, rhs:GridPoint) -> GridPoint {
        let x = lhs.x + rhs.x
        let y = lhs.y + rhs.y
        return GridPoint(x: x, y: y)
    }
    
    static func - (lhs:GridPoint, rhs:GridPoint) -> GridPoint {
        let x = lhs.x - rhs.x
        let y = lhs.y - rhs.y
        return GridPoint(x: x, y: y)
    }
    
    static prefix func - (vector: GridPoint) -> GridPoint {
        return GridPoint(x: -vector.x, y: -vector.y)
    }
    
    static func += (lhs: inout GridPoint, rhs: GridPoint) {
        lhs = lhs + rhs
    }
    
    // static func == (lhs: GridPoint, rhs: GridPoint) -> Bool {
    //     return (lhs.x == rhs.x) && (lhs.y == rhs.y)
    // }
    
}

public extension GridPoint {
    static func makeSet(xRange:Range<Int>, yRange:Range<Int>) -> Set<Self> {
        var particles = [Self]()
        for r in yRange {
            for c in xRange {
                particles.append(Self(x: c, y: r))
            }
        }
        return Set(particles)
    }
}