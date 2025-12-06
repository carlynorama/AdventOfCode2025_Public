//import Algorithms
import Foundation

//let values = string.map(\.asciiValue!) // [UInt8]
//Also does Array<Character> meet your needs? Rather than Array<UInt8> or similar.

public struct StrideLine:Equatable,Hashable {
    public let checker:(GridPoint) -> Bool
    let rise:Int
    let run:Int
    let knownValidPoint:GridPoint
    let yIntercept:Double

    // public func check(for newPoint: GridPoint) -> Bool {
    //     let dy = knownValidPoint.deltaY(to: newPoint)
    //     let dx = knownValidPoint.deltaX(to: newPoint)
    //     let yGood = dy.quotientAndRemainder(dividingBy: rise).remainder == 0
    //     let xGood = dx.quotientAndRemainder(dividingBy: run).remainder == 0
    //     return xGood && yGood
    // }

    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.rise == rhs.rise && lhs.run == rhs.run && lhs.yIntercept == rhs.yIntercept
    }
    public func hash(into hasher: inout Hasher) {
        hasher.combine(rise)
        hasher.combine(run)
        hasher.combine(yIntercept)
    }
}
extension StrideLine:PrettyPrintable {
    public var pretty:String {
        return "y = \(rise)/\(run)x + \(yIntercept)"
    }
}

public extension StrideLine {
    init(_ p1:GridPoint, _ p2:GridPoint) {
        self = Self.makeLineInfo(p1: p1, p2: p2)
    }

static func makeLineInfo(p1:GridPoint, p2:GridPoint) -> Self {
    let dy = p1.deltaY(to: p2)
    let dx = p1.deltaX(to: p2)

    //y = mx + b
    
    if dx != 0 {
        let m = Double(dy)/Double(dx)

        let b2 = Double(p2.y) - (m * Double(p2.x))
        let b1 = Double(p1.y) - (m * Double(p1.x))
        //TODO: better double ==
        assert(Int(b1.rounded()) == Int(b2.rounded()), "\(b1) != \(b2)")

        func check(for newPoint: GridPoint) -> Bool {
            if newPoint == p1 || newPoint == p2 { return true }
            let rise = p1.deltaY(to: newPoint)
            let run = p1.deltaX(to: newPoint)
            //assert(dy != 0 && dx != 0, "one of them is the same \(newPoint.pretty), \(p1.pretty)")

            //dy/dx = rise/run
            return Int(run * dy * 100000) == Int(rise * dx * 100000) 
    }
        return Self(checker: check, rise: dy, run: dx, knownValidPoint: p1, yIntercept: b1)
    } else {
        func check(_ p:GridPoint) -> Bool {
            p.x == p1.x
        }
        return Self(checker: check, rise: dy, run: dx, knownValidPoint: p1, yIntercept: Double(p1.y-p1.x))
    }
    }
}