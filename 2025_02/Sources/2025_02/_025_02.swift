// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

@main
struct _025_02 {
    static func main() {
        let data = realData
        //let data = "12-30,1-11,2003-2050,120120119-120120125,123412341234-123412341235,12121212121210-12121212121213"
        print("Hello, world!")
        let sets = parseSets(from: data)
        //print(sets)
        var allInvalid:[Int] = []
        for range in sets {
            allInvalid.append(contentsOf: checkRange(range))
        }
        print(allInvalid)
        let result = allInvalid.reduce(0, +)
        print("total:\(result)")
    }
    
    static func parseSets(from string:some StringProtocol) -> [ClosedRange<Int>] {
        string.components(separatedBy: ",")
            .lazy
            .compactMap({
                let parts = $0.components(separatedBy: "-")
                return ((Int(parts[0])!)...(Int(parts[1])!))
            })
    }
    
    static func checkRange(_ range:ClosedRange<Int>) -> [Int] {
        var invalidNumbers:[Int] = []
        
        for number in range {
            let array = Array(sequence(state: number,
                next: { return $0 > 0 ? ($0 % 10, $0 = $0/10).0 : nil }
                                      ).reversed())
            let arrayCount = array.count
            //print(array)
            if arrayCount <= 1 { continue }

            if array.allSatisfy({$0 == array[0]}) {
                invalidNumbers.append(number)
                continue
            }
            
            if arrayCount.isMultiple(of: 2) {
                //print("splitable")
                let half = array.count/2
                let frontHalf = Slice(base: array, bounds: 0..<half)
                let backHalf = Slice(base: array, bounds: half..<arrayCount)
                if frontHalf.elementsEqual(backHalf) {
                    invalidNumbers.append(number)
                    continue
                }
//                if array.allSatisfy({$0 == array[0]}) {
//                    invalidNumbers.append(number)
//                    continue
//                }
            }
//            
            let factors = factors(of: arrayCount)
            let factorsCount = factors.count
            if factorsCount == 2 { continue }
            //print(factors)
            
            for factor in factors.reversed() {
                if factor == 1 || factor == arrayCount || factor == arrayCount/2 { continue }
                //print("checking \(factor)")
                let base = Slice(base: array, bounds: 0..<factor)
                //let base = Array(Slice(base: array, bounds: 0..<factor))
                var index = factor
                //redo this as a break of outer for
                var failed = false
                while index < (arrayCount-factor)+1 {
                    let slice = Slice(base:array, bounds: index..<(factor+index))
                    //print("slice: \(slice) at \(index)")
                    if base.elementsEqual(slice) { index += factor }
                    else {
                        index += arrayCount
                        failed = true
                    }
                }
                if !failed {
                    invalidNumbers.append(number)
                }
                
            }
        
            
            
            
        }
        return invalidNumbers
    }
    
    static func factors(of n: Int) -> [Int] {
        precondition(n > 0, "n must be positive")
        let sqrtn = Int(Double(n).squareRoot())
        var factors: [Int] = []
        factors.reserveCapacity(2 * sqrtn)
        for i in 1...sqrtn {
            if n % i == 0 {
                factors.append(i)
            }
        }
        var j = factors.count - 1
        if factors[j] * factors[j] == n {
            j -= 1
        }
        while j >= 0 {
            factors.append(n / factors[j])
            j -= 1
        }
        return factors
    }
}
