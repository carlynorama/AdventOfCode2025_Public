// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation
@main
struct _025_05 {
    static let data = realData
    
    static func parseSets(from string:some StringProtocol) -> [ClosedRange<Int>] {
        string.components(separatedBy: "\n")
            .lazy
            .compactMap({
                let parts = $0.components(separatedBy: "-")
                return ((Int(parts[0])!)...(Int(parts[1])!))
            })
    }
    
    static func main() {
        let splitData = data.split(separator: "\n\n", maxSplits: 1)
        let ranges = parseSets(from: splitData[0])
        let ids = splitData[1].split(separator: "\n").compactMap({ Int($0) })
        //print(ranges, ids)
        
        var validId:[Int] = []
        idLoop: for id in ids {
            //print(id)
            rangeLoop: for range in ranges {
                //print(range)
                if range.contains(id) {
                    validId.append(id)
                    //print("ping!")
                    continue idLoop
                }
            }
        }
        
        print(validId.count)
        
        let newRanges = ranges.condense()
        
        print(newRanges)
        
        let sum = newRanges.reduce(0) { result, next in
            return result + next.count
        }
        
        print(sum)
        
    }
}
