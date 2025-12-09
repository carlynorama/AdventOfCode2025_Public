//
//  Vector.swift
//  
//
//  Created by Carlyn Maw on 8/3/23.
//

import Foundation

//No simd or accelerate for now. Not pumping these in quantity to a screen. 
public struct Vector:Hashable, Comparable {
    
    //TODO: What is the correct convention? 
    public static func < (lhs: Vector, rhs: Vector) -> Bool {
        if lhs.z < rhs.z {
            return true
        } else if lhs.y < rhs.y {
            return true
        } else  {
            return lhs.x < rhs.y
        }
    }
    
    let x:Double
    let y:Double
    let z:Double
    
    public init(x: Double, y: Double, z: Double) {
        self.x = x
        self.y = y
        self.z = z
    }
    
    func scaled(by value:Double) -> Vector {
        Vector(x: x*value, y: y*value, z: z*value)
    }
    
    func magnitudeSqrd(to other:Self) -> Double {
        Self.magnitudeSqrd(from: self, to: other)
    }
    
    static func magnitudeSqrd(from point1:Self, to point2:Self) -> Double {

        let diffX2 = pow((point2.x - point1.x), 2)
        let diffY2 = pow((point2.y - point1.y), 2)
        let diffZ2 = pow((point2.z - point1.z), 2)

        return diffX2 + diffY2 + diffZ2
    }
    
    static func random(range:ClosedRange<Double>) -> Self {
        Self(x: .random(in: range), y: .random(in: range), z: .random(in: range))
    }
    
    static func random(x xrange:ClosedRange<Double>, y yrange:ClosedRange<Double>, z zrange:ClosedRange<Double>) -> Self {
        Self(x: .random(in: xrange), y: .random(in: yrange), z: .random(in: zrange))
    }
}
