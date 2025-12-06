// //import Algorithms
// import Foundation

// public struct SlopeLine:Equatable,Hashable {
//     public let checker:(GridPoint) -> Bool
//     public let m:Double?
//     //public let m:Int?
//     public let b:Int

//     public static func == (lhs: Self, rhs: Self) -> Bool {
//         lhs.m == rhs.m && lhs.b == rhs.b
//     }
//     public func hash(into hasher: inout Hasher) {
//         hasher.combine(m)
//         hasher.combine(b)
//     }
// }
// extension SlopeLine:PrettyPrintable {
//     public var pretty:String {
//         if let m {
//             return "y = \(m)x + \(b)"
//         } else {
//             return "y = x + \(b)"
//         }
        
//     }
// }

// public extension SlopeLine {
//     init(_ p1:GridPoint, _ p2:GridPoint) {
//         self = Self.makeLineInfo(p1: p1, p2: p2)
//     }

// static func makeLineInfo(p1:GridPoint, p2:GridPoint) -> Self {
//     let dy = p1.deltaY(to: p2)
//     let dx = p1.deltaX(to: p2)

//     //y = mx + b
    
//     if dx != 0 {
//         let m = Double(dy)/Double(dx)

//         let b2 = Double(p2.y) - (m * Double(p2.x))
//         let b1 = Double(p1.y) - (m * Double(p1.x))
//         assert(b1 == b2, "\(b1) != \(b2)")


//         func checker(_ p:GridPoint) -> Bool {
//             p.y == Int(m*Double(p.x)) + Int(b1)
//         }
//         return Self(checker: checker, m:m , b: Int(b1))
//     } else {
//         func checker(_ p:GridPoint) -> Bool {
//             p.x == p1.x
//         }
//         return Self(checker: checker, m: nil, b: p1.y-p1.x)
//     }
//     }
// }