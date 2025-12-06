////
////  Range.swift
////  AdventOfCode2022
////
////  Created by Carlyn Maw on 12/15/22.
////
//
//import Foundation
//
//public extension Range where Element : Comparable {
   
   //compare the result to "clamped to"
//    func intersect(other: Range) -> Range {
//        guard endIndex > other.startIndex else {
//            return endIndex..<endIndex
//        }
//        guard other.endIndex > startIndex else {
//            return startIndex..<startIndex
//        }
//        let s = other.startIndex > startIndex ? other.startIndex : startIndex
//        let e = other.endIndex < endIndex ? other.endIndex : endIndex
//        return s..<e
//    }
//}
   
public extension Range where Element : Strideable {
    
    
    func union(other: Range) -> Range? {
        guard self.overlaps(other) else {
            return nil
        }
        let newLowerbound = Swift.min(self.lowerBound, other.lowerBound)
        let newUpperbound = Swift.max(self.upperBound, other.upperBound)
        
        return Range(newLowerbound...newUpperbound)
        
    }
}
        
public extension ClosedRange where Element : Strideable {
        

        func union(other: ClosedRange) -> ClosedRange? {
            guard self.overlaps(other) else {
                return nil
            }
            let newLowerbound = Swift.min(self.lowerBound, other.lowerBound)
            let newUpperbound = Swift.max(self.upperBound, other.upperBound)
            
            return (newLowerbound...newUpperbound)
            
        }
}


public extension ClosedRange where Element == Int {
    func lower() -> Int {
        self.lowerBound as Int
    }

    func upper() -> Int {
        self.upperBound as Int
    }
}

public extension ClosedRange where Element == Int {
    func shifted(by:Int) -> Self {
        (self.lowerBound as Int - by)...(self.upperBound as Int-by)
    }

    func shifted(toBottom:Int) -> Self {
        let by = self.lowerBound as Int - toBottom
        return (self.lowerBound as Int - by)...(self.upperBound as Int-by)
    }
}

public extension ClosedRange where Element == Int {
    func greedyUnion(other: ClosedRange) -> ClosedRange? {
        if self.overlaps(other)  {
            let newLowerbound = Swift.min(self.lowerBound, other.lowerBound)
            let newUpperbound = Swift.max(self.upperBound, other.upperBound)
            
            return (newLowerbound...newUpperbound)
        }
        if self.upperBound + 1 == other.lowerBound {
            return(self.lowerBound...other.upperBound)
        }
        if self.lowerBound - 1 == other.upperBound {
            return(other.lowerBound...self.upperBound)
        }
        return nil
    }
}

public extension Range where Element == Int {
    func greedyUnion(other: Range) -> Range? {
        if self.overlaps(other)  {
            let newLowerbound = Swift.min(self.lowerBound, other.lowerBound)
            let newUpperbound = Swift.max(self.upperBound, other.upperBound)
            
            return (newLowerbound..<newUpperbound)
        }
        if self.upperBound == other.lowerBound {         //TODO: confirm no + 1
            return(self.lowerBound..<other.upperBound)
        }
        if self.lowerBound == other.upperBound {
            return(other.lowerBound..<self.upperBound)  //TODO: confirm no - 1
        }
        return nil
    }
}
public extension Array where Element == Range<Int> {
        func condense() -> Array<Range<Int>> {
        var condensed = self
        guard !self.isEmpty else {
            return []
        }
        var didSmooshed = true
        
        while didSmooshed {
            let result = condensed.smushAdjacent()
            //print("result: \(result)")
            condensed = result.1
            didSmooshed = result.0
            if condensed.count == 1 { break }
        }
        return condensed
    }

    private func smushAdjacent() -> (Bool,[Range<Int>]) {
        var smuushedFlag = false
        var c = [Range<Int>]()
        guard !self.isEmpty else {
            return (smuushedFlag, c)
        }
        var sorted = self.sorted(by: { $0.lowerBound < $1.lowerBound } )
        var current = sorted[0]
        for (element) in sorted.dropFirst() {
            if let joined = current.greedyUnion(other: element) {
                current = joined
                smuushedFlag = true
            } else {
                c.append(current)
                current = element
            }
        }
        c.append(current)
        
        if c.count > 1 {
            sorted = c.sorted(by: { $0.lowerBound > $1.lowerBound } )
            c = []
            var current = sorted[0]
            for (element) in sorted.dropFirst() {
                if let joined = current.greedyUnion(other: element) {
                    current = joined
                    smuushedFlag = true
                } else {
                    c.append(current)
                    current = element
                }
            }
            c.append(current)
        }
        
        return (smuushedFlag, c)
    }
}


public extension Array where Element == ClosedRange<Int> {
    private func smush() -> (Bool,[ClosedRange<Int>]) {
        var smuushedFlag = false
        var c = [ClosedRange<Int>]()
        guard !self.isEmpty else {
            return (smuushedFlag, c)
        }
        var current = self[0]
        for (element) in self.dropFirst() {
            if let joined = current.union(other: element) {
                current = joined
                smuushedFlag = true
            } else {
                c.append(current)
                current = element
            }
        }
        c.append(current)
        return (smuushedFlag, c)
    }
    
    private func smushAdjacent() -> (Bool,[ClosedRange<Int>]) {
        var smuushedFlag = false
        var c = [ClosedRange<Int>]()
        guard !self.isEmpty else {
            return (smuushedFlag, c)
        }
        var sorted = self.sorted(by: { $0.lowerBound < $1.lowerBound } )
        var current = sorted[0]
        for (element) in sorted.dropFirst() {
            if let joined = current.greedyUnion(other: element) {
                current = joined
                smuushedFlag = true
            } else {
                c.append(current)
                current = element
            }
        }
        c.append(current)
        
        if c.count > 1 {
            sorted = c.sorted(by: { $0.lowerBound > $1.lowerBound } )
            c = []
            var current = sorted[0]
            for (element) in sorted.dropFirst() {
                if let joined = current.greedyUnion(other: element) {
                    current = joined
                    smuushedFlag = true
                } else {
                    c.append(current)
                    current = element
                }
            }
            c.append(current)
        }
        
        return (smuushedFlag, c)
    }
    
    func condense() -> Array<ClosedRange<Int>> {
        var condensed = self
        guard !self.isEmpty else {
            return []
        }
        var didSmooshed = true
        
        while didSmooshed {
            let result = condensed.smushAdjacent()
            //print("result: \(result)")
            condensed = result.1
            didSmooshed = result.0
            if condensed.count == 1 { break }
        }
        return condensed
    }
}

// public extension ClosedRange where Element : Comparable {
//     func divide<E>(other: ClosedRange<E>) -> [ClosedRange<E>] {
//         guard self.overlaps(other) else {
//             return [self, other].sorted { $0.lowerBound > $1.lowerBound }
//         }

//         let b = [self.lowerBound, other.lowerBound, self.upperBound, other.upperBound].compactMap { $0 as? E}
//         let newRanges:[ClosedRange<E>] = [
//             b[0]...b[1],
//             b[1]...b[2],
//             b[2]...b[3],
//             b[3]...b[4],
//         ]
        
//         return newRanges
        
//     }
// }


@available(macOS 13.0, *)
public extension ClosedRange<Int> {
//    func divided(with other: ClosedRange<Int>) -> [ClosedRange<Int>] {
//        guard self.overlaps(other) else {
//            return [self, other].sorted { $0.lowerBound > $1.lowerBound }
//        }
//
//        let b = [self.lowerBound, other.lowerBound, self.upperBound, other.upperBound]
//                    .compactMap { $0 as Int }
//                    .sorted()
//        let newRanges:[ClosedRange<Int>] = [
//            b[0]...b[1],
//            b[1]...b[2],
//            b[2]...b[3]
//        ]
//        return newRanges
//        
//    }
    
    //Removes overlap.
    //cr:2,442,763,622...2,679,835,230 sr:2,321,931,404...2,446,354,472 fnd:2,442,763,622...2,446,354,472
    func crop(by other: ClosedRange<Int>) -> [ClosedRange<Int>] {
        //print("cropping...")
        guard self.overlaps(other) else {
            //return [self]
            fatalError("No overlap")
        }

        //print("they overlap")
        
        guard self != other else {
            //return []
            fatalError("these arrays are the same.")
        }

        //print("they are not the same")
        print("still hanging? \(self) \(other)")
        // HANGS!!! Why???
         guard !other.contains(self) else {
             print("other contains source entirely. Nothing left over.")
             return []
         }
        
        print("Nope! All clear!")

        guard !other.fullyContains(self) else {
            print("other contains source entirely. Nothing left over.")
            return []
        }

        //print("Other does not fully contain self")
        
        guard self.upperBound != other.lowerBound else {
            return [self.lowerBound...self.upperBound-1]
        }

        //print("self.upperBound != other.lowerBound")

        guard other.upperBound != self.lowerBound else {
            return [self.lowerBound+1...self.upperBound]
        }

        //print("other.upperBound != self.lowerBound")
        
        guard self.lowerBound != other.lowerBound else {
            return [(other.upperBound + 1)...self.upperBound]
        }
        
        //print("self.lowerBound != other.lowerBound")

        guard self.upperBound != other.upperBound else {
            return [self.lowerBound...(other.upperBound-1)]
        }

        //print("self.upperBound != other.upperBound")
        
        guard !self.fullyContains(other) else {
            return [(self.lowerBound...other.lowerBound-1), (other.upperBound+1...self.upperBound)]
        }

        //print("!self.fullyContains(other)")

        //TODO: Test against my containsValue
        if self.contains(other.lowerBound) {
            //print("found lower")
            return [self.lowerBound...other.lowerBound-1]
        } else if self.contains(other.upperBound) {
            //print("found upper")
            return [other.upperBound+1...self.upperBound]
        } else {
            fatalError("Range divide:Forgot something...")
        }
        
    }

    func fullyContains(_ other: ClosedRange<Int>) -> Bool {
        self.lowerBound < other.lowerBound && self.upperBound > other.upperBound
    }

    func containsValue(n:Int) -> Bool {
        self.lowerBound < n && self.upperBound > n
    }


}


//public func contains<C>(_ other: C) -> Bool where C: Collection, C.Element: Strideable, C.Element.Stride == Int
