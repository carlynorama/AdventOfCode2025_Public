//
//  Edge.swift
//  2025_08
//
//  Created by Carlyn Maw on 12/8/25.
//


struct Edge:Hashable {
    let points: Set<Vector>
    
    init?(_ p1:Vector, _ p2:Vector) {
        guard p1 != p2 else {
            return nil
        }
        self.points = [p1, p2]
    }
}

extension Edge {
    func length() -> Double {
        var p = points
        let a = p.popFirst()!
        let b = p.popFirst()!
        return a.magnitudeSqrd(to: b)
    }
    
    func contains(_ point:Vector) -> Bool {
        points.contains(point)
    }
    
    func touches(_ other:Self) -> Vector? {
        //TODO: throw
        guard self != other else {
            print("they are the same edge.")
            return nil
        }
        let inter = points.intersection(other.points).sorted()
        guard !inter.isEmpty else {
            return nil
        }
        return inter.first
    }
    
    func pp() -> String {
        points.pp()
    }

}


extension Set where Element==Vector {
    func pp(separator:String = " | ") -> String {
        self.map({"(\($0.x), \($0.y),\($0.x))"}).joined(separator: separator)
        
    }
}
