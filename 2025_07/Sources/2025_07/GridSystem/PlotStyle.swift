

// //-------------------------------------------------------
// //    X      X      X      X      O      X      O      X 
// //   XXX    OXX    XXX    XXO    XXX    OXX    OXX    OXO
// //    X      X      O      X      X      O      X      X 
// //-------------------------------------------------------
// //    ∎      ⊢      ⊥     ⊣      ⊤      L      F      ||
// //-------------------------------------------------------
// //    O      X      O      O      O      X      O      O  
// //   OXO    OXO    OXO    XXO    OXX    XXO    XXO    XXX 
// //    O      O      X      O      O      O      X      O  
// //-------------------------------------------------------
// //    ⨀      ⋃      ⋂      ⊐      ⊏      J     7       =
// //-------------------------------------------------------

// struct PlotStyle: OptionSet, Hashable {
//     let rawValue: UInt8

//     func numberOfEdges() -> Int {
//         rawValue.positiveBits()
//     }

//     func isSimpleCorner() -> Bool {
//         if numberOfEdges() == 2 {
//             if self.contains(.edgeToEast) {
//                 return !self.contains(.edgeToWest)
//             }
//             if self.contains(.edgeToNorth) {
//                 return !self.contains(.edgeToSouth)
//             }
//         } 
//         return false
//     }

//     static let edgeToNorth    = PlotStyle(rawValue: 1 << 0)
//     static let edgeToEast  = PlotStyle(rawValue: 1 << 1)
//     static let edgeToSouth   = PlotStyle(rawValue: 1 << 2)
//     static let edgeToWest   = PlotStyle(rawValue: 1 << 3)


//     static let fill: PlotStyle = []
//     static let isolated: PlotStyle = [.edgeToEast, .edgeToNorth, .edgeToSouth, .edgeToWest]

//     static let verticalPass: PlotStyle = [.edgeToEast, .edgeToWest]
//     static let horizontalPass: PlotStyle = [.edgeToNorth, .edgeToSouth]

//     static let cornerBR: PlotStyle = [.edgeToWest, .edgeToSouth]
//     static let cornerBL: PlotStyle = [.edgeToEast, .edgeToSouth]

//     static let cornerTR: PlotStyle = [.edgeToWest, .edgeToNorth]
//     static let cornerTL: PlotStyle = [.edgeToEast, .edgeToNorth]

//     static let openToTheNorth: PlotStyle = [.edgeToEast, .edgeToWest, .edgeToSouth]
//     static let openToTheSouth: PlotStyle = [.edgeToEast, .edgeToWest, .edgeToNorth]
//     static let openToTheEast:PlotStyle = [.edgeToSouth, .edgeToWest, .edgeToNorth]
//     static let openToTheWest:PlotStyle = [.edgeToSouth, .edgeToEast, .edgeToNorth]
// }

struct Corner:Hashable {
    let topLeft:GridPoint
    let topRight:GridPoint
    let bottomLeft:GridPoint
    let bottomRight:GridPoint

    // func cornerCheck(for crop:String.Element, using:CCTile) {
    //     switch
    // }
}

// extension GridPoint {
//     func neighborsThatMatch(setToCheck:Set<GridPoint>) -> Neighbors {
//         var raw:UInt8 = 0
//         var bools = self.allNeighbors().map {setToCheck.contains($0)}
//         for bool in bools.enumerated() {
//             if bool.element {
//                 raw &= (1 << (7-bool.offset))
//             }
//         }
//         return 5:UInt8

//     }
// }

extension BinaryInteger {
    func positiveBits() -> Int {
        var n = self
        var count:Int = 0;

    while (n != 0) {
        // bitwise AND between n and n-1 (eg 1001 && 1000,  1000 && 0101)
        n &= n - 1
        count += 1
    }
    return count
    }
}


struct Neighbors: OptionSet, Hashable {
    let rawValue: UInt8

    func numberOfNeighbors() -> Int {
        rawValue.positiveBits()
    }

    //has Matching Neighbor
    static let northWest:Neighbors   = Neighbors(rawValue: 1 << 0)
    static let north:Neighbors    = Neighbors(rawValue: 1 << 1)
    static let northEast:Neighbors   = Neighbors(rawValue: 1 << 2)

    static let east:Neighbors  = Neighbors(rawValue: 1 << 3)
    static let west:Neighbors  = Neighbors(rawValue: 1 << 4)

    static let southWest:Neighbors   = Neighbors(rawValue: 1 << 5)
    static let south:Neighbors   = Neighbors(rawValue: 1 << 6)
    static let southEast:Neighbors = Neighbors(rawValue: 1 << 7)

    static let fill: Neighbors = Neighbors(rawValue: 255)
    static let isolated: Neighbors = Neighbors(rawValue: 0)

    static let verticalPass:Neighbors = [.north, .south] //0b01000010
    static let horizontalPass:Neighbors = [.east, west]  //0b00011000
    static let fullCompass:Neighbors = [.north, .south, .east, .west] //0b01011010

    static let upLeft:Neighbors = [.north, .east]    //0b00001010
    static let upRight:Neighbors = [.north, .west]   //0b00010010
    static let downLeft:Neighbors = [.south, .east]  //0b01001000
    static let downRight:Neighbors = [.south, .west] //0b01010000


    func cornerCount() -> Int {
        if self == .isolated { return 4 }
        if self == .fill { return 0 }

        if numberOfNeighbors() == 1 {
            return 2
        }

        if self == .verticalPass { return 0 }
        if self == .horizontalPass { return 0 }
        if self == .fullCompass { return 4 }
        if self.isDisjoint(with: .fullCompass) { return 4 } 

        var count = 0
        if self.isDisjoint(with: .upLeft) { count += 1 }
        else if self.contains(.upLeft) && self.isDisjoint(with: .northWest) { count += 1 }
        else if self.contains(.northWest) {
            if self.contains(.north) != self.contains(.west) { count += 1 } //XOR
        }
        
        if self.isDisjoint(with: .upRight) { count += 1 }
        else if self.contains(.upRight) && self.isDisjoint(with: .northEast) { count += 1 }
        else if self.contains(.northEast) {
            if self.contains(.north) != self.contains(.east) { count += 1 } //XOR
        }
         
        if self.isDisjoint(with: .downLeft) { count += 1 }
        else if self.contains(.downLeft) && self.isDisjoint(with: .southWest) { count += 1 }
        else if self.contains(.southWest) {
            if self.contains(.south) != self.contains(.west) { count += 1 } //XOR
        }
        
        if self.isDisjoint(with: .downRight) { count += 1 }
        else if self.contains(.downRight) && self.isDisjoint(with: .southEast) { count += 1 }
        else if self.contains(.southEast) {
            if self.contains(.south) != self.contains(.east) { count += 1 } //XOR
        }
        

        return count
            
    }
    
    // func expectedNeighbors(center:GridPoint) -> Set<GridPoint> {
    //     var points = Set<GridPoint>()
    //     if contains(.north) {
               //TODO: compare to center.tm
    //         points.insert(GridPoint(start: center, dx: 0, dy: -1))
    //     }
    //     if contains(.south) {
    //         points.insert(GridPoint(start: center, dx: 0, dy: 1))
    //     }
    //     if contains(.east) {
    //         points.insert(GridPoint(start: center, dx: 1, dy: 0))
    //     }
    //     if contains(.west) {
    //         points.insert(GridPoint(start: center, dx: -1, dy: 0))
    //     }
    //     if contains(.northWest) {
    //         points.insert(GridPoint(start: center, dx: -1, dy: -1))
    //     }
    //     if contains(.northEast) {
    //         points.insert(GridPoint(start: center, dx: 1, dy: -1))
    //     }
    //     if contains(.southWest) {
    //         points.insert(GridPoint(start: center, dx: -1, dy: 1))
    //     }
    //     if contains(.southEast) {
    //         points.insert(GridPoint(start: center, dx: 1, dy: 1))
    //     }
    //     return points
    // }

}


// }

// // where - is the point 
// // X is a point of same type
// // O is a point of different type
// // is the center a corner? 
// //----------------------------------------
// //   XX   OX   XO   XX   XO   OO   OX   OO
// //   -X   -X   -X   -O   -O   -X   -O   -O
// //----------------------------------------
// //    0    1    1    1    0    0    1    1
// //----------------------------------------
// //   X-   O-   X-   X-   XO   OO   OX   OO
// //   XX   XX   OX   XO   -O   -X   -O   -O
// //----------------------------------------
// //    0    1    1    1    0    0    1    1
// //----------------------------------------


// //----------------------------------------
// //   XX   OX   XO   XX   XO   OO   XX   OX
// //   OX   XX   XX   XO   XO   XX   OO   OX
// //----------------------------------------
// //    1    1    1    1    0    0    0    0
// //----------------------------------------
// //   XO   OX   OO   XX   OX   XO   OX   XO
// //   OX   XO   OO   XX   OO   OO   XX   XX
// //----------------------------------------
// //    2    2    0    0    1    1    1    1
// //----------------------------------------

//if self.isDisjoint(with: Neighbors)
        //if self.contains(Neighbors)
        //if self.isEmpty
        //if self.isStrictSubset(of: Neighbors)
        //if self.isSubset(of: Neighbors)




        // some other examples of 2 neighbors
        //------------------------------------------------------
        //   OOO   XOO   OXO   OOO   OOX   OXX   000 
        //   XXO   XXO   XXO   XXO   XXO   OXO   OXX
        //   XOO   OOO   OOO   OXO   OOX   OOO   XOO 
        //------------------------------------------------------