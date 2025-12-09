//
//  Circuit.swift
//  2025_08
//
//  Created by Carlyn Maw on 12/8/25.
//

import Foundation

//edges and nodes... looks like a Graph type...
final class Circuit {

    public let id:UUID = UUID()
    private var edges:Set<Edge>
    private var points:Set<Vector>
    
    init(with point:Vector) {
        edges = []
        points = [point]
    }
}

extension Circuit {
    
    var pointCount:Int {
        points.count
    }
    
    var edgeCount:Int {
        edges.count
    }
    
    func addEdge(_ edge:Edge) {
        edges.insert(edge)
        points.formUnion(edge.points)
    }
    
    func mergeCircuit(_ otherCircuit:Circuit) {
        points.formUnion(otherCircuit.points)
        edges.formUnion(otherCircuit.edges)
    }
    
    var isSinglePoint:Bool {
        points.count == 1
    }
    
    func contains(_ point:Vector) -> Bool {
        points.contains(point)
    }
    
    func touches(_ edge:Edge) -> Vector? {
        for point in edge.points {
            if contains(point) {
                return point
            }
        }
        return nil
    }
    
    //printing for troubleshooting. 
    func printPoints() {
        print(points.pp(separator: ", "))
    }
    
    func pp() {
        print("POINTS")
        print(points.pp(separator: ", "))
        print("EDGES")
        for edge in self.edges {
            print(edge.pp())
        }
    }
    
}


