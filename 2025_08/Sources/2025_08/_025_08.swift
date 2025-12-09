// The Swift Programming Language
// https://docs.swift.org/swift-book

@main
struct _025_08 {
    static let data = realData//testData
    static let nEdges = 1000//10
    static let nBiggest = 3
    
    
    static func main() {
        partOne()
    }
    
    static func partOne() {
        
        let points = data.split(separator: "\n").compactMap({
            let tmp = $0.split(separator: ",").compactMap({ Double($0)! })
            return Vector(x: tmp[0], y: tmp[1], z: tmp[2])
            
        })
        
        var edges:Set<Edge> = []
        for pointA in points {
            for pointB in points {
                if let edge = Edge(pointA,pointB) {
                    edges.insert(edge)
                }
            }
        }
        
        print(edges.count)
        
        var distances:Dictionary<Edge,Double> = [:]
        for edge in edges {
            distances[edge] = edge.length()
        }
        
        
        //        for d in distances {
        //            print("-------------------")
        //            print("\(d.key.points)")
        //            print("distance: \(d.value)")
        //        }
        
        var sortedDistances = distances.sorted{ $0.value > $1.value }
        
        print("done calculating edges.")
        
        var circuits:[Circuit] = points.map({ Circuit(with:$0) })
        //print("starting circuit count:", circuits.count)
        
        var count:Int = 0
        edgeCheck: while !sortedDistances.isEmpty && count < nEdges {
            //print("--------")
            //print("loop Number:", count)
            count += 1
            
            let tmp = sortedDistances.popLast()!
            //print("sorting: \(tmp.key.pp())")
            let touches = circuits.filter( { $0.touches(tmp.key) != nil } )
            if touches.count == 2 {
                var sortedTouches = touches.sorted(by: { $0.pointCount > $1.pointCount })
                let toDelete = sortedTouches.popLast()!
                let toEdit = sortedTouches.first! //is this in the array still?
                
                if toDelete.isSinglePoint  {
                    circuits.removeAll(where: { $0.id == toDelete.id })
                } else {
                    toEdit.mergeCircuit(toDelete)
                    circuits.removeAll(where: { $0.id == toDelete.id })
                }
                
                toEdit.addEdge(tmp.key)
                
                //Not needed because circuit is a class.
                //                circuits.removeAll(where: { $0.id == toEdit.id })
                //                circuits.append(toEdit)
            }
            else if touches.count == 1 {
                //DO NOTHING. BOTH ALREADY INCLUDED. 
            } else {
                fatalError("bad edge: \(tmp.key)")
            }
        }
        
        let top = circuits.lazy.sorted(by: { $0.pointCount > $1.pointCount }).prefix(upTo: nBiggest).compactMap({$0.pointCount})
        
        print(top.reduce(1, *))
        
        
        //        var total = 0
        //        for circuit in circuits {
        //            print("-----","-----","-----",)
        //            total += circuit.pointCount
        //            print("points", circuit.pointCount, "edges", circuit.edgeCount)
        //            circuit.printPoints()
        //        }
        //        print(circuits.count)
    }
    
    static func partTwo() {
        
        let points = data.split(separator: "\n").compactMap({
            let tmp = $0.split(separator: ",").compactMap({ Double($0)! })
            return Vector(x: tmp[0], y: tmp[1], z: tmp[2])
            
        })
        
        var edges:Set<Edge> = []
        for pointA in points {
            for pointB in points {
                if let edge = Edge(pointA,pointB) {
                    edges.insert(edge)
                }
            }
        }
        
        var distances:Dictionary<Edge,Double> = [:]
        for edge in edges {
            distances[edge] = edge.length()
        }
        
        
        var sortedDistances = distances.sorted{ $0.value > $1.value }
        
        var circuits:[Circuit] = points.map({ Circuit(with:$0) })
        //print("starting circuit count:", circuits.count)
        
        var count:Int = 0
        edgeCheck: while !sortedDistances.isEmpty {
            //print("--------")
            //print("loop Number:", count)
            count += 1
            
            let tmp = sortedDistances.popLast()!
            //print("sorting: \(tmp.key.pp())")
            let touches = circuits.filter( { $0.touches(tmp.key) != nil } )
            if touches.count == 2 {
                var sortedTouches = touches.sorted(by: { $0.pointCount > $1.pointCount })
                let toDelete = sortedTouches.popLast()!
                let toEdit = sortedTouches.first!
                
                if toDelete.isSinglePoint  {
                    circuits.removeAll(where: { $0.id == toDelete.id })
                } else {
                    toEdit.mergeCircuit(toDelete)
                    circuits.removeAll(where: { $0.id == toDelete.id })
                }
                
                
                //----------------
                if circuits.count == 1 {
                    //                    fatalError("STOP HERE. \n\(tmp.key)\n\(toDelete)")
                    
                    print("--------")
                    //NOTE: for actual puzzle did the calc of the two .x values by hand.
                    print(tmp.key)
                    fatalError("STOP HERE")
                }
                
                toEdit.addEdge(tmp.key)
                //Not needed because circuit is a class.
                //circuits.removeAll(where: { $0.id == toEdit.id })
                //circuits.append(toEdit)
            }
            else if touches.count == 1 {
                //DO NOTHING. BOTH ALREADY INCLUDED.
            } else {
                fatalError("bad edge: \(tmp.key)")
            }
        }
    }
}
